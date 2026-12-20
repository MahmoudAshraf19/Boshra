import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../../data/noah/noah_story.dart';
import '../../data/prophets_i18n.dart';
import '../../data/prophets_models.dart';
import '../../data/prophets_store.dart';
import '../../engine/noah_scenes.dart';
import '../widgets/beat_cards.dart';
import '../widgets/prophets_ui.dart';
import 'noah_finale_screen.dart';

/// Cinematic player for the story of Noah (peace be upon him).
/// Ten animated scenes, timed messages (verses, chat bubbles, letters), an
/// interactive "hammer the ark" moment, and a short challenge after each scene.
class NoahStoryScreen extends StatefulWidget {
  final int initialScene;
  const NoahStoryScreen({super.key, this.initialScene = 0});

  @override
  State<NoahStoryScreen> createState() => _NoahStoryScreenState();
}

class _NoahStoryScreenState extends State<NoahStoryScreen> with SingleTickerProviderStateMixin {
  static const int _arkScene = 5;

  final ValueNotifier<double> _time = ValueNotifier<double>(0);
  final ArkTaps _taps = ArkTaps();
  late final Ticker _ticker;
  Duration _last = Duration.zero;
  int _scene = 0;
  bool _playing = true;
  bool _dragging = false;
  bool _ended = false;
  double _speed = 1.0;
  int _flushedTaps = 0;

  StoryScene get _s => NoahStory.scenes[_scene];

  @override
  void initState() {
    super.initState();
    _scene = widget.initialScene.clamp(0, NoahStory.scenes.length - 1);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    ProphetsStore.load();
    _ticker = createTicker(_tick)..start();
  }

  void _tick(Duration d) {
    final dt = ((d - _last).inMicroseconds / 1e6).clamp(0.0, 0.1).toDouble();
    _last = d;
    if (_playing && !_dragging && !_ended) {
      final next = _time.value + dt * _speed;
      if (next >= _s.duration) {
        _time.value = _s.duration;
        _onEnded();
      } else {
        _time.value = next;
      }
    }
  }

  @override
  void dispose() {
    _flushHammer();
    _ticker.dispose();
    _time.dispose();
    _taps.dispose();
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  Future<void> _flushHammer() async {
    final add = _taps.taps - _flushedTaps;
    if (add > 0) {
      _flushedTaps = _taps.taps;
      final badges = await ProphetsStore.addHammer(add);
      if (mounted) showBadgeToast(context, badges);
    }
  }

  Future<void> _onEnded() async {
    if (_ended) return;
    setState(() {
      _ended = true;
      _playing = false;
    });
    HapticFeedback.mediumImpact();
    final idx = _scene;
    await _flushHammer();
    final badges = await ProphetsStore.recordScene(idx);
    if (!mounted) return;
    showBadgeToast(context, badges);
    // scenes play one after another; the last one leads to the finale
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted || !_ended || _scene != idx) return;
    if (idx + 1 >= NoahStory.scenes.length) {
      _finish();
    } else {
      _goTo(idx + 1);
    }
  }

  void _goTo(int i) {
    _flushHammer();
    setState(() {
      _scene = i;
      _ended = false;
      _playing = true;
      _flushedTaps = 0;
    });
    _taps.reset();
    _time.value = 0;
  }

  void _replay() {
    setState(() {
      _ended = false;
      _playing = true;
    });
    _time.value = 0;
  }

  bool _unlocked(int i) => i < ProphetsStore.progress.value.reached;

