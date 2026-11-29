import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../audio/hijra_audio.dart';
import '../../data/hijra_content.dart';
import '../../engine/h3_math.dart';
import '../../engine/h3_render.dart';
import '../../engine/h3_env.dart';
import '../../engine/h3_post.dart';
import '../../engine/h3_shaders.dart';
import '../../engine/h3_texture.dart';
import '../../engine/station.dart';
import '../../engine/station_registry.dart';

/// "On the road of the Hijrah" — one station of an imaginary walk (see [HijraStation]).
/// A tiny in-app 3D engine (no packages, no assets), procedural sound and haptics.
class HijraCaveScreen extends StatefulWidget {
  final HijraStation station;
  const HijraCaveScreen({super.key, required this.station});

  @override
  State<HijraCaveScreen> createState() => _HijraCaveScreenState();
}

class _Repaint extends ChangeNotifier {
  void ping() => notifyListeners();
}

class _ScenePainter extends CustomPainter {
  final _HijraCaveScreenState s;
  _ScenePainter(this.s) : super(repaint: s._repaint);

  @override
  void paint(Canvas canvas, Size size) {
    final w = s._world;
    if (w == null) return;
    final env = s._st.env;
    s._renderer.useTexture = s._fx;
    void scene(Canvas c) => s._renderer.paint(c, size, w, env, s._cam, s._time, s._dt, caveAmount: s._caveAmt, pulse: s._pulse);
    final q = s._renderer.quality;
    if (s._fx && q > 0 && H3Post.available) {
      final sc = math.min(s._dpr, q >= 2 ? 2.0 : 1.5);
      s._post.paint(canvas, size, sc, scene, env, s._renderer.horizonY, s._time, q);
    } else {
      scene(canvas);
    }
    s._renderer.paintOverlay(canvas, size, env, s._time, caveAmount: s._caveAmt, pulse: s._pulse);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _HijraCaveScreenState extends State<HijraCaveScreen> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late HijraStation _st = widget.station;
  final Renderer3D _renderer = Renderer3D();
  final HijraAudio _audio = HijraAudio();
  final H3Camera _cam = H3Camera();
  final _Repaint _repaint = _Repaint();
  final List<double> _pose = List<double>.filled(5, 0.0);

  WorldData? _world;
  double _progress = 0;
  late final Ticker _ticker;
  Duration _last = Duration.zero;
  double _time = 0;
  double _dt = 0.016;
  Future<void>? _audioInit;

  // ---- simulation
  double _d = 0; // distance along the path
  double _lookYaw = 0, _lookPitch = 0;
  double _speed = 0;
  bool _walking = false;
  double _stepPhase = 0;
  int _stepIndex = 0;
  double _idleLook = 0;
  bool _dragging = false;
  double _caveAmt = 0;
  double _pulse = 0;
  double _heartTimer = 0;
  AudioZone _zone = AudioZone.nightOpen;
  final Set<String> _shown = <String>{};

  // ---- UI state
  final ValueNotifier<HijraCard?> _card = ValueNotifier<HijraCard?>(null);
  final ValueNotifier<bool> _walkingN = ValueNotifier<bool>(false);
  Timer? _cardTimer;
  bool _started = false;
  bool _finished = false;
  bool _veil = true; // black cover (fades out once the scene is ready)
  bool _muted = false;
  bool _haptics = true;
  bool _autoQuality = true;
  int _overflowFrames = 0;

  // cinematic post pass (bloom / grade / heat shimmer); turned off automatically when frames are slow
  bool _fx = true;
  double _dpr = 2.0;
  final H3Post _post = H3Post();

  // gyroscope look (opt-in)
  bool _gyro = false;
  StreamSubscription<GyroscopeEvent>? _gyroSub;
  final Stopwatch _gyroWatch = Stopwatch();
  int _gyroLastUs = 0;
  double _emaDt = 0.016;
  int _frames = 0;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // immersive: hide the system bars, and keep the screen on while a card is being read
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    WakelockPlus.enable();
    // ambience is lowered while a narration card is shown
    _card.addListener(() => _audio.setDuck(_card.value != null));
    _ticker = createTicker(_onTick);
    _zone = _st.audioZone(0);
    _audio.stationId = _st.id;
    _audioInit = _audio.init(_zone);
    _load();
  }

