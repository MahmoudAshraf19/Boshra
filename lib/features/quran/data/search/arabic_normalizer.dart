/// Pure Dart (no Flutter) Arabic text helpers for the Quran search.
/// Everything here works on already-plain strings and is fully unit-testable.
class ArabicNormalizer {
  ArabicNormalizer._();

  // Tashkeel, Quranic annotation signs, tatweel, bidi marks.
  static final RegExp _marks = RegExp(
      r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640\u08D3-\u08FF\u200C-\u200F\u202A-\u202E]');
  static final RegExp _notLetter = RegExp(r'[^\u0621-\u064A\u0671\u0660-\u0669\u06F0-\u06F9a-zA-Z0-9 ]');
  static final RegExp _spaces = RegExp(r'\s+');

  /// ٠١٢ / ۰۱۲ → 012
  static String digitsToLatin(String s) {
    final b = StringBuffer();
    for (final r in s.runes) {
      if (r >= 0x0660 && r <= 0x0669) {
        b.writeCharCode(0x30 + (r - 0x0660));
      } else if (r >= 0x06F0 && r <= 0x06F9) {
        b.writeCharCode(0x30 + (r - 0x06F0));
      } else {
        b.writeCharCode(r);
      }
    }
    return b.toString();
  }

  /// "Loose" form used for matching: no tashkeel, unified letters.
  ///  أ إ آ ٱ → ا   |  ى → ي  |  ة → ه  |  ؤ → و  |  ئ → ي  |  ء removed
  static String normalize(String input) {
    var t = digitsToLatin(input).replaceAll(_marks, '');
    final b = StringBuffer();
    for (final r in t.runes) {
      switch (r) {
        case 0x0623: // أ
        case 0x0625: // إ
        case 0x0622: // آ
        case 0x0671: // ٱ
          b.write('ا');
          break;
        case 0x0649: // ى
        case 0x06CC: // ی (persian)
        case 0x0626: // ئ
          b.write('ي');
          break;
        case 0x0629: // ة
          b.write('ه');
          break;
        case 0x0624: // ؤ
          b.write('و');
          break;
        case 0x0621: // ء
          break;
        case 0x06A9: // ک (persian)
          b.write('ك');
          break;
        default:
          b.writeCharCode(r);
      }
    }
    t = b.toString().replaceAll(_notLetter, ' ').replaceAll(_spaces, ' ').trim();
    return t;
  }

  static List<String> tokens(String normalized) =>
      normalized.isEmpty ? const [] : normalized.split(' ');

  static bool hasArabic(String s) => RegExp(r'[\u0600-\u06FF]').hasMatch(s);
  static bool hasLatinLetters(String s) => RegExp(r'[a-zA-Z]').hasMatch(s);

  // ───────────────────────── light stemmer ─────────────────────────
  static const _prefixes = [
    'وال', 'فال', 'بال', 'كال', 'ولل', 'لل', 'ال', 'ول', 'وب', 'وس', 'ست', 'سي', 'سن', 'و', 'ف', 'ب', 'ل', 'ك',
  ];
  static const _suffixes = [
    'كما', 'هما', 'تما', 'ون', 'ين', 'ان', 'ات', 'ها', 'هم', 'هن', 'كم', 'كن', 'نا', 'ني', 'وا', 'ه', 'ك', 'ي', 'ا', 'ت', 'ن',
  ];
  static const _verbPrefixes = ['ي', 'ت', 'ن', 'ا'];

  /// Light stem of an ALREADY normalized word. Not a real root: it just removes the usual
  /// attached particles / pronouns / plural endings so that  الصبر، والصبر، بالصبر، صابرون … meet.
  static final RegExp _allah = RegExp(r'^[وفبكت]?ا?لله$');

