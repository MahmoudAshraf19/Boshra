import 'data/prophets_i18n.dart' show Tr;

// ─────────────────────────── Speaker ───────────────────────────────

enum Speaker { noah, whisper, chiefs, son, people }

// ─────────────────────────── Beat ──────────────────────────────────

/// A single beat in a cinematic scene.
/// type: 'n' narration | 'v' verse | 'b' speech bubble | 'l' callout | 'f' footnote
class Beat {
  final double t;
  final String type;
  final Tr text; // main text (Arabic wording for verses/speech)
  final Tr? meaning; // translation of a verse / speech
  final Tr? title; // callout title
  final Speaker? who;
  final String? ref;

  const Beat._({
    required this.t,
    required this.type,
    required this.text,
    this.meaning,
    this.title,
    this.who,
    this.ref,
  });

  /// Narration.
  static Beat n(num t, String ar, String en) =>
      Beat._(t: t.toDouble(), type: 'n', text: {'ar': ar, 'en': en});

  /// Qur'anic verse (Arabic) + meaning + reference.
  static Beat v(num t, String ar, String en, String ref) =>
      Beat._(t: t.toDouble(), type: 'v', text: {'ar': ar}, meaning: {'en': en}, ref: ref);

  /// Quoted speech bubble.
  static Beat b(num t, Speaker who, String ar, String en, {String? ref}) =>
      Beat._(t: t.toDouble(), type: 'b', who: who, text: {'ar': ar}, meaning: {'en': en}, ref: ref);

  /// Callout (title + verse/text with meaning).
  static Beat l(num t, String titleAr, String titleEn, String ar, String en, {String? ref}) =>
      Beat._(
        t: t.toDouble(),
        type: 'l',
        title: {'ar': titleAr, 'en': titleEn},
        text: {'ar': ar},
        meaning: {'en': en},
        ref: ref,
      );

  /// Footnote / "did you know".
  static Beat f(num t, String ar, String en) =>
      Beat._(t: t.toDouble(), type: 'f', text: {'ar': ar, 'en': en});
}

// ─────────────────────────── Quiz ──────────────────────────────────

class Quiz {
  final Tr question;
  final List<Tr> options;
  final int correct;
  final Tr explanation;

  const Quiz({
    required this.question,
    required this.options,
    required this.correct,
    required this.explanation,
  });

  /// Quiz.of(arQ, enQ, arOptions, enOptions, correctIndex, arExplanation, enExplanation)
  factory Quiz.of(
    String qAr,
    String qEn,
    List<String> oAr,
    List<String> oEn,
    int correct,
    String eAr,
    String eEn,
  ) =>
      Quiz(
        question: {'ar': qAr, 'en': qEn},
        options: [
          for (var i = 0; i < oAr.length; i++) {'ar': oAr[i], 'en': oEn[i]},
        ],
        correct: correct,
        explanation: {'ar': eAr, 'en': eEn},
      );
}

// ─────────────────────────── BadgeDef ──────────────────────────────

class BadgeDef {
  final String id;
  final Tr name;
  final Tr how;
  const BadgeDef(this.id, this.name, this.how);
}

// ─────────────────────────── StoryScene ────────────────────────────

class StoryScene {
  final String id;
  final Tr title;
  final Tr sub;
  final double duration; // seconds
  final List<Beat> beats;
  final List<Quiz> quiz;

  const StoryScene({
    required this.id,
    required this.title,
    required this.sub,
    required this.duration,
    required this.beats,
    required this.quiz,
  });
}
