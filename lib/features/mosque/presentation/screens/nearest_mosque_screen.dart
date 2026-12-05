import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../prayer/presentation/widgets/map_styles.dart';
import '../../data/mosque_models.dart';
import '../../data/mosque_strings.dart';
import '../mosque_controller.dart';

const _routeColor = Color(0xFF2FA084);

/// Builds platform-ordered candidate URIs for external turn-by-turn directions to [mosque].
List<Uri> buildMosqueDirectionUris(Mosque mosque, String label, {TargetPlatform? platform}) {
  final p = platform ?? defaultTargetPlatform;
  final lat = mosque.lat;
  final lng = mosque.lng;
  final qLabel = Uri.encodeComponent(label);
  final webFallback = Uri.parse(
    'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng&travelmode=walking',
  );
  if (kIsWeb) return [webFallback];
  if (p == TargetPlatform.iOS) {
    return [
      Uri.parse('maps://?daddr=$lat,$lng&dirflg=w'),
      Uri.parse('https://maps.apple.com/?daddr=$lat,$lng&dirflg=w'),
      webFallback,
    ];
  }
  return [
    Uri.parse('google.navigation:q=$lat,$lng&mode=w'),
    Uri.parse('geo:$lat,$lng?q=$lat,$lng($qLabel)'),
    webFallback,
  ];
}

/// Nearest mosques around the user's CURRENT location. A swipeable card list sits over a map styled
/// like the app; the selected mosque automatically gets its walking route drawn from the user.
class NearestMosqueScreen extends StatefulWidget {
  const NearestMosqueScreen({super.key});

  @override
  State<NearestMosqueScreen> createState() => _NearestMosqueScreenState();
}

