import 'dart:math' as math;
import '../quran_meta.dart';
import 'arabic_normalizer.dart';

/// Where the engine reads the mushaf from. The app uses the bundled `quran` package
/// ([QuranPackageSource]); tests plug in a tiny fake. Keeps this file free of Flutter/packages.
abstract class VerseSource {
  /// Ayah text WITH tashkeel (display form), without the verse-end symbol.
  String verse(int surah, int ayah);
  int juz(int surah, int ayah);
  int page(int surah, int ayah);
  String surahNameAr(int surah);
  bool isMakki(int surah);
  (int, int) firstAyahOfPage(int page);
  int get totalPages;
}

enum MatchMode { anywhere, startsWith, endsWith }

class SearchFilter {
  final int? surah;
  final int? juz;
  final bool? makki; // true = Makki only, false = Madani only
  final Set<int>? onlyGlobals; // restrict to these ayahs (my marks, shared ayahs…)
  const SearchFilter({this.surah, this.juz, this.makki, this.onlyGlobals});
  bool get isEmpty => surah == null && juz == null && makki == null && onlyGlobals == null;
}

class SearchHit {
  final int global; // 1..6236
  final double score;
  const SearchHit(this.global, this.score);
  (int, int) get ref => QuranMeta.fromGlobal(global);
}

class WordStats {
  final int occurrences;
  final int ayahs;
  final Map<int, int> bySurah; // surah → occurrences
  final int makkiOccurrences;
  final int madaniOccurrences;
  const WordStats(this.occurrences, this.ayahs, this.bySurah, this.makkiOccurrences, this.madaniOccurrences);
  int get surahs => bySurah.length;
}

class SearchOutcome {
  final String raw;
  final List<String> tokens;
  final List<SearchHit> hits;
  final Set<String> highlight; // normalized vocabulary words to highlight
  final bool partial; // no ayah had every word → showing the closest ones
  final String? didYouMean;
  final WordStats? stats;
  final MatchMode mode;
  const SearchOutcome({
    required this.raw,
    required this.tokens,
    required this.hits,
    required this.highlight,
    this.partial = false,
    this.didYouMean,
    this.stats,
    this.mode = MatchMode.anywhere,
  });
  static const empty = SearchOutcome(raw: '', tokens: [], hits: [], highlight: {});
}

class SimilarAyah {
  final int global;
  final double score;
  const SimilarAyah(this.global, this.score);
}

class WordDiff {
  /// true = this display token is NOT matched in the other ayah.
  final List<bool> aDiff;
  final List<bool> bDiff;
  const WordDiff(this.aDiff, this.bDiff);
}

class FrequentWord {
  final String word; // plain (no tashkeel) most common surface form of the group
  final int count;
  const FrequentWord(this.word, this.count);
}

class _Parsed {
  final List<String> tokens;
  final List<String> phrases;
  final bool orMode;
  final MatchMode mode;
  const _Parsed(this.tokens, this.phrases, this.orMode, this.mode);
}

/// Offline Quran search over the 6236 ayahs: normalized inverted index, fuzzy / stem / phonetic
/// matching, phrases, AND/OR, start/end of ayah, statistics, similar ayahs.
class QuranSearchEngine {
  QuranSearchEngine(this.source);
  final VerseSource source;

  bool _ready = false;
  bool get isReady => _ready;

  late List<String> _norm; // index 0 = global ayah 1
  late List<List<String>> _words;
  late Map<String, List<int>> _post;
  late List<String> _vocab;
  late List<String> _vStem;
  late List<String> _vPhon;
  late List<String> _vSkel; // word without alef: العالمين ≈ العلمين (Uthmani drops medial alefs)
  final Map<String, Map<String, double>> _vmCache = {};
  List<int>? _juzCache;

  // similar-ayah structures (built lazily)
  List<Set<int>>? _uni;
  List<Set<int>>? _bi;

  /// Normalizes every ayah. Heavy part: run it in an isolate in the app.
  static List<String> buildNormalized(VerseSource source) {
    final out = List<String>.filled(QuranMeta.totalAyahs, '');
    var g = 0;
    for (var s = 1; s <= 114; s++) {
      final n = QuranMeta.ayahCount(s);
      for (var a = 1; a <= n; a++) {
        out[g++] = ArabicNormalizer.normalize(source.verse(s, a));
      }
    }
    return out;
  }

