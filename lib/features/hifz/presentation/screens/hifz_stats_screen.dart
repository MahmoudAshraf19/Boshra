import 'package:flutter/material.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../data/hifz_achievements.dart';
import '../../data/hifz_messages.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_store.dart';
import '../widgets/hifz_widgets.dart';

/// Progress numbers, the last 30 days, exam history and badges.
class HifzStatsScreen extends StatefulWidget {
  const HifzStatsScreen({super.key});

  @override
  State<HifzStatsScreen> createState() => _HifzStatsScreenState();
}

class _HifzStatsScreenState extends State<HifzStatsScreen> {
  final _store = HifzStore.instance;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _store.load().then((_) async {
      await _store.checkAchievements();
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.qt('إحصائيات وإنجازات', 'Stats & achievements')), centerTitle: true),
      body: !_ready ? const Center(child: CircularProgressIndicator()) : _body(context),
    );
  }

  Widget _body(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final t = HifzDates.today();
    final last30 = [for (var i = 29; i >= 0; i--) _store.dayOf(HifzDates.addDays(t, -i))];
    final maxV = last30.fold<int>(1, (m, d) => d.reviewAyahs + d.newAyahs > m ? d.reviewAyahs + d.newAyahs : m);
    final week = _store.newAyahsInLastDays(7);

    return ListView(padding: const EdgeInsets.all(16), children: [
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 2.4,
        children: [
          HifzStat(Icons.menu_book_rounded, hifzGreen, qNum(_store.memorizedAyahs, ar), context.qt('آية محفوظة', 'Ayahs memorised')),
          HifzStat(Icons.speed_rounded, hifzStrengthColor(_store.averageStrength), hifzPercent(_store.averageStrength, ar), context.qt('قوة الحفظ', 'Strength')),
          HifzStat(Icons.local_fire_department_rounded, Colors.deepOrange, qNum(_store.streak, ar), context.qt('أيام متتالية', 'Current streak')),
          HifzStat(Icons.whatshot_rounded, hifzGold, qNum(_store.bestStreak, ar), context.qt('أفضل سلسلة', 'Best streak')),
          HifzStat(Icons.repeat_rounded, cs.primary, qNum(_store.totalReviews, ar), context.qt('مراجعات', 'Reviews done')),
          HifzStat(Icons.trending_up_rounded, hifzGreen, qNum(week, ar), context.qt('آيات هذا الأسبوع', 'New ayahs this week')),
          HifzStat(Icons.timer_rounded, cs.primary, hifzMinutes(_store.totalSecondsSpent, ar), context.qt('إجمالي الوقت', 'Total time')),
          HifzStat(Icons.quiz_rounded, hifzGold, _store.exams.isEmpty ? '—' : '${qNum(_store.examAverage.round(), ar)}%', context.qt('متوسط الاختبارات', 'Exam average')),
        ],
      ),
      HifzSectionTitle(context.qt('آخر ٣٠ يومًا', 'Last 30 days')),
      HifzCard(
        child: SizedBox(
          height: 110,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (final d in last30)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                    Container(
                      height: d.active ? 6 + 94 * ((d.reviewAyahs + d.newAyahs) / maxV) : 4,
                      decoration: BoxDecoration(
                        color: d.active ? (d.newAyahs > 0 ? hifzGold : hifzGreen) : cs.onSurface.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ]),
                ),
              ),
          ]),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(children: [
          const Icon(Icons.square_rounded, size: 12, color: hifzGold),
          Text(' ${context.qt('حفظ جديد', 'New')}   ', style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
          const Icon(Icons.square_rounded, size: 12, color: hifzGreen),
          Text(' ${context.qt('مراجعة', 'Review')}', style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
        ]),
      ),
      if (_store.exams.isNotEmpty) ...[
        HifzSectionTitle(context.qt('الاختبارات', 'Exams')),
        for (final e in _store.exams.reversed.take(8))
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: hifzStrengthColor(e.percent / 100).withValues(alpha: 0.18),
              child: Text(qNum(e.percent.round(), ar), style: TextStyle(fontWeight: FontWeight.bold, color: hifzStrengthColor(e.percent / 100))),
            ),
            title: Text('${e.kind == 'oral' ? context.qt('شفهي', 'Oral') : context.qt('أسئلة', 'Quiz')} · ${e.scope}'),
            subtitle: Text(hifzDateLabel(DateTime.fromMillisecondsSinceEpoch(e.ms), ar)),
            trailing: Text(HifzMessages.examGrade(e.percent, ar)),
          ),
      ],
      HifzSectionTitle(context.qt('الإنجازات', 'Achievements'), trailing: Text('${qNum(_store.unlocked.length, ar)} / ${qNum(hifzAchievements.length, ar)}', style: TextStyle(color: cs.onSurfaceVariant))),
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.95,
        children: [
          for (final a in hifzAchievements)
            _Badge(a: a, unlocked: _store.unlocked.containsKey(a.id), ar: ar),
        ],
      ),
    ]);
  }
}

class _Badge extends StatelessWidget {
  final HifzAchievement a;
  final bool unlocked;
  final bool ar;
  const _Badge({required this.a, required this.unlocked, required this.ar});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final c = unlocked ? hifzGold : cs.onSurface.withValues(alpha: 0.3);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => showDialog<void>(
        context: context,
        builder: (d) => AlertDialog(
          title: Text(ar ? a.ar : a.en),
          content: Text(ar ? a.descAr : a.descEn),
          actions: [TextButton(onPressed: () => Navigator.pop(d), child: Text(ar ? 'حسنًا' : 'OK'))],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: c.withValues(alpha: unlocked ? 0.16 : 0.07), borderRadius: BorderRadius.circular(16)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(unlocked ? a.icon : Icons.lock_outline_rounded, size: 30, color: c),
          const SizedBox(height: 6),
          Text(ar ? a.ar : a.en, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: unlocked ? null : cs.onSurfaceVariant)),
        ]),
      ),
    );
  }
}