class _NearestMosqueScreenState extends State<NearestMosqueScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late MosqueController _c;
  late String _lang;
  late MosqueStrings _s;
  bool _inited = false;

  GoogleMapController? _map;
  final PageController _pager = PageController(viewportFraction: 0.9);
  late final AnimationController _routeAnim =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..addListener(_tick);
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();

  BitmapDescriptor? _pin;
  BitmapDescriptor? _pinSel;
  WalkRoute? _shownRoute;
  int _shownSel = -1;
  MosqueState? _lastState;

  void _tick() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _lang = Localizations.localeOf(context).languageCode;
    _s = MosqueStrings.of(_lang);
    if (_inited) return;
    _inited = true;
    _c = MosqueController(lang: _lang)..addListener(_onChange);
    _c.init();
    _buildPins(MediaQuery.of(context).devicePixelRatio);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    // coming back from the system settings (location / permission) → try again automatically
    if (s == AppLifecycleState.resumed &&
        (_c.state == MosqueState.gpsOff || _c.state == MosqueState.permDenied)) {
      _c.load();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _c.removeListener(_onChange);
    _c.dispose();
    _routeAnim.dispose();
    _pulse.dispose();
    _pager.dispose();
    _map?.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------------ reactions
  void _onChange() {
    if (!mounted) return;
    setState(() {});
    final becameReady = _c.state == MosqueState.ready && _lastState != MosqueState.ready;
    _lastState = _c.state;

    if (_c.state != MosqueState.ready) return;
    if (becameReady) {
      _shownSel = -1;
      _shownRoute = null;
      if (_pager.hasClients && (_pager.page ?? 0) > 0.5) _pager.jumpToPage(0);
    }
    final r = _c.route;
    if (r != null && !identical(r, _shownRoute)) {
      _shownRoute = r;
      _routeAnim.forward(from: 0);
      _fit([if (_c.me != null) _c.me!, ...r.points]);
    } else if (_c.selected != _shownSel && r == null && _c.current != null) {
      _routeAnim.value = 0;
      _fit([if (_c.me != null) _c.me!, _c.current!.latLng]);
    }
    _shownSel = _c.selected;
  }

  Future<void> _fit(List<LatLng> pts) async {
    final map = _map;
    if (map == null || pts.isEmpty) return;
    double minLa = pts.first.latitude, maxLa = minLa, minLn = pts.first.longitude, maxLn = minLn;
    for (final p in pts) {
      if (p.latitude < minLa) minLa = p.latitude;
      if (p.latitude > maxLa) maxLa = p.latitude;
      if (p.longitude < minLn) minLn = p.longitude;
      if (p.longitude > maxLn) maxLn = p.longitude;
    }
    try {
      if ((maxLa - minLa).abs() < 0.0004 && (maxLn - minLn).abs() < 0.0004) {
        await map.animateCamera(CameraUpdate.newLatLngZoom(pts.first, 17));
      } else {
        await map.animateCamera(CameraUpdate.newLatLngBounds(
          LatLngBounds(southwest: LatLng(minLa, minLn), northeast: LatLng(maxLa, maxLn)),
          64,
        ));
      }
    } catch (_) {
      // map not laid out yet → centre instead of bounds
      try {
        await map.animateCamera(CameraUpdate.newLatLngZoom(LatLng((minLa + maxLa) / 2, (minLn + maxLn) / 2), 15.5));
      } catch (_) {}
    }
  }

  void _goTo(int i) {
    HapticFeedback.selectionClick();
    if (_pager.hasClients) {
      _pager.animateToPage(i, duration: const Duration(milliseconds: 380), curve: Curves.easeOutCubic);
    } else {
      _c.select(i);
    }
  }

  // --------------------------------------------------------------------- pins
  Future<void> _buildPins(double dpr) async {
    final a = await _makePin(color: AppColors.lightPrimary, size: 42, dpr: dpr);
    final b = await _makePin(color: AppColors.lightGoldenAccent, size: 56, dpr: dpr);
    if (mounted) {
      setState(() {
        _pin = a;
        _pinSel = b;
      });
    }
  }

  Future<BitmapDescriptor> _makePin({required Color color, required double size, required double dpr}) async {
    final w = size, h = size + 10;
    final rec = ui.PictureRecorder();
    final c = Canvas(rec)..scale(dpr);
    final center = Offset(w / 2, w / 2);
    c.drawCircle(center.translate(0, 2),
        w / 2 - 3, Paint()..color = Colors.black38..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3));
    final tail = Path()
      ..moveTo(w / 2 - 7, w - 8)
      ..lineTo(w / 2, h - 1)
      ..lineTo(w / 2 + 7, w - 8)
      ..close();
    c.drawPath(tail, Paint()..color = Colors.white);
    c.drawCircle(center, w / 2 - 3, Paint()..color = Colors.white);
    c.drawCircle(center, w / 2 - 6, Paint()..color = color);
    const icon = Icons.mosque_rounded;
    final tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(fontSize: size * 0.46, fontFamily: icon.fontFamily, package: icon.fontPackage, color: Colors.white),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(c, center - Offset(tp.width / 2, tp.height / 2));
    final img = await rec.endRecording().toImage((w * dpr).ceil(), (h * dpr).ceil());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.bytes(data!.buffer.asUint8List(), imagePixelRatio: dpr);
  }

  Set<Marker> _markers() {
    final out = <Marker>{};
    for (var i = 0; i < _c.mosques.length; i++) {
      final m = _c.mosques[i];
      final sel = i == _c.selected;
      out.add(Marker(
        markerId: MarkerId(m.id),
        position: m.latLng,
        icon: (sel ? _pinSel : _pin) ?? BitmapDescriptor.defaultMarker,
        anchor: const Offset(0.5, 0.95),
        zIndex: sel ? 2 : 1,
        onTap: () => _goTo(i),
      ));
    }
    return out;
  }

  Set<Polyline> _polylines(bool dark) {
    final r = _c.route;
    if (r == null || _c.state != MosqueState.ready) return const {};
    final n = (r.points.length * Curves.easeOut.transform(_routeAnim.value)).ceil().clamp(2, r.points.length);
    final pts = r.points.sublist(0, n);
    return {
      Polyline(
        polylineId: const PolylineId('casing'),
        points: pts,
        width: 10,
        color: dark ? const Color(0xFF0B1410) : Colors.white,
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
        jointType: JointType.round,
        zIndex: 1,
      ),
      Polyline(
        polylineId: const PolylineId('route'),
        points: pts,
        width: 5,
        color: _routeColor,
        patterns: r.estimated ? [PatternItem.dash(14), PatternItem.gap(10)] : const [],
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
        jointType: JointType.round,
        zIndex: 2,
      ),
    };
  }

  // -------------------------------------------------------------------- build
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final media = MediaQuery.of(context);
    final ready = _c.state == MosqueState.ready;
    final cardH = 160.0;
    final bottomInset = media.padding.bottom;
    final sheetH = (ready ? cardH : 190.0) + bottomInset;

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            style: dark ? kDarkMapStyle : kLightMapStyle,
            initialCameraPosition: CameraPosition(target: _c.me ?? _c.initialCenter, zoom: _c.me != null ? 15 : 13),
            onMapCreated: (m) {
              _map = m;
              if (ready) _fit([if (_c.me != null) _c.me!, ..._c.route?.points ?? [if (_c.current != null) _c.current!.latLng]]);
            },
            myLocationEnabled: _c.gpsGranted,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: false,
            padding: EdgeInsets.only(top: media.padding.top + 70, bottom: sheetH + 12),
            markers: _markers(),
            polylines: _polylines(dark),
          ),

          // ---- top bar
          Positioned(
            top: media.padding.top + 10,
            left: 14,
            right: 14,
            child: Row(children: [
              _RoundButton(icon: Icons.arrow_back_rounded, onTap: () => Navigator.maybePop(context)),
              const SizedBox(width: 10),
              Expanded(child: _TitlePill(title: _s.title, subtitle: ready ? _s.count(_c.mosques.length) : null)),
            ]),
          ),
          if (ready && _c.approximate)
            Positioned(
              top: media.padding.top + 66,
              left: 0,
              right: 0,
              child: Center(child: _NoteChip(icon: Icons.my_location_rounded, text: _s.approx)),
            ),

          // ---- side buttons
          if (ready)
            PositionedDirectional(
              end: 14,
              bottom: sheetH + 16,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                _RoundButton(
                  icon: Icons.refresh_rounded,
                  tooltip: _s.refresh,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _c.load();
                  },
                ),
                const SizedBox(height: 10),
                _RoundButton(
                  icon: Icons.my_location_rounded,
                  tooltip: _s.myLoc,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    if (_c.me != null) _fit([_c.me!, if (_c.current != null) _c.current!.latLng]);
                  },
                ),
              ]),
            ),

          // ---- bottom sheet area
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 320),
              switchInCurve: Curves.easeOutCubic,
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: SlideTransition(
                  position: Tween(begin: const Offset(0, 0.15), end: Offset.zero).animate(a),
                  child: child,
                ),
              ),
              child: ready
                  ? SizedBox(
                      key: const ValueKey('cards'),
                      height: cardH + bottomInset,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: bottomInset + 6),
                        child: PageView.builder(
                          controller: _pager,
                          itemCount: _c.mosques.length,
                          onPageChanged: (i) {
                            HapticFeedback.selectionClick();
                            _c.select(i);
                          },
                          itemBuilder: (_, i) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                            child: _MosqueCard(
                              mosque: _c.mosques[i],
                              index: i,
                              total: _c.mosques.length,
                              selected: i == _c.selected,
                              route: i == _c.selected ? _c.route : null,
                              loadingRoute: i == _c.selected && _c.routeLoading,
                              s: _s,
                            ),
                          ),
                        ),
                      ),
                    )
                  : Padding(
                      key: ValueKey(_c.state),
                      padding: EdgeInsets.fromLTRB(14, 0, 14, bottomInset + 14),
                      child: _StatusCard(state: _c.state, c: _c, s: _s, pulse: _pulse),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================================= widgets
class _RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  const _RoundButton({required this.icon, required this.onTap, this.tooltip});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip ?? '',
      child: Material(
        color: cs.surface,
        elevation: 4,
        shadowColor: Colors.black38,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 46, height: 46, child: Icon(icon, color: cs.onSurface, size: 22)),
        ),
      ),
    );
  }
}

