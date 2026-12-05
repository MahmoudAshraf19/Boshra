import 'package:flutter/material.dart';
import '../../data/quran_i18n.dart';
import '../../data/quran_meta.dart';
import '../../data/search/arabic_normalizer.dart';
import '../../data/search/quran_search_engine.dart';

const _quranFont = 'AmiriQuran';

String _name(QuranSearchEngine e, int s) {
  final n = e.source.surahNameAr(s);
  return n.startsWith('سُورَةُ') || n.startsWith('سورة') ? n : n;
}

/// Ayah text with the matched words highlighted (matching is done on the normalized form,
/// so tashkeel and spelling variants never break the highlight).
class HighlightedAyah extends StatelessWidget {
  final QuranSearchEngine engine;
  final int global;
  final Set<String> highlight;
  final List<bool>? diff; // true = differs from the other ayah (compare mode)
  final double fontSize;
  const HighlightedAyah({
    super.key,
    required this.engine,
    required this.global,
    this.highlight = const {},
    this.diff,
    this.fontSize = 22,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final toks = engine.displayTokens(global);
    final base = TextStyle(fontFamily: _quranFont, fontSize: fontSize, height: 1.9, color: cs.onSurface);
    final spans = <InlineSpan>[];
    for (var i = 0; i < toks.length; i++) {
      final t = toks[i];
      final isHit = highlight.isNotEmpty && highlight.contains(ArabicNormalizer.normalize(t));
      final isDiff = diff != null && i < diff!.length && diff![i];
      TextStyle? st;
      if (isDiff) {
        st = TextStyle(backgroundColor: const Color(0xFFE07A8A).withValues(alpha: 0.28), fontWeight: FontWeight.bold);
      } else if (isHit) {
        st = TextStyle(backgroundColor: cs.primary.withValues(alpha: 0.2), color: cs.primary, fontWeight: FontWeight.bold);
      }
      spans.add(TextSpan(text: t, style: st));
      if (i != toks.length - 1) spans.add(const TextSpan(text: ' '));
    }
    return RichText(textDirection: TextDirection.rtl, text: TextSpan(style: base, children: spans));
  }
}

/// One ayah result: text + the actions people actually need.
class AyahResultCard extends StatelessWidget {
  final QuranSearchEngine engine;
  final int global;
  final Set<String> highlight;
  final Color? markColor;
  final String? note;
  final bool compareArmed; // this ayah is the first pick of a comparison
  final bool contextOpen;
  final VoidCallback onOpen;
  final VoidCallback onPlay;
  final VoidCallback onMore;
  final VoidCallback onSimilar;
  final VoidCallback onCompare;
  final VoidCallback onToggleContext;

