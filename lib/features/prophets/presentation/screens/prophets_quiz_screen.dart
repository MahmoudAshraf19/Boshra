import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/noah_quiz.dart';
import '../../data/prophets_i18n.dart';
import '../../prophets_models.dart';

/// Standalone screen containing all prophet story quizzes together.
/// Opened from the AppBar button in [ProphetsScreen].
class ProphetsQuizScreen extends StatefulWidget {
  const ProphetsQuizScreen({super.key});

  @override
  State<ProphetsQuizScreen> createState() => _ProphetsQuizScreenState();
}

class _ProphetsQuizScreenState extends State<ProphetsQuizScreen> {
  static const _bg = Color(0xFF0B1220);
  static const _card = Color(0xFF14283D);
  static const _gold = Color(0xFFE6C877);

  final _rng = math.Random();
  late List<Quiz> _quizzes = _buildShuffled();
  int _index = 0;
  int? _picked;
  int _score = 0;
  bool _finished = false;

  List<Quiz> _buildShuffled() {
    return NoahQuiz.all.map((q) {
      final indices = List<int>.generate(q.options.length, (i) => i)..shuffle(_rng);
      return Quiz(
        question: q.question,
        options: [for (final i in indices) q.options[i]],
        correct: indices.indexOf(q.correct),
        explanation: q.explanation,
      );
    }).toList();
  }

  void _restart() {
    setState(() {
      _quizzes = _buildShuffled();
      _index = 0;
      _picked = null;
      _score = 0;
      _finished = false;
    });
  }

  void _select(int optionIndex) {
    if (_picked != null) return;
    setState(() {
      _picked = optionIndex;
      if (optionIndex == _quizzes[_index].correct) {
        _score++;
      }
    });
  }

  void _next() {
    if (_index >= _quizzes.length - 1) {
      setState(() => _finished = true);
    } else {
      setState(() {
        _index++;
        _picked = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = PL.code(context);
    final total = _quizzes.length;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(PL.ui(context, 'final_quiz')),
        actions: [
          if (!_finished)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 14),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _gold.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _gold.withValues(alpha: 0.45)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, color: _gold, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        PL.num(lang, _score),
                        style: const TextStyle(
                          color: _gold,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      body: _finished ? _buildResult(context, lang, total) : _buildQuestion(context, lang, total),
    );
  }

  Widget _buildQuestion(BuildContext context, String lang, int total) {
    final q = _quizzes[_index];
    final isLast = _index == total - 1;
    final progress = (_index + 1) / total;

    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          minHeight: 3,
          backgroundColor: Colors.white12,
          valueColor: const AlwaysStoppedAnimation(_gold),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${PL.ui(context, 'quiz_of')} ${PL.num(lang, _index + 1)} / ${PL.num(lang, total)}',
                      style: const TextStyle(
                        color: _gold,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    PL.ui(context, 'noah'),
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _gold.withValues(alpha: 0.3)),
                ),
                child: Text(
                  PL.tr(context, q.question),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.6,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (var k = 0; k < q.options.length; k++) _buildOption(context, q, k),
              if (_picked != null) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: (_picked == q.correct
                            ? const Color(0xFF1E5B3E)
                            : const Color(0xFF6B2A2A))
                        .withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _picked == q.correct
                          ? const Color(0xFF7BE0A4).withValues(alpha: 0.5)
                          : const Color(0xFFFF8A80).withValues(alpha: 0.5),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _picked == q.correct
                                ? Icons.check_circle_rounded
                                : Icons.cancel_rounded,
                            color: _picked == q.correct
                                ? const Color(0xFF7BE0A4)
                                : const Color(0xFFFF8A80),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _picked == q.correct
                                ? PL.ui(context, 'correct')
                                : PL.ui(context, 'wrong'),
                            style: TextStyle(
                              color: _picked == q.correct
                                  ? const Color(0xFF7BE0A4)
                                  : const Color(0xFFFF8A80),
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        PL.tr(context, q.explanation),
                        style: const TextStyle(
                          color: Colors.white70,
                          height: 1.6,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _gold,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: _next,
                    child: Text(
                      isLast ? PL.ui(context, 'see_result') : PL.ui(context, 'next'),
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOption(BuildContext context, Quiz q, int k) {
    final picked = _picked;
    Color bg = Colors.white.withValues(alpha: 0.06);
    Color border = Colors.white.withValues(alpha: 0.12);
    IconData? trailing;
    Color? trailingColor;

    if (picked != null) {
      if (k == q.correct) {
        bg = const Color(0xFF1E5B3E);
        border = const Color(0xFF7BE0A4);
        trailing = Icons.check_circle_rounded;
        trailingColor = const Color(0xFF7BE0A4);
      } else if (k == picked) {
        bg = const Color(0xFF6B2A2A);
        border = const Color(0xFFFF8A80);
        trailing = Icons.cancel_rounded;
        trailingColor = const Color(0xFFFF8A80);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: picked != null ? null : () => _select(k),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    PL.tr(context, q.options[k]),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ),
                if (trailing != null) ...[
                  const SizedBox(width: 10),
                  Icon(trailing, color: trailingColor, size: 22),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResult(BuildContext context, String lang, int total) {
    final pct = ((_score / total) * 100).round();
    final great = pct >= 80;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: _gold.withValues(alpha: 0.16),
                shape: BoxShape.circle,
                border: Border.all(color: _gold.withValues(alpha: 0.5), width: 2),
              ),
              child: Icon(
                great ? Icons.emoji_events_rounded : Icons.auto_awesome_rounded,
                color: _gold,
                size: 44,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              PL.ui(context, 'score'),
              style: const TextStyle(color: Colors.white60, fontSize: 14),
            ),
            const SizedBox(height: 6),
            Text(
              '${PL.num(lang, _score)} / ${PL.num(lang, total)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${PL.num(lang, pct)}%',
              style: const TextStyle(
                color: _gold,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: _gold,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: _restart,
                icon: const Icon(Icons.replay_rounded),
                label: Text(
                  PL.ui(context, 'replay'),
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.25)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => Navigator.maybePop(context),
                child: Text(PL.ui(context, 'back_hub')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
