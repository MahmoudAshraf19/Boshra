import 'package:flutter/material.dart';
import '../../data/ib_i18n.dart';
import '../../data/ib_lessons.dart';
import '../widgets/ib_mascot.dart';
import 'ibtada_lesson_screen.dart';

/// "Ibtada Lillah" — Noor's world: a friendly learning journey for new Muslims and children.
class IbtadaHomeScreen extends StatefulWidget {
  const IbtadaHomeScreen({super.key});

  @override
  State<IbtadaHomeScreen> createState() => _IbtadaHomeScreenState();
}

class _IbtadaHomeScreenState extends State<IbtadaHomeScreen> {
  Map<String, int> _stars = {};

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final m = await IbProgress.load();
    if (mounted) setState(() => _stars = m);
  }

  Future<void> _open(IbLesson l) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => IbtadaLessonScreen(lesson: l)));
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final total = _stars.values.fold<int>(0, (a, b) => a + b);
    final max = IbLessons.all.length * 3;

    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          title: Text(Ib.t(context, 'btn'), style: const TextStyle(fontWeight: FontWeight.w800)),
          centerTitle: true,
        ),
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [cs.primary.withValues(alpha: 0.22), const Color(0xFFDDA15E).withValues(alpha: 0.18)]),
            ),
            child: Column(children: [
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                const IbMascot(size: 110, pose: IbMascotPose.wave, talking: true),
                const SizedBox(width: 8),
                Expanded(child: IbBubble(child: Text(Ib.t(context, 'hello'), style: const TextStyle(fontSize: 15, height: 1.5, fontWeight: FontWeight.w600)))),
              ]),
              const SizedBox(height: 14),
              Row(children: [
                const Icon(Icons.star_rounded, color: Color(0xFFFFB703)),
                const SizedBox(width: 6),
                Text('${Ib.t(context, 'stars')}: $total / $max', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(value: max == 0 ? 0 : total / max, minHeight: 10, color: const Color(0xFFFFB703), backgroundColor: Colors.white.withValues(alpha: 0.4)),
                  ),
                ),
              ]),
            ]),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: Text(Ib.t(context, 'journey'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          ),
        ),
        SliverList.builder(
          itemCount: IbLessons.all.length,
          itemBuilder: (_, i) => _node(IbLessons.all[i], i),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Wrap(spacing: 10, runSpacing: 10, children: [
              _soon(cs, 'w_soon1', Icons.auto_stories_rounded),
              _soon(cs, 'w_soon2', Icons.volunteer_activism_rounded),
              _soon(cs, 'w_soon3', Icons.favorite_rounded),
            ]),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
            child: Text(Ib.t(context, 'note'), textAlign: TextAlign.center, style: TextStyle(fontSize: 12, height: 1.5, color: cs.onSurface.withValues(alpha: 0.55))),
          ),
        ),
      ]),
    );
  }

  Widget _node(IbLesson l, int i) {
    final cs = Theme.of(context).colorScheme;
    final stars = _stars[l.id] ?? 0;
    final alignStart = i.isEven;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Align(
        alignment: alignStart ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
        child: FractionallySizedBox(
          widthFactor: 0.92,
          child: Material(
            color: cs.surface,
            elevation: 1.5,
            shadowColor: l.color.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(24),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => _open(l),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), border: Border.all(color: l.color.withValues(alpha: 0.35), width: 1.5)),
                child: Row(children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: l.color.withValues(alpha: 0.16)),
                    child: Icon(l.icon, color: l.color, size: 34),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(Ib.t(context, l.titleKey), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(Ib.t(context, l.descKey), style: TextStyle(fontSize: 13, color: cs.onSurface.withValues(alpha: 0.65))),
                      const SizedBox(height: 6),
                      Row(children: [
                        for (var s = 0; s < 3; s++) Icon(Icons.star_rounded, size: 22, color: s < stars ? const Color(0xFFFFB703) : Colors.grey.withValues(alpha: 0.35)),
                      ]),
                    ]),
                  ),
                  Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded, color: l.color),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _soon(ColorScheme cs, String key, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 18, color: cs.onSurface.withValues(alpha: 0.4)),
        const SizedBox(width: 6),
        Text(Ib.t(context, key), style: TextStyle(fontSize: 13, color: cs.onSurface.withValues(alpha: 0.5))),
        const SizedBox(width: 6),
        Icon(Icons.lock_outline_rounded, size: 14, color: cs.onSurface.withValues(alpha: 0.35)),
      ]),
    );
  }
}