class _TitlePill extends StatelessWidget {
  final String title;
  final String? subtitle;
  const _TitlePill({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surface,
      elevation: 4,
      shadowColor: Colors.black38,
      borderRadius: BorderRadius.circular(26),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.lightGoldenAccent),
            child: const Icon(Icons.mosque_rounded, color: Colors.white, size: 17),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, height: 1.15)),
              if (subtitle != null)
                Text(subtitle!, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant, height: 1.2)),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _NoteChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _NoteChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: cs.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: AppColors.lightTerracottaAccent),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 12, color: cs.onSurface)),
      ]),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  const _Chip({required this.icon, required this.text, required this.color});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(text, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: color)),
        ]),
      );
}

class _MosqueCard extends StatelessWidget {
  final Mosque mosque;
  final int index, total;
  final bool selected, loadingRoute;
  final WalkRoute? route;
  final MosqueStrings s;
  const _MosqueCard({
    required this.mosque,
    required this.index,
    required this.total,
    required this.selected,
    required this.route,
    required this.loadingRoute,
    required this.s,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final meters = route?.distanceM ?? mosque.distanceM;
    final seconds = route?.durationSec ?? (mosque.distanceM * 1.3 / 1.35).round();
    final name = mosque.name.isEmpty ? s.unnamed : mosque.name;

    return AnimatedScale(
      scale: selected ? 1 : 0.96,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(
            color: selected ? AppColors.lightGoldenAccent.withValues(alpha: 0.7) : cs.outlineVariant.withValues(alpha: 0.5),
            width: selected ? 1.4 : 1,
          ),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: dark ? 0.4 : 0.16), blurRadius: 18, offset: const Offset(0, 8))],
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [Color(0xFF606C38), Color(0xFF8A9A5B)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              child: const Icon(Icons.mosque_rounded, color: Colors.white, size: 25),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (index == 0)
                  Container(
                    margin: const EdgeInsets.only(bottom: 3),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.lightGoldenAccent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(s.nearest,
                        style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: AppColors.lightTerracottaAccent)),
                  ),
                Text(name, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, height: 1.2)),
                if (mosque.address != null && mosque.address!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(mosque.address!, maxLines: 2, overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant, height: 1.3)),
                  ),
              ]),
            ),
            const SizedBox(width: 8),
            Text(s.position(index + 1, total), style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant)),
          ]),
          Row(children: [
            Expanded(
              child: Wrap(spacing: 8, runSpacing: 6, children: [
                _Chip(icon: Icons.directions_walk_rounded, text: s.walk(seconds), color: _routeColor),
                _Chip(icon: Icons.straighten_rounded, text: s.distance(meters), color: AppColors.lightTerracottaAccent),
                if (selected && route?.estimated == true)
                  _Chip(icon: Icons.timeline_rounded, text: s.approxRoute, color: cs.onSurfaceVariant),
              ]),
            ),
            if (selected && loadingRoute)
              const Padding(
                padding: EdgeInsetsDirectional.only(end: 6),
                child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
              ),
            FilledButton.tonalIcon(
              key: ValueKey('mosque_directions_${mosque.id}'),
              onPressed: () => _openDirections(context, mosque, name),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                minimumSize: const Size(0, 34),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: const Icon(Icons.directions_rounded, size: 17),
              label: Text(s.directions, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
            ),
          ]),
        ]),
      ),
    );
  }

  Future<void> _openDirections(BuildContext context, Mosque mosque, String label) async {
    HapticFeedback.lightImpact();
    for (final uri in buildMosqueDirectionUris(mosque, label)) {
      try {
        if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          return;
        }
      } catch (_) {}
    }
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.errTitle)),
      );
    }
  }
}