  void attach(List<String> normalized) {
    _norm = normalized;
    _words = [for (final n in normalized) ArabicNormalizer.tokens(n)];
    final post = <String, List<int>>{};
    for (var i = 0; i < _words.length; i++) {
      final seen = <String>{};
      for (final w in _words[i]) {
        if (seen.add(w)) (post[w] ??= <int>[]).add(i);
      }
    }
    _post = post;
    _vocab = post.keys.toList();
    _vStem = [for (final w in _vocab) ArabicNormalizer.stem(w)];
    _vPhon = [for (final w in _vocab) ArabicNormalizer.phonetic(w)];
    _vSkel = [for (final w in _vocab) _skel(w)];
    _vmCache.clear();
    _uni = null;
    _bi = null;
    _ready = true;
  }

  // ───────────────────────── basic accessors ─────────────────────────
  String normalizedText(int global) => _norm[global - 1];
  List<String> wordsOf(int global) => _words[global - 1];
  int get vocabularySize => _vocab.length;
  int docFreq(String normalizedWord) => _post[normalizedWord]?.length ?? 0;

  String displayText(int global) {
    final (s, a) = QuranMeta.fromGlobal(global);
    return source.verse(s, a);
  }

  List<String> displayTokens(int global) =>
      displayText(global).split(' ').where((t) => t.isNotEmpty).toList();

  int juzOf(int global) {
    _juzCache ??= List<int>.filled(QuranMeta.totalAyahs + 1, 0);
    var j = _juzCache![global];
    if (j == 0) {
      final (s, a) = QuranMeta.fromGlobal(global);
      j = source.juz(s, a);
      _juzCache![global] = j;
    }
    return j;
  }

  // ───────────────────────── query parsing ─────────────────────────
  static const _startWords = {
    'تبدا', 'يبدا', 'تبتدي', 'يبتدي', 'بدايه', 'ابتدا', 'تبدءا',
  };
  static const _endWords = {
    'تنتهي', 'ينتهي', 'نهايه', 'انتهاء', 'انتها', 'تنتهى',
  };
  static const _leadFillers = {
    'ايه', 'ايات', 'الايه', 'الايات', 'اللي', 'الي',
  };

  _Parsed _parse(String rawIn, MatchMode requested) {
    var raw = ArabicNormalizer.digitsToLatin(rawIn);
    final phrases = <String>[];
    raw = raw.replaceAllMapped(RegExp('["“”«»]([^"“”«»]+)["“”«»]'), (m) {
      final p = ArabicNormalizer.normalize(m.group(1)!);
      if (p.isNotEmpty) phrases.add(p);
      return ' ';
    });
    if (ArabicNormalizer.hasLatinLetters(raw) && !ArabicNormalizer.hasArabic(raw)) {
      raw = ArabicNormalizer.fromArabizi(raw);
    }
    final orMode = raw.contains('|') || RegExp(r'(^|\s)(أو|او)(\s|$)').hasMatch(raw);
    var toks = ArabicNormalizer.tokens(ArabicNormalizer.normalize(raw.replaceAll('|', ' او ')));
    var mode = requested;
    if (toks.isNotEmpty && mode == MatchMode.anywhere) {
      if (_startWords.contains(toks.first)) {
        mode = MatchMode.startsWith;
        toks = toks.sublist(1);
      } else if (_endWords.contains(toks.first)) {
        mode = MatchMode.endsWith;
        toks = toks.sublist(1);
      }
      if (mode != MatchMode.anywhere && toks.isNotEmpty && toks.first == 'ب') toks = toks.sublist(1);
    }
    if (orMode) toks = toks.where((t) => t != 'او').toList();
    while (toks.length > 1 && _leadFillers.contains(toks.first)) {
      toks = toks.sublist(1);
    }
    return _Parsed(toks, phrases, orMode, mode);
  }

  // ───────────────────────── vocabulary matching ─────────────────────────
  /// word → score for one query token. Strong channels first; fuzzy / sound-alike only
  /// when nothing strong exists (keeps counts honest).
  static String _skel(String w) => w.length <= 2 ? w : w.replaceAll('ا', '');

