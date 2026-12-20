import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/tasbih_data.dart';
import '../../data/tasbih_store.dart';
import '../widgets/tasbih_share_card.dart';
import '../widgets/tasbih_sheets.dart';

/// Lifetime total, streaks, the last week, a 12-week heat-map, a per-dhikr breakdown and badges.
/// Everything is computed from the counts on the device.
class TasbihStatsScreen extends StatefulWidget {
  const TasbihStatsScreen({super.key});

  @override
  State<TasbihStatsScreen> createState() => _TasbihStatsScreenState();
}

class _TasbihStatsScreenState extends State<TasbihStatsScreen> {
  final _s = TasbihStore.I;
  bool _ready = false;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String get _lang => Localizations.localeOf(context).languageCode;
  AppLocalizations get _l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    _s.load().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final th = tsbThemeById(_s.themeId);
    return Scaffold(
      backgroundColor: th.bg2,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: th.ink,
        title: Text(_l10n.tasbihStatsTitle, style: TextStyle(color: th.ink, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: _l10n.shareAchievementTip,
            icon: const Icon(Icons.ios_share_rounded),
            onPressed: !_ready ? null : () => TasbihShare.today(context, ar: _ar),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [th.bg1, th.bg2])),
        child: !_ready
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                children: [
                  _hero(th),
                  const SizedBox(height: 14),
                  _tiles(th),
                  const SizedBox(height: 18),
                  _title(th, _l10n.tasbihLast7Days),
                  _week(th),
                  const SizedBox(height: 18),
                  _title(th, _l10n.tasbihLast12Weeks),
                  _heat(th),
                  const SizedBox(height: 18),
                  _title(th, _l10n.tasbihByDhikr),
                  _byDhikr(th),
                  const SizedBox(height: 18),
                  _nextReward(th),
                  _title(th, '${_l10n.tasbihYourBadges}  ·  ${AppLocaleUtils.formatDigits(_s.earnedCount, _lang)} / ${AppLocaleUtils.formatDigits(kTsbBadges.length, _lang)}'),
                  _badges(th),
                ],
              ),
      ),
    );
  }

  Widget _title(TsbTheme th, String t) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(t, style: TextStyle(color: th.ink, fontSize: 16.5, fontWeight: FontWeight.bold)),
      );

  BoxDecoration _card(TsbTheme th) => BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      );

  // ------------------------------------------------------------------ hero

  Widget _hero(TsbTheme th) {
    final total = _s.lifetimeTotal;
    final next = TasbihStore.nextMilestone(total);
    var prev = 0;
    for (final m in kTsbMilestones) {
      if (m <= total) prev = m;
    }
    final frac = next == null ? 1.0 : ((total - prev) / (next - prev)).clamp(0.0, 1.0).toDouble();
    final numFont = _ar ? 'IBMPlexSansArabic' : null;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(colors: [th.glow.withValues(alpha: 0.28), th.glow.withValues(alpha: 0.06)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        border: Border.all(color: th.glow.withValues(alpha: 0.45)),
      ),
      child: Column(children: [
        if (_s.titleBadge != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(color: th.glow.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14), border: Border.all(color: th.glow.withValues(alpha: 0.6))),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.workspace_premium_rounded, size: 16, color: th.glow),
              const SizedBox(width: 6),
              Flexible(child: Text('${_l10n.tasbihTitlePrefix}: ${_s.titleBadge!.title(_ar)}', style: TextStyle(color: th.ink, fontSize: 13, fontWeight: FontWeight.w700))),
            ]),
          ),
          const SizedBox(height: 8),
        ],
        Text(_l10n.tasbihAllTimeTitle, style: TextStyle(color: th.ink.withValues(alpha: 0.75), fontSize: 14)),
        const SizedBox(height: 4),
        TweenAnimationBuilder<int>(
          tween: IntTween(begin: 0, end: total),
          duration: const Duration(milliseconds: 1100),
          curve: Curves.easeOutCubic,
          builder: (_, v, __) => Text(
            tsbNum(v, _ar),
            style: TextStyle(color: th.ink, fontSize: 58, fontWeight: FontWeight.bold, fontFamily: numFont, height: 1.15, shadows: [Shadow(color: th.glow.withValues(alpha: 0.5), blurRadius: 24)]),
          ),
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(children: [
            Container(height: 10, color: Colors.white.withValues(alpha: 0.10)),
            FractionallySizedBox(
              widthFactor: frac,
              alignment: AlignmentDirectional.centerStart,
              child: Container(height: 10, color: th.glow),
            ),
          ]),
        ),
        const SizedBox(height: 8),
        Text(
          next == null
              ? _l10n.tasbihAllMilestonesPassed
              : _l10n.tasbihToReachNext(
                  AppLocaleUtils.formatDigits(next - total, _lang),
                  AppLocaleUtils.formatDigits(next, _lang),
                ),
          style: TextStyle(color: th.ink.withValues(alpha: 0.75), fontSize: 13),
        ),
      ]),
    );
  }

  // ------------------------------------------------------------------ tiles

  Widget _tiles(TsbTheme th) {
    final week = _s.lastDays(7).fold<int>(0, (a, b) => a + b);
    final items = <(IconData, String, String)>[
      (Icons.today_rounded, AppLocaleUtils.formatDigits(_s.today, _lang), _l10n.todayLabel),
      (Icons.date_range_rounded, AppLocaleUtils.formatDigits(week, _lang), _l10n.tasbihThisWeek),
      (Icons.local_fire_department_rounded, AppLocaleUtils.formatDigits(_s.streak, _lang), _l10n.tasbihDayStreak),
      (Icons.whatshot_rounded, AppLocaleUtils.formatDigits(_s.bestStreak, _lang), _l10n.tasbihBestStreak),
      (Icons.repeat_rounded, AppLocaleUtils.formatDigits(_s.totalRounds, _lang), _l10n.tasbihRoundsLabel),
      (Icons.emoji_events_rounded, AppLocaleUtils.formatDigits(_s.bestDay, _lang), _l10n.tasbihBestDay),
      (Icons.flag_rounded, AppLocaleUtils.formatDigits(_s.goalDays.length, _lang), _l10n.tasbihGoalsReached),
      (Icons.favorite_rounded, AppLocaleUtils.formatDigits(_s.lifetime['salawat'] ?? 0, _lang), _l10n.tasbihSalawatLabel),
      (Icons.military_tech_rounded, '${AppLocaleUtils.formatDigits(_s.earnedCount, _lang)}/${AppLocaleUtils.formatDigits(kTsbBadges.length, _lang)}', _l10n.tasbihBadgesLabel),
    ];
    return LayoutBuilder(builder: (ctx, c) {
      final w = (c.maxWidth - 20) / 3;
      return Wrap(spacing: 10, runSpacing: 10, children: [
        for (final it in items)
          Container(
            width: w,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            decoration: _card(th),
            child: Column(children: [
              Icon(it.$1, color: th.glow, size: 22),
              const SizedBox(height: 6),
              FittedBox(fit: BoxFit.scaleDown, child: Text(it.$2, style: TextStyle(color: th.ink, fontSize: 21, fontWeight: FontWeight.bold, fontFamily: _ar ? 'IBMPlexSansArabic' : null))),
              const SizedBox(height: 2),
              Text(it.$3, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: th.ink.withValues(alpha: 0.65), fontSize: 11.5)),
            ]),
          ),
      ]);
    });
  }

  // ------------------------------------------------------------------ week bars

  Widget _week(TsbTheme th) {
    final days = _s.lastDays(7);
    final peak = days.fold<int>(0, (a, b) => a > b ? a : b);
    final now = DateTime.now();
    const arD = ['الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];
    const enD = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const barMax = 110.0;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 12),
      decoration: _card(th),
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (var i = 0; i < 7; i++)
          Expanded(
            child: Builder(builder: (_) {
              final date = DateTime(now.year, now.month, now.day - (6 - i));
              final v = days[i];
              final h = peak == 0 ? 4.0 : (v / peak * barMax).clamp(4.0, barMax).toDouble();
              final isToday = i == 6;
              final reached = v >= _s.goal;
              return Column(mainAxisSize: MainAxisSize.min, children: [
                Text(v == 0 ? '' : tsbNum(v, _ar), style: TextStyle(color: th.ink.withValues(alpha: 0.7), fontSize: 10.5)),
                const SizedBox(height: 4),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: h),
                  duration: Duration(milliseconds: 500 + i * 70),
                  curve: Curves.easeOutBack,
                  builder: (_, hh, __) => Container(
                    width: 20,
                    height: hh < 0 ? 0 : hh,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: v == 0 ? [Colors.white12, Colors.white12] : [th.base, reached ? th.light : th.glow],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    (_ar ? arD : enD)[date.weekday - 1],
                    style: TextStyle(color: isToday ? th.glow : th.ink.withValues(alpha: 0.6), fontSize: 11, fontWeight: isToday ? FontWeight.bold : FontWeight.normal),
                  ),
                ),
              ]);
            }),
          ),
      ]),
    );
  }

  // ------------------------------------------------------------------ heat map

  Widget _heat(TsbTheme th) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // weeks start on Saturday; the last column is the current week
    final todayIdx = (today.weekday + 1) % 7; // Sat 0 … Fri 6
    final start = DateTime(today.year, today.month, today.day - todayIdx - 11 * 7);
    Color level(int v) {
      if (v <= 0) return Colors.white.withValues(alpha: 0.07);
      final g = _s.goal;
      if (v >= g) return th.light;
      if (v >= g / 2) return th.glow;
      if (v >= g / 4) return Color.lerp(th.glow, th.base, 0.45)!;
      return Color.lerp(th.glow, th.dark, 0.6)!;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _card(th),
      child: LayoutBuilder(builder: (ctx, c) {
        const gap = 4.0;
        final cell = ((c.maxWidth - gap * 11) / 12).clamp(8.0, 40.0).toDouble();
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var col = 0; col < 12; col++)
                Column(children: [
                  for (var row = 0; row < 7; row++)
                    Builder(builder: (_) {
                      final date = DateTime(start.year, start.month, start.day + col * 7 + row);
                      final future = date.isAfter(today);
                      return Container(
                        width: cell,
                        height: cell,
                        margin: EdgeInsets.only(bottom: row == 6 ? 0 : gap),
                        decoration: BoxDecoration(
                          color: future ? Colors.transparent : level(_s.dayTotal(date)),
                          borderRadius: BorderRadius.circular(cell * 0.28),
                          border: date == today ? Border.all(color: th.glow, width: 1.4) : null,
                        ),
                      );
                    }),
                ]),
            ],
          ),
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            Text(_l10n.tasbihLessLabel, style: TextStyle(color: th.ink.withValues(alpha: 0.55), fontSize: 11)),
            const SizedBox(width: 6),
            for (final v in [0, 1, (_s.goal / 4).ceil(), (_s.goal / 2).ceil(), _s.goal])
              Container(
                width: 14,
                height: 14,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(color: level(v), borderRadius: BorderRadius.circular(4)),
              ),
            const SizedBox(width: 6),
            Text(_l10n.tasbihMoreLabel, style: TextStyle(color: th.ink.withValues(alpha: 0.55), fontSize: 11)),
          ]),
        ]);
      }),
    );
  }

  // ------------------------------------------------------------------ per dhikr

  Widget _byDhikr(TsbTheme th) {
    final entries = _s.lifetime.entries.where((e) => e.value > 0).toList()..sort((a, b) => b.value.compareTo(a.value));
    if (entries.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: _card(th),
        child: Text(_l10n.tasbihEmptyStats, style: TextStyle(color: th.ink.withValues(alpha: 0.7))),
      );
    }
    final peak = entries.first.value;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _card(th),
      child: Column(children: [
        for (final e in entries.take(10))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(
                  child: Text(
                    _nameOf(e.key),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: th.ink, fontFamily: _isKnown(e.key) ? 'AmiriQuran' : null, fontSize: _isKnown(e.key) ? 17 : 14),
                  ),
                ),
                Text(tsbNum(e.value, _ar), style: TextStyle(color: th.glow, fontWeight: FontWeight.bold, fontFamily: _ar ? 'IBMPlexSansArabic' : null)),
              ]),
              const SizedBox(height: 5),
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Stack(children: [
                  Container(height: 6, color: Colors.white.withValues(alpha: 0.08)),
                  FractionallySizedBox(
                    widthFactor: e.value / peak,
                    alignment: AlignmentDirectional.centerStart,
                    child: Container(height: 6, color: Color.lerp(th.base, th.glow, 0.7)),
                  ),
                ]),
              ),
            ]),
          ),
      ]),
    );
  }

  bool _isKnown(String id) => _s.all.any((d) => d.id == id);

  String _nameOf(String id) => _isKnown(id) ? _s.byId(id).ar : _l10n.tasbihOtherAdhkar;

  // ------------------------------------------------------------------ next reward

  /// The closest badge, with the gift waiting for the user when it is earned.
  Widget _nextReward(TsbTheme th) {
    final b = _s.nextBadge;
    if (b == null) return const SizedBox.shrink();
    final reward = tsbRewardText(b, _ar);
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: GestureDetector(
        onTap: () => _openBadge(b),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(colors: [th.glow.withValues(alpha: 0.20), th.glow.withValues(alpha: 0.05)]),
            border: Border.all(color: th.glow.withValues(alpha: 0.45)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.card_giftcard_rounded, color: th.glow, size: 20),
              const SizedBox(width: 8),
              Expanded(child: Text('${_l10n.tasbihNextReward}: ${b.name(_ar)}', style: TextStyle(color: th.ink, fontWeight: FontWeight.bold, fontSize: 14.5))),
            ]),
            const SizedBox(height: 4),
            Text(b.desc(_ar), style: TextStyle(color: th.ink.withValues(alpha: 0.7), fontSize: 12.5)),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Stack(children: [
                Container(height: 8, color: Colors.white.withValues(alpha: 0.10)),
                FractionallySizedBox(widthFactor: _s.fraction(b), alignment: AlignmentDirectional.centerStart, child: Container(height: 8, color: th.glow)),
              ]),
            ),
            const SizedBox(height: 6),
            Text(
              '${_l10n.tasbihLeftWord} ${AppLocaleUtils.formatDigits(_s.remaining(b), _lang)} ${tsbMetricUnit(b.metric, _ar)}${reward.isEmpty ? '' : '  ·  🎁 $reward'}',
              style: TextStyle(color: th.ink.withValues(alpha: 0.8), fontSize: 12.5),
            ),
          ]),
        ),
      ),
    );
  }

  // ------------------------------------------------------------------ badges

  void _openBadge(TsbBadge b) {
    showTsbBadgeSheet(context, badge: b, ar: _ar, onChanged: () {
      if (mounted) setState(() {});
    });
  }

  Widget _badges(TsbTheme th) {
    return Wrap(spacing: 10, runSpacing: 12, children: [
      for (final b in kTsbBadges)
        Builder(builder: (_) {
          final got = _s.earned(b);
          return GestureDetector(
            onTap: () => _openBadge(b),
            child: SizedBox(
              width: 94,
              child: Column(children: [
                Stack(clipBehavior: Clip.none, children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: got ? RadialGradient(colors: [th.light, th.base, th.dark], stops: const [0, 0.6, 1], center: const Alignment(-0.3, -0.4)) : null,
                      color: got ? null : Colors.white.withValues(alpha: 0.06),
                      boxShadow: got ? [BoxShadow(color: th.glow.withValues(alpha: 0.45), blurRadius: 14)] : null,
                      border: Border.all(color: got ? th.glow : Colors.white.withValues(alpha: 0.12)),
                    ),
                    child: Icon(got ? b.icon : Icons.lock_outline_rounded, color: got ? Colors.white : th.ink.withValues(alpha: 0.35), size: 27),
                  ),
                  if (b.hasReward)
                    PositionedDirectional(
                      top: -2,
                      end: -2,
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(shape: BoxShape.circle, color: got ? th.glow : th.bg1, border: Border.all(color: th.glow.withValues(alpha: 0.6))),
                        child: Icon(Icons.card_giftcard_rounded, size: 11, color: got ? th.bg2 : th.glow.withValues(alpha: 0.8)),
                      ),
                    ),
                ]),
                const SizedBox(height: 6),
                Text(b.name(_ar), textAlign: TextAlign.center, maxLines: 2, style: TextStyle(color: got ? th.ink : th.ink.withValues(alpha: 0.45), fontSize: 12, height: 1.3)),
              ]),
            ),
          );
        }),
    ]);
  }
}
