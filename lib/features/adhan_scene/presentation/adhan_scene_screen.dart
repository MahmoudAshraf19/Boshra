import 'dart:async';
import 'dart:io' show Platform;
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/navigation/app_navigator.dart';
import '../../../core/services/adhan_native_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/adhan_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../../bushra/data/bushra_look.dart';
import '../../ibtada/presentation/widgets/ib_mascot.dart';
import '../../layout/presentation/screens/main_layout_screen.dart';
import '../../onboarding/presentation/screens/onboarding_screen.dart';
import '../../prayer/data/repositories/prayer_repository.dart';
import '../../prayer/domain/iqama_settings.dart';
import '../../tracker/presentation/widgets/bushra_bird.dart';
import '../data/adhan_i18n.dart';
import 'widgets/adhan_backdrop.dart';
import 'widgets/adhan_sheets.dart';
import 'widgets/sheikh_muezzin.dart';

double _cl(double v, double a, double b) => v < a ? a : (v > b ? b : v);

enum _Who { noor, bird, sheikh }

/// The Adhan scene: opens when the user taps the Adhan notification (straight from the
/// notification – no splash) or the Adhan banner / the Home "Adhan time" card.
///
/// A sheikh calls the Adhan from a minaret, Bushra (the bird) and Noor (the guide of "Ibtada
/// Lillah") listen and react. Everything is tappable, theme-aware (light / dark), RTL-aware and
/// translated into the 8 app languages.
class AdhanSceneScreen extends StatefulWidget {
  /// 0 Fajr … 4 Isha, or -1 = work it out from the clock.
  final int prayerIndex;

  /// true when the app was launched by tapping the notification: closing the scene then goes
  /// to the app (what the splash would have done), instead of popping back.
  final bool coldStart;

  const AdhanSceneScreen({super.key, this.prayerIndex = -1, this.coldStart = false});

  /// Guards against opening the scene twice (e.g. banner tap + notification tap).
  static bool isOpen = false;

  @override
  State<AdhanSceneScreen> createState() => _AdhanSceneScreenState();
}

