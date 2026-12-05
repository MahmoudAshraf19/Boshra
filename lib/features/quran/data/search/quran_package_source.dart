import 'package:quran/quran.dart' as q;
import '../quran_pages.dart';
import 'quran_search_engine.dart';

/// [VerseSource] backed by the bundled `quran` package: 100% offline.
class QuranPackageSource implements VerseSource {
  const QuranPackageSource();

  @override
  String verse(int surah, int ayah) => q.getVerse(surah, ayah, verseEndSymbol: false);

  @override
  int juz(int surah, int ayah) => q.getJuzNumber(surah, ayah);

  @override
  int page(int surah, int ayah) => q.getPageNumber(surah, ayah);

  @override
  String surahNameAr(int surah) => q.getSurahNameArabic(surah);

  @override
  bool isMakki(int surah) => q.getPlaceOfRevelation(surah).toLowerCase().startsWith('mak');

  @override
  (int, int) firstAyahOfPage(int page) => QuranPages.firstAyahOfPage(page);

  @override
  int get totalPages => QuranPages.total;
}

/// Top-level so it can run inside `compute()` (isolate): normalizes the whole mushaf.
List<String> buildNormalizedMushaf(Object? _) => QuranSearchEngine.buildNormalized(const QuranPackageSource());
