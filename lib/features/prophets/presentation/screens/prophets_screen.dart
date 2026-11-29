import 'package:flutter/material.dart';

import '../../data/noah/noah_story.dart';
import '../../data/prophets_catalog.dart';
import '../../data/prophets_i18n.dart';
import '../../data/prophets_store.dart';
import '../../engine/noah_kit.dart';
import '../widgets/prophets_ui.dart';
import 'noah_finale_screen.dart';
import 'noah_quizzes_screen.dart';
import 'noah_story_screen.dart';

/// Entry point of "Stories of the Prophets": Noah is open, everyone else is locked.
class ProphetsScreen extends StatefulWidget {
  const ProphetsScreen({super.key});

  static Route<void> route() => MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'prophets_hub'),
        builder: (_) => const ProphetsScreen(),
      );

  @override
  State<ProphetsScreen> createState() => _ProphetsScreenState();
}

class _ProphetsScreenState extends State<ProphetsScreen> {
  @override
  void initState() {
    super.initState();
    ProphetsStore.load();
  }

  void _push(Widget w) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => w));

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
          title: Text(PL.ui(context, 'hub_title'), style: const TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            TextButton.icon(
              onPressed: () => _push(const NoahQuizzesScreen()),
              icon: const Icon(Icons.quiz_rounded, color: PC.gold, size: 20),
              label: Text(PL.ui(context, 'quizzes'), style: const TextStyle(color: PC.gold, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 6),
          ],
        ),
        body: ValueListenableBuilder<ProphetsProgress>(
          valueListenable: ProphetsStore.progress,
          builder: (context, p, _) {
            final started = p.stars.isNotEmpty;
            final resumeAt = (p.reached - 1).clamp(0, NoahStory.scenes.length - 1);
            return ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 32),
              children: [
                // imaginary-scene disclaimer
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: PC.gold.withAlpha(28),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: PC.gold.withAlpha(90)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.visibility_off_rounded, color: PC.gold, size: 20),
                      const SizedBox(width: 10),
                      Expanded(child: Text(PL.ui(context, 'imagined_note'), style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.6))),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _noahHero(context, p, started, resumeAt),
                const SizedBox(height: 14),
                _stats(context, p, lang),
                const SizedBox(height: 14),
                _mini(context, Icons.lightbulb_rounded, PL.ui(context, 'lessons'),
                    p.storyDone ? () => _push(const NoahFinaleScreen()) : null),
                const SizedBox(height: 22),
                Text(PL.ui(context, 'badges'), style: const TextStyle(color: PC.gold, fontSize: 16, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                SizedBox(
                  height: 92,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final b in NoahStory.badges) _badge(context, b.id, PL.pick(b.title, lang), PL.pick(b.desc, lang), p.badges.contains(b.id)),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(PL.ui(context, 'prophets'), style: const TextStyle(color: PC.gold, fontSize: 16, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final e in ProphetsCatalog.all.skip(1)) _locked(context, PL.pick(e.name, lang)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(PL.ui(context, 'locked_msg'), style: const TextStyle(color: Colors.white38, fontSize: 12)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _noahHero(BuildContext context, ProphetsProgress p, bool started, int resumeAt) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: () => _push(NoahStoryScreen(initialScene: started ? resumeAt : 0)),
        child: Container(
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: PC.gold.withAlpha(170), width: 1.4),
            boxShadow: [BoxShadow(color: PC.gold.withAlpha(50), blurRadius: 26)],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Stack(
              fit: StackFit.expand,
              children: [
                const _NoahOrb(),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(18, 30, 18, 16),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Colors.transparent, Color(0xEE050818)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(PL.ui(context, 'noah'), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                              const SizedBox(height: 2),
                              Text(PL.ui(context, 'noah_tag'), style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(color: PC.gold, borderRadius: BorderRadius.circular(22)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 20),
                              const SizedBox(width: 4),
                              Text(PL.ui(context, started ? 'resume' : 'start'), style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 10,
                  start: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0x99000000), borderRadius: BorderRadius.circular(20)),
                    child: Text(PL.ui(context, 'imagined_badge'), style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _stats(BuildContext context, ProphetsProgress p, String lang) {
    Widget cell(IconData i, String label, String v) => Expanded(
          child: Column(
            children: [
              Icon(i, color: PC.gold, size: 22),
              const SizedBox(height: 4),
              Text(v, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w900)),
              Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11.5)),
            ],
          ),
        );
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 12),
      decoration: BoxDecoration(color: PC.card, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white12)),
      child: Column(
        children: [
          Row(
            children: [
              cell(Icons.star_rounded, PL.ui(context, 'stars'), '${PL.num(lang, p.totalStars)}/${PL.num(lang, 30)}'),
              cell(Icons.bolt_rounded, PL.ui(context, 'xp'), PL.num(lang, p.xp)),
              cell(Icons.workspace_premium_rounded, PL.ui(context, 'level'), PL.num(lang, p.level)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: p.levelProgress, minHeight: 6, backgroundColor: Colors.white12, valueColor: const AlwaysStoppedAnimation(PC.gold)),
          ),
        ],
      ),
    );
  }

  Widget _mini(BuildContext context, IconData icon, String label, VoidCallback? onTap) {
    final on = onTap != null;
    return Material(
      color: PC.card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: on ? PC.gold.withAlpha(120) : Colors.white12)),
          child: Row(
            children: [
              Icon(on ? icon : Icons.lock_outline_rounded, color: on ? PC.gold : Colors.white38, size: 20),
              const SizedBox(width: 8),
              Expanded(child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: on ? Colors.white : Colors.white38, fontWeight: FontWeight.w700, fontSize: 13))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _badge(BuildContext context, String id, String title, String desc, bool earned) {
    return Tooltip(
      message: desc,
      triggerMode: TooltipTriggerMode.tap,
      child: Container(
        width: 96,
        margin: const EdgeInsetsDirectional.only(end: 10),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: earned ? PC.gold.withAlpha(26) : PC.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: earned ? PC.gold : Colors.white12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(earned ? badgeIcon(id) : Icons.lock_outline_rounded, color: earned ? PC.gold : Colors.white30, size: 28),
            const SizedBox(height: 6),
            Text(title, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: earned ? Colors.white : Colors.white38, fontSize: 11.5, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget _locked(BuildContext context, String name) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: const Color(0xFF0F1428), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white12)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_outline_rounded, size: 14, color: Colors.white30),
            const SizedBox(width: 6),
            Text(name, style: const TextStyle(color: Colors.white38, fontSize: 13, fontWeight: FontWeight.w600)),
          ],
        ),
      );
}

/// Animated preview on Noah's card: a faceless body of light under the stars.
class _NoahOrb extends StatefulWidget {
  const _NoahOrb();

  @override
  State<_NoahOrb> createState() => _NoahOrbState();
}

class _NoahOrbState extends State<_NoahOrb> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 40))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: CustomPaint(painter: _OrbPainter(_c), size: Size.infinite));
}

class _OrbPainter extends CustomPainter {
  final AnimationController c;
  _OrbPainter(this.c) : super(repaint: c);

  @override
  void paint(Canvas canvas, Size s) {
    final t = c.value * 40;
    NK.sky(canvas, s, NK.night0, const Color(0xFF1A2548));
    NK.stars(canvas, s, t, n: 60, maxY: 0.8);
    NK.hills(canvas, s, s.height * 0.78, s.height * 0.06, const Color(0xFF0A1220));
    NK.light(canvas, Offset(s.width * 0.5, s.height * 0.8), s.height * 0.5, t: t, armL: 2.3 + 0.1 * NK.r(1), armR: 2.3);
  }

  @override
  bool shouldRepaint(_OrbPainter old) => false;
}
