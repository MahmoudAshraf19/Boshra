import 'package:flutter/material.dart';

import '../../data/noah/noah_story.dart';
import '../../data/prophets_i18n.dart';
import '../../data/prophets_store.dart';
import '../widgets/prophets_ui.dart';
import 'noah_quizzes_screen.dart';
import 'noah_story_screen.dart';

/// After the last scene: lessons, prayers, "what is known", final challenge, pairs game.
class NoahFinaleScreen extends StatelessWidget {
  const NoahFinaleScreen({super.key});

  Widget _head(String s) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 10),
        child: Text(s, style: const TextStyle(color: PC.gold, fontSize: 17, fontWeight: FontWeight.w900)),
      );

  Widget _box(Widget child, {Color? border}) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: PC.card, borderRadius: BorderRadius.circular(16), border: Border.all(color: border ?? Colors.white12)),
        child: child,
      );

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
          title: Text(PL.ui(context, 'noah'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        ),
        body: ValueListenableBuilder<ProphetsProgress>(
          valueListenable: ProphetsStore.progress,
          builder: (context, p, _) => ListView(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 32),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(colors: [Color(0xFF2A2210), Color(0xFF101830)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  border: Border.all(color: PC.gold.withAlpha(150)),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.emoji_events_rounded, color: PC.gold, size: 50),
                    const SizedBox(height: 8),
                    Text(PL.ui(context, 'story_done'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 10),
                    Text('${PL.ui(context, 'stars')}: ${PL.num(lang, p.totalStars)} / ${PL.num(lang, 30)}   •   ${PL.ui(context, 'xp')}: ${PL.num(lang, p.xp)}',
                        style: const TextStyle(color: PC.gold, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 14),
                    Text(PL.ui(context, 'next_prophet'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60, fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _action(context, Icons.quiz_rounded, PL.ui(context, 'quizzes'), PL.ui(context, 'quizzes_sub'),
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NoahQuizzesScreen()))),
              _action(context, Icons.replay_rounded, PL.ui(context, 'replay'), PL.ui(context, 'chapters'),
                  () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const NoahStoryScreen()))),
              _head(PL.ui(context, 'lessons')),
              for (var i = 0; i < NoahStory.lessons.length; i++)
                _box(Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(radius: 13, backgroundColor: PC.gold.withAlpha(40), child: Text(PL.num(lang, i + 1), style: const TextStyle(color: PC.gold, fontSize: 12, fontWeight: FontWeight.w800))),
                    const SizedBox(width: 10),
                    Expanded(child: Text(PL.pick(NoahStory.lessons[i], lang), style: const TextStyle(color: Colors.white, fontSize: 14.5, height: 1.6))),
                  ],
                )),
              _head(PL.ui(context, 'duas')),
              for (final d in NoahStory.duas)
                _box(
                  Column(
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text('﴿ ${d['ar']} ﴾', textAlign: TextAlign.center, style: const TextStyle(color: PC.noor, fontSize: 18, height: 1.9, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 4),
                      Text(d['ref'] ?? '', style: const TextStyle(color: PC.gold, fontSize: 12, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  border: PC.gold.withAlpha(90),
                ),
              _head(PL.ui(context, 'facts')),
              for (final k in NoahStory.knowns)
                _box(Row(
                  children: [
                    Expanded(flex: 5, child: Text(lang == 'ar' ? k['k_ar']! : k['k_en']!, style: const TextStyle(color: Colors.white70, fontSize: 13.5))),
                    const SizedBox(width: 10),
                    Expanded(flex: 5, child: Text(lang == 'ar' ? k['v_ar']! : k['v_en']!, style: const TextStyle(color: Colors.white, fontSize: 13.5, fontWeight: FontWeight.w700))),
                  ],
                )),
              const SizedBox(height: 10),
              Text(PL.ui(context, 'sources_note'), style: const TextStyle(color: Colors.white38, fontSize: 12, height: 1.6)),
              const SizedBox(height: 18),
              OutlinedButton(
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white38), minimumSize: const Size.fromHeight(48)),
                onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst || r.settings.name == 'prophets_hub'),
                child: Text(PL.ui(context, 'back_hub')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _action(BuildContext context, IconData icon, String title, String sub, VoidCallback onTap) {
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
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), border: Border.all(color: PC.gold.withAlpha(110))),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: PC.gold.withAlpha(36)),
                  child: Icon(icon, color: PC.gold),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(sub, style: const TextStyle(color: Colors.white54, fontSize: 12.5, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
