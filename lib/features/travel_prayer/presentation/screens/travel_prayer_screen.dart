import 'dart:async';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/data/known_cities.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/services/places_service.dart';
import '../../../prayer/domain/prayer_settings.dart';
import '../../../prayer/presentation/widgets/place_search_box.dart';
import '../../data/travel_i18n.dart';
import '../../data/travel_models.dart';
import '../../data/travel_reminders.dart';
import '../../data/travel_tz.dart';
import '../../engine/geo.dart';
import '../../engine/journey.dart';
import '../../engine/prayer_phase.dart';
import '../../engine/travel_planner.dart';
import '../widgets/travel_widgets.dart';

/// Accurate prayer times while travelling: on a plane (times follow the real route), by road or train,
/// with automatic shortening (qasr) and combining (jam') guidance and the Qibla while moving.
class TravelPrayerScreen extends StatefulWidget {
  const TravelPrayerScreen({super.key});

  @override
  State<TravelPrayerScreen> createState() => _TravelPrayerScreenState();
}

class _TravelPrayerScreenState extends State<TravelPrayerScreen> {
  TravelTrip _trip = TravelTrip.empty();
  TravelSettings _set = const TravelSettings();
  TravelPlan? _plan;
  bool _loaded = false;
  bool _busy = false;
  String? _error;
  Timer? _tick;
  DateTime _now = DateTime.now().toUtc();
  final GlobalKey _resultsKey = GlobalKey();

  String t(String key, [Map<String, Object> args = const {}]) => TravelI18n.t(context, key, args);
  String pn(int p) => TravelI18n.prayer(context, p);

