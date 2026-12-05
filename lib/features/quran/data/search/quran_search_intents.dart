import 'arabic_normalizer.dart';
import '../quran_meta.dart';
import 'quran_search_engine.dart';
import 'quran_topics.dart';

enum ShortcutKind { ayah, range, surah, page, juz, hizb, famous }

/// A "go there" result produced by understanding WHAT the user typed.
class Shortcut {
  final ShortcutKind kind;
  final String title;
  final String subtitle;
  final int? surah;
  final int? ayah;
  final int? page;
  final int? juz;
  final int? hizb;
  final List<(int, int)> refs;
  const Shortcut({
    required this.kind,
    required this.title,
    this.subtitle = '',
    this.surah,
    this.ayah,
    this.page,
    this.juz,
    this.hizb,
    this.refs = const [],
  });

  /// Where to open the mushaf. Hizb needs the app's hizb table, so it is resolved by the UI.
  (int, int)? target(VerseSource src) {
    switch (kind) {
      case ShortcutKind.ayah:
        return (surah!, ayah!);
      case ShortcutKind.range:
      case ShortcutKind.famous:
        return refs.isEmpty ? null : refs.first;
      case ShortcutKind.surah:
        return (surah!, 1);
      case ShortcutKind.page:
        return src.firstAyahOfPage(page!);
      case ShortcutKind.juz:
        return QuranMeta.juzStarts[juz! - 1];
      case ShortcutKind.hizb:
        return null;
    }
  }

  /// Ayahs to show as direct results under the shortcut.
  bool get pinsAyahs => kind == ShortcutKind.ayah || kind == ShortcutKind.range || kind == ShortcutKind.famous;
}

class FamousAyah {
  final String title;
  final List<String> aliases;
  final List<(int, int)> refs;
  const FamousAyah(this.title, this.aliases, this.refs);
}

class SearchSuggestion {
  final String kind; // surah | famous | topic | word
  final String label;
  final String sub;
  final String query; // what goes into the search box when tapped
  const SearchSuggestion(this.kind, this.label, this.sub, this.query);
}

class QuranIntents {
  QuranIntents(this.source) {
    for (var s = 1; s <= 114; s++) {
      var n = ArabicNormalizer.normalize(source.surahNameAr(s));
      if (n.startsWith('سوره ')) n = n.substring(5);
      _names[s] = n;
      _noAl[s] = _stripAl(n);
    }
    _aliases.forEach((alias, s) => _aliasNorm[ArabicNormalizer.normalize(alias)] = s);
    for (final f in famous) {
      _famousNorm[f] = [for (final a in f.aliases) ArabicNormalizer.normalize(a)];
    }
  }

  final VerseSource source;
  final Map<int, String> _names = {};
  final Map<int, String> _noAl = {};
  final Map<String, int> _aliasNorm = {};
  final Map<FamousAyah, List<String>> _famousNorm = {};

  static String _stripAl(String s) => s.startsWith('ال') && s.length > 3 ? s.substring(2) : s;

  static const Map<String, int> _aliases = {
    'أم الكتاب': 1, 'فاتحة الكتاب': 1, 'السبع المثاني': 1,
    'التوحيد': 112, 'قل هو الله أحد': 112,
    'تبت': 111, 'اللهب': 111,
    'براءة': 9, 'بني إسرائيل': 17, 'المؤمن': 40, 'حم السجدة': 41, 'القتال': 47, 'الدهر': 76, 'تبارك': 67,
    'المعوذتين': 113, 'قل أعوذ برب الفلق': 113, 'قل أعوذ برب الناس': 114,
    'أرأيت': 107, 'الدين': 107,
  };

