import 'package:flutter/material.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../data/hifz_achievements.dart';
import '../../data/hifz_messages.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_store.dart';
import '../widgets/hifz_widgets.dart';
import 'hifz_exam_screen.dart';
import 'hifz_goal_screen.dart';
import 'hifz_learn_screen.dart';
import 'hifz_map_screen.dart';
import 'hifz_review_screen.dart';
import 'hifz_settings_screen.dart';
import 'hifz_stats_screen.dart';

/// The memorisation dashboard: today's work, the goal, quick actions, weak spots, streak.
class HifzHomeScreen extends StatefulWidget {
  const HifzHomeScreen({super.key});

  @override
  State<HifzHomeScreen> createState() => _HifzHomeScreenState();
}

class _HifzHomeScreenState extends State<HifzHomeScreen> with WidgetsBindingObserver {
  final _store = HifzStore.instance;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _store.load().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed && mounted) setState(() {}); // a new day may have started
  }

  Future<void> _go(Widget w) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.qt('نظام الحفظ', 'Memorisation')),
        centerTitle: true,
        actions: [
          IconButton(tooltip: context.qt('الإعدادات', 'Settings'), icon: const Icon(Icons.tune_rounded), onPressed: () => _go(const HifzSettingsScreen())),
        ],
      ),
      body: !_ready ? const Center(child: CircularProgressIndicator()) : ListenableBuilder(listenable: _store, builder: (c, _) => _body(c)),
    );
  }

  Widget _body(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final due = _store.dueCount();
    final today = _store.today;
    final st = _store.goalStatus();
    final sug = _store.nextPortion();
    final mot = HifzMessages.motivationFor(DateTime.now());
    final verse = ar ? mot.$1 : mot.$2;
    final doneReviews = today.reviews;
    final reviewTotal = doneReviews + due;
    final reviewProgress = reviewTotal == 0 ? 1.0 : doneReviews / reviewTotal;
    final streak = _store.streak;
    final empty = _store.itemCount == 0;

    return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
      // ── hero: today
      HifzCard(
        padding: const EdgeInsets.all(18),
        child: Column(children: [
          Row(children: [
            HifzRing(
              value: reviewProgress,
              size: 104,
              stroke: 10,
              color: hifzGreen,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(qNum(due, ar), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                Text(context.qt('للمراجعة', 'to review'), style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
              ]),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.local_fire_department_rounded, color: Colors.deepOrange),
                  const SizedBox(width: 4),
                  Text('${qNum(streak, ar)} ${context.qt('يوم متتالي', 'day streak')}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ]),
                const SizedBox(height: 6),
                Text('${context.qt('اليوم', 'Today')}: ${hifzAyahsLabel(today.newAyahs, ar)} ${context.qt('جديدة', 'new')} · ${qNum(today.reviews, ar)} ${context.qt('مراجعة', 'reviews')}',
                    style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
                const SizedBox(height: 4),
                Text(
                    empty
                        ? context.qt('ابدأ رحلتك بأول مقطع 🌱', 'Begin your journey with a first portion 🌱')
                        : (due > 0
                            ? context.qt('راجع الآن قبل أن يتفلّت المحفوظ', 'Review now before it slips away')
                            : context.qt('أنجزت مراجعاتك — بارك الله فيك 🌟', 'Reviews done — barakallahu feek 🌟')),
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            if (due > 0)
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                  icon: const Icon(Icons.repeat_rounded),
                  label: Text(context.qt('ابدأ المراجعة', 'Start review')),
                  onPressed: () => _go(const HifzReviewScreen()),
                ),
              ),
            if (due > 0) const SizedBox(width: 8),
            Expanded(
              child: due > 0
                  ? OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                      icon: const Icon(Icons.add_rounded),
                      label: Text(context.qt('احفظ جديدًا', 'Learn new')),
                      onPressed: () => _go(const HifzLearnScreen()),
                    )
                  : FilledButton.icon(
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                      icon: const Icon(Icons.add_rounded),
                      label: Text(context.qt('احفظ جديدًا', 'Learn new')),
                      onPressed: () => _go(const HifzLearnScreen()),
                    ),
            ),
          ]),
        ]),
      ),
      const SizedBox(height: 10),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Text(verse, textAlign: TextAlign.center, style: TextStyle(fontSize: 12.5, height: 1.6, color: cs.onSurfaceVariant)),
      ),

      // ── goal
      HifzSectionTitle(context.qt('هدفك', 'Your goal')),
      if (st == null)
        HifzCard(
          color: hifzGold.withValues(alpha: 0.14),
          onTap: () => _go(const HifzGoalScreen()),
          child: Row(children: [
            const Icon(Icons.flag_rounded, color: hifzGold, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(context.qt('حدّد هدف حفظك', 'Set a memorisation goal'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(context.qt('اختر ما تريد حفظه والمدة، ونحسب لك وردك اليومي ونذكّرك به.', 'Pick what and by when — we work out your daily amount and remind you.'),
                    style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
              ]),
            ),
            const Icon(Icons.chevron_right_rounded),
          ]),
        )
      else
        _goalCard(context, st, sug),

      // ── quick actions
      HifzSectionTitle(context.qt('أدواتك', 'Tools')),
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.2,
        children: [
          _tile(Icons.quiz_rounded, context.qt('اختبار أسئلة', 'Quiz'), context.qt('اختبر حفظك', 'Test yourself'), () => _go(const HifzExamScreen())),
          _tile(Icons.record_voice_over_rounded, context.qt('اختبار شفهي', 'Oral exam'), context.qt('لمُسمِّع أو معلّم', 'For a teacher / parent'), () => _go(const HifzExamScreen(oral: true))),
          _tile(Icons.grid_view_rounded, context.qt('خريطة حفظي', 'My memorisation'), context.qt('السور والأجزاء', 'Surahs & juz'), () => _go(const HifzMapScreen())),
          _tile(Icons.emoji_events_rounded, context.qt('إنجازاتي', 'Achievements'), '${qNum(_store.unlocked.length, ar)} / ${qNum(hifzAchievements.length, ar)}', () => _go(const HifzStatsScreen())),
        ],
      ),

      // ── week
      HifzSectionTitle(context.qt('آخر ١٤ يومًا', 'Last 14 days')),
      HifzWeekStrip(dayOf: _store.dayOf),

      // ── weak spots
      if (_store.itemCount > 0) ...[
        HifzSectionTitle(context.qt('أضعف محفوظاتك', 'Your weakest portions'), trailing: TextButton(onPressed: () => _go(HifzReviewScreen(items: _store.weakest(8))), child: Text(context.qt('راجعها', 'Review them')))),
        for (final it in _store.weakest(3)) _weakTile(context, it),
      ],
    ]);
  }

  Widget _weakTile(BuildContext context, HifzItem it) {
    final ar = context.isAr;
    final v = it.strength(DateTime.now());
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: HifzCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        onTap: () => _go(HifzReviewScreen(items: [it])),
        child: Row(children: [
          HifzRing(value: v, size: 38, stroke: 4, color: hifzStrengthColor(v)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(hifzRangeLabel(it.surah, it.from, it.to, ar), style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(hifzStrengthLabel(v, ar), style: TextStyle(fontSize: 12, color: hifzStrengthColor(v))),
            ]),
          ),
          const Icon(Icons.chevron_right_rounded),
        ]),
      ),
    );
  }

  Widget _tile(IconData icon, String title, String sub, VoidCallback onTap) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          Icon(icon, color: cs.primary, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _goalCard(BuildContext context, HifzGoalStatus st, HifzSuggestion? sug) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final delta = st.delta;
    final todayNew = _store.today.newAyahs;
    final String status;
    final Color statusColor;
    if (st.finished) {
      status = context.qt('أتممت هدفك — الحمد لله 🎉', 'Goal complete — alhamdulillah 🎉');
      statusColor = hifzGreen;
    } else if (st.overdue) {
      status = context.qt('تجاوزت الموعد — عدّل الهدف أو مدّده', 'Past the deadline — adjust or extend the goal');
      statusColor = const Color(0xFFC0563B);
    } else if (delta >= 0) {
      status = context.qt('أنت في المسار — متقدّم بـ ${hifzAyahsLabel(delta, true)}', 'On track — ahead by ${hifzAyahsLabel(delta, false)}');
      statusColor = hifzGreen;
    } else {
      status = context.qt('متأخر ${hifzAyahsLabel(-delta, true)} — زد وردك قليلًا', 'Behind by ${hifzAyahsLabel(-delta, false)} — pick up the pace a little');
      statusColor = const Color(0xFFD08A2E);
    }
    return HifzCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          HifzRing(value: st.progress, size: 76, stroke: 8, color: hifzGreen, child: Text(hifzPercent(st.progress, ar), style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${qNum(st.done, ar)} / ${qNum(st.total, ar)} ${context.qt('آية', 'ayahs')}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 2),
              Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(height: 2),
              if (!st.finished)
                Text(
                    '${qNum(st.daysLeft, ar)} ${context.qt('يوم دراسة متبقٍّ', 'study days left')}${st.projectedFinish != null ? ' · ${context.qt('بوتيرتك تنتهي', 'at your pace')} ${hifzDateLabel(st.projectedFinish!, ar)}' : ''}',
                    style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
            ]),
          ),
        ]),
        if (!st.finished) ...[
          const Divider(height: 24),
          Row(children: [
            const Icon(Icons.today_rounded, size: 20, color: hifzGold),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                  st.restToday
                      ? context.qt('اليوم يوم راحة 🌿', 'Rest day today 🌿')
                      : context.qt('وردك اليوم: ${hifzAyahsLabel(st.perDay, true)} · أنجزت ${qNum(todayNew, true)}', 'Today: ${hifzAyahsLabel(st.perDay, false)} · done $todayNew'),
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            if (sug != null && !st.restToday)
              TextButton(
                onPressed: () => _go(const HifzLearnScreen()),
                child: Text(hifzRangeLabel(sug.surah, sug.from, sug.to, ar)),
              ),
          ]),
          if (!st.restToday && st.perDay > 0)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(value: (todayNew / st.perDay).clamp(0.0, 1.0).toDouble(), minHeight: 6, color: hifzGold, backgroundColor: hifzGold.withValues(alpha: 0.18)),
              ),
            ),
        ],
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(onPressed: () => _go(const HifzGoalScreen()), child: Text(context.qt('تعديل الهدف', 'Edit goal'))),
        ),
      ]),
    );
  }
}
