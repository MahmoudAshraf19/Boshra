import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../data/ib_i18n.dart';
import '../../data/ib_lessons.dart';
import '../widgets/ib_mascot.dart';
import '../widgets/ib_scenes.dart';

enum _Phase { learn, intro, quiz, result }

class _Q {
  final String prompt;
  final List<String> options;
  final int correct;
  _Q(this.prompt, this.options, this.correct);
}

/// One lesson: animated scene + Noor explaining each step, then a short quiz that awards stars.
class IbtadaLessonScreen extends StatefulWidget {
  final IbLesson lesson;
  const IbtadaLessonScreen({super.key, required this.lesson});

  @override
  State<IbtadaLessonScreen> createState() => _IbtadaLessonScreenState();
}

class _IbtadaLessonScreenState extends State<IbtadaLessonScreen> {
  _Phase _phase = _Phase.learn;
  int _step = 0;
  int _replayKey = 0;

  List<_Q> _qs = [];
  int _qi = 0;
  int _correct = 0;
  int? _picked;
  bool _firstTry = true;

  IbLesson get L => widget.lesson;

  void _buildQuiz() {
    final rnd = math.Random();
    final n = L.steps.length;
    final idx = List<int>.generate(n - 1, (i) => i)..shuffle(rnd);
    final take = idx.take(math.min(3, n - 1)).toList();
    _qs = take.map((i) {
      final answer = i + 1;
      final others = List<int>.generate(n, (k) => k)..removeWhere((k) => k == answer || k == i);
      others.shuffle(rnd);
      final opts = [answer, ...others.take(2)]..shuffle(rnd);
      return _Q(
        L.steps[i].titleKey, // resolved with context at build time
        opts.map((k) => L.steps[k].titleKey).toList(),
        opts.indexOf(answer),
      );
    }).toList();
    _qi = 0;
    _correct = 0;
    _picked = null;
    _firstTry = true;
  }

  void _pick(int i) {
    if (_picked != null && _picked == _qs[_qi].correct) return;
    setState(() {
      _picked = i;
      if (i == _qs[_qi].correct) {
        if (_firstTry) _correct++;
      } else {
        _firstTry = false;
      }
    });
  }