  void _next() {
    if (_scene + 1 >= NoahStory.scenes.length) {
      _finish();
      return;
    }
    if (!_unlocked(_scene + 1)) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(PL.ui(context, 'locked_scene'))));
      return;
    }
    _goTo(_scene + 1);
  }

  void _prev() {
    if (_time.value > 3 || _scene == 0) {
      _replay();
    } else {
      _goTo(_scene - 1);
    }
  }

  void _finish() {
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const NoahFinaleScreen()));
  }

  void _cycleSpeed() {
    const speeds = [0.75, 1.0, 1.5, 2.0];
    final i = speeds.indexOf(_speed);
    setState(() => _speed = speeds[(i + 1) % speeds.length]);
  }

  void _seek(double v) {
    final t = v.clamp(0.0, _s.duration).toDouble();
    _time.value = t;
    if (_ended && t < _s.duration - 0.05) setState(() => _ended = false);
  }

  void _openChapters() {
    final lang = PL.code(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF0E1530),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (ctx) => SafeArea(
        child: ValueListenableBuilder<ProphetsProgress>(
          valueListenable: ProphetsStore.progress,
          builder: (ctx, prog, _) => ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            children: [
              for (var i = 0; i < NoahStory.scenes.length; i++)
                ListTile(
                  enabled: i < prog.reached,
                  leading: CircleAvatar(
                    radius: 16,
                    backgroundColor: i < prog.reached ? PC.gold.withAlpha(40) : Colors.white10,
                    child: i < prog.reached
                        ? Text(PL.num(lang, i + 1), style: const TextStyle(color: PC.gold, fontWeight: FontWeight.w800))
                        : const Icon(Icons.lock_rounded, size: 15, color: Colors.white38),
                  ),
                  title: Text(PL.pick(NoahStory.scenes[i].title, lang),
                      style: TextStyle(color: i < prog.reached ? Colors.white : Colors.white38, fontWeight: FontWeight.w700)),
                  subtitle: Text(PL.pick(NoahStory.scenes[i].sub, lang), style: const TextStyle(color: Colors.white38, fontSize: 12)),
                  trailing: StarsRow(value: prog.stars[i] ?? 0, size: 15),
                  onTap: () {
                    Navigator.pop(ctx);
                    _goTo(i);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = PL.code(context);
    final rtl = PL.isRtl(context);
    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: PC.bg0,
        body: SafeArea(
          child: Column(
            children: [
              _topBar(context, lang),
              Expanded(
                flex: 11,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ClipRRect(borderRadius: BorderRadius.circular(22), child: _canvas(context, lang)),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                flex: 7,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ValueListenableBuilder<double>(
                    valueListenable: _time,
                    builder: (context, t, _) => Center(
                      child: SingleChildScrollView(child: BeatStage(scene: _s, t: t, lang: lang)),
                    ),
                  ),
                ),
              ),
              _controls(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context, String lang) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 2, 4, 6),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            onPressed: () => Navigator.maybePop(context),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(PL.ui(context, 'noah'), style: const TextStyle(color: PC.gold, fontSize: 13, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    for (var i = 0; i < NoahStory.scenes.length; i++)
                      Container(
                        width: i == _scene ? 18 : 7,
                        height: 5,
                        margin: const EdgeInsetsDirectional.only(end: 4),
                        decoration: BoxDecoration(
                          color: i == _scene ? PC.gold : (i < ProphetsStore.progress.value.reached - 1 ? PC.gold.withAlpha(120) : Colors.white24),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(icon: const Icon(Icons.format_list_bulleted_rounded, color: Colors.white), onPressed: _openChapters),
        ],
      ),
    );
  }

  Widget _canvas(BuildContext context, String lang) {
    final dur = _s.duration;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_scene == _arkScene && _playing && !_ended)
          ? (_) {
              _taps.hit(_time.value);
              HapticFeedback.lightImpact();
            }
          : null,
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: CustomPaint(
              painter: NoahScenePainter(scene: _scene, time: _time, taps: _taps, lang: lang, duration: dur),
              size: Size.infinite,
            ),
          ),
          // always-on disclaimer: every scene is imaginary
          PositionedDirectional(
            top: 10,
            start: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: const Color(0x99000000), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.auto_awesome_rounded, size: 13, color: PC.gold),
                  const SizedBox(width: 5),
                  Text(PL.ui(context, 'imagined_badge'), style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
          // scene title card
          ValueListenableBuilder<double>(
            valueListenable: _time,
            builder: (context, t, _) {
              final o = (_seg(t, 0.2, 1.0) * (1 - _seg(t, 3.0, 4.2))).clamp(0.0, 1.0).toDouble();
              if (o <= 0) return const SizedBox.shrink();
              return IgnorePointer(
                child: Opacity(
                  opacity: o,
                  child: Container(
                    color: const Color(0x66000000),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${PL.ui(context, 'scene')} ${PL.num(lang, _scene + 1)}',
                            style: const TextStyle(color: PC.gold, fontSize: 14, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 8),
                        Text(PL.pick(_s.title, lang),
                            textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, height: 1.3)),
                        const SizedBox(height: 6),
                        Text(PL.pick(_s.sub, lang), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          // hammer hint
          if (_scene == _arkScene && !_ended)
            PositionedDirectional(
              bottom: 10,
              start: 10,
              end: 10,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _taps,
                  builder: (context, _) => Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(color: const Color(0xAA000000), borderRadius: BorderRadius.circular(20)),
                      child: Text(
                        _taps.taps == 0 ? PL.ui(context, 'tap_hammer') : '🔨  ${PL.num(lang, _taps.taps)}',
                        style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (_ended) _endCard(context),
        ],
      ),
    );
  }

  static double _seg(double t, double a, double b) => ((t - a) / (b - a)).clamp(0.0, 1.0).toDouble();

  Widget _endCard(BuildContext context) {
    return Container(
      color: const Color(0x99050814),
      alignment: Alignment.center,
      child: ValueListenableBuilder<ProphetsProgress>(
        valueListenable: ProphetsStore.progress,
        builder: (context, p, _) => StarsRow(value: p.stars[_scene] ?? 1, size: 40),
      ),
    );
  }

  Widget _controls(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ValueListenableBuilder<double>(
            valueListenable: _time,
            builder: (context, t, _) => SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 3,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                activeTrackColor: PC.gold,
                inactiveTrackColor: Colors.white24,
                thumbColor: PC.gold,
              ),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Slider(
                  value: t.clamp(0.0, _s.duration).toDouble(),
                  min: 0,
                  max: _s.duration,
                  onChangeStart: (_) => _dragging = true,
                  onChanged: _seek,
                  onChangeEnd: (_) {
                    _dragging = false;
                    if (_time.value >= _s.duration - 0.05) _onEnded();
                  },
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: _cycleSpeed,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
                  child: Text('${_speed}x', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                ),
              ),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  children: [
                    _RoundBtn(icon: Icons.skip_previous_rounded, onTap: _prev),
                    const SizedBox(width: 12),
                    _RoundBtn(
                      icon: _playing && !_ended ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      big: true,
                      onTap: () {
                        if (_ended) {
                          _replay();
                        } else {
                          setState(() => _playing = !_playing);
                        }
                      },
                    ),
                    const SizedBox(width: 12),
                    _RoundBtn(icon: Icons.skip_next_rounded, onTap: _next),
                  ],
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool big;
  const _RoundBtn({required this.icon, required this.onTap, this.big = false});

  @override
  Widget build(BuildContext context) {
    final d = big ? 56.0 : 44.0;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: d,
        height: d,
        decoration: BoxDecoration(
          color: big ? PC.gold : Colors.white10,
          shape: BoxShape.circle,
          border: Border.all(color: big ? PC.gold : Colors.white24),
        ),
        child: Icon(icon, color: big ? Colors.black : Colors.white, size: big ? 30 : 22),
      ),
    );
  }
}
