import '../../quran/data/search/arabic_normalizer.dart';
import 'models/radio_model.dart';

/// What a station broadcasts. Derived from the station name (the mp3quran list has no category).
enum RadioKind { quran, tafsir, lectures, hadith, dhikr, translation, nasheed }

/// Qira'at / riwayat that can be recognised from a station name (shown only if present).
enum RadioRiwaya { warsh, qalun, duri, susi, shuba, bazzi, qunbul }

class _Meta {
  final RadioKind kind;
  final RadioRiwaya? riwaya;
  final String haystack; // normalised name used by the search box
  const _Meta(this.kind, this.riwaya, this.haystack);
}

/// Pure helpers: classify, search and filter stations (no Flutter, unit-testable).
class RadioCatalog {
  RadioCatalog._();

  static final Map<String, _Meta> _cache = {};

  static _Meta _meta(RadioModel r) =>
      _cache.putIfAbsent('${r.key}|${r.name}', () => _compute(r.name));

  static RadioKind kindOf(RadioModel r) => _meta(r).kind;
  static RadioRiwaya? riwayaOf(RadioModel r) => _meta(r).riwaya;

  static _Meta _compute(String name) {
    final n = ArabicNormalizer.normalize(name);
    bool has(List<String> words) => words.any(n.contains);

    RadioKind kind;
    if (has(const ['ترجمه'])) {
      kind = RadioKind.translation;
    } else if (has(const ['تفسير'])) {
      kind = RadioKind.tafsir;
    } else if (has(const ['نشيد', 'اناشيد', 'انشود'])) {
      kind = RadioKind.nasheed;
    } else if (has(const ['اذكار', 'رقيه', 'تكبيرات', 'تهليل'])) {
      kind = RadioKind.dhikr;
    } else if (has(const ['صحيح', 'رياض الصالحين', 'السنه', 'فتاوي', 'فقه'])) {
      kind = RadioKind.hadith;
    } else if (has(const ['سيره', 'صحابه', 'قصص', 'شمائل', 'فضل'])) {
      kind = RadioKind.lectures;
    } else {
      kind = RadioKind.quran;
    }

    final tokens = n.split(' ');
    RadioRiwaya? riwaya;
    const keys = <String, RadioRiwaya>{
      'ورش': RadioRiwaya.warsh,
      'قالون': RadioRiwaya.qalun,
      'الدوري': RadioRiwaya.duri,
      'السوسي': RadioRiwaya.susi,
      'شعبه': RadioRiwaya.shuba,
      'البزي': RadioRiwaya.bazzi,
      'قنبل': RadioRiwaya.qunbul,
    };
    for (final e in keys.entries) {
      if (tokens.contains(e.key)) {
        riwaya = e.value;
        break;
      }
    }
    return _Meta(kind, riwaya, n.toLowerCase());
  }

  /// Kinds that actually exist in [all] (so the UI never shows an empty chip).
  static List<RadioKind> kindsPresent(List<RadioModel> all) {
    final present = <RadioKind>{for (final r in all) kindOf(r)};
    return [for (final k in RadioKind.values) if (present.contains(k)) k];
  }

  static List<RadioRiwaya> riwayatPresent(List<RadioModel> all) {
    final present = <RadioRiwaya>{
      for (final r in all)
        if (riwayaOf(r) != null) riwayaOf(r)!,
    };
    return [for (final k in RadioRiwaya.values) if (present.contains(k)) k];
  }

  /// Every token of the query must appear in the (tashkeel-free) station name.
  static List<RadioModel> search(List<RadioModel> list, String query) {
    final q = ArabicNormalizer.normalize(query).toLowerCase().trim();
    if (q.isEmpty) return list;
    final tokens = q.split(' ').where((t) => t.isNotEmpty).toList();
    return [
      for (final r in list)
        if (tokens.every(_meta(r).haystack.contains)) r,
    ];
  }

  static List<RadioModel> filter(
    List<RadioModel> list, {
    String query = '',
    RadioKind? kind,
    RadioRiwaya? riwaya,
  }) {
    var out = list;
    if (kind != null) out = [for (final r in out) if (kindOf(r) == kind) r];
    if (riwaya != null) out = [for (final r in out) if (riwayaOf(r) == riwaya) r];
    return search(out, query);
  }
}
