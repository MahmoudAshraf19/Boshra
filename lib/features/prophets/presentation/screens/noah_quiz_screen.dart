import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/prophets_i18n.dart';
import '../../data/prophets_models.dart';
import '../../data/prophets_store.dart';
import '../widgets/prophets_ui.dart';

class QuizOutcome {
  final int correct;
  final int total;
  const QuizOutcome(this.correct, this.total);
  int get stars => correct >= total ? 3 : (correct * 2 >= total ? 2 : 1);
}

/// Multiple-choice challenge (a scene's 2 questions, or the 10-question final).
/// Pops a [QuizOutcome] when the player taps "Done".
class NoahQuizScreen extends StatefulWidget {
  final List<Quiz> questions;
  final Tr title;
  final bool isFinal;
  const NoahQuizScreen({super.key, required this.questions, required this.title, this.isFinal = false});

  @override
  State<NoahQuizScreen> createState() => _NoahQuizScreenState();
}

class _NoahQuizScreenState extends State<NoahQuizScreen> {
  int _i = 0;
  int _correct = 0;
  int? _picked; // index in the shuffled order
  bool _finished = false;
  late final List<List<int>> _orders;
  List<String> _newBadges = const [];

  @override
  void initState() {
    super.initState();
    final rnd = math.Random();
    _orders = [
      for (final q in widget.questions) (List<int>.generate(q.options.length, (k) => k)..shuffle(rnd)),
    ];
  }

  void _pick(int shuffledIdx) {
    if (_picked != null) return;
    final q = widget.questions[_i];
    setState(() {
      _picked = shuffledIdx;
      if (_orders[_i][shuffledIdx] == q.correct) _correct++;
    });
  }

  Future<void> _next() async {
    if (_i + 1 < widget.questions.length) {
      setState(() {
        _i++;
        _picked = null;
      });
      return;
    }
    if (widget.isFinal) {
      _newBadges = await ProphetsStore.recordFinal(_correct);
    }
    if (!mounted) return;
    setState(() => _finished = true);
    showBadgeToast(context, _newBadges);
  }

  @override
  Widget build(BuildContext context) {
    final rtl = PL.isRtl(context);
    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: PC.bg0,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
          title: Text(PL.tr(context, widget.title), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
        body: SafeArea(child: _finished ? _result(context) : _question(context)),
      ),
    );
  }

  Widget _question(BuildContext context) {
    final lang = PL.code(context);
    final q = widget.questions[_i];
    final order = _orders[_i];
    final answered = _picked != null;
    final ok = answered && order[_picked!] == q.correct;
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (_i + (answered ? 1 : 0)) / widget.questions.length,
            minHeight: 7,
            backgroundColor: Colors.white12,
            valueColor: const AlwaysStoppedAnimation(PC.gold),
          ),
        ),
        const SizedBox(height: 8),
        Text('${PL.ui(context, 'quiz_of')} ${PL.num(lang, _i + 1)} / ${PL.num(lang, widget.questions.length)}',
            style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: PC.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: PC.gold.withAlpha(90)),
          ),
          child: Text(PL.pick(q.q, lang), style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.6, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(height: 14),
        for (var k = 0; k < order.length; k++) _option(context, q, order, k, lang),
        if (answered) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: (ok ? PC.teal : const Color(0xFFFF6B6B)).withAlpha(28),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: (ok ? PC.teal : const Color(0xFFFF6B6B)).withAlpha(120)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(PL.ui(context, ok ? 'correct' : 'wrong'),
                    style: TextStyle(color: ok ? PC.teal : const Color(0xFFFF8A8A), fontWeight: FontWeight.w800, fontSize: 15)),
                const SizedBox(height: 4),
                Text(PL.pick(q.why, lang), style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.6)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 50,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: PC.gold, foregroundColor: Colors.black),
              onPressed: _next,
              child: Text(PL.ui(context, _i + 1 < widget.questions.length ? 'next' : 'see_result'),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ],
    );
  }

  Widget _option(BuildContext context, Quiz q, List<int> order, int k, String lang) {
    final isRight = order[k] == q.correct;
    final isPicked = _picked == k;
    final answered = _picked != null;
    Color border = Colors.white24;
    Color fill = PC.card;
    if (answered && isRight) {
      border = PC.teal;
      fill = PC.teal.withAlpha(34);
    } else if (answered && isPicked) {
      border = const Color(0xFFFF6B6B);
      fill = const Color(0xFFFF6B6B).withAlpha(34);
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _pick(k),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(color: fill, borderRadius: BorderRadius.circular(16), border: Border.all(color: border, width: 1.4)),
          child: Row(
            children: [
              Expanded(child: Text(PL.pick(q.options[order[k]], lang), style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5))),
              if (answered && isRight) const Icon(Icons.check_circle_rounded, color: PC.teal),
              if (answered && isPicked && !isRight) const Icon(Icons.cancel_rounded, color: Color(0xFFFF6B6B)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _result(BuildContext context) {
    final lang = PL.code(context);
    final out = QuizOutcome(_correct, widget.questions.length);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.elasticOut,
              builder: (context, v, _) => Transform.scale(scale: v, child: StarsRow(value: out.stars, size: 54)),
            ),
            const SizedBox(height: 18),
            Text('${PL.ui(context, 'score')}: ${PL.num(lang, out.correct)} / ${PL.num(lang, out.total)}',
                style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('+${PL.num(lang, widget.isFinal ? out.correct * 10 : out.correct * 10)} ${PL.ui(context, 'xp')}',
                style: const TextStyle(color: PC.gold, fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 28),
            SizedBox(
              width: 220,
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: PC.gold, foregroundColor: Colors.black),
                onPressed: () => Navigator.pop(context, out),
                child: Text(PL.ui(context, 'done'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
