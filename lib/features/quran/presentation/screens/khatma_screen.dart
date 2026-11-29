import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../data/khatma/khatma_plan.dart';
import '../../data/playback/reader_playback.dart';
import '../../data/quran_i18n.dart';
import '../../data/quran_pages.dart';
import 'quran_screen.dart';

/// Opens the Mushaf where today's wird continues.
void openKhatmaReader(BuildContext context) {
  final p = KhatmaStore.instance.plan;
  if (p == null) return;
  final (s, a) = p.resumeAt;
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => QuranScreen(initialSurah: s, initialAyah: a)));
}

class KhatmaScreen extends StatefulWidget {
  const KhatmaScreen({super.key});

  @override
  State<KhatmaScreen> createState() => _KhatmaScreenState();
}

class _KhatmaScreenState extends State<KhatmaScreen> {
  final _store = KhatmaStore.instance;
  bool _ramadan = true;

  @override
  void initState() {
    super.initState();
    _store.load(fresh: true);
    KhatmaStore.ramadanNotify().then((v) {
      if (mounted) setState(() => _ramadan = v);
    });
  }

  Future<void> _resched() => NotificationCoordinator.instance.rescheduleAll(force: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.qt('خطة الختمة', 'Khatma plan')),
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: _store,
        builder: (context, _) {
          final p = _store.plan;
          if (p == null) return _Setup(onCreated: _resched);
          if (p.finished) return _Finished(store: _store);
          return _Dashboard(
            store: _store,
            plan: p,
            ramadan: _ramadan,
            onRamadan: (v) async {
              setState(() => _ramadan = v);
              await KhatmaStore.setRamadanNotify(v);
              await _resched();
            },
            onChanged: _resched,
          );
        },
      ),
    );
  }
}

// ───────────────────────────── setup ─────────────────────────────

class _Setup extends StatefulWidget {
  final Future<void> Function() onCreated;
  const _Setup({required this.onCreated});

  @override
  State<_Setup> createState() => _SetupState();
}

class _SetupState extends State<_Setup> {
  String _preset = 'days30';
  double _days = 30;
  DateTime _start = DateTime.now();
  bool _fromLast = false;
  bool _remind = true;
  int _after = 30;