class _AdhanSceneScreenState extends State<AdhanSceneScreen> with TickerProviderStateMixin {
  late final AnimationController _bg =
      AnimationController(vsync: this, duration: const Duration(seconds: 40))..repeat();
  late final AnimationController _wave =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2600))..repeat();
  late final AnimationController _waveAmt =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat(reverse: true);

  final Stopwatch _sw = Stopwatch()..start();
  final List<SceneParticle> _parts = [];
  final math.Random _rnd = math.Random();
  final DateTime _openedAt = DateTime.now();

  int _prayer = 0;
  DateTime? _iqamaAt;
  Duration? _iqamaTotal;
  final ValueNotifier<Duration?> _toIqama = ValueNotifier<Duration?>(null);

  bool _playing = true;
  bool _stoppedByUser = false;
  bool _firstCheck = true;
  bool _exiting = false;
  Timer? _poll;
  Timer? _clock;

  BirdMood _birdMood = BirdMood.listening;
  IbMascotPose _pose = IbMascotPose.idle;
  bool _noorTalking = false;
  Timer? _birdTimer;
  Timer? _noorTimer;

  final Map<_Who, String?> _says = {_Who.noor: null, _Who.bird: null, _Who.sheikh: null};
  final Map<_Who, Timer?> _sayTimers = {};
  int _noorLine = 0;
  int _birdLine = 0;
  bool _noorWave = false;

  AdhanGeo? _geo;
  Offset _birdC = Offset.zero;
  Offset _noorC = Offset.zero;

  @override
  void initState() {
    super.initState();
    AdhanSceneScreen.isOpen = true;
    _prayer = (widget.prayerIndex >= 0 && widget.prayerIndex < 5) ? widget.prayerIndex : _guessPrayer();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _waveAmt.forward();
    _loadIqama();
    _checkPlaying();
    _poll = Timer.periodic(const Duration(milliseconds: 1500), (_) => _checkPlaying());
    _clock = Timer.periodic(const Duration(seconds: 1), (_) => _tickIqama());
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      if (mounted && _playing) _say(_Who.noor, 'noor_1');
    });
  }

  @override
  void dispose() {
    AdhanSceneScreen.isOpen = false;
    _poll?.cancel();
    _clock?.cancel();
    _birdTimer?.cancel();
    _noorTimer?.cancel();
    for (final t in _sayTimers.values) {
      t?.cancel();
    }
    _bg.dispose();
    _wave.dispose();
    _waveAmt.dispose();
    _pulse.dispose();
    _toIqama.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------------ data

  int _guessPrayer() {
    final n = DateTime.now();
    final m = n.hour * 60 + n.minute;
    if (m < 9 * 60) return 0;
    if (m < 14 * 60 + 30) return 1;
    if (m < 17 * 60 + 15) return 2;
    if (m < 19 * 60 + 30) return 3;
    return 4;
  }

  DateTime? _parse(String raw, DateTime day) {
    final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
    if (m == null) return null;
    final h = int.parse(m.group(1)!);
    final mi = int.parse(m.group(2)!);
    if (h > 23 || mi > 59) return null;
    return DateTime(day.year, day.month, day.day, h, mi);
  }

  /// Finds when the iqama of this prayer is (adhan time + the mosque's delay).
  Future<void> _loadIqama() async {
    try {
      final iq = await IqamaSettings.load();
      final now = DateTime.now();
      DateTime? start;
      final model = await PrayerRepository().getTodayPrayerTimes(skipLocationFetch: true);
      if (model != null) {
        final t = model.timings;
        final raw = [t.fajr, t.dhuhr, t.asr, t.maghrib, t.isha];
        if (widget.prayerIndex < 0) {
          for (var i = 4; i >= 0; i--) {
            final d = _parse(raw[i], now);
            if (d != null && !d.isAfter(now)) {
              _prayer = i;
              break;
            }
          }
        }
        start = _parse(raw[_prayer], now);
      }
      final mins = iq.profile.minutes;
      final delay = _prayer < mins.length ? mins[_prayer] : 15;
      _iqamaTotal = Duration(minutes: delay);
      _iqamaAt = (start ?? _openedAt).add(Duration(minutes: delay));
    } catch (_) {}
    if (mounted) {
      setState(() {});
      _tickIqama();
    }
  }

  void _tickIqama() {
    final at = _iqamaAt;
    if (at == null) return;
    final d = at.difference(DateTime.now());
    if (d < const Duration(minutes: -10)) {
      _toIqama.value = null; // long past → hide the chip
    } else {
      _toIqama.value = d.isNegative ? Duration.zero : d;
    }
  }

  Future<void> _checkPlaying() async {
    bool now;
    if (!kIsWeb && Platform.isAndroid) {
      try {
        now = await AdhanNativeService.instance.isAdhanPlaying();
      } catch (_) {
        now = false;
      }
    } else {
      // iOS plays the Adhan as the notification sound (≤ 30 s): assume it for the first 35 s.
      now = DateTime.now().difference(_openedAt) < const Duration(seconds: 35);
    }
    if (_stoppedByUser) now = false;
    if (!mounted) return;
    final first = _firstCheck;
    _firstCheck = false;
    if (now == _playing) return;
    setState(() => _playing = now);
    if (now) {
      _waveAmt.forward();
    } else {
      _onEnded(celebrate: !first && !_stoppedByUser);
    }
  }

  void _onEnded({required bool celebrate}) {
    _waveAmt.reverse();
    _birdMood = BirdMood.idle;
    if (!celebrate) {
      if (mounted) setState(() {});
      return;
    }
    HapticFeedback.mediumImpact();
    _setBird(BirdMood.happy, 4200);
    _setNoor(IbMascotPose.cheer, 4200, talking: true);
    _say(_Who.noor, 'noor_3');
    _burst(_noorC, SparkKind.star, 14);
    _burst(_birdC, SparkKind.heart, 6);
  }

  // ----------------------------------------------------------- reactions

  void _setBird(BirdMood mood, int ms) {
    _birdTimer?.cancel();
    setState(() => _birdMood = mood);
    _birdTimer = Timer(Duration(milliseconds: ms), () {
      if (mounted) setState(() => _birdMood = _playing ? BirdMood.listening : BirdMood.idle);
    });
  }

  void _setNoor(IbMascotPose pose, int ms, {bool talking = false}) {
    _noorTimer?.cancel();
    setState(() {
      _pose = pose;
      _noorTalking = talking;
    });
    _noorTimer = Timer(Duration(milliseconds: ms), () {
      if (mounted) {
        setState(() {
          _pose = IbMascotPose.idle;
          _noorTalking = false;
        });
      }
    });
  }

  void _say(_Who who, String key, {int ms = 2800}) {
    _sayTimers[who]?.cancel();
    setState(() => _says[who] = key);
    _sayTimers[who] = Timer(Duration(milliseconds: ms), () {
      if (mounted) setState(() => _says[who] = null);
    });
  }

  void _burst(Offset at, SparkKind kind, int n) {
    final now = _sw.elapsedMilliseconds;
    _parts.removeWhere((p) => now - p.bornMs > ParticlePainter.lifeMs + 150);
    const colors = [Color(0xFFFFE27A), Color(0xFFDDA15E), Color(0xFFFFFFFF), Color(0xFFA3B56B)];
    for (var i = 0; i < n; i++) {
      final a = _rnd.nextDouble() * math.pi * 2;
      final dir = kind == SparkKind.heart ? Offset((_rnd.nextDouble() - 0.5) * 2, -1) : Offset(math.cos(a), math.sin(a));
      final color = kind == SparkKind.heart ? const Color(0xFFFF7A90) : colors[_rnd.nextInt(colors.length)];
      _parts.add(SceneParticle(at, dir, now + _rnd.nextInt(160), kind, color, 6 + _rnd.nextDouble() * 6));
    }
  }

  void _tapBird() {
    HapticFeedback.selectionClick();
    _birdLine = (_birdLine % 3) + 1;
    _setBird(BirdMood.happy, 2400);
    _say(_Who.bird, 'bird_$_birdLine');
    _burst(_birdC, SparkKind.heart, 7);
  }

  void _tapNoor() {
    HapticFeedback.selectionClick();
    _noorLine = (_noorLine % 3) + 1;
    _noorWave = !_noorWave;
    _setNoor(_noorWave ? IbMascotPose.wave : IbMascotPose.cheer, 2600, talking: true);
    _say(_Who.noor, 'noor_$_noorLine');
    _burst(_noorC, SparkKind.star, 10);
  }

  void _tapSheikh() {
    final g = _geo;
    if (g == null) return;
    HapticFeedback.selectionClick();
    _say(_Who.sheikh, 'sheikh_1');
    _burst(g.mouth, SparkKind.crescent, 8);
  }

  void _tapSky(TapDownDetails d) {
    HapticFeedback.selectionClick();
    _burst(d.localPosition, SparkKind.star, 6);
  }

  // -------------------------------------------------------------- actions

  Future<void> _stop() async {
    HapticFeedback.heavyImpact();
    _stoppedByUser = true;
    setState(() => _playing = false);
    _onEnded(celebrate: false);
    _setBird(BirdMood.idle, 600);
    try {
      await AdhanNativeService.instance.stopAdhan();
    } catch (_) {}
  }

  Future<void> _openDua() async {
    HapticFeedback.selectionClick();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const DuaSheet(),
    );
  }

  Future<void> _openRespond() async {
    HapticFeedback.selectionClick();
    _say(_Who.noor, 'noor_2');
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RespondSheet(prayer: _prayer),
    );
  }

  String _azkarRoute() => switch (_prayer) {
        0 => 'azkar:morning',
        2 => 'azkar:evening',
        4 => 'azkar:sleep',
        _ => 'azkar:after',
      };

  /// Closes the scene AND stops the Adhan.
  Future<void> _closeAndStop() async {
    HapticFeedback.mediumImpact();
    _stoppedByUser = true;
    try {
      unawaited(AdhanNativeService.instance.stopAdhan());
    } catch (_) {}
    await _exit();
  }

  Future<void> _exit({String? thenRoute}) async {
    if (_exiting) return;
    _exiting = true;
    if (widget.coldStart) {
      var seen = false;
      try {
        final prefs = await SharedPreferences.getInstance();
        seen = prefs.getBool('has_seen_onboarding') ?? false;
      } catch (_) {}
      if (!mounted) return;
      // The main screen is not on the stack yet: the route is queued until it is ready.
      if (thenRoute != null) unawaited(AppRoutes.handle(thenRoute));
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          transitionDuration: const Duration(milliseconds: 450),
          pageBuilder: (_, __, ___) => seen ? const MainLayoutScreen() : const OnboardingScreen(),
          transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
        ),
      );
    } else {
      Navigator.of(context).pop();
      if (thenRoute != null) {
        await Future<void>.delayed(const Duration(milliseconds: 260));
        unawaited(AppRoutes.handle(thenRoute));
      }
    }
  }

  // ---------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final mq = MediaQuery.of(context);
    final names = [l10n.fajr, l10n.dhuhr, l10n.asr, l10n.maghrib, l10n.isha];
    final prayerName = names[_prayer];

    final panelColor = dark ? AppColors.darkSurface : AppColors.lightBackground;

    return PopScope(
      canPop: !widget.coldStart,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exit();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: panelColor,
          systemNavigationBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: Colors.black,
          body: LayoutBuilder(builder: (context, c) {
            final w = c.maxWidth;
            final h = c.maxHeight;
            final safeTop = mq.padding.top;
            final safeBottom = mq.padding.bottom;

            // ---- layout
            final panelH = _cl(h * 0.47, 350, 440) + safeBottom;
            final terraceY = h - panelH;
            final charH = _cl(terraceY * 0.26, 88, 135);
            final sheikhBottom = terraceY - charH - 14;
            var sheikhW = _cl(w * 0.46, 130, 220);
            final topLimit = safeTop + 70;
            if (sheikhBottom - SheikhMuezzin.heightFor(sheikhW) < topLimit) {
              sheikhW = math.max(100.0, (sheikhBottom - topLimit) / 1.25);
            }
            final sheikhH = SheikhMuezzin.heightFor(sheikhW);
            final sheikhRect = Rect.fromLTWH(w * 0.3 - sheikhW / 2, sheikhBottom - sheikhH, sheikhW, sheikhH);
            final mouth = Offset(sheikhRect.center.dx, sheikhRect.top + sheikhW * 0.568);
            final geo = AdhanGeo(size: Size(w, h), terraceY: terraceY, sheikhRect: sheikhRect, mouth: mouth, charH: charH);
            _geo = geo;

            final birdSize = charH * 0.95;
            final birdCx = w * 0.2;
            final noorSize = charH / 1.15;
            final noorCx = w * 0.62;
            final standY = terraceY + 10;
            _birdC = Offset(birdCx, standY - birdSize * 0.55);
            _noorC = Offset(noorCx, standY - charH * 0.55);

            final look = BirdLook.compute(
              now: DateTime.now(),
              sleeping: false,
              night: _prayer == 0 || _prayer >= 3,
              nightOwlUp: false,
            );

            return Stack(
              fit: StackFit.expand,
              clipBehavior: Clip.none,
              children: [
                // 1 · sky, sun/moon, mosque, minaret, sound waves
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: _tapSky,
                    child: CustomPaint(
                      painter: AdhanBackdropPainter(
                        prayer: _prayer,
                        dark: dark,
                        geo: geo,
                        bg: _bg,
                        wave: _wave,
                        waveAmount: _waveAmt,
                      ),
                    ),
                  ),
                ),

                // 2 · the muezzin
                Positioned(
                  left: sheikhRect.left,
                  top: sheikhRect.top,
                  width: sheikhRect.width,
                  height: sheikhRect.height,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _tapSheikh,
                    child: SheikhMuezzin(width: sheikhW, singing: _playing),
                  ),
                ),

                // soft vignette under the status bar + fog above the panel (legibility, depth)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: safeTop + 90,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.black.withValues(alpha: 0.38), Colors.black.withValues(alpha: 0)],
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: terraceY - 70,
                  height: 80,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.black.withValues(alpha: 0), Colors.black.withValues(alpha: 0.22)],
                        ),
                      ),
                    ),
                  ),
                ),
                // soft ground shadows under the characters
                for (final cx in [birdCx, noorCx])
                  Positioned(
                    left: cx - charH * 0.42,
                    top: standY - 9,
                    width: charH * 0.84,
                    height: 16,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.black.withValues(alpha: 0.18),
                        ),
                      ),
                    ),
                  ),

                // 3 · Bushra (bird) and Noor, listening from the terrace
                Positioned(
                  left: birdCx - birdSize / 2,
                  top: standY - birdSize,
                  width: birdSize,
                  height: birdSize,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _tapBird,
                    child: BushraBird(mood: _birdMood, size: birdSize, look: look),
                  ),
                ),
                Positioned(
                  left: noorCx - noorSize / 2,
                  top: standY - charH,
                  width: noorSize,
                  height: charH,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _tapNoor,
                    child: IbMascot(size: noorSize, talking: _noorTalking, pose: _pose),
                  ),
                ),

                // 4 · speech bubbles
                _bubble(_Who.sheikh, w, Offset(sheikhRect.right - 10, sheikhRect.top + sheikhH * 0.12), dark),
                _bubble(_Who.bird, w, Offset(birdCx, standY - birdSize - 6), dark),
                _bubble(_Who.noor, w, Offset(noorCx, standY - charH - 6), dark),

                // 5 · sparkles / hearts
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(painter: ParticlePainter(_parts, _sw, _pulse)),
                  ),
                ),

                // 6 · top bar
                Positioned(
                  top: safeTop + 8,
                  left: 12,
                  right: 12,
                  child: Row(
                    children: [
                      _glassButton(Icons.close_rounded, () => _exit()),
                      const Spacer(),
                      _prayerChip(prayerName),
                      const Spacer(),
                      const SizedBox(width: 44),
                    ],
                  ),
                ),

                // 7 · bottom panel
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: panelH,
                  child: _panel(prayerName, dark, safeBottom),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _bubble(_Who who, double screenW, Offset anchor, bool dark) {
    final key = _says[who];
    if (key == null) return const Positioned(left: 0, top: 0, width: 0, height: 0, child: SizedBox.shrink());
    const maxW = 190.0;
    final left = _cl(anchor.dx - maxW / 2, 8, math.max(8.0, screenW - maxW - 8));
    return Positioned(
      left: left,
      top: anchor.dy - 56,
      width: maxW,
      child: IgnorePointer(
        child: TweenAnimationBuilder<double>(
          key: ValueKey('$who$key'),
          tween: Tween<double>(begin: 0, end: 1),
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutBack,
          builder: (context, v, child) => Opacity(
            opacity: _cl(v, 0, 1),
            child: Transform.scale(scale: 0.7 + 0.3 * v, alignment: Alignment.bottomCenter, child: child),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: dark ? AppColors.darkElevatedSurface : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.lightGoldenAccent.withValues(alpha: 0.7)),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 3))],
                ),
                child: Text(
                  AdhanI18n.t(context, key),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    color: dark ? AppColors.darkMainText : AppColors.lightMainText,
                  ),
                ),
              ),
              CustomPaint(
                size: const Size(16, 8),
                painter: _TailPainter(dark ? AppColors.darkElevatedSurface : Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _glassButton(IconData icon, VoidCallback onTap) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Material(
          color: Colors.black.withValues(alpha: 0.30),
          child: InkWell(
            onTap: onTap,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
          ),
        ),
      ),
    );
  }

  Widget _prayerChip(String name) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.30),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFF0C987).withValues(alpha: 0.8)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.mosque, color: Color(0xFFF0C987), size: 19),
              const SizedBox(width: 8),
              Text(
                name,
                style: TextStyle(
                  fontFamily: ar ? AdhanBannerView.arabicFont : null,
                  fontSize: ar ? 21 : 16.5,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFFFBEFD5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _panel(String prayerName, bool dark, double safeBottom) {
    final main = dark ? AppColors.darkMainText : AppColors.lightMainText;
    final sub = dark ? AppColors.darkSecondaryText : AppColors.lightSecondaryText;
    final primary = dark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final accent = dark ? AppColors.darkTerracottaAccent : AppColors.lightTerracottaAccent;
    final surface = dark ? AppColors.darkSurface : AppColors.lightBackground;
    final gold = AppColors.lightGoldenAccent;
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final statusKey = _playing ? 'playing' : (_stoppedByUser ? 'stopped' : 'ended');

    final tiles = <Widget>[
      _tile(Icons.record_voice_over_rounded, AdhanI18n.t(context, 'respond_btn'), _openRespond, dark),
      if (_playing) _tile(Icons.volunteer_activism_rounded, AdhanI18n.t(context, 'dua_btn'), _openDua, dark),
      _tile(Icons.menu_book_rounded, AdhanI18n.t(context, 'azkar_btn'), () => _exit(thenRoute: _azkarRoute()), dark),
    ];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.lerp(surface, gold, dark ? 0.07 : 0.12)!, surface],
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(34)),
        border: Border(top: BorderSide(color: gold.withValues(alpha: 0.8), width: 1.4)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.32), blurRadius: 26, offset: const Offset(0, -6))],
      ),
      child: Column(
        children: [
          const SizedBox(height: 9),
          Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(color: gold.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(4)),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(18, 10, 18, 10 + safeBottom),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // title with gold ornament
                  Row(
                    children: [
                      Expanded(child: Container(height: 1, color: gold.withValues(alpha: 0.4))),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Icon(Icons.star_rounded, size: 14, color: gold),
                      ),
                      Expanded(child: Container(height: 1, color: gold.withValues(alpha: 0.4))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AdhanI18n.t(context, 'now_title', {'prayer': prayerName}),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: ar ? AdhanBannerView.arabicFont : null,
                      fontSize: ar ? 27 : 20,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                      color: main,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // live status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedBuilder(
                        animation: _pulse,
                        builder: (_, __) => Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _playing
                                ? Color.lerp(accent.withValues(alpha: 0.4), accent, _pulse.value)
                                : sub.withValues(alpha: 0.5),
                            boxShadow: _playing
                                ? [BoxShadow(color: accent.withValues(alpha: 0.45 * _pulse.value), blurRadius: 8, spreadRadius: 1)]
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Text(
                            AdhanI18n.t(context, statusKey),
                            key: ValueKey(statusKey),
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: sub),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // iqama card with progress
                  ValueListenableBuilder<Duration?>(
                    valueListenable: _toIqama,
                    builder: (context, d, _) {
                      if (d == null) return const SizedBox(height: 10);
                      final total = _iqamaTotal?.inSeconds ?? 0;
                      final progress = total > 0 ? _cl(1 - d.inSeconds / total, 0, 1) : 0.0;
                      final now0 = d == Duration.zero;
                      return Padding(
                        padding: const EdgeInsets.only(top: 10, bottom: 2),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(14, 9, 14, 9),
                          decoration: BoxDecoration(
                            color: gold.withValues(alpha: dark ? 0.14 : 0.18),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: gold.withValues(alpha: 0.55)),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.timer_outlined, size: 20, color: primary),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      now0 ? AdhanI18n.t(context, 'iqama_now') : AdhanI18n.t(context, 'iqama_label'),
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: main),
                                    ),
                                  ),
                                  if (!now0)
                                    Text(
                                      _fmt(d),
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w900,
                                        fontFamily: 'Courier',
                                        color: accent,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 7),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 5,
                                  backgroundColor: gold.withValues(alpha: 0.25),
                                  valueColor: AlwaysStoppedAnimation<Color>(primary),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  // primary action: Stop while the Adhan is playing, otherwise the dua
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 320),
                    transitionBuilder: (child, anim) => FadeTransition(
                      opacity: anim,
                      child: ScaleTransition(scale: Tween<double>(begin: 0.94, end: 1).animate(anim), child: child),
                    ),
                    child: _playing
                        ? _bigButton(
                            key: const ValueKey('stop'),
                            icon: Icons.stop_circle_rounded,
                            label: AdhanI18n.t(context, 'stop'),
                            color: accent,
                            onTap: _stop,
                          )
                        : _bigButton(
                            key: const ValueKey('dua'),
                            icon: Icons.volunteer_activism_rounded,
                            label: AdhanI18n.t(context, 'dua_btn'),
                            color: primary,
                            onTap: _openDua,
                          ),
                  ),
                  const SizedBox(height: 10),
                  // quick actions
                  Row(
                    children: [
                      for (var i = 0; i < tiles.length; i++) ...[
                        if (i > 0) const SizedBox(width: 10),
                        Expanded(child: tiles[i]),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),
                  // closing buttons
                  if (_playing)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _closeBtn(
                            icon: Icons.close_fullscreen_rounded,
                            title: AdhanI18n.t(context, 'close_scene'),
                            subtitle: AdhanI18n.t(context, 'keep_playing'),
                            color: primary,
                            filled: true,
                            onTap: () => _exit(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _closeBtn(
                            icon: Icons.volume_off_rounded,
                            title: AdhanI18n.t(context, 'close_stop'),
                            color: accent,
                            filled: false,
                            onTap: _closeAndStop,
                          ),
                        ),
                      ],
                    )
                  else
                    _closeBtn(
                      icon: widget.coldStart ? Icons.home_rounded : Icons.close_rounded,
                      title: AdhanI18n.t(context, widget.coldStart ? 'open_app' : 'close_scene'),
                      color: primary,
                      filled: true,
                      onTap: () => _exit(),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    AdhanI18n.t(context, 'tap_hint'),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11.5, color: sub.withValues(alpha: 0.8)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inMinutes)}:${two(d.inSeconds.remainder(60))}';
  }

  Widget _bigButton({Key? key, required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return SizedBox(
      key: key,
      width: double.infinity,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(22),
        elevation: 3,
        shadowColor: color.withValues(alpha: 0.5),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 22),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 26),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String label, VoidCallback onTap, bool dark) {
    final main = dark ? AppColors.darkMainText : AppColors.lightMainText;
    final primary = dark ? AppColors.darkPrimary : AppColors.lightPrimary;
    return Material(
      color: dark ? AppColors.darkElevatedSurface : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.lightGoldenAccent.withValues(alpha: 0.5)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(shape: BoxShape.circle, color: primary.withValues(alpha: 0.14)),
                child: Icon(icon, size: 19, color: primary),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.5, height: 1.2, fontWeight: FontWeight.w700, color: main),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Clear closing buttons: "Close scene" (Adhan keeps playing) / "Close & stop Adhan".
  Widget _closeBtn({
    required IconData icon,
    required String title,
    String? subtitle,
    required Color color,
    required bool filled,
    required VoidCallback onTap,
  }) {
    final fg = filled ? Colors.white : color;
    return Material(
      color: filled ? color : color.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: color.withValues(alpha: filled ? 0 : 0.85), width: 1.5),
      ),
      child: InkWell(
        customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 18, color: fg),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: TextStyle(fontSize: 13.5, height: 1.2, fontWeight: FontWeight.w800, color: fg),
                    ),
                  ),
                ],
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle, style: TextStyle(fontSize: 11, color: fg.withValues(alpha: 0.85))),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TailPainter extends CustomPainter {
  final Color color;
  const _TailPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()
        ..moveTo(0, 0)
        ..lineTo(size.width, 0)
        ..lineTo(size.width / 2, size.height)
        ..close(),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _TailPainter old) => old.color != color;
}