  void _nextQ() {
    if (_qi + 1 >= _qs.length) {
      final stars = math.max(1, _correct);
      IbProgress.saveBest(L.id, stars);
      setState(() => _phase = _Phase.result);
    } else {
      setState(() {
        _qi++;
        _picked = null;
        _firstTry = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(Ib.t(context, L.titleKey)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: KeyedSubtree(key: ValueKey(_phase), child: _body(cs)),
        ),
      ),
    );
  }

  Widget _body(ColorScheme cs) {
    switch (_phase) {
      case _Phase.learn:
        return _learn(cs);
      case _Phase.intro:
        return _quizIntro(cs);
      case _Phase.quiz:
        return _quiz(cs);
      case _Phase.result:
        return _result(cs);
    }
  }

  // ───── learn ─────
  Widget _learn(ColorScheme cs) {
    final st = L.steps[_step];
    final total = L.steps.length;
    final last = _step == total - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Column(children: [
        Row(children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: (_step + 1) / total, minHeight: 8, color: L.color, backgroundColor: L.color.withValues(alpha: 0.15)),
            ),
          ),
          const SizedBox(width: 10),
          Text(Ib.t(context, 'step_of', {'a': _step + 1, 'b': total}), style: TextStyle(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.6))),
        ]),
        const SizedBox(height: 12),
        Expanded(
          flex: 5,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [L.color.withValues(alpha: 0.18), L.color.withValues(alpha: 0.05)]),
              border: Border.all(color: L.color.withValues(alpha: 0.3)),
            ),
            child: Stack(children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: KeyedSubtree(
                    key: ValueKey('${_step}_$_replayKey'),
                    child: IbSceneView(scene: st.scene),
                  ),
                ),
              ),
              if (st.times3)
                PositionedDirectional(
                  top: 10,
                  end: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: L.color, borderRadius: BorderRadius.circular(16)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.repeat_rounded, size: 16, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(Ib.t(context, 'times3'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ]),
                  ),
                ),
              PositionedDirectional(
                bottom: 6,
                start: 6,
                child: TextButton.icon(
                  onPressed: () => setState(() => _replayKey++),
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  label: Text(Ib.t(context, 'replay')),
                ),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          flex: 4,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            IbMascot(size: 84, talking: true, pose: _step == 0 ? IbMascotPose.wave : IbMascotPose.idle),
            const SizedBox(width: 8),
            Expanded(
              child: IbBubble(
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    Text(Ib.t(context, st.titleKey), style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: L.color)),
                    const SizedBox(height: 6),
                    Text(Ib.t(context, st.textKey), style: const TextStyle(fontSize: 15, height: 1.5)),
                    if (st.arabic != null) ...[
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: const Color(0xFFDDA15E).withValues(alpha: 0.18), borderRadius: BorderRadius.circular(12)),
                        child: Text(st.arabic!, textDirection: TextDirection.rtl, textAlign: TextAlign.center, style: const TextStyle(fontSize: 19, height: 1.8, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ]),
                ),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          if (_step > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _step--),
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: Text(Ib.t(context, 'back')),
              ),
            ),
          if (_step > 0) const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: FilledButton(
              onPressed: () => last ? setState(() => _phase = _Phase.intro) : setState(() => _step++),
              style: FilledButton.styleFrom(backgroundColor: L.color, minimumSize: const Size.fromHeight(48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: Text(last ? Ib.t(context, 'start_quiz') : Ib.t(context, 'next'), style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ]),
      ]),
    );
  }

  // ───── quiz intro ─────
  Widget _quizIntro(ColorScheme cs) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const IbMascot(size: 150, pose: IbMascotPose.wave, talking: true),
          const SizedBox(height: 16),
          IbBubble(child: Text(Ib.t(context, 'quiz_go'), textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => setState(() {
              _buildQuiz();
              _phase = _Phase.quiz;
            }),
            style: FilledButton.styleFrom(backgroundColor: L.color, minimumSize: const Size(220, 52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
            child: Text(Ib.t(context, 'start_quiz'), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          TextButton(onPressed: () => setState(() => _phase = _Phase.learn), child: Text(Ib.t(context, 'back'))),
        ]),
      ),
    );
  }

  // ───── quiz ─────
  Widget _quiz(ColorScheme cs) {
    final q = _qs[_qi];
    final answered = _picked != null && _picked == q.correct;
    final wrongPick = _picked != null && _picked != q.correct;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(value: (_qi + (answered ? 1 : 0)) / _qs.length, minHeight: 8, color: L.color, backgroundColor: L.color.withValues(alpha: 0.15)),
        ),
        const SizedBox(height: 16),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          IbMascot(size: 80, talking: false, pose: answered ? IbMascotPose.cheer : IbMascotPose.idle),
          const SizedBox(width: 8),
          Expanded(
            child: IbBubble(
              child: Text(Ib.t(context, 'q_after', {'s': Ib.t(context, q.prompt)}), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.4)),
            ),
          ),
        ]),
        const SizedBox(height: 18),
        for (var i = 0; i < q.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _option(cs, Ib.t(context, q.options[i]), i, q.correct),
          ),
        const Spacer(),
        if (answered || wrongPick)
          Text(answered ? Ib.t(context, 'right') : Ib.t(context, 'wrong'), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: answered ? const Color(0xFF4F772D) : const Color(0xFFB23A48))),
        const SizedBox(height: 10),
        if (answered)
          FilledButton(
            onPressed: _nextQ,
            style: FilledButton.styleFrom(backgroundColor: L.color, minimumSize: const Size.fromHeight(50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            child: Text(Ib.t(context, 'next'), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
      ]),
    );
  }

  Widget _option(ColorScheme cs, String text, int i, int correct) {
    Color border = cs.outline.withValues(alpha: 0.4);
    Color fill = cs.surface;
    if (_picked == i) {
      final ok = i == correct;
      border = ok ? const Color(0xFF4F772D) : const Color(0xFFB23A48);
      fill = border.withValues(alpha: 0.12);
    }
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => _pick(i),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(color: fill, borderRadius: BorderRadius.circular(16), border: Border.all(color: border, width: 2)),
        child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ),
    );
  }

  // ───── result ─────
  Widget _result(ColorScheme cs) {
    final stars = math.max(1, _correct);
    return Stack(children: [
      const Positioned.fill(child: IgnorePointer(child: _Confetti())),
      Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const IbMascot(size: 160, pose: IbMascotPose.cheer),
            const SizedBox(height: 12),
            Text(Ib.t(context, 'finish'), style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
            const SizedBox(height: 14),
            Row(mainAxisSize: MainAxisSize.min, children: [
              for (var i = 0; i < 3; i++)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: i < stars ? 1 : 0.35),
                  duration: Duration(milliseconds: 500 + i * 250),
                  curve: Curves.elasticOut,
                  builder: (_, v, __) => Transform.scale(scale: v.clamp(0.0, 1.2), child: Icon(Icons.star_rounded, size: 56, color: i < stars ? const Color(0xFFFFB703) : Colors.grey.withValues(alpha: 0.4))),
                ),
            ]),
            const SizedBox(height: 8),
            Text(Ib.t(context, 'got_stars', {'n': stars}), style: TextStyle(color: cs.onSurface.withValues(alpha: 0.7))),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(backgroundColor: L.color, minimumSize: const Size(240, 52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
              child: Text(Ib.t(context, 'home_btn'), style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            TextButton(
              onPressed: () => setState(() {
                _step = 0;
                _phase = _Phase.learn;
              }),
              child: Text(Ib.t(context, 'again')),
            ),
          ]),
        ),
      ),
    ]);
  }
}

class _Confetti extends StatefulWidget {
  const _Confetti();
  @override
  State<_Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<_Confetti> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: _c, builder: (_, __) => CustomPaint(painter: _ConfettiPainter(_c.value)));
}

class _ConfettiPainter extends CustomPainter {
  final double t;
  _ConfettiPainter(this.t);
  static const _cols = [Color(0xFFDDA15E), Color(0xFF606C38), Color(0xFF2A9D8F), Color(0xFFE57373), Color(0xFF4F7CAC)];
  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < 40; i++) {
      final x = ((i * 97) % 100) / 100 * size.width;
      final ph = (t + i / 40) % 1;
      final y = ph * (size.height + 40) - 20;
      final sway = math.sin(ph * 8 + i) * 14;
      canvas.save();
      canvas.translate(x + sway, y);
      canvas.rotate(ph * 10 + i);
      canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: 8, height: 12), Paint()..color = _cols[i % _cols.length]);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter o) => o.t != t;
}