  static const _presets = [
    ('days30', 30, 'ختمة في 30 يومًا', '30-day khatma'),
    ('ramadan', 30, 'ختمة رمضان', 'Ramadan khatma'),
    ('months3', 90, 'ختمة في 3 شهور', '3-month khatma'),
    ('custom', 0, 'مدة مخصصة', 'Custom length'),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final perDay = (QuranPages.total / _days).ceil();
    return ListView(padding: const EdgeInsets.all(20), children: [
      Icon(Icons.auto_stories_rounded, size: 56, color: cs.primary),
      const SizedBox(height: 12),
      Text(context.qt('ابدأ ختمتك بخطة تناسبك', 'Start a khatma that fits you'),
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text(
          context.qt('نوزّع المصحف (٦٠٤ صفحات) على الأيام، ونتابع تقدّمك تلقائيًا أثناء قراءتك.',
              'We spread the Mushaf (604 pages) over the days and track your progress as you read.'),
          textAlign: TextAlign.center,
          style: TextStyle(color: cs.onSurfaceVariant)),
      const SizedBox(height: 20),
      for (final pr in _presets)
        Card(
          margin: const EdgeInsets.only(bottom: 8),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: _preset == pr.$1 ? cs.primary : cs.outlineVariant, width: _preset == pr.$1 ? 2 : 1)),
          child: ListTile(
            title: Text(ar ? pr.$3 : pr.$4, style: const TextStyle(fontWeight: FontWeight.w600)),
            trailing: _preset == pr.$1 ? Icon(Icons.check_circle, color: cs.primary) : null,
            onTap: () => setState(() {
              _preset = pr.$1;
              if (pr.$2 > 0) _days = pr.$2.toDouble();
            }),
          ),
        ),
      if (_preset == 'custom') ...[
        Slider(value: _days, min: 7, max: 365, divisions: 358, label: '${_days.round()}', onChanged: (v) => setState(() => _days = v)),
        Center(child: Text(context.qt('${qNum(_days.round(), true)} يومًا', '${_days.round()} days'))),
      ],
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          Icon(Icons.auto_graph_rounded, color: cs.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
                context.qt('وردك اليومي ≈ ${qNum(perDay, true)} صفحة (${KhatmaPlan.juzText(perDay, true)})',
                    'Your daily wird ≈ $perDay pages (${KhatmaPlan.juzText(perDay, false)})'),
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ]),
      ),
      const SizedBox(height: 12),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.event_rounded),
        title: Text(context.qt('تاريخ البداية', 'Start date')),
        subtitle: Text('${_start.year}-${_start.month.toString().padLeft(2, '0')}-${_start.day.toString().padLeft(2, '0')}'),
        trailing: const Icon(Icons.edit_calendar_rounded),
        onTap: () async {
          final d = await showDatePicker(
              context: context,
              initialDate: _start,
              firstDate: DateTime.now().subtract(const Duration(days: 1)),
              lastDate: DateTime.now().add(const Duration(days: 400)));
          if (d != null) setState(() => _start = d);
        },
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.qt('البدء من حيث توقفت', 'Start from where I stopped')),
        subtitle: Text(context.qt('وإلا نبدأ من أول المصحف.', 'Otherwise we start from the beginning.')),
        value: _fromLast,
        onChanged: (v) => setState(() => _fromLast = v),
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.qt('ذكّرني بالورد بعد الفجر', 'Remind me after Fajr')),
        value: _remind,
        onChanged: (v) => setState(() => _remind = v),
      ),
      if (_remind)
        Row(children: [
          Text(context.qt('بعد الفجر بـ', 'After Fajr by')),
          const SizedBox(width: 8),
          DropdownButton<int>(
            value: _after,
            items: [for (final m in const [15, 30, 45, 60, 90, 120]) DropdownMenuItem(value: m, child: Text(context.qt('${qNum(m, true)} دقيقة', '$m min')))],
            onChanged: (v) => setState(() => _after = v ?? 30),
          ),
        ]),
      const SizedBox(height: 16),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        icon: const Icon(Icons.play_arrow_rounded),
        label: Text(context.qt('ابدأ الختمة', 'Start khatma')),
        onPressed: () async {
          var startPage = 1;
          if (_fromLast) {
            // use the page of the last read position
            final lastPage = await _lastReadPage();
            if (lastPage != null) startPage = lastPage;
          }
          await KhatmaStore.instance.create(
              preset: _preset,
              days: _days.round(),
              start: _start,
              startPage: startPage,
              remind0: KhatmaRemind(on: _remind, afterFajrMin: _after));
          await widget.onCreated();
        },
      ),
    ]);
  }

  Future<int?> _lastReadPage() async {
    try {
      final (s, a) = (await _readLast()) ?? (0, 0);
      if (s == 0) return null;
      return QuranPages.pageOf(s, a);
    } catch (_) {
      return null;
    }
  }

  Future<(int, int)?> _readLast() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getInt('last_read_surah');
    final a = prefs.getInt('last_read_ayah');
    if (s == null || a == null) return null;
    return (s, a);
  }
}

// ───────────────────────────── dashboard ─────────────────────────────