  @override
  void initState() {
    super.initState();
    // Needs Localizations, which can't be read inside initState → run right after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _init();
    });
    _tick = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted && _plan != null) setState(() => _now = DateTime.now().toUtc());
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  // ───────────────────────────── loading / persistence ─────────────────────────────

  Future<void> _init() async {
    final lang = Localizations.localeOf(context).languageCode;
    final saved = await TravelStore.loadTrip();
    final st = await TravelStore.loadSettings();
    var tr = saved ?? TravelTrip.empty();
    if (saved != null && saved.ready && saved.arriveUtc!.isBefore(DateTime.now().toUtc().subtract(const Duration(hours: 6)))) {
      final n = DateTime.now().add(const Duration(hours: 3));
      tr = tr.copyWith(departLocal: DateTime.utc(n.year, n.month, n.day, n.hour, (n.minute ~/ 5) * 5));
    }
    if (tr.from == null) {
      final home = await _homePlace(tr.departLocal, lang);
      if (home != null) tr = tr.copyWith(from: home);
    }
    if (!mounted) return;
    setState(() {
      _trip = tr;
      _set = st;
      _loaded = true;
    });
    if (tr.ready) await _calculate(scroll: false);
  }

  /// The user's saved / manual location as a starting point.
  Future<TripPlace?> _homePlace(DateTime wall, String lang) async {
    try {
      final p = await SharedPreferences.getInstance();
      final manual = p.getBool('manual_loc_enabled') ?? false;
      double? lat, lng;
      String? name;
      if (manual) {
        lat = p.getDouble('manual_loc_lat');
        lng = p.getDouble('manual_loc_lng');
        name = p.getString('manual_loc_name');
      }
      lat ??= p.getDouble('last_latitude') ?? p.getDouble('home_loc_lat');
      lng ??= p.getDouble('last_longitude') ?? p.getDouble('home_loc_lng');
      if (lat == null || lng == null) return null;
      name ??= await PlacesService.instance.reverse(lat, lng, lang: lang);
      final off = DateTime(wall.year, wall.month, wall.day, 12).timeZoneOffset.inMinutes;
      return TripPlace(name: name ?? '${lat.toStringAsFixed(2)}, ${lng.toStringAsFixed(2)}', lat: lat, lng: lng, offsetMin: off);
    } catch (_) {
      return null;
    }
  }

  void _persist() => TravelStore.saveTrip(_trip);

  void _setSettings(TravelSettings s, {bool recalc = false}) {
    setState(() => _set = s);
    TravelStore.saveSettings(s);
    if (recalc && _plan != null) _calculate(scroll: false);
  }

  void _setTrip(TravelTrip tr, {bool resetPlan = true}) {
    setState(() {
      _trip = tr;
      if (resetPlan) _plan = null;
      _error = null;
    });
    _persist();
  }

  // ───────────────────────────── trip editing ─────────────────────────────

  Future<void> _pickPlace(bool isFrom) async {
    final picked = await showModalBottomSheet<PickedPlace>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.92,
        child: _PlaceSheet(
          title: t('pick_sheet_title'),
          myLocationLabel: isFrom ? t('my_location') : null,
          isArabic: Localizations.localeOf(context).languageCode == 'ar',
        ),
      ),
    );
    if (picked == null || !mounted) return;
    setState(() => _busy = true);
    final g = await TravelTz.lookup(picked.lat, picked.lng, _trip.departLocal);
    if (!mounted) return;
    final place = TripPlace(
      name: picked.name,
      lat: picked.lat,
      lng: picked.lng,
      offsetMin: g.minutes,
      offsetEstimated: g.estimated,
    );
    var tr = isFrom ? _trip.copyWith(from: place) : _trip.copyWith(to: place);
    if (tr.from != null && tr.to != null && tr.blockEstimated) {
      final km = GreatCircle(tr.from!.point, tr.to!.point).distanceKm;
      tr = tr.copyWith(blockMinutes: TravelTrip.estimateMinutes(tr.kind, km));
    }
    setState(() => _busy = false);
    _setTrip(tr);
  }

  void _swap() {
    if (_trip.from == null && _trip.to == null) return;
    final f = _trip.from, to = _trip.to;
    _setTrip(TravelTrip(
      kind: _trip.kind,
      from: to,
      to: f,
      departLocal: _trip.departLocal,
      blockMinutes: _trip.blockMinutes,
      blockEstimated: _trip.blockEstimated,
    ));
  }

  void _setKind(JourneyKind k) {
    if (k == _trip.kind) return;
    var tr = _trip.copyWith(kind: k);
    if (tr.from != null && tr.to != null && tr.blockEstimated) {
      final km = GreatCircle(tr.from!.point, tr.to!.point).distanceKm;
      tr = tr.copyWith(blockMinutes: TravelTrip.estimateMinutes(k, km));
    }
    if (k == JourneyKind.ground && _set.basis == TimeBasis.visible) {
      _set = _set.copyWith(basis: TimeBasis.aircraft);
      TravelStore.saveSettings(_set);
    }
    _setTrip(tr);
  }

  Future<void> _pickDeparture() async {
    final cur = _trip.departLocal;
    final today = DateTime.now();
    final first = DateTime(today.year, today.month, today.day).subtract(const Duration(days: 1));
    var initial = DateTime(cur.year, cur.month, cur.day);
    if (initial.isBefore(first)) initial = first; // showDatePicker asserts initialDate >= firstDate
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: DateTime(today.year + 1, today.month, today.day),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: cur.hour, minute: cur.minute),
      builder: (c, child) => MediaQuery(
        data: MediaQuery.of(c).copyWith(alwaysUse24HourFormat: true),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (time == null) return;
    _setTrip(_trip.copyWith(departLocal: DateTime.utc(date.year, date.month, date.day, time.hour, time.minute)));
  }

  Future<void> _editDuration() async {
    var h = _trip.blockMinutes ~/ 60, m = (_trip.blockMinutes % 60 ~/ 5) * 5;
    final res = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) {
          Widget stepper(String label, int value, int step, int min, int max, void Function(int) set) {
            return Expanded(
              child: Column(children: [
                Text(label, style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant)),
                const SizedBox(height: 6),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  IconButton.filledTonal(
                    onPressed: () => setS(() => set(value - step < min ? max : value - step)),
                    icon: const Icon(Icons.remove_rounded),
                  ),
                  SizedBox(
                    width: 64,
                    child: Text(value.toString().padLeft(2, '0'),
                        textAlign: TextAlign.center, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                  ),
                  IconButton.filledTonal(
                    onPressed: () => setS(() => set(value + step > max ? min : value + step)),
                    icon: const Icon(Icons.add_rounded),
                  ),
                ]),
              ]),
            );
          }

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(t('duration'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(children: [
                    stepper('h', h, 1, 0, 40, (v) => h = v),
                    stepper('min', m, 5, 0, 55, (v) => m = v),
                  ]),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () => Navigator.pop(ctx, h * 60 + m),
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                  child: Text(t('done')),
                ),
              ]),
            ),
          );
        },
      ),
    );
    if (res == null) return;
    if (res <= 0) {
      setState(() => _error = t('err_dur'));
      return;
    }
    _setTrip(_trip.copyWith(blockMinutes: res, blockEstimated: false));
  }

  Future<void> _editArrival() async {
    if (!_trip.ready) return;
    final base = _trip.arriveLocal!;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: base.hour, minute: base.minute),
      builder: (c, child) => MediaQuery(
        data: MediaQuery.of(c).copyWith(alwaysUse24HourFormat: true),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (time == null) return;
    final dep = _trip.departUtc!;
    final offTo = _trip.to!.offsetMin;
    // The picker gives a clock time only: choose the day that keeps the trip closest to the current estimate.
    int? best;
    for (var k = -2; k <= 3; k++) {
      final cand = DateTime.utc(base.year, base.month, base.day + k, time.hour, time.minute).subtract(Duration(minutes: offTo));
      final mins = cand.difference(dep).inMinutes;
      if (mins <= 0) continue;
      if (best == null || (mins - _trip.blockMinutes).abs() < (best - _trip.blockMinutes).abs()) best = mins;
    }
    if (best == null) return;
    _setTrip(_trip.copyWith(blockMinutes: best, blockEstimated: false));
  }

  Future<void> _editTz(bool isFrom) async {
    final place = isFrom ? _trip.from : _trip.to;
    if (place == null) return;
    var off = place.offsetMin;
    final res = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(t('tz_edit_title', {'place': place.name}),
                  textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  IconButton.filledTonal(
                      onPressed: () => setS(() => off = (off - 30).clamp(-12 * 60, 14 * 60)),
                      icon: const Icon(Icons.remove_rounded)),
                  SizedBox(
                    width: 150,
                    child: Text(TripPlace.offsetLabel(off),
                        textAlign: TextAlign.center, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  ),
                  IconButton.filledTonal(
                      onPressed: () => setS(() => off = (off + 30).clamp(-12 * 60, 14 * 60)),
                      icon: const Icon(Icons.add_rounded)),
                ]),
              ),
              const SizedBox(height: 10),
              Text(t('tz_edit_hint'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant, fontSize: 13, height: 1.4)),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, off),
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                child: Text(t('done')),
              ),
            ]),
          ),
        ),
      ),
    );
    if (res == null) return;
    final upd = place.copyWith(offsetMin: res, offsetEstimated: false);
    _setTrip(isFrom ? _trip.copyWith(from: upd) : _trip.copyWith(to: upd));
  }

  // ───────────────────────────── calculation ─────────────────────────────

  Future<void> _calculate({bool scroll = true}) async {
    if (_trip.from == null || _trip.to == null) {
      setState(() => _error = t('err_pick'));
      return;
    }
    if (_trip.blockMinutes <= 0) {
      setState(() => _error = t('err_dur'));
      return;
    }
    final j = _trip.toJourney();
    if (j == null) return;
    if (j.distanceKm < 1) {
      setState(() => _error = t('err_same'));
      return;
    }
    final st = await PrayerSettings.load();
    var method = st.calcMethod;
    if (method < 0) method = LocationService.suggestMethod(_trip.from!.lat, _trip.from!.lng);
    if (method < 0) method = 3;
    final basis = (_trip.kind == JourneyKind.ground && _set.basis == TimeBasis.visible) ? TimeBasis.aircraft : _set.basis;
    final plan = TravelPlanner.build(
      journey: j,
      calc: PhaseCalc(PrayerAngles.forMethod(method, asrSchool: st.asrSchool)),
      basis: basis,
      school: _set.school,
      stayDays: _set.stayDays,
      travelStartsAtAirport: _set.airportStart,
    );
    if (!mounted) return;
    setState(() {
      _plan = plan;
      _error = null;
      _now = DateTime.now().toUtc();
    });
    _persist();
    if (_set.reminders) await _schedule(plan, quiet: true);
    if (scroll) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final c = _resultsKey.currentContext;
        if (c != null) Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic);
      });
    }
  }

  Future<void> _schedule(TravelPlan plan, {bool quiet = false}) async {
    final lang = TravelI18n.idx(context);
    final n = await TravelReminders.schedule(plan, lang);
    if (!mounted || quiet) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(n == 0 ? t('remind_none') : t('remind_on', {'n': n}))));
  }

  Future<void> _toggleReminders(bool on) async {
    if (on) {
      final ok = await TravelReminders.ensurePermission();
      if (!mounted) return;
      if (!ok) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('remind_perm'))));
        return;
      }
      _setSettings(_set.copyWith(reminders: true));
      if (_plan != null) await _schedule(_plan!);
    } else {
      _setSettings(_set.copyWith(reminders: false));
      await TravelReminders.cancel();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('remind_off'))));
    }
  }

  void _share(TravelPlan plan, TripClock clock) {
    final b = StringBuffer()
      ..writeln(t('share_head', {'from': _trip.from!.name, 'to': _trip.to!.name}))
      ..writeln();
    for (final e in plan.entries) {
      b.writeln('• ${pn(e.prayer)}: ${clock.hmDay(e.startUtc)} → ${clock.hmDay(e.endUtc)}'
          '${e.shortenable ? '  (${t('qasr_badge')})' : ''}');
    }
    for (final p in plan.pairs) {
      if (!p.eligible || p.recommended == JamChoice.separate) continue;
      final a = pn(p.firstPrayer), c = pn(p.firstPrayer + 1);
      if (p.recommended == JamChoice.taqdim) {
        b.writeln(t('jam_rec_taqdim', {'a': a, 'b': c, 't1': clock.hm(p.taqdimFrom!), 't2': clock.hm(p.taqdimTo!)}));
      } else {
        b.writeln(t('jam_rec_takhir', {'a': a, 'b': c, 't1': clock.hm(p.takhirFrom!), 't2': clock.hm(p.takhirTo!)}));
      }
    }
    b
      ..writeln()
      ..writeln(t('share_foot'));
    Share.share(b.toString());
  }

  // ───────────────────────────── build ─────────────────────────────

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(t('menu_title')), centerTitle: true),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
              children: [
                _hero(cs),
                _modeSwitch(cs),
                _tripForm(cs),
                _options(cs),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(children: [
                      Icon(Icons.error_outline_rounded, color: cs.error, size: 18),
                      const SizedBox(width: 8),
                      Expanded(child: Text(_error!, style: TextStyle(color: cs.error, fontWeight: FontWeight.w600))),
                    ]),
                  ),
                FilledButton.icon(
                  onPressed: _busy ? null : () => _calculate(),
                  icon: _busy
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.travel_explore_rounded),
                  label: Text(t('calc_btn'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                ),
                const SizedBox(height: 18),
                if (_plan != null) _results(_plan!, cs),
                if (_plan == null) ..._idleExtras(cs),
              ],
            ),
    );
  }

  Widget _hero(ColorScheme cs) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF283618), Color(0xFF606C38), Color(0xFF8A7A3A)],
        ),
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t('hero_title'), style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold, height: 1.25)),
            const SizedBox(height: 8),
            Text(t('hero_sub'), style: const TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.5)),
          ]),
        ),
        const SizedBox(width: 12),
        Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.14), shape: BoxShape.circle),
          child: const Icon(Icons.flight_takeoff_rounded, color: Color(0xFFDDA15E), size: 32),
        ),
      ]),
    );
  }

  Widget _modeSwitch(ColorScheme cs) {
    Widget btn(JourneyKind k, IconData icon, String label) {
      final sel = _trip.kind == k;
      return Expanded(
        child: GestureDetector(
          onTap: () => _setKind(k),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
            decoration: BoxDecoration(
              color: sel ? cs.primary : cs.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, size: 19, color: sel ? cs.onPrimary : cs.onSurfaceVariant),
              const SizedBox(width: 6),
              Flexible(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.w700, color: sel ? cs.onPrimary : cs.onSurfaceVariant)),
              ),
            ]),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(children: [
        btn(JourneyKind.flight, Icons.flight_rounded, t('mode_flight')),
        const SizedBox(width: 10),
        btn(JourneyKind.ground, Icons.directions_car_rounded, t('mode_ground')),
      ]),
    );
  }

  Widget _tripForm(ColorScheme cs) {
    final flight = _trip.kind == JourneyKind.flight;
    final dep = _trip.departLocal;
    final arr = _trip.arriveLocal;
    String stamp(DateTime w) => '${w.day}/${w.month}  ${TripClock.two(w.hour)}:${TripClock.two(w.minute)}';

    return TravelCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _PlaceTile(
          icon: flight ? Icons.flight_takeoff_rounded : Icons.trip_origin_rounded,
          label: t('from'),
          place: _trip.from,
          hint: t('pick_place'),
          onTap: () => _pickPlace(true),
          onTz: () => _editTz(true),
        ),
        Row(children: [
          const Expanded(child: Divider()),
          IconButton(onPressed: _swap, tooltip: t('swap'), icon: Icon(Icons.swap_vert_rounded, color: cs.primary)),
          const Expanded(child: Divider()),
        ]),
        _PlaceTile(
          icon: flight ? Icons.flight_land_rounded : Icons.place_rounded,
          label: t('to'),
          place: _trip.to,
          hint: t('pick_place'),
          onTap: () => _pickPlace(false),
          onTz: () => _editTz(false),
        ),
        const SizedBox(height: 14),
        _FieldRow(
          icon: Icons.event_rounded,
          label: t('depart_at'),
          value: stamp(dep),
          onTap: _pickDeparture,
        ),
        const SizedBox(height: 8),
        _FieldRow(
          icon: Icons.timelapse_rounded,
          label: t('duration'),
          value: formatDuration(t, Duration(minutes: _trip.blockMinutes)),
          onTap: _editDuration,
          footnote: _trip.blockEstimated && _trip.from != null && _trip.to != null ? t('estimated') : null,
        ),
        const SizedBox(height: 8),
        _FieldRow(
          icon: Icons.event_available_rounded,
          label: t('arrival_at'),
          value: arr == null ? '—' : stamp(arr),
          onTap: _trip.ready ? _editArrival : null,
        ),
      ]),
    );
  }

  Widget _options(ColorScheme cs) {
    final flight = _trip.kind == JourneyKind.flight;
    final bases = [
      TimeBasis.aircraft,
      if (flight) TimeBasis.visible,
      TimeBasis.origin,
      TimeBasis.destination,
    ];
    String bTitle(TimeBasis b) => t(const {
          TimeBasis.aircraft: 'basis_aircraft',
          TimeBasis.visible: 'basis_visible',
          TimeBasis.origin: 'basis_origin',
          TimeBasis.destination: 'basis_dest',
        }[b]!);
    String bDesc(TimeBasis b) => t(const {
          TimeBasis.aircraft: 'basis_aircraft_d',
          TimeBasis.visible: 'basis_visible_d',
          TimeBasis.origin: 'basis_origin_d',
          TimeBasis.destination: 'basis_dest_d',
        }[b]!);

    final limit = TravelRules.stayThresholdDays(_set.school);
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Icon(Icons.tune_rounded, color: cs.primary),
          title: Text(t('options'), style: const TextStyle(fontWeight: FontWeight.bold)),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(t('school'), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              ChoiceChip(
                label: Text(t('school_jumhur')),
                selected: _set.school == TravelSchool.jumhur,
                onSelected: (_) => _setSettings(_set.copyWith(school: TravelSchool.jumhur), recalc: true),
              ),
              ChoiceChip(
                label: Text(t('school_hanafi')),
                selected: _set.school == TravelSchool.hanafi,
                onSelected: (_) => _setSettings(_set.copyWith(school: TravelSchool.hanafi), recalc: true),
              ),
            ]),
            const SizedBox(height: 16),
            Text(t('basis'), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
            const SizedBox(height: 8),
            for (final b in bases)
              _ChoiceTile(
                selected: (_trip.kind == JourneyKind.ground && _set.basis == TimeBasis.visible ? TimeBasis.aircraft : _set.basis) == b,
                title: bTitle(b),
                subtitle: bDesc(b),
                onTap: () => _setSettings(_set.copyWith(basis: b), recalc: true),
              ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: Text('${t('stay_days')}: ${t('days_fmt', {'n': _set.stayDays})}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
              IconButton.filledTonal(
                onPressed: _set.stayDays > 0 ? () => _setSettings(_set.copyWith(stayDays: _set.stayDays - 1), recalc: true) : null,
                icon: const Icon(Icons.remove_rounded),
              ),
              IconButton.filledTonal(
                onPressed: _set.stayDays < 60 ? () => _setSettings(_set.copyWith(stayDays: _set.stayDays + 1), recalc: true) : null,
                icon: const Icon(Icons.add_rounded),
              ),
            ]),
            Text(
              _set.stayDays >= limit
                  ? t('stay_resident', {'n': _set.stayDays, 'limit': limit})
                  : t('stay_traveler', {'limit': limit}),
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, height: 1.4),
            ),
            if (flight) ...[
              const SizedBox(height: 6),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(t('airport_start'), style: const TextStyle(fontSize: 14)),
                value: _set.airportStart,
                onChanged: (v) => _setSettings(_set.copyWith(airportStart: v), recalc: true),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _idleExtras(ColorScheme cs) => [
        if (_trip.kind == JourneyKind.flight) _guideCard(cs),
        _disclaimer(cs),
      ];

  // ───────────────────────────── results ─────────────────────────────

  Widget _results(TravelPlan plan, ColorScheme cs) {
    final j = plan.journey;
    final from = _trip.from!, to = _trip.to!;
    final originClock = TripClock(offsetMin: from.offsetMin, departUtc: j.departUtc, t: t);
    final destClock = TripClock(offsetMin: to.offsetMin, departUtc: j.departUtc, t: t);
    final clock = _set.destinationClock ? destClock : originClock;
    final flight = j.kind == JourneyKind.flight;
    final r = plan.ruling;
    final shiftMin = to.offsetMin - from.offsetMin;
    final shiftTxt = shiftMin == 0
        ? t('shift_none')
        : t('shift_fmt', {
            'sign': shiftMin > 0 ? '+' : '-',
            'h': shiftMin % 60 == 0 ? (shiftMin.abs() ~/ 60).toString() : (shiftMin.abs() / 60).toStringAsFixed(1),
          });

    return Column(key: _resultsKey, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _live(plan, clock, cs),

      // summary
      TravelCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SectionLabel(t('summary'), icon: Icons.route_rounded),
          Row(children: [
            _Stat(Icons.straighten_rounded, t('distance'), t('km_fmt', {'n': r.distanceKm.round()})),
            _Stat(Icons.timelapse_rounded, t('duration'), formatDuration(t, j.block)),
            _Stat(Icons.public_rounded, t('time_shift'), shiftTxt),
          ]),
          const SizedBox(height: 12),
          _TimeRow(flight ? Icons.flight_takeoff_rounded : Icons.play_arrow_rounded, flight ? t('takeoff') : t('set_off'),
              originClock.stamp(j.airborneStart), '${from.name} · ${TripPlace.offsetLabel(from.offsetMin)}'),
          const SizedBox(height: 8),
          _TimeRow(flight ? Icons.flight_land_rounded : Icons.flag_rounded, flight ? t('landing') : t('arrive'),
              destClock.stamp(j.airborneEnd), '${to.name} · ${TripPlace.offsetLabel(to.offsetMin)}'),
        ]),
      ),

      // ruling
      TravelCard(
        color: (r.distanceEligible ? cs.primaryContainer : cs.surfaceContainerHigh).withValues(alpha: 0.4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(r.distanceEligible ? Icons.check_circle_rounded : Icons.info_rounded,
                color: r.distanceEligible ? cs.primary : cs.onSurfaceVariant, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                t(r.distanceEligible ? 'qasr_ok' : (r.borderline ? 'qasr_border' : 'qasr_short'),
                    {'km': r.distanceKm.round(), 'limit': r.thresholdKm.round()}),
                style: const TextStyle(fontSize: 14, height: 1.5, fontWeight: FontWeight.w600),
              ),
            ),
          ]),
          if (r.distanceEligible) ...[
            const SizedBox(height: 10),
            Text(
              r.residentAtDestination
                  ? t('stay_resident', {'n': _set.stayDays, 'limit': TravelRules.stayThresholdDays(_set.school)})
                  : t('stay_traveler', {'limit': TravelRules.stayThresholdDays(_set.school)}),
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13, height: 1.45),
            ),
          ],
          const SizedBox(height: 10),
          Text(t('method_note'), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, height: 1.4)),
        ]),
      ),

      // clock toggle
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
          Text('${t('clock_title')}:', style: TextStyle(color: cs.onSurfaceVariant)),
          ChoiceChip(
            label: Text(t('clock_origin')),
            selected: !_set.destinationClock,
            onSelected: (_) => _setSettings(_set.copyWith(destinationClock: false)),
          ),
          ChoiceChip(
            label: Text(t('clock_dest')),
            selected: _set.destinationClock,
            onSelected: (_) => _setSettings(_set.copyWith(destinationClock: true)),
          ),
        ]),
      ),

      // timeline
      TravelCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SectionLabel(t('timeline'), icon: Icons.view_timeline_rounded),
          PhaseTimeline(
            plan: plan,
            clock: clock,
            nowUtc: _now,
            t: t,
            prayerName: pn,
          ),
        ]),
      ),

      // notes
      if (plan.undetermined) _note(cs, Icons.ac_unit_rounded, t('note_undetermined')),
      if (plan.reentry) _note(cs, Icons.wb_twilight_rounded, t('note_reentry')),

      // prayers
      SectionLabel(t('prayer_cards'), icon: Icons.mosque_rounded),
      if (plan.entries.isEmpty)
        TravelCard(child: Text(t('no_prayers'), style: const TextStyle(height: 1.5)))
      else
        for (final e in plan.entries)
          PrayerEntryCard(entry: e, plan: plan, clock: clock, t: t, prayerName: pn),

      // jam'
      for (final p in plan.pairs) PairPlanCard(pair: p, clock: clock, t: t, prayerName: pn),

      // actions
      TravelCard(
        child: Column(children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: Icon(Icons.notifications_active_outlined, color: cs.primary),
            title: Text(t('remind'), style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600)),
            value: _set.reminders,
            onChanged: _toggleReminders,
          ),
          const Divider(height: 18),
          OutlinedButton.icon(
            onPressed: () => _share(plan, clock),
            icon: const Icon(Icons.ios_share_rounded),
            label: Text(t('share')),
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(46)),
          ),
        ]),
      ),

      if (flight) _guideCard(cs),
      _disclaimer(cs),
    ]);
  }

  Widget _note(ColorScheme cs, IconData icon, String text) {
    return TravelCard(
      color: cs.tertiaryContainer.withValues(alpha: 0.4),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: cs.tertiary, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 13.5, height: 1.5))),
      ]),
    );
  }

  Widget _live(TravelPlan plan, TripClock clock, ColorScheme cs) {
    final j = plan.journey;
    final now = _now;
    String? text;
    String? next;
    if (now.isBefore(j.departUtc)) {
      final d = j.departUtc.difference(now);
      if (d < const Duration(hours: 72)) text = t('live_before', {'t': formatDuration(t, d)});
    } else if (now.isAfter(j.arriveUtc)) {
      if (now.difference(j.arriveUtc) < const Duration(hours: 12)) text = t('live_done');
    } else {
      final p = (j.progressAt(now) * 100).round();
      final idx = plan.spanAt(now)?.phase.prayerIndex ?? -1;
      text = idx >= 0 ? t('live_now', {'prayer': pn(idx), 'p': p}) : t('live_zone', {'p': p});
      for (final s in plan.spans) {
        if (s.startUtc.isAfter(now) && s.phase.prayerIndex >= 0) {
          next = t('live_next', {'prayer': pn(s.phase.prayerIndex), 't': formatDuration(t, s.startUtc.difference(now))});
          break;
        }
      }
    }
    if (text == null) return const SizedBox.shrink();
    return TravelCard(
      color: cs.errorContainer.withValues(alpha: 0.25),
      borderColor: cs.error.withValues(alpha: 0.3),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.radio_button_checked_rounded, color: cs.error, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${t('now')}: $text', style: const TextStyle(fontWeight: FontWeight.bold, height: 1.4)),
            if (next != null) ...[
              const SizedBox(height: 4),
              Text(next, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
            ],
          ]),
        ),
      ]),
    );
  }

  Widget _guideCard(ColorScheme cs) {
    return TravelCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionLabel(t('guide_title'), icon: Icons.airline_seat_recline_normal_rounded),
        for (final k in const ['g1', 'g2', 'g3', 'g4', 'g5'])
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 2, right: 2),
                child: Icon(Icons.circle, size: 6, color: cs.primary),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(t(k), style: const TextStyle(fontSize: 13.5, height: 1.5))),
            ]),
          ),
      ]),
    );
  }

  Widget _disclaimer(ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
      child: Text(t('disclaimer'), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12, height: 1.5)),
    );
  }
}

