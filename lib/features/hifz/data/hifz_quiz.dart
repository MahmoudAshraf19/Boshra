import 'dart:math' as math;
import '../../quran/data/quran_meta.dart';
import '../../quran/data/quran_text_source.dart';
import 'hifz_text.dart';

enum HifzQType { nextAyah, completeEnding, missingWord, wordOrder, whichSurah, ayahNumber, listen }

extension HifzQTypeInfo on HifzQType {
  String get ar => switch (this) {
        HifzQType.nextAyah => 'ما الآية التالية؟',
        HifzQType.completeEnding => 'أكمل الآية',
        HifzQType.missingWord => 'الكلمة الناقصة',
        HifzQType.wordOrder => 'رتّب الكلمات',
        HifzQType.whichSurah => 'من أي سورة؟',
        HifzQType.ayahNumber => 'رقم الآية',
        HifzQType.listen => 'استمع وحدّد',
      };

  String get en => switch (this) {
        HifzQType.nextAyah => 'Next ayah',
        HifzQType.completeEnding => 'Complete the ayah',
        HifzQType.missingWord => 'Missing word',
        HifzQType.wordOrder => 'Put in order',
        HifzQType.whichSurah => 'Which surah?',
        HifzQType.ayahNumber => 'Ayah number',
        HifzQType.listen => 'Listen & identify',
      };
}

class HifzQuestion {
  final HifzQType type;
  final int global; // the ayah the question is about
  final String promptAr;
  final String promptEn;
  final String body; // Quran text shown above the options ('' when none)
  final List<String> options; // multiple choice (empty for wordOrder)
  final int correct; // index in [options]
  final List<String> pieces; // wordOrder: the shuffled words
  final List<String> answer; // wordOrder: the right order
  final String reveal; // the right answer in full (shown after answering)
  final bool optionsAreQuran; // options are Quran text (use the Quran font)

  const HifzQuestion({
    required this.type,
    required this.global,
    required this.promptAr,
    required this.promptEn,
    this.body = '',
    this.options = const [],
    this.correct = 0,
    this.pieces = const [],
    this.answer = const [],
    this.reveal = '',
    this.optionsAreQuran = true,
  });
}

/// Builds exam questions from a pool of ayahs. Distractors are chosen to be hard on purpose:
/// look-alike openings, endings of neighbouring ayahs, words from the same surah.
class HifzQuiz {
  HifzQuiz._();

  static String _text(int g) {
    final (s, a) = QuranMeta.fromGlobal(g);
    return HifzText.ayahText(s, a);
  }

  static String _head(List<String> w, [int n = 5]) => w.take(n).join(' ');

  /// [pool] = global ayahs to ask about. Returns up to [count] questions (fewer if the pool is tiny).
  static List<HifzQuestion> generate({
    required List<int> pool,
    required int count,
    required Set<HifzQType> types,
    math.Random? random,
  }) {
    final rnd = random ?? math.Random();
    if (pool.isEmpty || types.isEmpty) return const [];
    HifzIndex.ensure();
    final typeList = types.toList();
    final out = <HifzQuestion>[];
    final used = <int>{};
    var guard = 0;
    while (out.length < count && guard++ < count * 25) {
      final g = pool[rnd.nextInt(pool.length)];
      if (used.contains(g) && used.length < pool.length) continue;
      final t = typeList[rnd.nextInt(typeList.length)];
      final q = _make(t, g, rnd);
      if (q == null) continue;
      used.add(g);
      out.add(q);
    }
    return out;
  }

  static HifzQuestion? _make(HifzQType t, int g, math.Random rnd) {
    try {
      switch (t) {
        case HifzQType.nextAyah:
          return _next(g, rnd);
        case HifzQType.completeEnding:
          return _ending(g, rnd);
        case HifzQType.missingWord:
          return _missing(g, rnd);
        case HifzQType.wordOrder:
          return _order(g, rnd);
        case HifzQType.whichSurah:
          return _surah(g, rnd);
        case HifzQType.ayahNumber:
          return _number(g, rnd);
        case HifzQType.listen:
          return _listen(g, rnd);
      }
    } catch (_) {
      return null;
    }
  }

  // ── shared option builder: 4 shuffled options, returns (options, correctIndex)
  static (List<String>, int) _shuffle(String right, List<String> wrong, math.Random rnd) {
    final all = <String>[right, ...wrong]..shuffle(rnd);
    return (all, all.indexOf(right));
  }