class _Dashboard extends StatelessWidget {
  final KhatmaStore store;
  final KhatmaPlan plan;
  final bool ramadan;
  final ValueChanged<bool> onRamadan;
  final Future<void> Function() onChanged;
  const _Dashboard({
    required this.store,
    required this.plan,
    required this.ramadan,
    required this.onRamadan,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final now = DateTime.now();
    final t = plan.today(now);
    final todayPages = t.toK - t.fromK;
    final streak = store.streak;

    String status;
    Color statusColor;
    if (t.notStarted) {
      status = context.qt('تبدأ الخطة في ${plan.startDate}', 'The plan starts on ${plan.startDate}');
      statusColor = cs.onSurfaceVariant;
    } else if (t.achieved) {
      status = t.ahead > 0
          ? context.qt('ما شاء الله! سبقت الخطة بـ ${qNum(t.ahead, true)} صفحة', 'Ahead of plan by ${t.ahead} pages')
          : context.qt('أتممت ورد اليوم ✓', 'Today’s wird is done ✓');
      statusColor = Colors.green;
    } else if (t.behind > 0) {
      status = context.qt('متأخر ${qNum(t.behind, true)} صفحة عن الخطة', 'Behind by ${t.behind} pages');
      statusColor = Colors.orange;
    } else {
      status = context.qt('متبقي اليوم ${qNum(t.remaining, true)} صفحة', '${t.remaining} pages left today');
      statusColor = cs.primary;
    }

    final daysLeft = (plan.days - t.day + 1).clamp(1, 1000);
    final extraPerDay = ((plan.targetPages - plan.readPages) / daysLeft).ceil();

    return ListView(padding: const EdgeInsets.all(20), children: [
      // progress ring
      Center(
        child: SizedBox(
          width: 190,
          height: 190,
          child: Stack(alignment: Alignment.center, children: [
            CustomPaint(size: const Size(190, 190), painter: _Ring(plan.progress, cs.primary, cs.primary.withValues(alpha: 0.12))),
            Column(mainAxisSize: MainAxisSize.min, children: [
              Text('${qNum((plan.progress * 100).floor(), ar)}%',
                  style: const TextStyle(fontSize: 38, fontWeight: FontWeight.bold)),
              Text(context.qt('اليوم ${qNum(t.day, true)} من ${qNum(plan.days, true)}', 'Day ${t.day} of ${plan.days}'),
                  style: TextStyle(color: cs.onSurfaceVariant)),
              Text(context.qt('${qNum(plan.readPages, true)} / ${qNum(plan.targetPages, true)} صفحة', '${plan.readPages} / ${plan.targetPages} pages'),
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
            ]),
          ]),
        ),
      ),
      const SizedBox(height: 16),
      // today's wird
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: cs.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.today_rounded, color: cs.primary),
            const SizedBox(width: 8),
            Text(context.qt('ورد اليوم', 'Today’s wird'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Spacer(),
            Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.w600, fontSize: 12)),
          ]),
          const SizedBox(height: 10),
          if (todayPages > 0) ...[
            Text('${plan.pagesLabel(t.fromK, t.toK, ar)}  ·  ${KhatmaPlan.juzText(todayPages, ar)}',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: cs.primary)),
            const SizedBox(height: 4),
            Text(plan.rangeLabel(t.fromK, t.toK, ar), style: TextStyle(color: cs.onSurfaceVariant)),
          ],
          const SizedBox(height: 14),
          Row(children: [
            Expanded(
              child: FilledButton.icon(
                icon: const Icon(Icons.menu_book_rounded),
                label: Text(context.qt('تابع القراءة', 'Continue reading')),
                onPressed: () => openKhatmaReader(context),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              icon: const Icon(Icons.headphones_rounded),
              label: Text(context.qt('استمع', 'Listen')),
              onPressed: () async {
                final (s, a) = plan.resumeAt;
                await ReaderPlayback.instance.playFrom(s, a, arabic: ar);
                if (context.mounted) openKhatmaReader(context);
              },
            ),
          ]),
        ]),
      ),

      // catch-up
      if (t.behind > 0 && !t.notStarted) ...[
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
                context.qt(
                    'فاتك ${qNum(t.behind, true)} صفحة. اقرأ ${qNum(t.remaining, true)} صفحة اليوم لتلحق بالخطة، أو وزّعها على باقي الأيام (${qNum(extraPerDay, true)} صفحة يوميًا).',
                    'You missed ${t.behind} pages. Read ${t.remaining} today to catch up, or spread them over the remaining days ($extraPerDay pages a day).'),
                style: const TextStyle(height: 1.5)),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                icon: const Icon(Icons.tune_rounded),
                label: Text(context.qt('أعد توزيع الخطة', 'Re-spread the plan')),
                onPressed: () async {
                  await store.rebalance(DateTime.now());
                  await onChanged();
                },
              ),
            ),
          ]),
        ),
      ],
      if (t.overdue) ...[
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            Expanded(child: Text(context.qt('انتهت مدة الخطة وما زال هناك صفحات. نكمل بخطة جديدة على ٧ أيام؟', 'The plan period ended with pages left. Continue with a new 7-day plan?'))),
            TextButton(
                onPressed: () async {
                  await store.rebalance(DateTime.now(), days: 7);
                  await onChanged();
                },
                child: Text(context.qt('نعم', 'Yes'))),
          ]),
        ),
      ],

      const SizedBox(height: 16),
      // streak
      Row(children: [
        Expanded(child: _Stat(icon: Icons.local_fire_department_rounded, color: Colors.deepOrange, value: qNum(streak, ar), label: context.qt('أيام متتالية', 'Day streak'))),
        const SizedBox(width: 10),
        Expanded(child: _Stat(icon: Icons.emoji_events_rounded, color: const Color(0xFFDDA15E), value: qNum(store.bestStreak, ar), label: context.qt('أفضل سلسلة', 'Best streak'))),
        const SizedBox(width: 10),
        Expanded(child: _Stat(icon: Icons.verified_rounded, color: cs.primary, value: qNum(store.completed, ar), label: context.qt('ختمات', 'Khatmas'))),
      ]),
      const SizedBox(height: 12),
      _WeekDots(store: store),

      const Divider(height: 36),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.qt('تذكير الورد بعد الفجر', 'Wird reminder after Fajr')),
        value: store.remind.on,
        onChanged: (v) async {
          await store.setRemind(KhatmaRemind(on: v, afterFajrMin: store.remind.afterFajrMin));
          await onChanged();
        },
      ),
      if (store.remind.on)
        Row(children: [
          Text(context.qt('بعد الفجر بـ', 'After Fajr by')),
          const SizedBox(width: 8),
          DropdownButton<int>(
            value: const [15, 30, 45, 60, 90, 120].contains(store.remind.afterFajrMin) ? store.remind.afterFajrMin : 30,
            items: [for (final m in const [15, 30, 45, 60, 90, 120]) DropdownMenuItem(value: m, child: Text(context.qt('${qNum(m, true)} دقيقة', '$m min')))],
            onChanged: (v) async {
              await store.setRemind(KhatmaRemind(on: true, afterFajrMin: v ?? 30));
              await onChanged();
            },
          ),
        ]),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.qt('تذكير ليالي العشر الأواخر من رمضان', 'Last ten nights of Ramadan reminder')),
        subtitle: Text(context.qt('إشعار كل ليلة بعد العشاء، مع تمييز الليالي الوتر.', 'A notification each night after Isha, highlighting the odd nights.')),
        value: ramadan,
        onChanged: onRamadan,
      ),
      const SizedBox(height: 8),
      Row(children: [
        TextButton.icon(
          icon: const Icon(Icons.check_circle_outline),
          label: Text(context.qt('أتممت الختمة', 'I finished it')),
          onPressed: () async {
            await store.finishManually();
            await onChanged();
          },
        ),
        const Spacer(),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: cs.error),
          icon: const Icon(Icons.delete_outline),
          label: Text(context.qt('حذف الخطة', 'Delete plan')),
          onPressed: () async {
            final ok = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(ctx.qt('حذف الخطة؟', 'Delete the plan?')),
                content: Text(ctx.qt('سيتم حذف تقدّمك في هذه الخطة.', 'Your progress in this plan will be removed.')),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(ctx.qt('إلغاء', 'Cancel'))),
                  FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(ctx.qt('حذف', 'Delete'))),
                ],
              ),
            );
            if (ok == true) {
              await store.deletePlan();
              await onChanged();
            }
          },
        ),
      ]),
    ]);
  }
}

