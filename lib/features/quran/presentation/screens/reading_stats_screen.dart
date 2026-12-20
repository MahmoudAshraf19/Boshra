import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/khatma/khatma_plan.dart';
import '../../data/quran_text_source.dart';
import '../../data/stats/reading_stats.dart';

String _mins(int seconds, String lang) {
  final m = (seconds / 60).round();
  final ar = lang == 'ar';
  if (m < 60) return ar ? '${AppLocaleUtils.formatDigits(m, lang)} د' : '${AppLocaleUtils.formatDigits(m, lang)} min';
  final h = m ~/ 60, r = m % 60;
  return ar
      ? '${AppLocaleUtils.formatDigits(h, lang)} س ${AppLocaleUtils.formatDigits(r, lang)} د'
      : '${AppLocaleUtils.formatDigits(h, lang)}h ${AppLocaleUtils.formatDigits(r, lang)}m';
}

/// Reading calendar (heat-map), totals and the shareable "Your year with the Quran" card.
class ReadingStatsScreen extends StatefulWidget {
  const ReadingStatsScreen({super.key});

  @override
  State<ReadingStatsScreen> createState() => _ReadingStatsScreenState();
}

class _ReadingStatsScreenState extends State<ReadingStatsScreen> {
  final _stats = ReadingStats.instance;

  @override
  void initState() {
    super.initState();
    _stats.load();
    KhatmaStore.instance.load();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.readingStatsTitle), centerTitle: true),
      body: AnimatedBuilder(
        animation: Listenable.merge([_stats, KhatmaStore.instance]),
        builder: (context, _) {
          final today = _stats.today;
          return ListView(padding: const EdgeInsets.all(20), children: [
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.9,
              children: [
                _Tile(Icons.local_fire_department_rounded, Colors.deepOrange, AppLocaleUtils.formatDigits(_stats.streak, lang), l10n.tasbihDayStreak),
                _Tile(Icons.timer_rounded, cs.primary, _mins(today.seconds, lang), l10n.readingStatsTodayTime),
                _Tile(Icons.date_range_rounded, const Color(0xFF5B9BD5), _mins(_stats.secondsInLastDays(7), lang), l10n.tasbihLast7Days),
                _Tile(Icons.menu_book_rounded, const Color(0xFFDDA15E), AppLocaleUtils.formatDigits(_stats.totalAyahs, lang), l10n.readingStatsAyahsRead),
              ],
            ),
            const SizedBox(height: 20),
            Text(l10n.readingStatsCalendar, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            _Heatmap(stats: _stats),
            const SizedBox(height: 24),
            _YearSection(stats: _stats),
          ]);
        },
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;
  const _Tile(this.icon, this.color, this.value, this.label);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(width: 10),
        Expanded(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
            FittedBox(fit: BoxFit.scaleDown, child: Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
          ]),
        ),
      ]),
    );
  }
}

class _Heatmap extends StatelessWidget {
  final ReadingStats stats;
  const _Heatmap({required this.stats});

  static const int weeks = 18;

  int _level(DayStat d) {
    if (!d.active && d.ayahs == 0 && d.seconds == 0) return 0;
    final m = d.seconds / 60;
    if (m < 5) return 1;
    if (m < 15) return 2;
    if (m < 30) return 3;
    return 4;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final start = today.subtract(Duration(days: today.weekday % 7 + (weeks - 1) * 7)); // a Sunday

    return Directionality(
      textDirection: TextDirection.ltr, // time always flows left → right
      child: LayoutBuilder(builder: (context, c) {
        const gap = 3.0;
        final cell = ((c.maxWidth - gap * (weeks - 1)) / weeks).clamp(8.0, 24.0);
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            for (var w = 0; w < weeks; w++)
              Padding(
                padding: EdgeInsets.only(right: w == weeks - 1 ? 0 : gap),
                child: Column(children: [
                  for (var r = 0; r < 7; r++)
                    Builder(builder: (_) {
                      final d = start.add(Duration(days: w * 7 + r));
                      if (d.isAfter(today)) return SizedBox(width: cell, height: cell + gap);
                      final lvl = _level(stats.of(d));
                      return Container(
                        width: cell,
                        height: cell,
                        margin: const EdgeInsets.only(bottom: gap),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: lvl == 0 ? cs.onSurface.withValues(alpha: 0.07) : cs.primary.withValues(alpha: 0.25 + lvl * 0.19),
                        ),
                      );
                    }),
                ]),
              ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            Text(AppLocalizations.of(context)!.tasbihLessLabel, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
            const SizedBox(width: 6),
            for (var l = 0; l <= 4; l++)
              Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.only(right: 3),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: l == 0 ? cs.onSurface.withValues(alpha: 0.07) : cs.primary.withValues(alpha: 0.25 + l * 0.19)),
              ),
            const SizedBox(width: 3),
            Text(AppLocalizations.of(context)!.tasbihMoreLabel, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
          ]),
        ]);
      }),
    );
  }
}

// ───────────────────────────── "Your year with the Quran" ─────────────────────────────