  Map<String, double> _matchVocab(String tok) {
    final cached = _vmCache[tok];
    if (cached != null) return cached;
    final res = <String, double>{};
    final ts = ArabicNormalizer.stem(tok);
    final tk = _skel(tok);
    var strong = false;
    for (var k = 0; k < _vocab.length; k++) {
      final w = _vocab[k];
      double sc = 0;
      if (w == tok) {
        sc = 10;
      } else if (tok.length >= 2 && w.startsWith(tok)) {
        sc = 8;
      } else if (tk.length >= 3 && _vSkel[k] == tk) {
        sc = 7;
      } else if (tok.length >= 3 && ts.length >= 3 && _vStem[k] == ts) {
        sc = 6;
      } else if (tok.length >= 3 && w.contains(tok)) {
        sc = 3;
      }
      if (sc > 0) {
        res[w] = sc;
        if (sc >= 6) strong = true;
      }
    }
    if (!strong && tok.length >= 3) {
      final maxD = tok.length >= 8 ? 2 : (tok.length >= 5 ? 1 : (tok.length == 4 ? 1 : 0));
      final tp = ArabicNormalizer.phonetic(tok);
      for (var k = 0; k < _vocab.length; k++) {
        final w = _vocab[k];
        double sc = 0;
        if (maxD > 0) {
          final d = math.min(
            ArabicNormalizer.editDistance(tok, w, maxD),
            ArabicNormalizer.editDistance(ts, _vStem[k], maxD),
          );
          if (d <= maxD) sc = d <= 1 ? 4.0 : 3.5;
        }
        if (sc == 0 && tp.length >= 3 && _vPhon[k] == tp) sc = 3.2;
        if (sc > 0 && (res[w] ?? 0) < sc) res[w] = sc;
      }
    }
    if (_vmCache.length > 120) _vmCache.clear();
    _vmCache[tok] = res;
    return res;
  }

  Map<int, double> _ayahScores(Map<String, double> vm) {
    final m = <int, double>{};
    vm.forEach((w, sc) {
      final p = _post[w];
      if (p == null) return;
      for (final i in p) {
        if ((m[i] ?? 0) < sc) m[i] = sc;
      }
    });
    return m;
  }

  bool _containsPhrase(int i, String phrase) => ' ${_norm[i]} '.contains(' $phrase ');

  bool _seq(List<String> words, List<Set<String>> sets, int at) {
    if (at < 0 || at + sets.length > words.length) return false;
    for (var k = 0; k < sets.length; k++) {
      if (!sets[k].contains(words[at + k])) return false;
    }
    return true;
  }

  bool _contiguous(List<String> words, List<Set<String>> sets) {
    for (var p = 0; p + sets.length <= words.length; p++) {
      if (_seq(words, sets, p)) return true;
    }
    return false;
  }

  bool _inOrder(List<String> words, List<Set<String>> sets) {
    var k = 0;
    for (final w in words) {
      if (k < sets.length && sets[k].contains(w)) k++;
    }
    return k == sets.length;
  }