  const AyahResultCard({
    super.key,
    required this.engine,
    required this.global,
    required this.highlight,
    required this.onOpen,
    required this.onPlay,
    required this.onMore,
    required this.onSimilar,
    required this.onCompare,
    required this.onToggleContext,
    this.markColor,
    this.note,
    this.compareArmed = false,
    this.contextOpen = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final (s, a) = QuranMeta.fromGlobal(global);
    final page = engine.source.page(s, a);
    final juz = engine.source.juz(s, a);

    Widget small(IconData i, String tip, VoidCallback f, {bool on = false}) => IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: tip,
          onPressed: f,
          icon: Icon(i, size: 20, color: on ? cs.primary : cs.onSurfaceVariant),
        );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: compareArmed ? cs.primary : (markColor ?? Colors.transparent), width: compareArmed || markColor != null ? 1.6 : 0),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 8, 4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          InkWell(
            onTap: onOpen,
            child: Row(children: [
              Expanded(
                child: Text(
                  '${_name(engine, s)} · ${ar ? 'آية' : 'Ayah'} ${qNum(a, ar)}',
                  style: TextStyle(fontWeight: FontWeight.bold, color: cs.primary),
                ),
              ),
              Text(
                '${ar ? 'ص' : 'p.'} ${qNum(page, ar)} · ${ar ? 'ج' : 'Juz'} ${qNum(juz, ar)}',
                style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
              ),
              const SizedBox(width: 6),
            ]),
          ),
          const SizedBox(height: 6),
          if (contextOpen && a > 1)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Opacity(opacity: 0.6, child: HighlightedAyah(engine: engine, global: global - 1, fontSize: 18)),
            ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: InkWell(onTap: onOpen, child: HighlightedAyah(engine: engine, global: global, highlight: highlight)),
          ),
          if (contextOpen && a < QuranMeta.ayahCount(s))
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Opacity(opacity: 0.6, child: HighlightedAyah(engine: engine, global: global + 1, fontSize: 18)),
            ),
          if (note != null && note!.trim().isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 6),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: (markColor ?? cs.primary).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
              child: Row(children: [
                Icon(Icons.sticky_note_2_outlined, size: 16, color: markColor ?? cs.primary),
                const SizedBox(width: 6),
                Expanded(child: Text(note!, style: const TextStyle(fontSize: 13))),
              ]),
            ),
          Row(children: [
            small(Icons.play_circle_outline_rounded, context.qt('استماع', 'Listen'), onPlay),
            small(Icons.unfold_more_rounded, context.qt('السياق', 'Context'), onToggleContext, on: contextOpen),
            small(Icons.join_inner_rounded, context.qt('آيات تشبهها', 'Similar ayahs'), onSimilar),
            small(Icons.compare_arrows_rounded, context.qt('قارن', 'Compare'), onCompare, on: compareArmed),
            const Spacer(),
            small(Icons.more_horiz_rounded, context.qt('المزيد', 'More'), onMore),
          ]),
        ]),
      ),
    );
  }
}

/// "وردت N مرة في M سورة" + distribution. Tapping a bar narrows the search to that surah.
class WordStatsCard extends StatelessWidget {
  final QuranSearchEngine engine;
  final String word;
  final WordStats stats;
  final void Function(int surah) onSurahTap;
  const WordStatsCard({super.key, required this.engine, required this.word, required this.stats, required this.onSurahTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final top = stats.bySurah.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final shown = top.take(6).toList();
    final maxV = shown.isEmpty ? 1 : shown.first.value;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      color: cs.primary.withValues(alpha: 0.07),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.insights_rounded, color: cs.primary, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                ar
                    ? 'وردت بصيغها ${qNum(stats.occurrences, true)} مرة في ${qNum(stats.ayahs, true)} آية من ${qNum(stats.surahs, true)} سورة'
                    : 'Appears ${stats.occurrences}× in ${stats.ayahs} ayahs across ${stats.surahs} surahs (all forms)',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ]),
          const SizedBox(height: 4),
          Text(
            context.qt('مكية: ${qNum(stats.makkiOccurrences, true)} · مدنية: ${qNum(stats.madaniOccurrences, true)}',
                'Makki: ${stats.makkiOccurrences} · Madani: ${stats.madaniOccurrences}'),
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          for (final e in shown)
            InkWell(
              onTap: () => onSurahTap(e.key),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(children: [
                  SizedBox(width: 96, child: Text(_name(engine, e.key), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13))),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(value: e.value / maxV, minHeight: 8, backgroundColor: cs.primary.withValues(alpha: 0.1)),
                    ),
                  ),
                  SizedBox(width: 34, child: Text(qNum(e.value, ar), textAlign: TextAlign.end, style: const TextStyle(fontSize: 12))),
                ]),
              ),
            ),
          if (top.length > shown.length)
            Text(context.qt('و${qNum(top.length - shown.length, true)} سورة أخرى', '+${top.length - shown.length} more surahs'),
                style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
        ]),
      ),
    );
  }
}

// ───────────────────────── sheets ─────────────────────────