class _StatusCard extends StatelessWidget {
  final MosqueState state;
  final MosqueController c;
  final MosqueStrings s;
  final Animation<double> pulse;
  const _StatusCard({required this.state, required this.c, required this.s, required this.pulse});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final loading = state == MosqueState.locating || state == MosqueState.searching;

    late IconData icon;
    late String title;
    String? body;
    String? action;
    VoidCallback? onAction;
    String? secondary;
    VoidCallback? onSecondary;

    switch (state) {
      case MosqueState.locating:
        icon = Icons.my_location_rounded;
        title = s.locating;
      case MosqueState.searching:
        icon = Icons.mosque_rounded;
        title = s.searching;
      case MosqueState.gpsOff:
        icon = Icons.location_off_rounded;
        title = s.gpsTitle;
        body = s.gpsBody;
        action = s.settings;
        onAction = c.requestPermissionAndLoad;
        secondary = s.retry;
        onSecondary = c.load;
      case MosqueState.permDenied:
        icon = Icons.location_disabled_rounded;
        title = s.permTitle;
        body = s.permBody;
        action = s.settings;
        onAction = c.requestPermissionAndLoad;
        secondary = s.retry;
        onSecondary = c.load;
      case MosqueState.empty:
        icon = Icons.search_off_rounded;
        title = s.noneTitle;
        body = s.noneBody;
        action = s.retry;
        onAction = c.load;
      case MosqueState.error:
      case MosqueState.ready:
        icon = Icons.cloud_off_rounded;
        title = s.errTitle;
        body = s.errBody;
        action = s.retry;
        onAction = c.load;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: dark ? 0.4 : 0.16), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(
          width: 76,
          height: 76,
          child: Stack(alignment: Alignment.center, children: [
            if (loading)
              AnimatedBuilder(
                animation: pulse,
                builder: (_, __) => Container(
                  width: 54 + 22 * pulse.value,
                  height: 54 + 22 * pulse.value,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.lightGoldenAccent.withValues(alpha: 0.28 * (1 - pulse.value)),
                  ),
                ),
              ),
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: loading ? AppColors.lightGoldenAccent : cs.surfaceContainerHighest,
              ),
              child: Icon(icon, size: 27, color: loading ? Colors.white : cs.onSurfaceVariant),
            ),
          ]),
        ),
        const SizedBox(height: 8),
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
        if (body != null) ...[
          const SizedBox(height: 4),
          Text(body, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, height: 1.4, color: cs.onSurfaceVariant)),
        ],
        if (action != null) ...[
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: FilledButton(
              onPressed: onAction,
              style: FilledButton.styleFrom(
                backgroundColor: _routeColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(action, style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ],
        if (secondary != null)
          TextButton(onPressed: onSecondary, child: Text(secondary)),
      ]),
    );
  }
}