  // ───────────────────────── search ─────────────────────────
  SearchOutcome search(
    String raw, {
    MatchMode mode = MatchMode.anywhere,
    SearchFilter filter = const SearchFilter(),
    bool forceOr = false,
    int partialCap = 60,
  }) {
    if (!_ready) return SearchOutcome.empty;
    final p = _parse(raw, mode);
    if (p.tokens.isEmpty && p.phrases.isEmpty) return SearchOutcome(raw: raw, tokens: const [], hits: const [], highlight: const {});
    final orMode = p.orMode || forceOr;

    // per-token vocabulary matches
    final vms = <Map<String, double>>[];
    final usableTokens = <String>[];
    final unknown = <String>[];
    for (final t in p.tokens) {
      final vm = _matchVocab(t);
      if (vm.isEmpty) {
        unknown.add(t);
      } else {
        vms.add(vm);
        usableTokens.add(t);
      }
    }

    // did-you-mean: tokens whose best channel was fuzzy / phonetic
    String? didYouMean;
    {
      var changed = false;
      final fixed = <String>[];
      for (final t in p.tokens) {
        final vm = _vmCache[t] ?? const <String, double>{};
        final hasStrong = vm.values.any((s) => s >= 6);
        if (!hasStrong && vm.isNotEmpty) {
          String? best;
          var bestKey = -1.0;
          vm.forEach((w, sc) {
            final key = sc * 100000 + docFreq(w);
            if (key > bestKey) {
              bestKey = key;
              best = w;
            }
          });
          if (best != null) {
            fixed.add(best!);
            changed = true;
            continue;
          }
        }
        fixed.add(t);
      }
      if (changed) didYouMean = fixed.join(' ');
    }

    // candidates
    final tokenMaps = [for (final vm in vms) _ayahScores(vm)];
    Set<int>? cand;
    var partial = false;
    final phraseSets = <Set<int>>[];
    for (final ph in p.phrases) {
      final s = <int>{};
      for (var i = 0; i < _norm.length; i++) {
        if (_containsPhrase(i, ph)) s.add(i);
      }
      phraseSets.add(s);
    }

    if (tokenMaps.isNotEmpty) {
      if (orMode) {
        cand = <int>{};
        for (final m in tokenMaps) {
          cand.addAll(m.keys);
        }
      } else {
        final sorted = [...tokenMaps]..sort((a, b) => a.length.compareTo(b.length));
        cand = sorted.first.keys.toSet();
        for (var k = 1; k < sorted.length && cand!.isNotEmpty; k++) {
          cand = cand.where(sorted[k].containsKey).toSet();
        }
      }
    }
    for (final s in phraseSets) {
      cand = cand == null ? Set<int>.of(s) : cand.intersection(s);
    }
    cand ??= <int>{};

    // nothing has all the words → closest ayahs (IDF weighted)
    Map<int, double>? partialScore;
    if (cand.isEmpty && !orMode && tokenMaps.length >= 2 && p.phrases.isEmpty) {
      partial = true;
      partialScore = {};
      final need = tokenMaps.length >= 3 ? 2 : 1;
      final counts = <int, int>{};
      for (var k = 0; k < tokenMaps.length; k++) {
        final df = math.max(1, _tokenDf(vms[k]));
        final idf = math.log(QuranMeta.totalAyahs / df) + 0.5;
        tokenMaps[k].forEach((i, sc) {
          counts[i] = (counts[i] ?? 0) + 1;
          partialScore![i] = (partialScore[i] ?? 0) + sc * idf;
        });
      }
      cand = counts.entries.where((e) => e.value >= need).map((e) => e.key).toSet();
    }

    // filters
    final needJuz = filter.juz != null;
    cand = cand.where((i) {
      final g = i + 1;
      final (s, _) = QuranMeta.fromGlobal(g);
      if (filter.surah != null && s != filter.surah) return false;
      if (filter.makki != null && source.isMakki(s) != filter.makki) return false;
      if (filter.onlyGlobals != null && !filter.onlyGlobals!.contains(g)) return false;
      if (needJuz && juzOf(g) != filter.juz) return false;
      return true;
    }).toSet();

    // start / end of ayah
    final sets = <Set<String>>[for (final vm in vms) vm.keys.toSet()];
    if (p.mode != MatchMode.anywhere && sets.isNotEmpty) {
      cand = cand.where((i) {
        final w = _words[i];
        if (w.length < sets.length) return false;
        return p.mode == MatchMode.startsWith ? _seq(w, sets, 0) : _seq(w, sets, w.length - sets.length);
      }).toSet();
    }

    // scoring
    final hits = <SearchHit>[];
    for (final i in cand) {
      double s;
      if (partialScore != null) {
        s = partialScore[i] ?? 0;
      } else {
        s = 0;
        for (final m in tokenMaps) {
          s += m[i] ?? 0;
        }
        if (sets.length >= 2) {
          final w = _words[i];
          if (_contiguous(w, sets)) {
            s += 10;
          } else if (_inOrder(w, sets)) {
            s += 4;
          }
        }
        if (p.phrases.isNotEmpty) s += 15;
      }
      s += 2.0 / (1 + _words[i].length / 12.0);
      hits.add(SearchHit(i + 1, s));
    }
    hits.sort((a, b) {
      final c = b.score.compareTo(a.score);
      return c != 0 ? c : a.global.compareTo(b.global);
    });
    final limited = partial && hits.length > partialCap ? hits.sublist(0, partialCap) : hits;

    // highlight + stats
    final highlight = <String>{};
    for (final vm in vms) {
      vm.forEach((w, sc) {
        if (sc >= 3) highlight.add(w);
      });
    }
    for (final ph in p.phrases) {
      highlight.addAll(ArabicNormalizer.tokens(ph));
    }

    WordStats? stats;
    if (!partial && limited.isNotEmpty) {
      if (vms.length == 1 && p.phrases.isEmpty) {
        final strong = <String>{};
        vms.first.forEach((w, sc) {
          if (sc >= 6) strong.add(w);
        });
        final useSet = strong.isEmpty ? vms.first.keys.toSet() : strong;
        stats = _statsFor(limited, (i) {
          var c = 0;
          for (final w in _words[i]) {
            if (useSet.contains(w)) c++;
          }
          return c;
        });
      } else if (vms.isEmpty && p.phrases.length == 1) {
        final ph = ' ${p.phrases.first} ';
        stats = _statsFor(limited, (i) {
          final t = ' ${_norm[i]} ';
          var c = 0, at = 0;
          while ((at = t.indexOf(ph, at)) != -1) {
            c++;
            at += ph.length - 1;
          }
          return c;
        });
      }
    }

    return SearchOutcome(
      raw: raw,
      tokens: p.tokens,
      hits: limited,
      highlight: highlight,
      partial: partial,
      didYouMean: didYouMean,
      stats: stats,
      mode: p.mode,
    );
  }