/// Two ayahs side by side with the different words highlighted.
Future<void> showAyahCompareSheet(BuildContext context, QuranSearchEngine e, int a, int b) {
  final d = QuranSearchEngine.diff(e.displayTokens(a), e.displayTokens(b));
  Widget block(int g, List<bool> diff) {
    final (s, n) = QuranMeta.fromGlobal(g);
    final ar = context.isAr;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('${_name(e, s)} · ${ar ? 'آية' : 'Ayah'} ${qNum(n, ar)}',
            style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
        const SizedBox(height: 6),
        HighlightedAyah(engine: e, global: g, diff: diff),
      ]),
    );
  }

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      maxChildSize: 0.95,
      builder: (ctx, scroll) => ListView(controller: scroll, padding: const EdgeInsets.all(16), children: [
        Text(context.qt('مقارنة آيتين', 'Compare two ayahs'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(context.qt('الكلمات المختلفة مظللة بالأحمر', 'Different words are highlighted in red'),
            style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 12),
        block(a, d.aDiff),
        block(b, d.bDiff),
      ]),
    ),
  );
}

/// Mutashabihat: ayahs that resemble [global], differences highlighted.
Future<void> showSimilarAyahsSheet(
  BuildContext context,
  QuranSearchEngine e,
  int global, {
  required void Function(int global) onOpen,
  required void Function(int a, int b) onCompare,
}) {
  final sims = e.similar(global);
  final base = e.displayTokens(global);
  final cs = Theme.of(context).colorScheme;
  final ar = context.isAr;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (ctx, scroll) => ListView(controller: scroll, padding: const EdgeInsets.all(16), children: [
        Text(context.qt('آيات تشبه هذه الآية', 'Ayahs that resemble this one'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        HighlightedAyah(engine: e, global: global),
        const Divider(height: 28),
        if (sims.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(context.qt('لا توجد آيات متشابهة بدرجة كافية.', 'No close matches found.'), textAlign: TextAlign.center),
          ),
        for (final s in sims)
          Builder(builder: (_) {
            final (sn, an) = QuranMeta.fromGlobal(s.global);
            final d = QuranSearchEngine.diff(base, e.displayTokens(s.global));
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(14)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                    child: Text('${_name(e, sn)} · ${ar ? 'آية' : 'Ayah'} ${qNum(an, ar)}',
                        style: TextStyle(fontWeight: FontWeight.bold, color: cs.primary)),
                  ),
                  Text('${qNum((s.score * 100).clamp(0, 100).round(), ar)}%', style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                ]),
                const SizedBox(height: 4),
                HighlightedAyah(engine: e, global: s.global, diff: d.bDiff, fontSize: 20),
                Row(children: [
                  TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      onOpen(s.global);
                    },
                    icon: const Icon(Icons.menu_book_rounded, size: 18),
                    label: Text(context.qt('فتح', 'Open')),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      onCompare(global, s.global);
                    },
                    icon: const Icon(Icons.compare_arrows_rounded, size: 18),
                    label: Text(context.qt('قارن', 'Compare')),
                  ),
                ]),
              ]),
            );
          }),
      ]),
    ),
  );
}

/// Most repeated meaningful words of a surah. Tapping a word searches it inside that surah.
Future<void> showSurahWordsSheet(
  BuildContext context,
  QuranSearchEngine e,
  int surah, {
  required void Function(String word) onWord,
}) {
  final words = e.topWords(surah);
  final cs = Theme.of(context).colorScheme;
  final ar = context.isAr;
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(context.qt('أكثر الكلمات تكراراً في ${_name(e, surah)}', 'Most repeated words in ${_name(e, surah)}'),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(context.qt('الصيغ المشتقة مجمّعة معاً · اضغط كلمة للبحث عنها داخل السورة', 'Derived forms are grouped · tap a word to search inside the surah'),
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
        const SizedBox(height: 14),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final w in words)
            ActionChip(
              label: Text('${w.word}  ${qNum(w.count, ar)}', style: const TextStyle(fontFamily: _quranFont, fontSize: 17)),
              onPressed: () {
                Navigator.pop(context);
                onWord(w.word);
              },
            ),
        ]),
        const SizedBox(height: 12),
      ]),
    ),
  );
}
