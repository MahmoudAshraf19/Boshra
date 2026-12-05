import 'arabic_normalizer.dart';

/// A curated topic: only (surah, ayah) REFERENCES are stored — the text always comes from the
/// bundled mushaf, so no ayah can ever be mistyped. Please have a trusted reviewer sign off on this list.
class TopicDef {
  final String id;
  final String ar;
  final String en;
  final List<String> keywords; // plain Arabic, matched loosely (see QuranTopics.match)
  final List<(int, int)> refs;
  const TopicDef(this.id, this.ar, this.en, this.keywords, this.refs);
}

class TopicMatch {
  final TopicDef topic;
  final int score;
  const TopicMatch(this.topic, this.score);
}

class TopicQuery {
  final List<TopicMatch> matches;

  /// The text looked like a question / request ("ايه الايات اللي بتتكلم عن الصبر؟").
  final bool isQuestion;

  /// What is left of the query after removing the question words.
  final List<String> residual;
  const TopicQuery(this.matches, this.isQuestion, this.residual);
  static const none = TopicQuery([], false, []);
}

class QuranTopics {
  QuranTopics._();

  static const List<TopicDef> all = [
    TopicDef('sabr', 'الصبر والابتلاء', 'Patience & trials',
        ['صبر', 'ابتلاء', 'بلاء', 'مصيبة', 'صابر', 'اصبر'],
        [(2, 153), (2, 155), (2, 156), (2, 45), (3, 200), (8, 46), (16, 127), (39, 10), (29, 2), (2, 214)]),
    TopicDef('rizq', 'الرزق والبركة', 'Provision & barakah',
        ['رزق', 'بركة', 'فلوس', 'مال', 'رزاق', 'توسعة', 'ضيق الحال'],
        [(65, 2), (65, 3), (11, 6), (51, 22), (29, 60), (62, 10), (7, 96), (71, 10), (71, 11), (71, 12)]),
    TopicDef('parents', 'بر الوالدين', 'Kindness to parents',
        ['والدين', 'والدة', 'والد', 'ابوين', 'امي', 'امك', 'ابوك', 'بر'],
        [(17, 23), (17, 24), (31, 14), (46, 15), (29, 8), (4, 36), (31, 15)]),
    TopicDef('dua', 'الدعاء', 'Supplication',
        ['دعاء', 'دعا', 'ادعية', 'ادعو', 'استجابة', 'دعوة'],
        [(2, 186), (40, 60), (7, 55), (2, 201), (3, 8), (25, 74), (14, 40), (7, 23), (21, 87)]),
    TopicDef('tawba', 'التوبة والاستغفار', 'Repentance & forgiveness',
        ['توبة', 'استغفار', 'ذنوب', 'ذنب', 'مغفرة', 'غفران', 'تاب', 'ندم'],
        [(39, 53), (3, 135), (66, 8), (4, 110), (25, 70), (11, 3), (71, 10)]),
    TopicDef('tawakkul', 'التوكل على الله', 'Trust in Allah',
        ['توكل', 'ثقة', 'تفويض', 'اتوكل'],
        [(65, 3), (3, 159), (8, 2), (3, 173), (9, 51), (14, 12)]),
    TopicDef('shukr', 'الشكر والحمد', 'Gratitude',
        ['شكر', 'حمد', 'امتنان', 'نعمة', 'نعم', 'شاكر'],
        [(14, 7), (2, 152), (16, 18), (31, 12), (55, 13), (27, 40), (34, 13)]),
    TopicDef('hope', 'الأمل والفرج', 'Hope & relief',
        ['امل', 'فرج', 'تفاؤل', 'يأس', 'تيسير', 'يسر', 'فرجه'],
        [(12, 87), (39, 53), (94, 5), (94, 6), (65, 7), (93, 3), (93, 4), (93, 5)]),
    TopicDef('calm', 'الخوف والطمأنينة', 'Fear & tranquillity',
        ['خوف', 'قلق', 'طمأنينة', 'راحة', 'سكينة', 'توتر', 'رعب', 'خايف'],
        [(13, 28), (9, 40), (10, 62), (2, 38), (3, 173), (2, 286)]),
    TopicDef('justice', 'العدل والأمانة', 'Justice & trust',
        ['عدل', 'امانة', 'ظلم', 'حق', 'امين'],
        [(4, 58), (4, 135), (5, 8), (16, 90), (33, 72), (23, 8)]),
    TopicDef('ethics', 'الأخلاق وحسن المعاملة', 'Character & manners',
        ['اخلاق', 'ادب', 'معاملة', 'تواضع', 'غيبة', 'تعامل', 'سخرية', 'صدق'],
        [(49, 11), (49, 12), (49, 13), (25, 63), (41, 34), (3, 134), (31, 18), (31, 19)]),
    TopicDef('akhira', 'الموت والآخرة', 'Death & the Hereafter',
        ['موت', 'اخرة', 'قيامة', 'حساب', 'بعث', 'يوم القيامة'],
        [(3, 185), (21, 35), (29, 57), (62, 8), (4, 78), (99, 7), (99, 8)]),
    TopicDef('salah', 'الصلاة', 'Prayer',
        ['صلاة', 'خشوع', 'قيام', 'اذان', 'صلي'],
        [(20, 14), (29, 45), (11, 114), (2, 238), (62, 9), (2, 45)]),
    TopicDef('family', 'الزواج والأسرة', 'Marriage & family',
        ['زواج', 'زوج', 'زوجة', 'اسرة', 'مودة', 'خطبة', 'جواز'],
        [(30, 21), (4, 1), (4, 19), (24, 32), (25, 74)]),
    TopicDef('knowledge', 'العلم والتعلم', 'Knowledge',
        ['علم', 'تعلم', 'دراسة', 'امتحان', 'فهم', 'مذاكرة'],
        [(20, 114), (58, 11), (39, 9), (35, 28), (96, 1), (96, 3), (96, 4), (96, 5)]),
    TopicDef('charity', 'الصدقة والإنفاق', 'Charity',
        ['صدقة', 'انفاق', 'زكاة', 'عطاء', 'تبرع'],
        [(2, 261), (2, 274), (2, 267), (3, 92), (57, 7)]),
    TopicDef('guidance', 'الهداية', 'Guidance',
        ['هداية', 'ضلال', 'حيرة', 'صراط', 'اهدنا'],
        [(1, 6), (1, 7), (29, 69), (2, 2)]),
    TopicDef('anger', 'كظم الغيظ والعفو', 'Anger & forgiving others',
        ['غضب', 'غيظ', 'عفو', 'تسامح', 'سماح'],
        [(3, 134), (42, 37), (7, 199), (41, 34)]),
    TopicDef('ramadan', 'رمضان والصيام', 'Ramadan & fasting',
        ['رمضان', 'صيام', 'صوم', 'قدر', 'ليلة القدر'],
        [(2, 183), (2, 185), (97, 1), (97, 2), (97, 3)]),
  ];