// ───────────────────────────── small private widgets ─────────────────────────────

class _PlaceTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final TripPlace? place;
  final String hint;
  final VoidCallback onTap;
  final VoidCallback onTz;

  const _PlaceTile({
    required this.icon,
    required this.label,
    required this.place,
    required this.hint,
    required this.onTap,
    required this.onTz,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: Row(children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.12), shape: BoxShape.circle),
            child: Icon(icon, color: cs.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
              const SizedBox(height: 2),
              Text(
                place?.name ?? hint,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: place == null ? cs.onSurfaceVariant : cs.onSurface,
                ),
              ),
            ]),
          ),
          if (place != null)
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: onTz,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: (place!.offsetEstimated ? cs.tertiary : cs.primary).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    if (place!.offsetEstimated) ...[
                      Icon(Icons.warning_amber_rounded, size: 14, color: cs.tertiary),
                      const SizedBox(width: 3),
                    ],
                    Text(TripPlace.offsetLabel(place!.offsetMin),
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w700, color: place!.offsetEstimated ? cs.tertiary : cs.primary)),
                  ]),
                ),
              ),
            )
          else
            Icon(Icons.search_rounded, color: cs.onSurfaceVariant),
        ]),
      ),
    );
  }
}

class _FieldRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final String? footnote;

  const _FieldRow({required this.icon, required this.label, required this.value, required this.onTap, this.footnote});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(children: [
          Icon(icon, size: 20, color: cs.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
              if (footnote != null)
                Text(footnote!, style: TextStyle(color: cs.tertiary, fontSize: 11.5)),
            ]),
          ),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
          ),
          if (onTap != null) ...[
            const SizedBox(width: 6),
            Icon(Icons.edit_outlined, size: 16, color: cs.onSurfaceVariant),
          ],
        ]),
      ),
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  final bool selected;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ChoiceTile({required this.selected, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: selected ? cs.primary.withValues(alpha: 0.10) : Colors.transparent,
            border: Border.all(color: selected ? cs.primary : cs.outlineVariant),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                color: selected ? cs.primary : cs.onSurfaceVariant, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 3),
                Text(subtitle, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, height: 1.4)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _Stat(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(children: [
        Icon(icon, color: cs.primary, size: 22),
        const SizedBox(height: 4),
        Text(value, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 2),
        Text(label, textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
      ]),
    );
  }
}