  /// Opening phrases of look-alike / neighbouring ayahs, different from [rightKey].
  static List<String> _startDistractors(int g, String rightKey, int n, math.Random rnd, {int words = 5}) {
    final cands = <int>[...HifzIndex.lookAlikes(g)..shuffle(rnd)];
    final (s, _) = QuranMeta.fromGlobal(g);
    final cnt = QuranMeta.ayahCount(s);
    final first = QuranMeta.globalAyah(s, 1);
    for (var i = 0; i < 14; i++) {
      cands.add(first + rnd.nextInt(cnt));
    }
    for (var i = 0; i < 20; i++) {
      cands.add(1 + rnd.nextInt(QuranMeta.totalAyahs));
    }
    final seen = <String>{rightKey};
    final out = <String>[];
    for (final c in cands) {
      if (c == g) continue;
      final w = HifzText.words(_text(c));
      if (w.length < 2) continue;
      final head = _head(w, words);
      final k = HifzText.key(head);
      if (seen.add(k)) out.add(head);
      if (out.length >= n) break;
    }
    return out;
  }

  // ───────────── next ayah ─────────────
  static HifzQuestion? _next(int g, math.Random rnd) {
    final (s, a) = QuranMeta.fromGlobal(g);
    if (a >= QuranMeta.ayahCount(s)) return null;
    final cur = HifzText.ayahWords(s, a);
    final nxt = HifzText.ayahWords(s, a + 1);
    if (cur.length < 2 || nxt.length < 2) return null;
    final right = _head(nxt);
    final wrong = _startDistractors(g + 1, HifzText.key(right), 3, rnd);
    if (wrong.length < 3) return null;
    final (opts, ci) = _shuffle(right, wrong, rnd);
    final shown = cur.length > 14 ? '… ${cur.sublist(cur.length - 14).join(' ')}' : cur.join(' ');
    return HifzQuestion(
      type: HifzQType.nextAyah,
      global: g,
      promptAr: 'ما بداية الآية التي تلي هذه الآية؟',
      promptEn: 'How does the ayah that follows this one begin?',
      body: shown,
      options: opts,
      correct: ci,
      reveal: nxt.join(' '),
    );
  }

  // ───────────── complete the ending ─────────────
  static HifzQuestion? _ending(int g, math.Random rnd) {
    final (s, a) = QuranMeta.fromGlobal(g);
    final w = HifzText.ayahWords(s, a);
    if (w.length < 6) return null;
    final cut = (w.length * 0.55).ceil().clamp(2, w.length - 2);
    final shownWords = w.take(cut).toList();
    final rightWords = w.skip(cut).toList();
    final right = rightWords.take(6).join(' ');
    final rightKey = HifzText.key(right);
    // endings of other ayahs of the same surah first (similar rhyme), then anywhere
    final cands = <int>[];
    final first = QuranMeta.globalAyah(s, 1);
    final cnt = QuranMeta.ayahCount(s);
    for (var i = 0; i < 20; i++) {
      cands.add(first + rnd.nextInt(cnt));
    }
    for (var i = 0; i < 20; i++) {
      cands.add(1 + rnd.nextInt(QuranMeta.totalAyahs));
    }
    final seen = <String>{rightKey};
    final wrong = <String>[];
    for (final c in cands) {
      if (c == g) continue;
      final cw = HifzText.words(_text(c));
      if (cw.length < 4) continue;
      final n = math.min(rightWords.length, 6);
      final end = cw.skip(math.max(1, cw.length - n)).join(' ');
      if (seen.add(HifzText.key(end))) wrong.add(end);
      if (wrong.length >= 3) break;
    }
    if (wrong.length < 3) return null;
    final (opts, ci) = _shuffle(right, wrong, rnd);
    return HifzQuestion(
      type: HifzQType.completeEnding,
      global: g,
      promptAr: 'أكمل الآية:',
      promptEn: 'Complete the ayah:',
      body: '${shownWords.join(' ')} …',
      options: opts,
      correct: ci,
      reveal: w.join(' '),
    );
  }

  // ───────────── missing word ─────────────
  static HifzQuestion? _missing(int g, math.Random rnd) {
    final (s, a) = QuranMeta.fromGlobal(g);
    final w = HifzText.ayahWords(s, a);
    if (w.length < 4) return null;
    final good = <int>[for (var i = 0; i < w.length; i++) if (HifzText.key(w[i]).length >= 3) i];
    if (good.isEmpty) return null;
    final i = good[rnd.nextInt(good.length)];
    final right = w[i];
    final rightKey = HifzText.key(right);
    final bag = <String>[];
    final cnt = QuranMeta.ayahCount(s);
    for (var k = 0; k < 8; k++) {
      final ww = HifzText.ayahWords(s, 1 + rnd.nextInt(cnt));
      bag.addAll(ww);
    }
    for (var k = 0; k < 6; k++) {
      bag.addAll(HifzText.words(_text(1 + rnd.nextInt(QuranMeta.totalAyahs))));
    }
    bag.shuffle(rnd);
    final seen = <String>{rightKey};
    final wrong = <String>[];
    // prefer words of similar length
    for (final pass in [1, 2]) {
      for (final c in bag) {
        final ck = HifzText.key(c);
        if (ck.length < 2) continue;
        if (pass == 1 && (ck.length - rightKey.length).abs() > 1) continue;
        if (seen.add(ck)) wrong.add(c);
        if (wrong.length >= 3) break;
      }
      if (wrong.length >= 3) break;
    }
    if (wrong.length < 3) return null;
    final (opts, ci) = _shuffle(right, wrong, rnd);
    final shown = [for (var k = 0; k < w.length; k++) k == i ? '_____' : w[k]].join(' ');
    return HifzQuestion(
      type: HifzQType.missingWord,
      global: g,
      promptAr: 'اختر الكلمة الناقصة:',
      promptEn: 'Pick the missing word:',
      body: shown,
      options: opts,
      correct: ci,
      reveal: w.join(' '),
    );
  }

