import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/noah/noah_quiz.dart';
import '../../data/noah/noah_story.dart';
import '../../data/prophets_i18n.dart';
import '../../data/prophets_models.dart';
import '../../data/prophets_store.dart';
import '../widgets/prophets_ui.dart';
import 'noah_pairs_screen.dart';
import 'noah_quiz_screen.dart';

/// The separate quizzes section: final challenge, one challenge per scene, pairs game.
class NoahQuizzesScreen extends StatelessWidget {
  const NoahQuizzesScreen({super.key});

  Future<void> _final(BuildContext context) async {
    final qs = List<Quiz>.of(NoahQuiz.all)..shuffle(math.Random());
    await Navigator.of(context).push<QuizOutcome>(MaterialPageRoute(
      builder: (_) => NoahQuizScreen(
        questions: qs.take(10).toList(),
        title: const {
          'ar': 'التحدّي الختامي — نوح عليه السلام',
          'en': 'Final challenge — Noah (AS)',
          'es': 'Reto final — Noé (la paz sea con él)',
          'fa': 'چالش پایانی — نوح (ع)',
          'fr': 'Défi final — Noé (paix sur lui)',
          'hi': 'अंतिम चुनौती — नूह (अलैहिस्सलाम)',
          'it': 'Sfida finale — Noè (la pace sia su di lui)',
          'ur': 'آخری چیلنج — نوح علیہ السلام',
        },
        isFinal: true,
      ),
    ));
  }

  Future<void> _scene(BuildContext context, int i) async {
    final s = NoahStory.scenes[i];
    final res = await Navigator.of(context).push<QuizOutcome>(MaterialPageRoute(
      builder: (_) => NoahQuizScreen(questions: s.quiz, title: s.title),
    ));
    if (res == null || !context.mounted) return;
    final badges = await ProphetsStore.recordScene(i, correct: res.correct, total: res.total);
    if (context.mounted) showBadgeToast(context, badges);
  }

  Widget _tile(BuildContext context, IconData icon, String title, String sub, VoidCallback? onTap, {Widget? trailing}) {
    final on = onTap != null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: PC.card,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), border: Border.all(color: on ? PC.gold.withAlpha(110) : Colors.white12)),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: on ? PC.gold.withAlpha(36) : Colors.white10),
                  child: Icon(on ? icon : Icons.lock_outline_rounded, color: on ? PC.gold : Colors.white38, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(color: on ? Colors.white : Colors.white38, fontSize: 15.5, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(sub, style: const TextStyle(color: Colors.white54, fontSize: 12.5, height: 1.4)),
                    ],
                  ),
                ),
                if (trailing != null) trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = PL.code(context);
    return Directionality(
      textDirection: PL.isRtl(context) ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: PC.bg0,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
          title: Text(PL.ui(context, 'quizzes'), style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
        body: ValueListenableBuilder<ProphetsProgress>(
          valueListenable: ProphetsStore.progress,
          builder: (context, p, _) => ListView(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 32),
            children: [
              _tile(context, Icons.emoji_events_rounded, PL.ui(context, 'final_quiz'), PL.ui(context, 'final_quiz_sub'),
                  p.storyDone ? () => _final(context) : null,
                  trailing: p.finalBest > 0
                      ? Text('${PL.num(lang, p.finalBest)}/${PL.num(lang, 10)}', style: const TextStyle(color: PC.gold, fontWeight: FontWeight.w900))
                      : null),
              _tile(context, Icons.pets_rounded, PL.ui(context, 'pairs_game'), PL.ui(context, 'pairs_sub'),
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NoahPairsScreen()))),
              const SizedBox(height: 10),
              Text(PL.ui(context, 'challenge'), style: const TextStyle(color: PC.gold, fontSize: 16, fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              for (var i = 0; i < NoahStory.scenes.length; i++)
                _tile(
                  context,
                  Icons.quiz_rounded,
                  '${PL.ui(context, 'scene')} ${PL.num(lang, i + 1)}: ${PL.pick(NoahStory.scenes[i].title, lang)}',
                  i < p.reached ? PL.pick(NoahStory.scenes[i].sub, lang) : PL.ui(context, 'play_scene_first'),
                  i < p.reached ? () => _scene(context, i) : null,
                  trailing: StarsRow(value: p.stars[i] ?? 0, size: 15),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