class _YearData {
  final int year, seconds, ayahs, activeDays, bestStreak, khatmas;
  final (int, int)? top;
  _YearData(ReadingStats s, int y, this.khatmas)
      : year = y,
        seconds = s.yearSeconds(y),
        ayahs = s.yearAyahs(y),
        activeDays = s.yearActiveDays(y),
        bestStreak = s.yearBestStreak(y),
        top = s.yearTopSurah(y);
}

class _YearSection extends StatelessWidget {
  final ReadingStats stats;
  const _YearSection({required this.stats});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final y = DateTime.now().year;
    final data = _YearData(stats, y, KhatmaStore.instance.completed);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(l10n.readingStatsYourYear(AppLocaleUtils.formatDigits(y, lang)), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 10),
      ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: AspectRatio(aspectRatio: 4 / 5, child: FittedBox(fit: BoxFit.contain, child: _WrappedCard(data: data, l10n: l10n, lang: lang))),
      ),
      const SizedBox(height: 12),
      FilledButton.icon(
        icon: const Icon(Icons.share_rounded),
        label: Text(l10n.readingStatsShareSummary),
        onPressed: () => _share(context, data, l10n, lang),
      ),
    ]);
  }

  Future<void> _share(BuildContext context, _YearData data, AppLocalizations l10n, String lang) async {
    final isRtl = AppLocaleUtils.isRtlCode(lang);
    try {
      final bytes = await ScreenshotController().captureFromWidget(
        Material(
          type: MaterialType.transparency,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(1080, 1350), devicePixelRatio: 1.0),
            child: Directionality(textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr, child: _WrappedCard(data: data, l10n: l10n, lang: lang)),
          ),
        ),
        context: context,
        pixelRatio: 1.0,
        delay: const Duration(milliseconds: 300),
        targetSize: const Size(1080, 1350),
      ).timeout(const Duration(seconds: 15));
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/quran_year_${data.year}.png');
      await f.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles([XFile(f.path, mimeType: 'image/png')]);
    } catch (e) {
      if (context.mounted) AppFeedback.message(context, l10n.readingStatsShareFailed, isError: true);
    }
  }
}

class _WrappedCard extends StatelessWidget {
  final _YearData data;
  final AppLocalizations l10n;
  final String lang;
  const _WrappedCard({required this.data, required this.l10n, required this.lang});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFE0B65A);
    final isRtl = AppLocaleUtils.isRtlCode(lang);
    final top = data.top;
    final topName = top == null ? '—' : (isRtl ? QuranTextSource.meta(top.$1).name : QuranTextSource.meta(top.$1).englishName);

    Widget stat(String v, String l) => Column(children: [
          Text(v, style: const TextStyle(fontSize: 76, fontWeight: FontWeight.bold, color: Colors.white, fontFamily: 'IBMPlexSansArabic')),
          Text(l, style: const TextStyle(fontSize: 28, color: Color(0xFFBFD6C6), fontFamily: 'IBMPlexSansArabic')),
        ]);

    return SizedBox(
      width: 1080,
      height: 1350,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0B3D2E), Color(0xFF12523D), Color(0xFF0B3D2E)]),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(80, 110, 80, 80),
          child: Column(children: [
            const Icon(Icons.auto_stories_rounded, size: 80, color: gold),
            const SizedBox(height: 20),
            Text(l10n.readingStatsMyYear(AppLocaleUtils.formatDigits(data.year, lang)),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: gold, fontFamily: 'IBMPlexSansArabic')),
            const Spacer(),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              stat(_mins(data.seconds, lang), l10n.readingStatsWithQuran),
              stat(AppLocaleUtils.formatDigits(data.ayahs, lang), l10n.readingStatsAyahsWord),
            ]),
            const SizedBox(height: 70),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              stat(AppLocaleUtils.formatDigits(data.activeDays, lang), l10n.readingStatsActiveDays),
              stat(AppLocaleUtils.formatDigits(data.bestStreak, lang), l10n.tasbihBestStreak),
            ]),
            const SizedBox(height: 70),
            Text(l10n.readingStatsMostVisited, style: const TextStyle(fontSize: 28, color: Color(0xFFBFD6C6), fontFamily: 'IBMPlexSansArabic')),
            const SizedBox(height: 6),
            Text(topName, style: const TextStyle(fontSize: 56, color: Colors.white, fontFamily: 'AmiriQuran')),
            if (data.khatmas > 0) ...[
              const SizedBox(height: 40),
              Text(l10n.readingStatsCompletedKhatmas(AppLocaleUtils.formatDigits(data.khatmas, lang)),
                  style: const TextStyle(fontSize: 34, color: gold, fontFamily: 'IBMPlexSansArabic')),
            ],
            const Spacer(),
            const Icon(Icons.nightlight_round, color: gold, size: 36),
            const SizedBox(height: 8),
            const Text('بُشرى | Boshra', style: TextStyle(fontSize: 26, color: Color(0xFFBFD6C6), fontFamily: 'IBMPlexSansArabic')),
          ]),
        ),
      ),
    );
  }
}
