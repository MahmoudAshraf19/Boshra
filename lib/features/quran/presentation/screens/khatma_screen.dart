import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/khatma/khatma_plan.dart';
import '../../data/playback/reader_playback.dart';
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
        title: Text(AppLocalizations.of(context)!.khatmaPlanTitle),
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

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';
    final perDay = (QuranPages.total / _days).ceil();
    final presets = [
      ('days30', 30, l10n.khatmaPreset30Days),
      ('ramadan', 30, l10n.khatmaPresetRamadan),
      ('months3', 90, l10n.khatmaPreset3Months),
      ('custom', 0, l10n.khatmaPresetCustom),
    ];
    return ListView(padding: const EdgeInsets.all(20), children: [
      Icon(Icons.auto_stories_rounded, size: 56, color: cs.primary),
      const SizedBox(height: 12),
      Text(l10n.khatmaSetupHeadline,
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text(
          l10n.khatmaSetupSub,
          textAlign: TextAlign.center,
          style: TextStyle(color: cs.onSurfaceVariant)),
      const SizedBox(height: 20),
      for (final pr in presets)
        Card(
          margin: const EdgeInsets.only(bottom: 8),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: _preset == pr.$1 ? cs.primary : cs.outlineVariant, width: _preset == pr.$1 ? 2 : 1)),
          child: ListTile(
            title: Text(pr.$3, style: const TextStyle(fontWeight: FontWeight.w600)),
            trailing: _preset == pr.$1 ? Icon(Icons.check_circle, color: cs.primary) : null,
            onTap: () => setState(() {
              _preset = pr.$1;
              if (pr.$2 > 0) _days = pr.$2.toDouble();
            }),
          ),
        ),
      if (_preset == 'custom') ...[
        Slider(value: _days, min: 7, max: 365, divisions: 358, label: '${_days.round()}', onChanged: (v) => setState(() => _days = v)),
        Center(child: Text(l10n.khatmaDaysCount(AppLocaleUtils.formatDigits(_days.round(), lang)))),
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
                '${l10n.khatmaDailyWirdApprox(AppLocaleUtils.formatDigits(perDay, lang))} (${KhatmaPlan.juzText(perDay, ar)})',
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ]),
      ),
      const SizedBox(height: 12),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.event_rounded),
        title: Text(l10n.khatmaStartDate),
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
        title: Text(l10n.khatmaStartFromLast),
        subtitle: Text(l10n.khatmaStartFromLastSub),
        value: _fromLast,
        onChanged: (v) => setState(() => _fromLast = v),
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.khatmaRemindAfterFajr),
        value: _remind,
        onChanged: (v) => setState(() => _remind = v),
      ),
      if (_remind)
        Row(children: [
          Text(l10n.khatmaAfterFajrBy),
          const SizedBox(width: 8),
          DropdownButton<int>(
            value: _after,
            items: [for (final m in const [15, 30, 45, 60, 90, 120]) DropdownMenuItem(value: m, child: Text(l10n.radioSleepMinutes(AppLocaleUtils.formatDigits(m, lang))))],
            onChanged: (v) => setState(() => _after = v ?? 30),
          ),
        ]),
      const SizedBox(height: 16),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        icon: const Icon(Icons.play_arrow_rounded),
        label: Text(l10n.khatmaStartBtn),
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
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';
    final now = DateTime.now();
    final t = plan.today(now);
    final todayPages = t.toK - t.fromK;
    final streak = store.streak;

    String status;
    Color statusColor;
    if (t.notStarted) {
      status = l10n.khatmaStartsOn(plan.startDate);
      statusColor = cs.onSurfaceVariant;
    } else if (t.achieved) {
      status = t.ahead > 0
          ? l10n.khatmaAheadBy(AppLocaleUtils.formatDigits(t.ahead, lang))
          : l10n.khatmaTodayDone;
      statusColor = Colors.green;
    } else if (t.behind > 0) {
      status = l10n.khatmaBehindBy(AppLocaleUtils.formatDigits(t.behind, lang));
      statusColor = Colors.orange;
    } else {
      status = l10n.khatmaPagesLeft(AppLocaleUtils.formatDigits(t.remaining, lang));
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
              Text('${AppLocaleUtils.formatDigits((plan.progress * 100).floor(), lang)}%',
                  style: const TextStyle(fontSize: 38, fontWeight: FontWeight.bold)),
              Text(l10n.khatmaDayOfTotal(AppLocaleUtils.formatDigits(t.day, lang), AppLocaleUtils.formatDigits(plan.days, lang)),
                  style: TextStyle(color: cs.onSurfaceVariant)),
              Text(l10n.khatmaPagesProgress(AppLocaleUtils.formatDigits(plan.readPages, lang), AppLocaleUtils.formatDigits(plan.targetPages, lang)),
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
            Text(l10n.khatmaTodayWirdShort, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
                label: Text(l10n.continueReadingCardTitle),
                onPressed: () => openKhatmaReader(context),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              icon: const Icon(Icons.headphones_rounded),
              label: Text(l10n.listen),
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
                l10n.khatmaCatchUpNotice(
                  AppLocaleUtils.formatDigits(t.behind, lang),
                  AppLocaleUtils.formatDigits(t.remaining, lang),
                  AppLocaleUtils.formatDigits(extraPerDay, lang),
                ),
                style: const TextStyle(height: 1.5)),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                icon: const Icon(Icons.tune_rounded),
                label: Text(l10n.khatmaRespawnPlan),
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
            Expanded(child: Text(l10n.khatmaOverdueNotice)),
            TextButton(
                onPressed: () async {
                  await store.rebalance(DateTime.now(), days: 7);
                  await onChanged();
                },
                child: Text(l10n.yesAction)),
          ]),
        ),
      ],

      const SizedBox(height: 16),
      // streak
      Row(children: [
        Expanded(child: _Stat(icon: Icons.local_fire_department_rounded, color: Colors.deepOrange, value: AppLocaleUtils.formatDigits(streak, lang), label: l10n.tasbihDayStreak)),
        const SizedBox(width: 10),
        Expanded(child: _Stat(icon: Icons.emoji_events_rounded, color: const Color(0xFFDDA15E), value: AppLocaleUtils.formatDigits(store.bestStreak, lang), label: l10n.tasbihBestStreak)),
        const SizedBox(width: 10),
        Expanded(child: _Stat(icon: Icons.verified_rounded, color: cs.primary, value: AppLocaleUtils.formatDigits(store.completed, lang), label: l10n.khatmasWord)),
      ]),
      const SizedBox(height: 12),
      _WeekDots(store: store),

      const Divider(height: 36),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.khatmaRemindAfterFajr),
        value: store.remind.on,
        onChanged: (v) async {
          await store.setRemind(KhatmaRemind(on: v, afterFajrMin: store.remind.afterFajrMin));
          await onChanged();
        },
      ),
      if (store.remind.on)
        Row(children: [
          Text(l10n.khatmaAfterFajrBy),
          const SizedBox(width: 8),
          DropdownButton<int>(
            value: const [15, 30, 45, 60, 90, 120].contains(store.remind.afterFajrMin) ? store.remind.afterFajrMin : 30,
            items: [for (final m in const [15, 30, 45, 60, 90, 120]) DropdownMenuItem(value: m, child: Text(l10n.radioSleepMinutes(AppLocaleUtils.formatDigits(m, lang))))],
            onChanged: (v) async {
              await store.setRemind(KhatmaRemind(on: true, afterFajrMin: v ?? 30));
              await onChanged();
            },
          ),
        ]),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.khatmaLast10NightsTitle),
        subtitle: Text(l10n.khatmaLast10NightsSub),
        value: ramadan,
        onChanged: onRamadan,
      ),
      const SizedBox(height: 8),
      Row(children: [
        TextButton.icon(
          icon: const Icon(Icons.check_circle_outline),
          label: Text(l10n.khatmaFinishedBtn),
          onPressed: () async {
            await store.finishManually();
            await onChanged();
          },
        ),
        const Spacer(),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: cs.error),
          icon: const Icon(Icons.delete_outline),
          label: Text(l10n.khatmaDeletePlan),
          onPressed: () async {
            final ok = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(l10n.khatmaDeletePlan),
                content: Text(l10n.khatmaDeletePlanBody),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
                  FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.deleteAction)),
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
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('🎉', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 12),
          Text(l10n.khatmaAcceptedTitle,
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(l10n.readingStatsCompletedKhatmas(AppLocaleUtils.formatDigits(store.completed, lang)),
              style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text(l10n.khatmaDuaText,
              textAlign: TextAlign.center, style: const TextStyle(height: 1.6)),
          const SizedBox(height: 20),
          FilledButton.icon(
            icon: const Icon(Icons.refresh_rounded),
            label: Text(l10n.khatmaStartNewBtn),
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