  int _tokenDf(Map<String, double> vm) {
    var best = 0;
    vm.forEach((w, sc) {
      if (sc >= 6) best += docFreq(w);
    });
    if (best == 0) vm.forEach((w, _) => best += docFreq(w));
    return best;
  }

  WordStats _statsFor(List<SearchHit> hits, int Function(int idx) countIn) {
    final by = <int, int>{};
    var total = 0, ayahs = 0, mk = 0, md = 0;
    for (final h in hits) {
      final c = countIn(h.global - 1);
      if (c == 0) continue;
      final (s, _) = QuranMeta.fromGlobal(h.global);
      by[s] = (by[s] ?? 0) + c;
      total += c;
      ayahs++;
      if (source.isMakki(s)) {
        mk += c;
      } else {
        md += c;
      }
    }
    return WordStats(total, ayahs, by, mk, md);
  }

  // ───────────────────────── autocomplete ─────────────────────────
  /// Vocabulary words that start with [prefix] (normalized), most frequent first.
  List<(String, int)> wordSuggestions(String prefix, {int limit = 6}) {
    if (!_ready) return const [];
    final p = ArabicNormalizer.normalize(prefix);
    if (p.length < 2) return const [];
    final out = <(String, int)>[];
    for (final w in _vocab) {
      if (w.startsWith(p) && w != p) out.add((w, _post[w]!.length));
    }
    out.sort((a, b) => b.$2.compareTo(a.$2));
    return out.length > limit ? out.sublist(0, limit) : out;
  }

  // ───────────────────────── similar ayahs (mutashabihat) ─────────────────────────
  void _ensureSimilar() {
    if (_uni != null) return;
    final id = <String, int>{};
    for (final w in _vocab) {
      id[w] = id.length;
    }
    final uni = <Set<int>>[];
    final bi = <Set<int>>[];
    for (final ws in _words) {
      final u = <int>{};
      final b = <int>{};
      for (var k = 0; k < ws.length; k++) {
        u.add(id[ws[k]]!);
        if (k > 0) b.add(id[ws[k - 1]]! * 100003 + id[ws[k]]!);
      }
      uni.add(u);
      bi.add(b);
    }
    _uni = uni;
    _bi = bi;
  }

  /// Ayahs that look like [global]: shared word pairs, shared words, same opening.
  List<SimilarAyah> similar(int global, {int limit = 12, double minScore = 0.42}) {
    if (!_ready) return const [];
    _ensureSimilar();
    final a = global - 1;
    final ua = _uni![a], ba = _bi![a];
    if (ua.length < 2) return const [];
    final wa = _words[a];
    final out = <SimilarAyah>[];
    for (var i = 0; i < _words.length; i++) {
      if (i == a) continue;
      final ub = _uni![i];
      if (ub.length < 2) continue;
      var inter = 0;
      for (final x in ub) {
        if (ua.contains(x)) inter++;
      }
      if (inter < 2) continue;
      final jac = inter / (ua.length + ub.length - inter);
      var biHit = 0;
      final bb = _bi![i];
      for (final x in bb) {
        if (ba.contains(x)) biHit++;
      }
      final biDen = math.min(ba.length, bb.length);
      final biRatio = biDen == 0 ? 0.0 : biHit / biDen;
      var score = 0.55 * biRatio + 0.45 * jac;
      final wb = _words[i];
      if (wa.length >= 3 && wb.length >= 3 && wa[0] == wb[0] && wa[1] == wb[1] && wa[2] == wb[2]) score += 0.12;
      if (score >= minScore) out.add(SimilarAyah(i + 1, score));
    }
    out.sort((x, y) => y.score.compareTo(x.score));
    return out.length > limit ? out.sublist(0, limit) : out;
  }