  static String stem(String w) {
    if (_allah.hasMatch(w)) return 'الله'; // لله / والله / بالله / الله
    if (w.length < 4) return w;
    var s = w;
    for (final p in _prefixes) {
      if (s.startsWith(p) && s.length - p.length >= 3) {
        s = s.substring(p.length);
        break;
      }
    }
    for (final x in _suffixes) {
      if (s.endsWith(x) && s.length - x.length >= 3) {
        s = s.substring(0, s.length - x.length);
        break;
      }
    }
    if (s.length >= 4) {
      for (final v in _verbPrefixes) {
        if (s.startsWith(v)) {
          s = s.substring(1);
          break;
        }
      }
    }
    return s;
  }

  // ───────────────────────── phonetic key ─────────────────────────
  static const _phon = {
    'ث': 'س', 'ص': 'س', 'ذ': 'ز', 'ظ': 'ز', 'ض': 'د', 'ط': 'ت', 'ق': 'ك', 'ع': 'ا', 'غ': 'خ',
  };

  /// Sound-alike key of a normalized word: merges letters that people confuse when they type
  /// by ear (ث/س/ص, ذ/ز/ظ, ض/د, ط/ت, ق/ك, ع/ا) and drops the long-vowel letters.
  /// Used only as a fallback when a word is not found at all.
  static String phonetic(String w) {
    final b = StringBuffer();
    for (var i = 0; i < w.length; i++) {
      var c = _phon[w[i]] ?? w[i];
      if (i > 0 && (c == 'ا' || c == 'و' || c == 'ي')) continue;
      b.write(c);
    }
    // collapse doubled letters (shadda is already gone)
    final s = b.toString();
    final o = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && s[i] == s[i - 1]) continue;
      o.write(s[i]);
    }
    return o.toString();
  }

  // ───────────────────────── Arabizi ─────────────────────────
  static const _arabizi2 = {'th': 'ث', 'kh': 'خ', 'sh': 'ش', 'gh': 'غ', 'dh': 'ذ', 'ee': 'ي', 'oo': 'و', 'aa': 'ا'};
  static const _arabizi1 = {
    'a': 'ا', 'b': 'ب', 't': 'ت', 'g': 'ج', 'j': 'ج', 'd': 'د', 'r': 'ر', 'z': 'ز', 's': 'س', 'f': 'ف', 'q': 'ق',
    'k': 'ك', 'l': 'ل', 'm': 'م', 'n': 'ن', 'h': 'ه', 'w': 'و', 'y': 'ي', 'o': 'و', 'u': 'و', 'i': 'ي', 'e': 'ي',
    'c': 'ك', 'p': 'ب', 'v': 'ف', 'x': 'كس',
    '2': 'ء', '3': 'ع', '5': 'خ', '6': 'ط', '7': 'ح', '8': 'ق', '9': 'ص',
  };

  /// "rahma" / "3alim" → Arabic letters (best effort). Only used when the query has no Arabic.
  static String fromArabizi(String s) {
    final t = s.toLowerCase();
    final b = StringBuffer();
    var i = 0;
    while (i < t.length) {
      if (i + 1 < t.length && _arabizi2.containsKey(t.substring(i, i + 2))) {
        b.write(_arabizi2[t.substring(i, i + 2)]);
        i += 2;
        continue;
      }
      b.write(_arabizi1[t[i]] ?? (t[i] == ' ' ? ' ' : ''));
      i++;
    }
    return b.toString();
  }

  // ───────────────────────── edit distance ─────────────────────────
  /// Levenshtein distance, giving up (returns max+1) as soon as it must exceed [max].
  static int editDistance(String a, String b, int max) {
    if ((a.length - b.length).abs() > max) return max + 1;
    if (a == b) return 0;
    var prev = List<int>.generate(b.length + 1, (i) => i);
    for (var i = 1; i <= a.length; i++) {
      final cur = List<int>.filled(b.length + 1, 0);
      cur[0] = i;
      var rowMin = cur[0];
      for (var j = 1; j <= b.length; j++) {
        final cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;
        var v = prev[j - 1] + cost;
        if (prev[j] + 1 < v) v = prev[j] + 1;
        if (cur[j - 1] + 1 < v) v = cur[j - 1] + 1;
        cur[j] = v;
        if (v < rowMin) rowMin = v;
      }
      if (rowMin > max) return max + 1;
      prev = cur;
    }
    return prev[b.length];
  }
}
