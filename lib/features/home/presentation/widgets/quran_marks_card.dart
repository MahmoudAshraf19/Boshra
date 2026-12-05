import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../quran/data/marks/marks_store.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/quran_text_source.dart';
import '../../../quran/data/quran_text_utils.dart';
import '../../../quran/presentation/screens/marks_screen.dart';
import '../../../quran/presentation/screens/quran_screen.dart';

/// Home screen card surfacing the user's Quran bookmarks, highlights and notes ("علاماتي").
/// Listens live to [MarksStore.instance] so changes made in the reader appear immediately.
class QuranMarksCard extends StatefulWidget {
  final Function(int)? onTabChange;

  const QuranMarksCard({super.key, this.onTabChange});

  @override
  State<QuranMarksCard> createState() => _QuranMarksCardState();
}

class _QuranMarksCardState extends State<QuranMarksCard> {
  final _store = MarksStore.instance;

  @override
  void initState() {
    super.initState();
    _store.load();
  }

  void _openAll() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const MarksScreen()),
    );
  }

  void _openAyah(AyahMark mark) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => QuranScreen(
          initialSurah: mark.surah,
          initialAyah: mark.ayah,
        ),
      ),
    );
  }

  void _openQuran() {
    if (widget.onTabChange != null) {
      widget.onTabChange!(1);
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const QuranScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = context.isAr;

    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) {
        final marks = _store.all;
        final preview = marks.take(2).toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.bookmarks_rounded,
                        color: Color(0xFF9E8A63),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.myQuranMarksTitle,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: cs.onSurface,
                        ),
                      ),
                      if (marks.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: cs.primary.withValues(alpha: dark ? 0.22 : 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            AppLocaleUtils.formatDigits(marks.length, lang),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: cs.primary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: _openAll,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.viewAll,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: cs.primary,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                            color: cs.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Main card container
              Container(
                decoration: BoxDecoration(
                  color: cs.primary.withValues(alpha: dark ? 0.12 : 0.06),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: dark ? cs.outline.withValues(alpha: 0.12) : const Color(0xFFEBE5D9),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: marks.isEmpty
                    ? _buildEmptyState(context, cs, dark)
                    : Column(
                        children: [
                          for (var i = 0; i < preview.length; i++) ...[
                            _buildMarkRow(context, preview[i], cs, dark, ar),
                            if (i < preview.length - 1)
                              Divider(
                                height: 1,
                                thickness: 1,
                                indent: 18,
                                endIndent: 18,
                                color: cs.outlineVariant.withValues(alpha: 0.35),
                              ),
                          ],
                          if (marks.length > preview.length) ...[
                            Divider(
                              height: 1,
                              thickness: 1,
                              color: cs.outlineVariant.withValues(alpha: 0.35),
                            ),
                            InkWell(
                              onTap: _openAll,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      context.qt(
                                        'عرض جميع العلامات (${qNum(marks.length, true)})',
                                        'View all marks (${marks.length})',
                                      ),
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: cs.primary,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(Icons.chevron_right_rounded, size: 18, color: cs.primary),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, ColorScheme cs, bool dark) {
    return InkWell(
      onTap: _openQuran,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFDDA15E).withValues(alpha: dark ? 0.2 : 0.16),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.bookmark_add_rounded,
                color: Color(0xFF9E8A63),
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.qt('احفظ آياتك المفضلة', 'Save your favourite ayahs'),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: cs.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.qt(
                      'اضغط على أي آية أثناء القراءة لإضافة علامة أو تظليل أو ملاحظة والرجوع إليها من هنا.',
                      'Tap any ayah while reading to add a bookmark, highlight, or note and reach it quickly here.',
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      color: cs.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _buildMarkRow(
    BuildContext context,
    AyahMark mark,
    ColorScheme cs,
    bool dark,
    bool ar,
  ) {
    final surah = QuranTextSource.surah(mark.surah);
    final ayah = surah.ayahs[mark.ayah - 1];
    final text = QuranText.stripBismillah(
      ayah.text,
      surahNumber: mark.surah,
      ayahNumber: mark.ayah,
    );
    final col = _store.collectionOf(mark.collection);

    return InkWell(
      onTap: () => _openAyah(mark),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Highlight colour accent bar
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: mark.color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Surah, ayah number, and collection chip
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${surah.name} · ${context.qt('آية', 'Ayah')} ${qNum(mark.ayah, ar)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: cs.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: mark.color.withValues(alpha: dark ? 0.2 : 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(col.icon, size: 12, color: mark.color),
                              const SizedBox(width: 4),
                              Text(
                                ar ? col.ar : col.en,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: cs.onSurface.withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // Ayah text preview
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: 'AmiriQuran',
                          fontSize: 19,
                          height: 1.75,
                          color: cs.onSurface,
                        ),
                      ),
                    ),

                    // Optional user note preview
                    if (mark.note.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: mark.color.withValues(alpha: dark ? 0.16 : 0.11),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.sticky_note_2_rounded, size: 14, color: mark.color),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                mark.note,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
