import 'dart:math' as math;
import 'package:quran/quran.dart' as q;
import '../../quran/data/quran_meta.dart';
import '../../quran/data/quran_text_source.dart';
import '../../quran/data/quran_text_utils.dart';

/// Word-level helpers for memorisation (masking, quizzes).
class HifzText {
  HifzText._();

  /// Words of an ayah. A token that holds only a pause/stop sign (ۖ ۗ ۚ ۛ …) is glued to the
  /// previous word, so it is never treated as a word of its own.
  static List<String> words(String text) {
    final raw = text.trim().split(RegExp(r'\s+'));
    final out = <String>[];
    for (final w in raw) {
      if (w.isEmpty) continue;
      if (QuranText.plain(w).isEmpty && out.isNotEmpty) {
        out[out.length - 1] = '${out.last} $w';
      } else {
        out.add(w);
      }
    }
    return out;
  }

  static String ayahText(int surah, int ayah) => QuranTextSource.surah(surah).ayahs[ayah - 1].text;

  static List<String> ayahWords(int surah, int ayah) => words(ayahText(surah, ayah));

  /// Letters-only key of a word, for comparing answers.
  static String key(String w) => QuranText.plain(w);

  /// Which words to hide at a given learning [level] (0 none … 4 all). Deterministic per ayah,
  /// so the same word stays hidden while the user tries again.
  static Set<int> hiddenAt(int wordCount, int level, int seed) {
    if (level <= 0 || wordCount == 0) return <int>{};
    if (level >= 4) return {for (var i = 0; i < wordCount; i++) i};
    final share = const [0.0, 0.3, 0.6, 0.85][level];
    final rnd = math.Random(seed);
    final idx = List<int>.generate(wordCount, (i) => i)..shuffle(rnd);
    var n = (wordCount * share).round();
    if (level == 3) n = math.min(n, wordCount - 1); // always leave the first hint word
    final hidden = idx.take(n).toSet();
    if (level == 3) hidden.remove(0);
    return hidden;
  }
}

/// A lazily built index of every ayah's opening words — used to find look-alike ayahs
/// (mutashabihat) for the hardest quiz options.
class HifzIndex {
  HifzIndex._();

  static Map<String, List<int>>? _byFirst; // first word → global ayahs
  static Map<String, List<int>>? _byFirstTwo;

  static bool get ready => _byFirst != null;

  static void ensure() {
    if (_byFirst != null) return;
    final one = <String, List<int>>{};
    final two = <String, List<int>>{};
    var g = 0;
    for (var s = 1; s <= 114; s++) {
      final n = QuranMeta.ayahCount(s);
      for (var a = 1; a <= n; a++) {
        g++;
        final w = HifzText.words(q.getVerse(s, a, verseEndSymbol: false));
        if (w.isEmpty) continue;
        final k1 = HifzText.key(w[0]);
        (one[k1] ??= <int>[]).add(g);
        if (w.length > 1) {
          (two[k1 + ' ' + HifzText.key(w[1])] ??= <int>[]).add(g);
        }
      }
    }
    _byFirst = one;
    _byFirstTwo = two;
  }

  /// Ayahs that start like [global] (same first two words, else same first word), excluding itself.
  static List<int> lookAlikes(int global) {
    ensure();
    final (s, a) = QuranMeta.fromGlobal(global);
    final w = HifzText.ayahWords(s, a);
    if (w.isEmpty) return <int>[];
    final k1 = HifzText.key(w[0]);
    var list = <int>[];
    if (w.length > 1) list = _byFirstTwo![k1 + ' ' + HifzText.key(w[1])] ?? const <int>[];
    if (list.length < 4) list = _byFirst![k1] ?? const <int>[];
    return list.where((g) => g != global).toList();
  }
}
