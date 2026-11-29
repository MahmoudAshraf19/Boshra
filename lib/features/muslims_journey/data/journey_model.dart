/// Eras of "The Journey of the Muslims" (used for the chips and the colours).
enum JourneyEra { makkah, hijra, madinah, rashidun, ages }

/// What the number on the counter means.
///  - [estimate]: a rough scholarly estimate of ALL Muslims at that time.
///  - [reported]: a number the sources report for that event (an army, a gathering…).
///  - [stat]: a published demographic statistic (e.g. Pew Research Center).
enum CountKind { estimate, reported, stat }

/// One station of the journey. All texts are kept inside the event in the app's 8 languages,
/// in this exact order: ar, en, es, fa, fr, hi, it, ur  (see [JourneyI18n]).
///
/// ⚠️ Texts follow the commonly cited accounts ("على أشهر الأقوال"). Numbers before the 20th century are
/// narrated figures or rough scholarly estimates — NOT a census. Have them reviewed by a scholar before publishing.
/// The Prophet ﷺ and the Companions are never depicted in the drawings.
class JourneyEvent {
  final String id;
  final JourneyEra era;

  /// Scene key for the painter, e.g. `hira`, `kaaba:dawn`, `spread:3` (see journey_scenes.dart).
  final String scene;
  final String emoji;

  /// Gregorian year (negative never used). [circa] = approximate.
  final int year;
  final bool circa;

  /// Hijri year; negative = before the Hijrah (BH). Null = computed from [year].
  final int? hijri;

  /// Number of Muslims shown on the counter (0 allowed for the birth of the Prophet ﷺ).
  final double count;
  final CountKind kind;

  /// Source keys separated by `|` (see [JourneyI18n.sourceName]).
  final String src;

  /// 8 languages each.
  final List<String> title;
  final List<String> body;

  const JourneyEvent({
    required this.id,
    required this.era,
    required this.scene,
    required this.emoji,
    required this.year,
    this.circa = true,
    this.hijri,
    required this.count,
    this.kind = CountKind.estimate,
    required this.src,
    required this.title,
    required this.body,
  });

  /// Hijri year used for display (negative = BH).
  int get hijriYear => hijri ?? (((year - 622) * 1.030684) + 1).round();
}