class _TimeRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String time;
  final String place;
  const _TimeRow(this.icon, this.label, this.time, this.place);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(children: [
      Icon(icon, size: 19, color: cs.onSurfaceVariant),
      const SizedBox(width: 8),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
          Text(place, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12.5)),
        ]),
      ),
      Directionality(
        textDirection: TextDirection.ltr,
        child: Text(time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    ]);
  }
}

/// Bottom sheet that searches any city / airport (Google Places with the built-in cities as fallback).
class _PlaceSheet extends StatefulWidget {
  final String title;
  final String? myLocationLabel;
  final bool isArabic;
  const _PlaceSheet({required this.title, required this.myLocationLabel, required this.isArabic});

  @override
  State<_PlaceSheet> createState() => _PlaceSheetState();
}

class _PlaceSheetState extends State<_PlaceSheet> {
  bool _typing = false;
  bool _busy = false;
  double? _lat;
  double? _lng;
  List<PickedPlace> _recents = const [];

  @override
  void initState() {
    super.initState();
    LocationService().resolve(allowGps: false).then((r) {
      if (mounted) {
        setState(() {
          _lat = r.lat;
          _lng = r.lng;
        });
      }
    });
    PlacesService.instance.recents().then((v) {
      if (mounted) setState(() => _recents = v);
    });
  }