class _Finished extends StatelessWidget {
  final KhatmaStore store;
  const _Finished({required this.store});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('🎉', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 12),
          Text(context.qt('تقبّل الله منك ختمتك', 'May Allah accept your khatma'),
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(context.qt('ختمات مكتملة: ${qNum(store.completed, true)}', 'Completed khatmas: ${store.completed}'),
              style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text(context.qt('اللهم ارحمني بالقرآن واجعله لي إمامًا ونورًا وهدًى ورحمة.', 'O Allah, have mercy on me through the Quran, and make it a guide, a light, and a mercy for me.'),
              textAlign: TextAlign.center, style: const TextStyle(height: 1.6)),
          const SizedBox(height: 20),
          FilledButton.icon(
            icon: const Icon(Icons.refresh_rounded),
            label: Text(context.qt('ابدأ ختمة جديدة', 'Start a new khatma')),
            onPressed: store.deletePlan,
          ),
        ]),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;
  const _Stat({required this.icon, required this.color, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(16)),
      child: Column(children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
      ]),
    );
  }
}

/// Last 7 days: filled dot = daily goal reached.
class _WeekDots extends StatelessWidget {
  final KhatmaStore store;
  const _WeekDots({required this.store});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final now = DateTime.now();
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      for (var i = 6; i >= 0; i--)
        Builder(builder: (_) {
          final d = now.subtract(Duration(days: i));
          final done = store.achieved.contains(KhatmaPlan.keyOf(d));
          return Column(children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? cs.primary : Colors.transparent,
                border: Border.all(color: done ? cs.primary : cs.outlineVariant, width: 2),
              ),
              child: done ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
            ),
            const SizedBox(height: 4),
            Text('${d.day}', style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
          ]);
        }),
    ]);
  }
}

class _Ring extends CustomPainter {
  final double progress;
  final Color color;
  final Color track;
  _Ring(this.progress, this.color, this.track);

  @override
  void paint(Canvas c, Size s) {
    final r = Rect.fromCircle(center: s.center(Offset.zero), radius: s.width / 2 - 10);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..color = track;
    c.drawArc(r, 0, math.pi * 2, false, base);
    base.color = color;
    c.drawArc(r, -math.pi / 2, math.pi * 2 * progress, false, base);
  }

  @override
  bool shouldRepaint(covariant _Ring o) => o.progress != progress || o.color != color;
}