  // ───────────── word order ─────────────
  static HifzQuestion? _order(int g, math.Random rnd) {
    final (s, a) = QuranMeta.fromGlobal(g);
    final w = HifzText.ayahWords(s, a);
    if (w.length < 4) return null;
    final n = math.min(w.length, 5 + rnd.nextInt(3));
    final seg = w.take(n).toList();
    final shuffled = List<String>.from(seg);
    var tries = 0;
    do {
      shuffled.shuffle(rnd);
    } while (tries++ < 8 && shuffled.join('|') == seg.join('|'));
    if (shuffled.join('|') == seg.join('|')) return null;
    return HifzQuestion(
      type: HifzQType.wordOrder,
      global: g,
      promptAr: 'رتّب كلمات بداية الآية:',
      promptEn: 'Put the opening words of the ayah in order:',
      pieces: shuffled,
      answer: seg,
      reveal: w.join(' '),
    );
  }

  // ───────────── which surah ─────────────
  static HifzQuestion? _surah(int g, math.Random rnd) {
    final (s, a) = QuranMeta.fromGlobal(g);
    final w = HifzText.ayahWords(s, a);
    if (w.length < 4) return null;
    final others = <int>{};
    var guard = 0;
    while (others.length < 3 && guard++ < 60) {
      // half the distractors are neighbours (harder), half random
      final o = guard.isEven
          ? (s + (rnd.nextInt(9) - 4)).clamp(1, 114)
          : 1 + rnd.nextInt(114);
      if (o != s) others.add(o);
    }
    if (others.length < 3) return null;
    String nm(int n) => QuranTextSource.meta(n).name;
    final (opts, ci) = _shuffle(nm(s), others.map(nm).toList(), rnd);
    return HifzQuestion(
      type: HifzQType.whichSurah,
      global: g,
      promptAr: 'هذه الآية من أي سورة؟',
      promptEn: 'Which surah is this ayah from?',
      body: w.length > 18 ? '${w.take(18).join(' ')} …' : w.join(' '),
      options: opts,
      correct: ci,
      reveal: '${nm(s)} · ${a}',
      optionsAreQuran: false,
    );
  }

  // ───────────── ayah number ─────────────
  static HifzQuestion? _number(int g, math.Random rnd) {
    final (s, a) = QuranMeta.fromGlobal(g);
    final cnt = QuranMeta.ayahCount(s);
    if (cnt < 6) return null;
    final w = HifzText.ayahWords(s, a);
    if (w.length < 3) return null;
    final others = <int>{};
    var guard = 0;
    while (others.length < 3 && guard++ < 60) {
      final o = (a + (rnd.nextInt(11) - 5)).clamp(1, cnt);
      if (o != a) others.add(o);
    }
    if (others.length < 3) return null;
    final (opts, ci) = _shuffle('$a', others.map((e) => '$e').toList(), rnd);
    return HifzQuestion(
      type: HifzQType.ayahNumber,
      global: g,
      promptAr: 'ما رقم هذه الآية في ${QuranTextSource.meta(s).name}؟',
      promptEn: 'What is the number of this ayah in ${QuranTextSource.meta(s).englishName}?',
      body: w.length > 16 ? '${w.take(16).join(' ')} …' : w.join(' '),
      options: opts,
      correct: ci,
      reveal: '$a',
      optionsAreQuran: false,
    );
  }

  // ───────────── listen ─────────────
  static HifzQuestion? _listen(int g, math.Random rnd) {
    final (s, a) = QuranMeta.fromGlobal(g);
    final w = HifzText.ayahWords(s, a);
    if (w.length < 3) return null;
    final right = _head(w);
    final wrong = _startDistractors(g, HifzText.key(right), 3, rnd);
    if (wrong.length < 3) return null;
    final (opts, ci) = _shuffle(right, wrong, rnd);
    return HifzQuestion(
      type: HifzQType.listen,
      global: g,
      promptAr: 'استمع إلى الآية، ثم اختر بدايتها:',
      promptEn: 'Listen, then choose how the ayah begins:',
      options: opts,
      correct: ci,
      reveal: w.join(' '),
    );
  }
}
