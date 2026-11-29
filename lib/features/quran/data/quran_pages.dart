import 'package:quran/quran.dart' as q;
import 'quran_meta.dart';

/// Madinah-mushaf page helpers (604 pages), built once from the bundled `quran` package.
class QuranPages {
  QuranPages._();
  static const int total = 604;

  static List<int>? _first; // index = page (1..604) → first global ayah that STARTS on that page

  static void _build() {
    if (_first != null) return;
    final first = List<int>.filled(total + 2, 0);
    var g = 0;
    for (var s = 1; s <= 114; s++) {
      final n = QuranMeta.ayahCount(s);
      for (var a = 1; a <= n; a++) {
        g++;
        final p = q.getPageNumber(s, a).clamp(1, total);
        if (first[p] == 0) first[p] = g;
      }
    }
    first[total + 1] = QuranMeta.totalAyahs + 1;
    // A page that holds no ayah START (very long ayah) takes the next page's first ayah.
    for (var p = total; p >= 1; p--) {
      if (first[p] == 0) first[p] = first[p + 1];
    }
    _first = first;
  }

  static int pageOf(int surah, int ayah) => q.getPageNumber(surah, ayah).clamp(1, total);

  static int firstGlobalOfPage(int page) {
    _build();
    return _first![page.clamp(1, total)];
  }

  /// (surah, ayah) of the first ayah that starts on [page].
  static (int, int) firstAyahOfPage(int page) =>
      QuranMeta.fromGlobal(firstGlobalOfPage(page).clamp(1, QuranMeta.totalAyahs));

  static int lastGlobalOfPage(int page) {
    _build();
    final p = page.clamp(1, total);
    return (_first![p + 1] - 1).clamp(1, QuranMeta.totalAyahs);
  }

  /// (surah, ayah) of the last ayah that starts on [page].
  static (int, int) lastAyahOfPage(int page) => QuranMeta.fromGlobal(lastGlobalOfPage(page));
}