  Future<void> _load() async {
    await HijraShaders.load(); // sky + grain shaders (falls back to the CPU sky if unavailable)
    await H3Texture.load(); // surface-detail texture (generated in code; optional)
    final w = await _st.build(onProgress: (p) {
      if (mounted) setState(() => _progress = p);
    });
    if (!mounted) return;
    setState(() {
      _world = w;
      _veil = false;
    });
    _applyPose();
    _ticker.start();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _audio.pauseAll();
    } else if (state == AppLifecycleState.resumed && _started) {
      _audio.resumeAll();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _gyroSub?.cancel();
    WakelockPlus.disable();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _ticker.dispose();
    _cardTimer?.cancel();
    _audio.dispose();
    _card.dispose();
    _walkingN.dispose();
    _repaint.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------- loop

  void _onTick(Duration elapsed) {
    var dt = (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    if (dt <= 0 || dt > 0.1) dt = 0.016;
    _dt = dt;
    _time += dt;
    _updateSim(dt);
    _adaptQuality(dt);
    _repaint.ping();
  }

  void _adaptQuality(double dt) {
    if (!_autoQuality) return;
    // the triangle cap was hit (holes in the scene): step down instead of dropping geometry
    if (_renderer.overflowed) {
      _overflowFrames++;
    } else if (_overflowFrames > 0) {
      _overflowFrames--;
    }
    if (_overflowFrames > 20 && _renderer.quality > 0) {
      _renderer.quality--;
      _overflowFrames = 0;
    }
    _emaDt = _emaDt * 0.95 + dt * 0.05;
    _frames++;
    if (_frames % 90 == 0 && _emaDt > 0.026) {
      if (_fx && H3Post.available) {
        _fx = false; // the post pass is the first thing to give up
        _emaDt = 0.016;
      } else if (_renderer.quality > 0) {
        _renderer.quality--;
        _emaDt = 0.016;
      }
    }
  }

  void _updateSim(double dt) {
    final live = _started && !_finished;
    final target = (_walking && live) ? _st.walkSpeed(_d) : 0.0;
    _speed += (target - _speed) * math.min(1.0, dt * 3.0);
    if (target == 0 && _speed < 0.02) _speed = 0;
    if (_speed > 0) {
      _d += _speed * dt;
      _stepPhase += dt * 1.6;
      if (_stepPhase >= 1) {
        _stepPhase -= 1;
        _stepIndex++;
        if (_speed > 0.4) _audio.footstep();
      }
    }
    if (_d >= _st.walkEnd) {
      _d = _st.walkEnd;
      if (!_finished && _started) _finish();
    }

    // narration cards
    if (live) {
      for (final c in _st.cards) {
        if (!_shown.contains(c.id) && _d >= c.at) {
          _shown.add(c.id);
          _showCard(c);
          break;
        }
      }
    }

    // cave sound switch + depth
    final z = _st.audioZone(_d);
    if (z != _zone) {
      _zone = z;
      _audio.setZone(z);
    }
    final targetCave = _st.caveAmount(_d);
    _caveAmt += (targetCave - _caveAmt) * math.min(1.0, dt * 2.0);

    // heartbeat in the deepest chamber
    if (_st.inChamber(_d) && live) {
      _heartTimer += dt;
      if (_heartTimer > 1.15) {
        _heartTimer = 0;
        _pulse = 1.0;
        _audio.heartbeat();
      }
    }
    if (_pulse > 0) _pulse = math.max(0.0, _pulse - dt * 2.6);

    // look: slowly re-centre while walking
    if (!_dragging && !_gyro) {
      _idleLook += dt;
      if (_idleLook > 2.5 && _walking) {
        final k = math.min(1.0, dt * 0.9);
        _lookYaw -= _lookYaw * k;
        _lookPitch -= _lookPitch * k;
      }
    }
    _applyPose();
  }

  void _applyPose() {
    _st.pose(_d, _pose);
    final ref = _st.walkSpeed(_d);
    final bobAmp = clampD(_speed / ref, 0.0, 1.0);
    final bobY = -0.045 * math.cos(_stepPhase * kTwoPi) * bobAmp;
    final breathe = 0.006 * math.sin(_time * 1.2);
    _cam.x = _pose[0];
    _cam.y = _pose[1] + bobY + breathe;
    _cam.z = _pose[2];
    _cam.yaw = _pose[3] + _lookYaw;
    _audio.updateListener(_cam.yaw); // spatial sounds follow the head
    _cam.pitch = _lookPitch;
    _cam.zoom = 1.0 + 0.028 * bobAmp; // a faint push while walking
    _cam.roll = 0.008 * math.sin(_stepPhase * math.pi) * (_stepIndex.isEven ? 1 : -1) * bobAmp;
  }

  // ---------------------------------------------------------------- actions

  void _setWalking(bool w) {
    if (_finished || !_started) return;
    _walking = w;
    _walkingN.value = w;
    _stepPhase = 0;
    _audio.setWalking(w);
  }

  void _showCard(HijraCard c) {
    _card.value = c;
    _cardTimer?.cancel();
    _cardTimer = Timer(Duration(seconds: c.pause ? 45 : 18), () {
      if (mounted && _card.value?.id == c.id) _card.value = null;
    });
    if (c.pause && _walking) _setWalking(false);
  }

  void _finish() {
    _finished = true;
    _walking = false;
    _walkingN.value = false;
    _audio.setWalking(false);
    _cardTimer?.cancel();
    _card.value = null;
    if (mounted) setState(() {});
  }

  Future<void> _start() async {
    setState(() => _started = true);
    try {
      await _audioInit?.timeout(const Duration(seconds: 8));
    } catch (_) {}
    await _audio.startAmbient();
  }

  void _restart() {
    _d = 0;
    _speed = 0;
    _lookYaw = 0;
    _lookPitch = 0;
    _stepPhase = 0;
    _shown.clear();
    _caveAmt = 0;
    _heartTimer = 0;
    _card.value = null;
    _walking = false;
    _walkingN.value = false;
    _audio.setWalking(false);
    _zone = _st.audioZone(0);
    _audio.setZone(_zone);
    setState(() => _finished = false);
  }

  /// Look around by turning the phone. If the view turns the wrong way on a device, flip the
  /// signs of [kGyroYawSign] / [kGyroPitchSign].
  static const double kGyroYawSign = -1.0;
  static const double kGyroPitchSign = 1.0;

  void _toggleGyro() {
    setState(() => _gyro = !_gyro);
    _gyroSub?.cancel();
    _gyroSub = null;
    if (!_gyro) return;
    _gyroWatch
      ..reset()
      ..start();
    _gyroLastUs = 0;
    _gyroSub = gyroscopeEventStream(samplingPeriod: SensorInterval.gameInterval).listen((e) {
      final now = _gyroWatch.elapsedMicroseconds;
      final dt = (now - _gyroLastUs) / 1e6;
      _gyroLastUs = now;
      if (dt <= 0 || dt > 0.2) return;
      if (_dragging || !_started) return;
      _lookYaw += kGyroYawSign * e.y * dt;
      _lookPitch = clampD(_lookPitch + kGyroPitchSign * e.x * dt, -0.55, 0.55);
      if (_lookYaw > kPi) _lookYaw -= kTwoPi;
      if (_lookYaw < -kPi) _lookYaw += kTwoPi;
    }, onError: (Object _) {});
  }

  void _cycleQuality() {
    // auto -> high -> medium -> low -> auto
    setState(() {
      if (_autoQuality) {
        _autoQuality = false;
        _renderer.quality = 2;
      } else if (_renderer.quality == 2) {
        _renderer.quality = 1;
      } else if (_renderer.quality == 1) {
        _renderer.quality = 0;
      } else {
        _autoQuality = true;
        _renderer.quality = 1;
        _emaDt = 0.016;
      }
    });
  }

  String get _qualityLabel {
    if (_autoQuality) return t('تلقائي', 'Auto');
    switch (_renderer.quality) {
      case 2:
        return t('عالية', 'High');
      case 1:
        return t('متوسطة', 'Med');
      default:
        return t('منخفضة', 'Low');
    }
  }

  // ---------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) {
    _dpr = MediaQuery.of(context).devicePixelRatio;
    final ready = _world != null;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (ready)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanStart: (_) => _dragging = true,
              onPanUpdate: (d) {
                _lookYaw -= d.delta.dx * 0.0055;
                _lookPitch = clampD(_lookPitch + d.delta.dy * 0.004, -0.55, 0.55);
                if (_lookYaw > kPi) _lookYaw -= kTwoPi;
                if (_lookYaw < -kPi) _lookYaw += kTwoPi;
              },
              onPanEnd: (_) {
                _dragging = false;
                _idleLook = 0;
              },
              onPanCancel: () {
                _dragging = false;
                _idleLook = 0;
              },
              child: RepaintBoundary(child: CustomPaint(painter: _ScenePainter(this), size: Size.infinite)),
            ),
          if (!ready) _loading(),
          if (ready) _topBar(),
          if (ready && _started && !_finished) _bottomUi(),
          if (ready && !_started) _disclaimer(),
          if (_finished) _finale(),
          IgnorePointer(
            child: AnimatedOpacity(
              opacity: _veil ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 900),
              child: const ColoredBox(color: Colors.black, child: SizedBox.expand()),
            ),
          ),
        ],
      ),
    );
  }

  /// Moves on to the next station: rebuild the world and start from its beginning.
  Future<void> _goNext() async {
    final next = HijraStations.byId(_st.nextId);
    if (next == null) return;
    _ticker.stop();
    _audio.setWalking(false);
    setState(() {
      _st = next;
      _world = null;
      _progress = 0;
      _veil = true;
      _finished = false;
      _walking = false;
      _walkingN.value = false;
      _d = 0;
      _speed = 0;
      _lookYaw = 0;
      _lookPitch = 0;
      _caveAmt = 0;
      _heartTimer = 0;
      _shown.clear();
      _card.value = null;
    });
    _zone = next.audioZone(0);
    _audio.setStation(next.id);
    _audio.setZone(_zone);
    _last = Duration.zero;
    await _load();
  }

  Widget _loading() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_st.env.night ? Icons.nights_stay_rounded : Icons.wb_sunny_rounded, color: Color(0xFFB9C6FF), size: 38),
          const SizedBox(height: 16),
          SizedBox(
            width: 160,
            child: LinearProgressIndicator(value: _progress == 0 ? null : _progress, color: const Color(0xFFB9C6FF), backgroundColor: Colors.white12),
          ),
          const SizedBox(height: 12),
          Text(t('جارٍ تجهيز الطريق…', 'Preparing the road…'), style: const TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _roundBtn(IconData icon, VoidCallback onTap, {String? tip}) {
    return Tooltip(
      message: tip ?? '',
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(color: Color(0x66000000), shape: BoxShape.circle),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _topBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
        child: Align(
          alignment: Alignment.topCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  _roundBtn(Icons.close_rounded, () => Navigator.of(context).maybePop(), tip: t('خروج', 'Exit')),
                  const Spacer(),
                  _roundBtn(Icons.info_outline_rounded, () => _showDisclaimerDialog(), tip: t('عن هذه المحاكاة', 'About this simulation')),
                  const SizedBox(width: 6),
                  _roundBtn(_muted ? Icons.volume_off_rounded : Icons.volume_up_rounded, () {
                    setState(() => _muted = !_muted);
                    _audio.setMuted(_muted);
                  }, tip: t('الصوت', 'Sound')),
                  const SizedBox(width: 6),
                  _roundBtn(_fx ? Icons.auto_awesome_rounded : Icons.auto_awesome_outlined, () => setState(() => _fx = !_fx), tip: t('مؤثرات سينمائية', 'Cinematic effects')),
                  const SizedBox(width: 6),
                  _roundBtn(_gyro ? Icons.screen_rotation_rounded : Icons.screen_lock_rotation_rounded, _toggleGyro, tip: t('التحكم بالجيروسكوب', 'Gyroscope look')),
                  const SizedBox(width: 6),
                  _roundBtn(_haptics ? Icons.vibration_rounded : Icons.mobile_off_rounded, () {
                    setState(() => _haptics = !_haptics);
                    _audio.hapticsOn = _haptics;
                  }, tip: t('الاهتزاز', 'Vibration')),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: _cycleQuality,
                    child: Container(
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: const Color(0x66000000), borderRadius: BorderRadius.circular(19)),
                      child: Text(_qualityLabel, style: const TextStyle(color: Colors.white, fontSize: 12.5)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // always-visible clarification
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0x55000000),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0x33FFFFFF)),
                ),
                child: Text(t(HijraContent.chipAr, HijraContent.chipEn), style: const TextStyle(color: Color(0xFFE2E8FF), fontSize: 12)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomUi() {
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ValueListenableBuilder<HijraCard?>(
                valueListenable: _card,
                builder: (context, c, _) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    child: c == null ? const SizedBox.shrink(key: ValueKey('none')) : _cardView(c),
                  );
                },
              ),
              const SizedBox(height: 12),
              ValueListenableBuilder<bool>(
                valueListenable: _walkingN,
                builder: (context, walking, _) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!walking && _d < 3)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            t('اسحب على الشاشة لتنظر حولك، ثم اضغط «امشِ»', 'Drag to look around, then tap “Walk”'),
                            style: const TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: walking ? const Color(0x99000000) : const Color(0xFF2F5D50),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () => _setWalking(!walking),
                        icon: Icon(walking ? Icons.pause_rounded : Icons.directions_walk_rounded),
                        label: Text(walking ? t('قِف', 'Stop') : t('امشِ', 'Walk'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cardView(HijraCard c) {
    final isQ = c.quran;
    return Container(
      key: ValueKey(c.id),
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 560),
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 14),
      decoration: BoxDecoration(
        color: const Color(0xD90B1020),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isQ ? const Color(0x88D9B86A) : const Color(0x33FFFFFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  t(c.titleAr, c.titleEn),
                  style: TextStyle(color: isQ ? const Color(0xFFE6C877) : const Color(0xFFB9C6FF), fontSize: 15.5, fontWeight: FontWeight.w700),
                ),
              ),
              InkResponse(
                onTap: () => _card.value = null,
                radius: 18,
                child: const Padding(padding: EdgeInsets.all(6), child: Icon(Icons.close_rounded, color: Colors.white54, size: 18)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 230),
            child: SingleChildScrollView(
              child: Text(
                t(c.bodyAr, c.bodyEn),
                style: TextStyle(color: Colors.white, fontSize: isQ ? 18 : 14.5, height: isQ ? 1.9 : 1.6),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: Text(t(c.sourceAr, c.sourceEn), style: const TextStyle(color: Colors.white54, fontSize: 11.5, height: 1.4)),
          ),
          if (c.pause)
            Padding(
              padding: const EdgeInsets.only(top: 10, right: 6, left: 6),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => _card.value = null,
                  child: Text(t('تابع المسير', 'Continue'), style: const TextStyle(color: Color(0xFFB9C6FF))),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- disclaimer / finale

  Widget _disclaimerBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: Color(0xFFE6C877), size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(t(HijraContent.disclaimerTitleAr, HijraContent.disclaimerTitleEn),
                  style: const TextStyle(color: Color(0xFFE6C877), fontSize: 18, fontWeight: FontWeight.w700)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Flexible(
          child: SingleChildScrollView(
            child: Text(t(HijraContent.disclaimerAr, HijraContent.disclaimerEn), style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.75)),
          ),
        ),
      ],
    );
  }

  Widget _disclaimer() {
    return Container(
      color: const Color(0xCC050813),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(18),
      child: SafeArea(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 520),
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
          decoration: BoxDecoration(
            color: const Color(0xF20B1020),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0x44D9B86A)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(child: _disclaimerBody()),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF2F5D50),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: _start,
                  child: Text(t('فهمت، ابدأ المسير', 'I understand — start walking'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(t('رجوع', 'Back'), style: const TextStyle(color: Colors.white60)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDisclaimerDialog() {
    final wasWalking = _walking;
    if (wasWalking) _setWalking(false);
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: const Color(0xFF0B1020),
        insetPadding: const EdgeInsets.all(18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(child: _disclaimerBody()),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(t('حسنًا', 'OK'), style: const TextStyle(color: Color(0xFFB9C6FF)))),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _finale() {
    return Container(
      color: const Color(0xB3050813),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(18),
      child: SafeArea(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 520),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
          decoration: BoxDecoration(
            color: const Color(0xF20B1020),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0x44D9B86A)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t(_st.finaleTitleAr, _st.finaleTitleEn),
                  style: const TextStyle(color: Color(0xFFE6C877), fontSize: 19, fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              Flexible(
                child: SingleChildScrollView(
                  child: Text(t(_st.finaleBodyAr, _st.finaleBodyEn), style: const TextStyle(color: Colors.white, fontSize: 15.5, height: 1.8)),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: const Color(0x22FFFFFF), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const Icon(Icons.lock_clock_rounded, color: Colors.white54, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(t(_st.finaleNoteAr, _st.finaleNoteEn), style: const TextStyle(color: Colors.white70, fontSize: 13))),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(t(HijraContent.chipAr, HijraContent.chipEn), style: const TextStyle(color: Colors.white38, fontSize: 11.5)),
              const SizedBox(height: 6),
              Row(
                children: [
                  TextButton(onPressed: _restart, child: Text(t('أعد المسير', 'Walk again'), style: const TextStyle(color: Color(0xFFB9C6FF)))),
                  const Spacer(),
                  if (_st.nextId != null)
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2F5D50)),
                      onPressed: _goNext,
                      child: Text(t('المحطة التالية', 'Next station')),
                    ),
                  const SizedBox(width: 4),
                  TextButton(onPressed: () => Navigator.of(context).maybePop(), child: Text(t('رجوع', 'Back'), style: const TextStyle(color: Colors.white70))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
