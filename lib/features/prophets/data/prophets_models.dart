import 'prophets_i18n.dart';

enum BeatKind { narration, verse, bubble, letter, fact }

/// Who is "speaking" in a message bubble. Nobody is ever drawn with a face:
/// each speaker is represented only by a coloured orb of light or shadow.
enum Speaker { none, noah, chiefs, people, son, whisper, revelation }

/// One timed message inside a scene (narration, Qur'anic verse, chat bubble,
/// letter/scroll, or a "did you know" card).
class Beat {
  final double at;
  final BeatKind kind;
  final Tr text;
  final Tr? meaning;
  final Tr? title;
  final String? ref;
  final Speaker speaker;

  Beat._(this.at, this.kind, this.text, {this.meaning, this.title, this.ref, this.speaker = Speaker.none});

  /// Narration caption.
  factory Beat.n(double at, String ar, String en) => Beat._(at, BeatKind.narration, {'ar': ar, 'en': en});

  /// Qur'anic verse (always shown in Arabic) + short meaning.
  factory Beat.v(double at, String verse, String meaningEn, String ref) =>
      Beat._(at, BeatKind.verse, {'ar': verse}, meaning: {'en': meaningEn}, ref: ref);

  /// Chat bubble from a speaker. [ar] is the Qur'anic wording; [en] is its meaning.
  factory Beat.b(double at, Speaker who, String ar, String en, {String? ref}) =>
      Beat._(at, BeatKind.bubble, {'ar': ar, 'en': en}, speaker: who, ref: ref);

  /// Letter / scroll (revelation, command, message).
  factory Beat.l(double at, String titleAr, String titleEn, String ar, String en, {String? ref}) =>
      Beat._(at, BeatKind.letter, {'ar': ar, 'en': en},
          title: {'ar': titleAr, 'en': titleEn}, ref: ref, speaker: Speaker.revelation);

  /// "Did you know?" card.
  factory Beat.f(double at, String ar, String en) => Beat._(at, BeatKind.fact, {'ar': ar, 'en': en});
}

class Quiz {
  final Tr q;
  final List<Tr> options;
  final int correct;
  final Tr why;

  Quiz._(this.q, this.options, this.correct, this.why);

  factory Quiz.of(String arQ, String enQ, List<String> arO, List<String> enO, int correct, String arW, String enW) {
    return Quiz._(
      {'ar': arQ, 'en': enQ},
      [for (var i = 0; i < arO.length; i++) {'ar': arO[i], 'en': enO[i]}],
      correct,
      {'ar': arW, 'en': enW},
    );
  }
}

class StoryScene {
  final String id;
  final Tr title;
  final Tr sub;
  final double duration;
  final List<Beat> beats;
  final List<Quiz> quiz;

  StoryScene({
    required this.id,
    required this.title,
    required this.sub,
    required this.duration,
    required this.beats,
    required this.quiz,
  });

  int beatIndexAt(double t) {
    var k = -1;
    for (var i = 0; i < beats.length; i++) {
      if (t >= beats[i].at) k = i;
    }
    return k;
  }

  double beatEnd(int i) => i + 1 < beats.length ? beats[i + 1].at : duration;
}

class BadgeDef {
  final String id;
  final Tr title;
  final Tr desc;
  const BadgeDef(this.id, this.title, this.desc);
}
