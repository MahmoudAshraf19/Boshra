import 'package:flutter/material.dart';
import '../../../quran/data/khatma/khatma_plan.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/presentation/screens/khatma_screen.dart';

/// Home card for the Quran khatma wird (the existing "Daily wird" card is for Azkar).
class QuranWirdCard extends StatefulWidget {
  const QuranWirdCard({super.key});

  @override
  State<QuranWirdCard> createState() => _QuranWirdCardState();
}

class _QuranWirdCardState extends State<QuranWirdCard> {
  final _store = KhatmaStore.instance;

  @override
  void initState() {
    super.initState();
    _store.load();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ar = context.isAr;

    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) {
        final p = _store.plan;
        void openDash() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const KhatmaScreen()));

        Widget shell(Widget child) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cs.primary.withValues(alpha: dark ? 0.12 : 0.07),
                borderRadius: BorderRadius.circular(20),
              ),
              child: child,
            );

        if (p == null || p.finished) {
          return shell(InkWell(
            onTap: openDash,
            child: Row(children: [
              Icon(Icons.auto_stories_rounded, color: cs.primary, size: 34),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p?.finished == true ? context.qt('تقبّل الله ختمتك 🎉', 'May Allah accept your khatma 🎉') : context.qt('ابدأ ختمتك', 'Start your khatma'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 2),
                  Text(context.qt('ورد يومي يناسب وقتك، ونتابع تقدّمك.', 'A daily wird that fits your time — we track your progress.'),
                      style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                ]),
              ),
              Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
            ]),
          ));
        }

        final t = p.today(DateTime.now());
        final pages = t.toK - t.fromK;
        final sub = t.notStarted
            ? context.qt('تبدأ في ${p.startDate}', 'Starts ${p.startDate}')
            : t.achieved
                ? context.qt('أتممت ورد اليوم ✓', 'Today’s wird done ✓')
                : context.qt('متبقي ${qNum(t.remaining, true)} صفحة', '${t.remaining} pages left');

        return shell(InkWell(
          onTap: openDash,
          child: Row(children: [
            SizedBox(
              width: 54,
              height: 54,
              child: Stack(alignment: Alignment.center, children: [
                CircularProgressIndicator(
                    value: p.progress, strokeWidth: 6, color: cs.primary, backgroundColor: cs.primary.withValues(alpha: 0.15)),
                Text('${(p.progress * 100).floor()}%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ]),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(context.qt('ورد القرآن اليوم', 'Today’s Quran wird'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 2),
                if (pages > 0) Text(p.pagesLabel(t.fromK, t.toK, ar), style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600)),
                Text(sub, style: TextStyle(fontSize: 12, color: t.achieved ? Colors.green : cs.onSurfaceVariant)),
              ]),
            ),
            if (_store.streak > 0) ...[
              const Icon(Icons.local_fire_department_rounded, color: Colors.deepOrange),
              Text(qNum(_store.streak, ar), style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
            ],
            FilledButton(
              style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 14), minimumSize: const Size(0, 40)),
              onPressed: () => openKhatmaReader(context),
              child: Text(context.qt('تابع', 'Read')),
            ),
          ]),
        ));
      },
    );
  }
}