  Future<void> _useMyLocation() async {
    setState(() => _busy = true);
    try {
      final r = await LocationService().resolve(allowGps: false);
      final name = r.name ?? widget.myLocationLabel ?? '';
      if (mounted) Navigator.pop(context, PickedPlace(r.lat, r.lng, name));
    } catch (_) {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Stack(children: [
        ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            Text(widget.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            PlaceSearchBox(
              biasLat: _lat,
              biasLng: _lng,
              maxResultsHeight: 420,
              onActiveChanged: (v) => setState(() => _typing = v),
              onPicked: (p) => Navigator.pop(context, p),
            ),
            if (!_typing) ...[
              if (widget.myLocationLabel != null)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.my_location_rounded, color: cs.primary),
                  title: Text(widget.myLocationLabel!),
                  onTap: _useMyLocation,
                ),
              if (_recents.isNotEmpty) ...[
                const SizedBox(height: 8),
                for (final p in _recents.take(5))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.history_rounded, color: cs.primary),
                    title: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                    onTap: () => Navigator.pop(context, p),
                  ),
              ],
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 4, children: [
                for (final c in KnownCities.all.take(14))
                  ActionChip(
                    label: Text(c.name(widget.isArabic).split(RegExp(r'[،,]')).first.trim()),
                    onPressed: () => Navigator.pop(context, PickedPlace(c.lat, c.lng, c.name(widget.isArabic))),
                  ),
              ]),
            ],
          ],
        ),
        if (_busy)
          Positioned.fill(
            child: ColoredBox(
              color: cs.surface.withValues(alpha: 0.7),
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
      ]),
    );
  }
}