  static const List<FamousAyah> famous = [
    FamousAyah('آية الكرسي', ['آية الكرسي', 'اية الكرسي', 'الكرسي', 'أعظم آية'], [(2, 255)]),
    FamousAyah('خواتيم سورة البقرة', ['خواتيم البقرة', 'خواتيم سورة البقرة', 'آخر آيتين من البقرة', 'اواخر البقرة'], [(2, 285), (2, 286)]),
    FamousAyah('آية الدين (أطول آية)', ['آية الدين', 'آية المداينة', 'أطول آية', 'اطول اية'], [(2, 282)]),
    FamousAyah('آية النور', ['آية النور', 'اية النور', 'الله نور السماوات'], [(24, 35)]),
    FamousAyah('آيات الشفاء', ['آيات الشفاء', 'ايات الشفاء', 'الشفاء'], [(9, 14), (10, 57), (16, 69), (17, 82), (26, 80), (41, 44)]),
    FamousAyah('آية الوضوء', ['آية الوضوء', 'اية الوضوء', 'الوضوء'], [(5, 6)]),
    FamousAyah('آية الصيام', ['آية الصيام', 'اية الصيام'], [(2, 183)]),
    FamousAyah('آية البر', ['آية البر', 'اية البر'], [(2, 177)]),
    FamousAyah('آية الغار', ['آية الغار', 'اية الغار', 'لا تحزن إن الله معنا'], [(9, 40)]),
    FamousAyah('آية المباهلة', ['آية المباهلة', 'اية المباهلة'], [(3, 61)]),
    FamousAyah('آية الأمانة', ['آية الأمانة', 'اية الامانة'], [(33, 72)]),
    FamousAyah('آية الشهادة', ['آية الشهادة', 'اية الشهادة', 'شهد الله'], [(3, 18)]),
    FamousAyah('آية الصلاة على النبي', ['الصلاة على النبي', 'آية الصلاة على النبي', 'ان الله وملائكته يصلون'], [(33, 56)]),
    FamousAyah('آية العدل والإحسان', ['آية العدل والإحسان', 'ان الله يأمر بالعدل والاحسان'], [(16, 90)]),
    FamousAyah('أول ما نزل من القرآن', ['أول آية نزلت', 'اول ما نزل', 'اقرأ باسم ربك'], [(96, 1)]),
    FamousAyah('دعاء يونس', ['دعاء يونس', 'لا إله إلا أنت سبحانك'], [(21, 87)]),
    FamousAyah('دعاء آدم', ['دعاء آدم', 'دعاء ادم', 'ربنا ظلمنا أنفسنا'], [(7, 23)]),
    FamousAyah('ربنا آتنا في الدنيا حسنة', ['ربنا آتنا في الدنيا حسنة', 'ربنا اتنا في الدنيا حسنة'], [(2, 201)]),
  ];

  static const _fillers = {
    'سوره', 'رقم', 'افتح', 'روح', 'اذهب', 'عايز', 'عاوز', 'اقرا', 'اقرأ',
    'اريد', 'ابغي', 'ورني', 'اعرض', 'الي', 'ايه', 'الايه', 'اية', 'ayah',
    'من', 'surah', 'في', 'فى',
  };

  // ───────────────────────── parse ─────────────────────────
  List<Shortcut> parse(String raw) {
    final latin = ArabicNormalizer.digitsToLatin(raw).trim();
    if (latin.isEmpty) return const [];
    final out = <Shortcut>[];

    // 1) 2:255  |  2/255  |  2 255  |  2:255-257
    final m = RegExp(r'^(\d{1,3})\s*[:/.\s]\s*(\d{1,3})(?:\s*[-–]\s*(\d{1,3}))?$').firstMatch(latin);
    if (m != null) {
      final s = int.parse(m.group(1)!), a = int.parse(m.group(2)!);
      final e = m.group(3) == null ? null : int.parse(m.group(3)!);
      final sc = _ayahShortcut(s, a, e);
      if (sc != null) return [sc];
    }

    final n = ArabicNormalizer.normalize(latin);
    final toks = ArabicNormalizer.tokens(n);
    final nums = <int>[];
    final words = <String>[];
    for (final t in toks) {
      final v = int.tryParse(t);
      if (v != null) {
        nums.add(v);
      } else {
        words.add(t);
      }
    }

    // 2) page / juz / hizb
    const pageKw = {'صفحه', 'الصفحه', 'ص', 'page'};
    const juzKw = {'جز', 'الجز', 'ج', 'juz'};
    const hizbKw = {'حزب', 'الحزب', 'hizb'};
    final core = [for (final w in words) if (w != 'رقم') w];
    if (nums.isNotEmpty && core.length == 1) {
      final kw = core.first;
      final v = nums.first;
      if (pageKw.contains(kw) && v >= 1 && v <= source.totalPages) {
        return [Shortcut(kind: ShortcutKind.page, title: 'صفحة $v', subtitle: 'مصحف المدينة', page: v)];
      }
      if (juzKw.contains(kw) && v >= 1 && v <= 30) {
        final st = QuranMeta.juzStarts[v - 1];
        return [Shortcut(kind: ShortcutKind.juz, title: 'الجزء $v', subtitle: 'يبدأ من ${_names[st.$1]} ${st.$2}', juz: v)];
      }
      if (hizbKw.contains(kw) && v >= 1 && v <= 60) {
        return [Shortcut(kind: ShortcutKind.hizb, title: 'الحزب $v', hizb: v)];
      }
    }

    // 3) surah name (+ optional ayah number)
    final namePart = words.where((w) => !_fillers.contains(w)).join(' ');
    if (namePart.isNotEmpty) {
      final cands = _surahCandidates(namePart);
      if (cands.isNotEmpty) {
        final ayahNo = nums.isNotEmpty ? nums.first : null;
        final endNo = nums.length > 1 ? nums[1] : null;
        if (ayahNo != null && cands.length == 1) {
          final sc = _ayahShortcut(cands.first, ayahNo, endNo);
          if (sc != null) return [sc, _surahShortcut(cands.first)];
        }
        for (final s in cands.take(4)) {
          out.add(_surahShortcut(s));
        }
      }
    } else if (nums.length == 2) {
      final sc = _ayahShortcut(nums[0], nums[1], null);
      if (sc != null) return [sc];
    }

    // 4) famous ayahs
    final f = _famousMatches(n);
    for (final x in f) {
      out.add(Shortcut(
        kind: ShortcutKind.famous,
        title: x.title,
        subtitle: x.refs.length == 1
            ? '${_names[x.refs.first.$1]} · ${x.refs.first.$2}'
            : '${x.refs.length} آيات',
        refs: x.refs,
      ));
    }
    return out;
  }