  static const _fillers = {
    'ايه', 'اي', 'ايات', 'الايه', 'الايات', 'عن', 'في', 'عايز', 'عاوز',
    'اريد', 'ابغي', 'ابي', 'اعطني', 'هات', 'لي', 'ممكن', 'ورني', 'اظهر',
    'اعرض', 'كل', 'بخصوص', 'حول', 'يتكلم', 'تتكلم', 'بتتكلم', 'بيتكلم', 'تتحدث',
    'موضوع', 'اللي', 'الي', 'الذي', 'التي', 'علي', 'ان', 'انا', 'عندي',
    'محتاج', 'ابحث', 'دور', 'دورلي', 'قرآن', 'قران', 'القران', 'من', 'هل',
    'فيه', 'ما', 'هي', 'هو', 'تكلم', 'نصيحه', 'ا', 'بتقول',
  };

  static List<TopicDef> byIds(Iterable<String> ids) => [
        for (final t in all)
          if (ids.contains(t.id)) t
      ];

  static final Map<String, Set<String>> _kwStems = {
    for (final t in all)
      t.id: {
        for (final k in t.keywords)
          for (final w in ArabicNormalizer.tokens(ArabicNormalizer.normalize(k))) ...{w, ArabicNormalizer.stem(w)}
      }
  };

  /// Matches free text / questions to topics ("آيات عن الصبر على الابتلاء").
  static TopicQuery match(String raw) {
    final toks = ArabicNormalizer.tokens(ArabicNormalizer.normalize(raw));
    if (toks.isEmpty) return TopicQuery.none;
    final residual = [for (final t in toks) if (!_fillers.contains(t)) t];
    final isQuestion = residual.length < toks.length && residual.isNotEmpty;
    if (residual.isEmpty) return TopicQuery.none;
    final found = <TopicMatch>[];
    for (final t in all) {
      var score = 0;
      final stems = _kwStems[t.id]!;
      for (final w in residual) {
        if (stems.contains(w) || stems.contains(ArabicNormalizer.stem(w))) score++;
      }
      if (score > 0) found.add(TopicMatch(t, score));
    }
    found.sort((a, b) => b.score.compareTo(a.score));
    // Long free text with a single stray keyword is not a topic request.
    if (residual.length > 4 && !isQuestion) return TopicQuery.none;
    return TopicQuery(found.take(3).toList(), isQuestion, residual);
  }
}