  // ───────────────────────── compare two ayahs ─────────────────────────
  /// Word-level diff (LCS on normalized words). Tokens with no letters (waqf signs) are never "different".
  static WordDiff diff(List<String> a, List<String> b) {
    final na = [for (final t in a) ArabicNormalizer.normalize(t)];
    final nb = [for (final t in b) ArabicNormalizer.normalize(t)];
    final ia = [for (var i = 0; i < na.length; i++) if (na[i].isNotEmpty) i];
    final ib = [for (var i = 0; i < nb.length; i++) if (nb[i].isNotEmpty) i];
    final n = ia.length, m = ib.length;
    final dp = List.generate(n + 1, (_) => List<int>.filled(m + 1, 0));
    for (var i = n - 1; i >= 0; i--) {
      for (var j = m - 1; j >= 0; j--) {
        dp[i][j] = na[ia[i]] == nb[ib[j]] ? dp[i + 1][j + 1] + 1 : math.max(dp[i + 1][j], dp[i][j + 1]);
      }
    }
    final da = List<bool>.filled(a.length, false);
    final db = List<bool>.filled(b.length, false);
    var i = 0, j = 0;
    while (i < n && j < m) {
      if (na[ia[i]] == nb[ib[j]]) {
        i++;
        j++;
      } else if (dp[i + 1][j] >= dp[i][j + 1]) {
        da[ia[i]] = true;
        i++;
      } else {
        db[ib[j]] = true;
        j++;
      }
    }
    while (i < n) {
      da[ia[i++]] = true;
    }
    while (j < m) {
      db[ib[j++]] = true;
    }
    return WordDiff(da, db);
  }

  // ───────────────────────── frequent words of a surah ─────────────────────────
  static const _stop = {
    'من', 'في', 'علي', 'الي', 'عن', 'ما', 'لا', 'ان', 'انه',
    'انها', 'انهم', 'الذي', 'الذين', 'التي', 'هو', 'هي', 'هم', 'هن',
    'انت', 'انتم', 'نحن', 'ذلك', 'هذا', 'هذه', 'اولئك', 'كان', 'كانوا',
    'كل', 'ثم', 'او', 'ام', 'قد', 'لم', 'لن', 'اذا', 'اذ',
    'بل', 'هل', 'ولا', 'وما', 'ومن', 'وان', 'واذا', 'وقد', 'فمن',
    'فما', 'فلا', 'ولم', 'ولن', 'فيها', 'فيه', 'به', 'بها', 'بهم',
    'له', 'لهم', 'لها', 'منهم', 'منه', 'منها', 'عليهم', 'عليه', 'عليها',
    'اليه', 'اليهم', 'ربهم', 'الله', 'اللذين', 'تلك', 'لكن', 'ولكن', 'حتي',
    'مع', 'بين', 'عند', 'كما', 'لو', 'ولو', 'ايها', 'يا', 'ياايها',
    'ذلكم', 'الا', 'الم', 'ماذا', 'كيف', 'اين', 'متي', 'فان', 'فاذا',
    'لان', 'وهو', 'وهم', 'وهي', 'فهو', 'فهم', 'اي', 'كلا',
  };

  /// Most repeated meaningful words of one surah, merging forms of the same stem.
  List<FrequentWord> topWords(int surah, {int limit = 18}) {
    if (!_ready) return const [];
    final start = QuranMeta.globalAyah(surah, 1) - 1;
    final end = start + QuranMeta.ayahCount(surah);
    final groups = <String, Map<String, int>>{};
    for (var i = start; i < end; i++) {
      for (final w in _words[i]) {
        if (w.length <= 2 || _stop.contains(w)) continue;
        final st = ArabicNormalizer.stem(w);
        if (_stop.contains(st) || st.length < 3) continue;
        final g = groups.putIfAbsent(st, () => <String, int>{});
        g[w] = (g[w] ?? 0) + 1;
      }
    }
    final out = <FrequentWord>[];
    groups.forEach((st, forms) {
      var total = 0;
      String top = '';
      var topC = -1;
      forms.forEach((f, c) {
        total += c;
        if (c > topC) {
          topC = c;
          top = f;
        }
      });
      out.add(FrequentWord(top, total));
    });
    out.sort((a, b) => b.count.compareTo(a.count));
    return out.length > limit ? out.sublist(0, limit) : out;
  }
}