  Shortcut? _ayahShortcut(int s, int a, int? end) {
    if (s < 1 || s > 114) return null;
    final c = QuranMeta.ayahCount(s);
    if (a < 1 || a > c) return null;
    if (end != null && end > a && end <= c) {
      return Shortcut(
        kind: ShortcutKind.range,
        title: '${_names[s]} · $a–$end',
        subtitle: '${end - a + 1} آيات',
        surah: s,
        ayah: a,
        refs: [for (var i = a; i <= end && i < a + 12; i++) (s, i)],
      );
    }
    return Shortcut(
      kind: ShortcutKind.ayah,
      title: '${_names[s]} · آية $a',
      subtitle: 'انتقال مباشر',
      surah: s,
      ayah: a,
      refs: [(s, a)],
    );
  }

  Shortcut _surahShortcut(int s) => Shortcut(
        kind: ShortcutKind.surah,
        title: 'سورة ${_names[s]}',
        subtitle: '${QuranMeta.ayahCount(s)} آية · ${source.isMakki(s) ? 'مكية' : 'مدنية'}',
        surah: s,
      );

  List<int> _surahCandidates(String namePart) {
    final q = namePart;
    final qNoAl = _stripAl(q);
    final exact = <int>[];
    for (var s = 1; s <= 114; s++) {
      if (_names[s] == q || _noAl[s] == q || _noAl[s] == qNoAl) exact.add(s);
    }
    final alias = _aliasNorm[q];
    if (alias != null && !exact.contains(alias)) exact.insert(0, alias);
    if (exact.isNotEmpty) return exact;
    if (qNoAl.length >= 3) {
      final pref = <int>[];
      for (var s = 1; s <= 114; s++) {
        if (_noAl[s]!.startsWith(qNoAl) || _names[s]!.startsWith(q)) pref.add(s);
      }
      if (pref.isNotEmpty) return pref.take(5).toList();
    }
    if (qNoAl.length >= 4) {
      final fuzzy = <int>[];
      for (var s = 1; s <= 114; s++) {
        if (ArabicNormalizer.editDistance(_noAl[s]!, qNoAl, 1) <= 1) fuzzy.add(s);
      }
      if (fuzzy.isNotEmpty) return fuzzy.take(3).toList();
    }
    return const [];
  }

  List<FamousAyah> _famousMatches(String qn) {
    final q = qn.trim();
    if (q.length < 3) return const [];
    final hits = <FamousAyah>[];
    _famousNorm.forEach((f, aliases) {
      for (final a in aliases) {
        final ok = q == a ||
            (q.length >= 4 && a.contains(q)) ||
            (a.length >= 5 && q.contains(a)) ||
            (a.length >= 6 && ArabicNormalizer.editDistance(q, a, 2) <= 2);
        if (ok) {
          hits.add(f);
          break;
        }
      }
    });
    return hits;
  }

  // ───────────────────────── autocomplete ─────────────────────────
  List<SearchSuggestion> suggest(String raw, {int limit = 8}) {
    final n = ArabicNormalizer.normalize(raw);
    if (n.isEmpty) return const [];
    final out = <SearchSuggestion>[];
    final nNoAl = _stripAl(n);
    for (var s = 1; s <= 114 && out.length < 4; s++) {
      if (n.length >= 2 && (_noAl[s]!.startsWith(nNoAl) || _names[s]!.startsWith(n))) {
        out.add(SearchSuggestion('surah', 'سورة ${_names[s]}', '${QuranMeta.ayahCount(s)} آية', _names[s]!));
      }
    }
    if (n.length >= 2) {
      for (final f in famous) {
        final hit = _famousNorm[f]!.any((a) => a.contains(n));
        if (hit && out.length < limit) {
          out.add(SearchSuggestion('famous', f.title, 'آية مشهورة', f.aliases.first));
        }
      }
      for (final t in QuranTopics.all) {
        final tn = ArabicNormalizer.normalize(t.ar);
        if (tn.contains(n) && out.length < limit) {
          out.add(SearchSuggestion('topic', t.ar, 'آيات مختارة', t.ar));
        }
      }
    }
    return out.take(limit).toList();
  }
}
