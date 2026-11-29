import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import '../../../../core/services/telemetry.dart';
import '../../data/tasbih_coach.dart';
import '../../data/tasbih_data.dart';
import '../../data/tasbih_haptics.dart';
import '../../data/tasbih_store.dart';
import '../widgets/tasbih_bead_ring.dart';
import '../widgets/tasbih_burst.dart';
import '../widgets/tasbih_sheets.dart';
import 'tasbih_stats_screen.dart';

/// The smart electronic tasbih.
///
///  * a physical-feeling bead ring: tap anywhere, or swipe up like pulling a bead
///  * per-dhikr counters, round sizes, a daily goal, a streak and an after-prayer set (33 · 33 · 34)
///  * "dark mode": a black screen with a huge counter and haptics only — count without looking
///  * bead materials that unlock with consistency, and a share card
class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> with TickerProviderStateMixin, WidgetsBindingObserver {
  static const _spring = SpringDescription(mass: 1, stiffness: 420, damping: 24);
  static const _n = TsbBeadPainter.n;
  static const _swipeStep = 40.0; // px of upward swipe per bead

  final _s = TasbihStore.I;

  late final AnimationController _spin = AnimationController.unbounded(vsync: this);
  late final AnimationController _pop =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 260), value: 1);
  late final AnimationController _flash = AnimationController(vsync: this, duration: const Duration(milliseconds: 950));

  bool _ready = false;
  int _units = 0; // bead position; always ≡ current count (mod 33)
  bool _flashLit = false;
  Timer? _flashTimer;
  int _burst = 0;
  bool _night = false;
  double _drag = 0;
  String _bannerText = '';
  bool _bannerOn = false;
  bool _bannerLong = false;
  Timer? _bannerTimer;
  Timer? _rewardTimer;
  TsbNudge? _nudge;
  bool _nudgeHidden = false;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String _t(String ar, String en) => _ar ? ar : en;
  TsbTheme get _th => tsbThemeById(_s.themeId);

  int _target(TsbDhikr d) => _s.seq >= 0 ? kTsbSeqTargets[_s.seq] : _s.targetOf(d);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _boot();
  }

  Future<void> _boot() async {
    await _s.load();
    await TsbHaptics.init();
    if (_s.seq >= 0) _s.setDhikr(kTsbSeqIds[_s.seq]); // resume the after-prayer set
    final d = _s.current;
    final tg = _target(d);
    if (tg > 0 && _s.countOf(d.id) >= tg) _s.resetCount(d.id); // target was lowered below the progress
    _units = _s.countOf(d.id);
    _spin.value = _units.toDouble();
    if (!mounted) return;
    _refreshNudge();
    setState(() => _ready = true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _s.flush();
    } else if (_ready) {
      setState(_refreshNudge);
    }
  }

  void _refreshNudge() {
    _nudge = TsbCoach.pick(_s, ar: _ar);
    _nudgeHidden = false;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _s.flush();
    _flashTimer?.cancel();
    _bannerTimer?.cancel();
    _rewardTimer?.cancel();
    if (_night) SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
    _spin.dispose();
    _pop.dispose();
    _flash.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------- bead physics

  /// A bead position ≥ [_units] that is congruent to [newCount] (mod 33): the beads roll forward to it.
  int _alignTo(int newCount) => _units + ((newCount - _units) % _n);

  void _glideTo(double to) {
    _spin.animateWith(SpringSimulation(_spring, _spin.value, to, _spin.velocity));
  }

  void _flourish(Duration d) {
    _flashLit = true;
    _flash.forward(from: 0);
    _flashTimer?.cancel();
    _flashTimer = Timer(d, () {
      if (mounted) setState(() => _flashLit = false);
    });
  }

  void _toast(String m, {bool long = false}) {
    _bannerTimer?.cancel();
    setState(() {
      _bannerText = m;
      _bannerOn = true;
      _bannerLong = long;
    });
    _bannerTimer = Timer(Duration(milliseconds: long ? 5200 : 2400), () {
      if (mounted) setState(() => _bannerOn = false);
    });
  }

  // ---------------------------------------------------------------- counting

  void _tap() {
    if (!_ready) return;
    final d = _s.current;
    final target = _target(d);
    _s.add(d.id, 1);
    final c = _s.countOf(d.id);
    _units++;
    _glideTo(_units.toDouble());
    _pop.forward(from: 0);
    if (_s.tick) SystemSound.play(SystemSoundType.click);

    if (target > 0 && c >= target) {
      _roundDone(d, target);
    } else if (c % _n == 0 || (target == 0 && c % 100 == 0)) {
      TsbHaptics.lap(_s.haptic);
      _flourish(const Duration(milliseconds: 650));
    } else {
      TsbHaptics.tick(_s.haptic);
    }
    _checkRewards();
    setState(() {});
  }

  /// Daily goal reached / new badge earned → a celebration (after any message already on screen).
  void _checkRewards() {
    final goalHit = _s.takeGoalHit();
    final badges = _s.takeNewBadges();
    if (!goalHit && badges.isEmpty) return;
    final lines = <String>[];
    if (goalHit) {
      lines.add(_t('ما شاء الله! حققت هدف اليوم ${tsbNum(_s.goal, true)} 🎯', 'Mashaa Allah! Daily goal of ${tsbNum(_s.goal, false)} reached 🎯'));
    }
    for (final b in badges) {
      lines.add('🏅 ${_t('وسام جديد', 'New badge')}: ${b.name(_ar)}');
      final r = tsbRewardText(b, _ar);
      if (r.isNotEmpty) lines.add('🎁 ${_t('جائزتك', 'Your gift')}: $r');
    }
    final text = lines.join('\n');
    _rewardTimer?.cancel();
    final wait = _bannerOn ? (_bannerLong ? 3200 : 1500) : 0;
    void show() {
      if (!mounted) return;
      _burst++;
      TsbHaptics.done(_s.haptic);
      _flourish(const Duration(milliseconds: 1100));
      _toast(text, long: true);
      setState(_refreshNudge);
    }

    if (wait == 0) {
      show();
    } else {
      _rewardTimer = Timer(Duration(milliseconds: wait), show);
    }
  }

  void _roundDone(TsbDhikr d, int target) {
    _s.completeRound(d.id);
    _burst++;
    TsbHaptics.done(_s.haptic);
    _flourish(const Duration(milliseconds: 1100));
    _units = _alignTo(0); // let the beads roll on to the start of a fresh lap
    _glideTo(_units.toDouble());
    Telemetry.log('tasbih_round', {'id': d.id, 'target': target});
    _refreshNudge();
    if (_s.seq >= 0) {
      _advanceSeq();
    } else {
      _toast(_t('تقبّل الله منك 🤍', 'May Allah accept it 🤍'));
    }
  }

  void _advanceSeq() {
    final next = _s.seq + 1;
    if (next >= kTsbSeqIds.length) {
      _s.setSeq(-1);
      _s.completeSeq();
      _toast(
        _t('أتممت الورد — تقبّل الله.\nوتمام المئة: «لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير»',
            'Set complete — may Allah accept it.\nTo make it 100: “La ilaha illallah wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay’in qadir”'),
        long: true,
      );
    } else {
      _s.setSeq(next);
      _selectDhikr(kTsbSeqIds[next]);
      _toast('${_t('التالي', 'Next')}: ${_s.byId(kTsbSeqIds[next]).text(_ar)}');
    }
  }

  void _undo() {
    final d = _s.current;
    if (_s.undo(d.id)) {
      _units--;
      _glideTo(_units.toDouble());
      TsbHaptics.tick(_s.haptic == 0 ? 0 : 1);
      setState(() {});
    }
  }

  Future<void> _reset() async {
    final d = _s.current;
    if (_s.countOf(d.id) == 0) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(_t('إعادة العدّ من الصفر؟', 'Restart the count from zero?')),
        content: Text(_t('يبقى إجمالي تسبيحك في الإحصائيات كما هو.', 'Your all-time total stays in the statistics.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(_t('إلغاء', 'Cancel'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(_t('إعادة', 'Restart'))),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    _s.resetCount(d.id);
    _units = _alignTo(0);
    _glideTo(_units.toDouble());
    HapticFeedback.mediumImpact();
    setState(() {});
  }

  // ---------------------------------------------------------------- choosing things

  void _selectDhikr(String id) {
    _s.setDhikr(id);
    _units = _alignTo(_s.countOf(id));
    _glideTo(_units.toDouble());
  }

  Future<void> _pickDhikr() async {
    final r = await showTsbDhikrSheet(context, ar: _ar);
    if (r == null || !mounted) return;
    if (r == kTsbPickSeq) {
      for (final id in kTsbSeqIds) {
        _s.resetCount(id);
      }
      _s.setSeq(0);
      _selectDhikr(kTsbSeqIds[0]);
      Telemetry.log('tasbih_seq_start');
    } else {
      if (_s.seq >= 0) _s.setSeq(-1);
      _selectDhikr(r);
    }
    setState(() {});
  }

  Future<void> _pickTarget() async {
    if (_s.seq >= 0) {
      _toast(_t('عدد الجولة ثابت أثناء ورد ما بعد الصلاة', 'The round size is fixed during the after-prayer set'));
      return;
    }
    final d = _s.current;
    final r = await showTsbTargetSheet(context, ar: _ar, current: _s.targetOf(d));
    if (r == null || !mounted) return;
    _s.setTarget(d.id, r);
    if (r > 0 && _s.countOf(d.id) >= r) {
      _s.resetCount(d.id); // the new round size is already reached → start fresh
      _units = _alignTo(0);
      _glideTo(_units.toDouble());
    }
    setState(() {});
  }

  void _cancelSeq() {
    _s.setSeq(-1);
    setState(() {});
  }

  void _toggleNight() {
    setState(() => _night = !_night);
    SystemChrome.setEnabledSystemUIMode(
      _night ? SystemUiMode.immersiveSticky : SystemUiMode.manual,
      overlays: _night ? null : SystemUiOverlay.values,
    );
    HapticFeedback.selectionClick();
    if (_night) _toast(_t('وضع العدّ بدون نظر — اضغط في أي مكان', 'Eyes-free mode — tap anywhere'));
  }

  void _openStats() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const TasbihStatsScreen())).then((_) {
      if (mounted) setState(() {});
    });
  }

  void _openSettings() {
    showTsbSettingsSheet(context, ar: _ar, onChanged: () {
      if (mounted) setState(() {});
    });
  }

  /// A gentle idea for the moment (authentic sunnah timings), shown only until it has been done today.
  ({TsbDhikr d, String why})? _suggestion() {
    if (_s.seq >= 0) return null;
    final now = DateTime.now();
    final h = now.hour;
    String id;
    String why;
    if (now.weekday == DateTime.friday) {
      id = 'salawat';
      why = _t('يوم الجمعة — أكثِروا من الصلاة على النبي ﷺ', 'It’s Friday — send many blessings upon the Prophet ﷺ');
    } else if (h >= 4 && h < 11) {
      id = 'bihamdih';
      why = _t('ورد الصباح: سبحان الله وبحمده ١٠٠ مرة', 'Morning set: Subhan Allah wa bihamdih ×100');
    } else if (h >= 15 && h < 21) {
      id = 'bihamdih';
      why = _t('ورد المساء: سبحان الله وبحمده ١٠٠ مرة', 'Evening set: Subhan Allah wa bihamdih ×100');
    } else if (h >= 21 || h < 4) {
      id = 'istighfar';
      why = _t('اختم يومك بالاستغفار', 'Close your day with istighfar');
    } else {
      id = 'tahlil';
      why = _t('أفضل الذكر: لا إله إلا الله', 'The best dhikr: La ilaha illallah');
    }
    if (id == _s.dhikrId || (_s.todayBy[id] ?? 0) > 0) return null;
    return (d: _s.byId(id), why: why);
  }

  // ---------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return const Scaffold(backgroundColor: Colors.black, body: Center(child: CircularProgressIndicator()));
    }
    final th = _th;
    final d = _s.current;
    final target = _target(d);
    final count = _s.countOf(d.id);
    final lit = _flashLit ? _n : _units % _n;
    final progress = target > 0 ? count / target : (count % _n) / _n;
    final numFont = _ar ? 'IBMPlexSansArabic' : null;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: th.bg2,
        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _tap,
          onVerticalDragUpdate: (u) {
            _drag += -u.delta.dy;
            if (_drag < 0) _drag = 0;
            while (_drag >= _swipeStep) {
              _drag -= _swipeStep;
              _tap();
            }
          },
          onVerticalDragEnd: (_) => _drag = 0,
          onVerticalDragCancel: () => _drag = 0,
          child: Stack(children: [
            Positioned.fill(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 450),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: _night ? const [Colors.black, Colors.black] : [th.bg1, th.bg2],
                  ),
                ),
              ),
            ),
            SafeArea(child: _night ? _nightBody(th, d, count, target, lit, progress, numFont) : _normalBody(th, d, count, target, lit, progress, numFont)),
            Positioned.fill(child: TsbBurst(trigger: _burst, colors: [th.glow, th.light, Colors.white, th.string])),
            Positioned(
              top: MediaQuery.paddingOf(context).top + (_night ? 70 : 118),
              left: 22,
              right: 22,
              child: IgnorePointer(
                child: AnimatedOpacity(
                  opacity: _bannerOn ? 1 : 0,
                  duration: const Duration(milliseconds: 260),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: th.glow.withValues(alpha: 0.5)),
                      ),
                      child: Text(_bannerText, textAlign: TextAlign.center, style: TextStyle(color: th.ink, fontSize: 14.5, height: 1.5, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- normal layout

  Widget _normalBody(TsbTheme th, TsbDhikr d, int count, int target, int lit, double progress, String? numFont) {
    final sug = _suggestion();
    return Column(children: [
      _topBar(th),
      _goalStrip(th),
      const SizedBox(height: 4),
      _dhikrHeader(th, d),
      const SizedBox(height: 8),
      _modeRow(th, sug),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: LayoutBuilder(builder: (ctx, c) {
            final size = math.min(c.maxWidth, c.maxHeight);
            return Center(child: SizedBox(width: size, height: size, child: _ring(th, count, target, lit, progress, size, numFont, big: false)));
          }),
        ),
      ),
      _controls(th, d, target, count),
      const SizedBox(height: 10),
    ]);
  }

  Widget _topBar(TsbTheme th) {
    Widget btn(IconData i, VoidCallback f, String tip) => IconButton(
          icon: Icon(i, color: th.ink.withValues(alpha: 0.85)),
          tooltip: tip,
          onPressed: f,
        );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(children: [
        btn(Icons.arrow_back_rounded, () => Navigator.maybePop(context), _t('رجوع', 'Back')),
        Expanded(
          child: Text(
            _t('المسبحة الذكية', 'Smart tasbih'),
            textAlign: TextAlign.center,
            style: TextStyle(color: th.ink, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        btn(Icons.dark_mode_rounded, _toggleNight, _t('عدّ بدون نظر', 'Eyes-free mode')),
        btn(Icons.insights_rounded, _openStats, _t('الإحصائيات', 'Statistics')),
        btn(Icons.tune_rounded, _openSettings, _t('الإعدادات', 'Settings')),
      ]),
    );
  }

  Widget _goalStrip(TsbTheme th) {
    final today = _s.today;
    final goal = _s.goal;
    final v = (today / goal).clamp(0.0, 1.0).toDouble();
    final done = today >= goal;
    return GestureDetector(
      onTap: _openStats,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 2, 16, 0),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: Row(children: [
          Icon(Icons.local_fire_department_rounded, size: 20, color: _s.streak > 0 ? th.glow : th.ink.withValues(alpha: 0.35)),
          const SizedBox(width: 4),
          Text(tsbNum(_s.streak, _ar), style: TextStyle(color: th.ink, fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Stack(children: [
                Container(height: 8, color: Colors.white.withValues(alpha: 0.10)),
                FractionallySizedBox(
                  widthFactor: v,
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(height: 8, color: done ? th.light : th.glow),
                ),
              ]),
            ),
          ),
          const SizedBox(width: 12),
          Icon(done ? Icons.check_circle_rounded : Icons.flag_rounded, size: 17, color: done ? th.light : th.ink.withValues(alpha: 0.6)),
          const SizedBox(width: 4),
          Text('${tsbNum(today, _ar)} / ${tsbNum(goal, _ar)}', style: TextStyle(color: th.ink.withValues(alpha: 0.85), fontSize: 13)),
        ]),
      ),
    );
  }

  Widget _dhikrHeader(TsbTheme th, TsbDhikr d) {
    final long = d.ar.length > 38;
    return GestureDetector(
      onTap: _pickDhikr,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 4),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Flexible(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                child: Text(
                  d.ar,
                  key: ValueKey(d.id),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: th.ink, fontFamily: 'AmiriQuran', fontSize: long ? 20 : 30, height: 1.7, shadows: [Shadow(color: th.glow.withValues(alpha: 0.4), blurRadius: 14)]),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Icon(Icons.expand_more_rounded, color: th.glow),
          ]),
          if (!_ar && !d.custom)
            Text(d.en, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: th.ink.withValues(alpha: 0.65), fontSize: 12.5)),
          if (_ar && d.fadlAr.isNotEmpty)
            Text(d.fadlAr, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: th.ink.withValues(alpha: 0.6), fontSize: 12.5, height: 1.5)),
        ]),
      ),
    );
  }

  Widget _modeRow(TsbTheme th, ({TsbDhikr d, String why})? sug) {
    if (_s.seq >= 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(children: [
          Expanded(
            child: Row(children: [
              for (var i = 0; i < kTsbSeqIds.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(child: _seqStep(th, i)),
              ],
            ]),
          ),
          IconButton(
            tooltip: _t('إنهاء الورد', 'End the set'),
            icon: Icon(Icons.close_rounded, color: th.ink.withValues(alpha: 0.7)),
            onPressed: _cancelSeq,
          ),
        ]),
      );
    }
    final nudge = _nudgeHidden ? null : _nudge;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        runSpacing: 6,
        children: [
          if (nudge != null)
            GestureDetector(
              onTap: () {
                if (nudge.action == TsbNudgeAction.raiseGoal) {
                  _s.setGoal(nudge.value);
                  _toast(_t('تم رفع هدفك اليومي إلى ${tsbNum(nudge.value, true)} 💪', 'Daily goal raised to ${tsbNum(nudge.value, false)} 💪'));
                }
                setState(() => _nudgeHidden = true);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: th.light.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: th.light.withValues(alpha: 0.45)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(nudge.icon, size: 16, color: th.light),
                  const SizedBox(width: 6),
                  Flexible(child: Text(nudge.text, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: th.ink, fontSize: 12.5, height: 1.35))),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () {
                      if (nudge.action == TsbNudgeAction.raiseGoal) _s.setRaiseAsked();
                      setState(() => _nudgeHidden = true);
                    },
                    child: Icon(Icons.close_rounded, size: 15, color: th.ink.withValues(alpha: 0.55)),
                  ),
                ]),
              ),
            )
          else if (sug != null)
            GestureDetector(
              onTap: () {
                _selectDhikr(sug.d.id);
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: th.glow.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: th.glow.withValues(alpha: 0.5)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.auto_awesome_rounded, size: 15, color: th.glow),
                  const SizedBox(width: 6),
                  Flexible(child: Text(sug.why, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: th.ink, fontSize: 12.5))),
                ]),
              ),
            ),
        ],
      ),
    );
  }

  Widget _seqStep(TsbTheme th, int i) {
    final cur = _s.seq == i;
    final done = _s.seq > i;
    final short = _ar
        ? const ['سبحان الله', 'الحمد لله', 'الله أكبر'][i]
        : const ['Subhan Allah', 'Alhamdulillah', 'Allahu Akbar'][i];
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
      decoration: BoxDecoration(
        color: cur ? th.glow.withValues(alpha: 0.20) : Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cur ? th.glow : Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          if (done) Icon(Icons.check_rounded, size: 14, color: th.light),
          Flexible(child: Text(short, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: cur ? th.glow : th.ink.withValues(alpha: done ? 0.55 : 0.8), fontSize: 12, fontWeight: FontWeight.w700))),
        ]),
        Text(tsbNum(kTsbSeqTargets[i], _ar), style: TextStyle(color: th.ink.withValues(alpha: 0.55), fontSize: 11, height: 1.2)),
      ]),
    );
  }

  Widget _ring(TsbTheme th, int count, int target, int lit, double progress, double size, String? numFont, {required bool big}) {
    final ring = RepaintBoundary(
      child: CustomPaint(
        size: Size.square(size),
        painter: TsbBeadPainter(spin: _spin, pop: _pop, flash: _flash, theme: th, lit: lit, progress: progress, flashing: _flashLit),
      ),
    );
    return Stack(alignment: Alignment.center, children: [
      _night ? Opacity(opacity: 0.22, child: ring) : ring,
      AnimatedBuilder(
        animation: _pop,
        builder: (_, child) => Transform.scale(scale: 1 + 0.10 * (1 - Curves.easeOut.transform(_pop.value)), child: child),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          SizedBox(
            width: size * (big ? 0.80 : 0.46),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                tsbNum(count, _ar),
                style: TextStyle(
                  color: _night ? th.ink.withValues(alpha: 0.85) : th.ink,
                  fontSize: big ? 150 : 84,
                  fontWeight: FontWeight.bold,
                  fontFamily: numFont,
                  height: 1.05,
                  shadows: [Shadow(color: th.glow.withValues(alpha: 0.45), blurRadius: 22)],
                ),
              ),
            ),
          ),
          Text(
            target > 0 ? '/ ${tsbNum(target, _ar)}' : '∞',
            style: TextStyle(color: th.ink.withValues(alpha: 0.6), fontSize: big ? 26 : 19, fontFamily: numFont),
          ),
          if (!_night && _s.totalRounds > 0)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                _t('${tsbNum(_s.totalRounds, true)} جولة مكتملة', '${tsbNum(_s.totalRounds, false)} rounds done'),
                style: TextStyle(color: th.glow.withValues(alpha: 0.8), fontSize: 11.5),
              ),
            ),
        ]),
      ),
    ]);
  }

  Widget _controls(TsbTheme th, TsbDhikr d, int target, int count) {
    Widget round(IconData i, VoidCallback f, String tip, {bool enabled = true}) => Material(
          color: Colors.white.withValues(alpha: enabled ? 0.08 : 0.03),
          shape: const CircleBorder(),
          child: IconButton(
            iconSize: 24,
            tooltip: tip,
            icon: Icon(i, color: th.ink.withValues(alpha: enabled ? 0.9 : 0.3)),
            onPressed: enabled ? f : null,
          ),
        );
    return Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        round(Icons.undo_rounded, _undo, _t('تراجع عن حبّة', 'Undo one bead'), enabled: count > 0),
        GestureDetector(
          onTap: _pickTarget,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: th.glow.withValues(alpha: 0.14),
              border: Border.all(color: th.glow.withValues(alpha: 0.55)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.repeat_rounded, size: 18, color: th.glow),
              const SizedBox(width: 8),
              Text(
                target > 0 ? _t('الجولة: ${tsbNum(target, true)}', 'Round: ${tsbNum(target, false)}') : _t('عدّ مفتوح', 'Open count'),
                style: TextStyle(color: th.ink, fontWeight: FontWeight.w700),
              ),
            ]),
          ),
        ),
        round(Icons.restart_alt_rounded, _reset, _t('تصفير', 'Restart'), enabled: count > 0),
      ]),
      const SizedBox(height: 8),
      Text(
        _t('اضغط في أي مكان · أو اسحب لأعلى كأنك تسحب حبّة', 'Tap anywhere · or swipe up like pulling a bead'),
        style: TextStyle(color: th.ink.withValues(alpha: 0.45), fontSize: 11.5),
      ),
    ]);
  }

  // ---------------------------------------------------------------- eyes-free layout

  Widget _nightBody(TsbTheme th, TsbDhikr d, int count, int target, int lit, double progress, String? numFont) {
    return Stack(children: [
      Positioned.fill(
        child: LayoutBuilder(builder: (ctx, c) {
          final size = math.min(c.maxWidth, c.maxHeight) * 0.96;
          return Center(child: SizedBox(width: size, height: size, child: _ring(th, count, target, lit, progress, size, numFont, big: true)));
        }),
      ),
      Positioned(
        top: 8,
        left: 24,
        right: 24,
        child: Text(
          d.ar,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: th.ink.withValues(alpha: 0.45), fontFamily: 'AmiriQuran', fontSize: 20, height: 1.6),
        ),
      ),
      PositionedDirectional(
        top: 0,
        end: 4,
        child: IconButton(
          tooltip: _t('خروج', 'Exit'),
          icon: Icon(Icons.close_rounded, color: th.ink.withValues(alpha: 0.4)),
          onPressed: _toggleNight,
        ),
      ),
      Positioned(
        bottom: 14,
        left: 0,
        right: 0,
        child: Text(
          '${tsbNum(_s.today, _ar)} ${_t('اليوم', 'today')}',
          textAlign: TextAlign.center,
          style: TextStyle(color: th.ink.withValues(alpha: 0.35), fontSize: 13),
        ),
      ),
    ]);
  }
}
