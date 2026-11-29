import 'hifz_srs.dart';

/// Encouragement texts (Arabic + English). Only authentic, well-known texts are used,
/// each with its source, and they rotate by day so the user never sees the same line twice in a row.
class HifzMessages {
  HifzMessages._();

  /// (arabic, english)
  static const List<(String, String)> motivation = [
    ('«خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ» — رواه البخاري',
        '“The best of you are those who learn the Quran and teach it.” — al-Bukhari'),
    ('«الْمَاهِرُ بِالْقُرْآنِ مَعَ السَّفَرَةِ الْكِرَامِ الْبَرَرَةِ، وَالَّذِي يَقْرَأُ الْقُرْآنَ وَيَتَتَعْتَعُ فِيهِ وَهُوَ عَلَيْهِ شَاقٌّ لَهُ أَجْرَانِ» — متفق عليه',
        '“The skilled reciter is with the noble angels; and the one who stumbles through it with difficulty receives a double reward.” — agreed upon'),
    ('«يُقَالُ لِصَاحِبِ الْقُرْآنِ: اقْرَأْ وَارْتَقِ وَرَتِّلْ، فَإِنَّ مَنْزِلَتَكَ عِنْدَ آخِرِ آيَةٍ تَقْرَؤُهَا» — رواه أبو داود والترمذي',
        '“It will be said to the companion of the Quran: recite and ascend, for your rank is at the last ayah you recite.” — Abu Dawud, at-Tirmidhi'),
    ('«تَعَاهَدُوا الْقُرْآنَ، فَوَالَّذِي نَفْسِي بِيَدِهِ لَهُوَ أَشَدُّ تَفَلُّتًا مِنَ الْإِبِلِ فِي عُقُلِهَا» — متفق عليه',
        '“Keep refreshing the Quran — by Him in whose hand is my soul, it slips away faster than camels from their ropes.” — agreed upon'),
    ('«مَنْ قَرَأَ حَرْفًا مِنْ كِتَابِ اللَّهِ فَلَهُ بِهِ حَسَنَةٌ، وَالْحَسَنَةُ بِعَشْرِ أَمْثَالِهَا» — رواه الترمذي',
        '“Whoever recites a letter of the Book of Allah earns a good deed, and each good deed is multiplied tenfold.” — at-Tirmidhi'),
    ('﴿وَلَقَدْ يَسَّرْنَا الْقُرْآنَ لِلذِّكْرِ فَهَلْ مِن مُّدَّكِرٍ﴾ [القمر: ١٧]',
        '“And We have certainly made the Quran easy for remembrance, so is there any who will remember?” [54:17]'),
    ('«اقْرَءُوا الْقُرْآنَ فَإِنَّهُ يَأْتِي يَوْمَ الْقِيَامَةِ شَفِيعًا لِأَصْحَابِهِ» — رواه مسلم',
        '“Recite the Quran, for it will come on the Day of Resurrection as an intercessor for its companions.” — Muslim'),
    ('«إِنَّ اللَّهَ يَرْفَعُ بِهَذَا الْكِتَابِ أَقْوَامًا وَيَضَعُ بِهِ آخَرِينَ» — رواه مسلم',
        '“Allah raises some people by this Book and lowers others by it.” — Muslim'),
  ];

  static (String, String) motivationFor(DateTime d) {
    final n = DateTime.utc(d.year, d.month, d.day).difference(DateTime.utc(2024, 1, 1)).inDays;
    return motivation[n.abs() % motivation.length];
  }

  static String pick(List<String> l, int seed) => l[seed.abs() % l.length];

  // ───────────── after a review grade ─────────────
  static String afterGrade(int grade, bool ar, int seed) {
    switch (grade) {
      case HifzGrade.again:
        return pick(ar
            ? ['لا بأس — النسيان جزء من الطريق، وستثبتها بالإعادة.', 'أحسنت بالمحاولة. سنعيدها قريبًا حتى ترسخ.', 'القرآن يُحفظ بالتكرار، وكل مرة تقرّبك.']
            : ['No worries — forgetting is part of the path. Repetition will fix it.', 'Well tried. It will come back soon until it sticks.', 'The Quran is memorised through repetition; each round brings you closer.'], seed);
      case HifzGrade.hard:
        return pick(ar
            ? ['جميل! وتحتاج مراجعة أقرب لتتثبّت.', 'قريبة من الإتقان — زِد التكرار قليلًا.']
            : ['Nice! A closer review will lock it in.', 'Almost mastered — a little more repetition.'], seed);
      case HifzGrade.easy:
        return pick(ar
            ? ['ما شاء الله! محفوظة بإتقان 🌟', 'ثبّتها الله في صدرك — إتقان رائع!']
            : ['Masha’Allah! Mastered 🌟', 'May Allah keep it firm in your heart — superb!'], seed);
      default:
        return pick(ar
            ? ['أحسنت! بارك الله فيك.', 'ممتاز — واصل.', 'حفظ طيب، ثبّتك الله.']
            : ['Well done! Barakallahu feek.', 'Excellent — keep going.', 'Good recall, may Allah make it firm.'], seed);
    }
  }

  static String sessionSummary(double accuracy, bool ar) {
    if (accuracy >= 0.9) return ar ? 'جلسة رائعة! حفظك قوي بإذن الله 🌟' : 'A great session! Your memorisation is strong 🌟';
    if (accuracy >= 0.7) return ar ? 'جلسة طيبة. المداومة هي سرّ الإتقان 💚' : 'A good session. Consistency is the secret of mastery 💚';
    if (accuracy >= 0.5) return ar ? 'بدايات جيدة — ما ضعف سيعود إليك قريبًا لتقوّيه.' : 'A good start — what was weak will come back soon to strengthen.';
    return ar ? 'لا تحزن، الأمر يحتاج صبرًا. ما نسيته سنراجعه معك بتدرّج 🤍' : 'Don’t be discouraged — it takes patience. We will revisit what you forgot, step by step 🤍';
  }

  static String examGrade(double pct, bool ar) {
    if (pct >= 95) return ar ? 'ممتاز مرتفع' : 'Outstanding';
    if (pct >= 85) return ar ? 'ممتاز' : 'Excellent';
    if (pct >= 75) return ar ? 'جيد جدًا' : 'Very good';
    if (pct >= 65) return ar ? 'جيد' : 'Good';
    if (pct >= 50) return ar ? 'مقبول' : 'Pass';
    return ar ? 'يحتاج إعادة' : 'Needs revision';
  }

  // ───────────── notification bodies ─────────────

  static String streakTitle(int n, bool ar) =>
      ar ? '🔥 سلسلتك $n ${n == 1 ? 'يوم' : (n == 2 ? 'يومان' : (n <= 10 ? 'أيام' : 'يومًا'))} — لا تدعها تنكسر' : '🔥 Your $n-day streak is at stake';

  static (String, String) comeback(int missedDays, bool ar, int seed) {
    if (ar) {
      final t = pick(['🤍 اشتقنا إليك', '🌿 محفوظك ينتظرك', '📖 عُدْ إلى القرآن'], seed);
      final b = missedDays >= 14
          ? 'مرّت $missedDays يومًا. لا تيأس — عُد بخطوة صغيرة اليوم، دقيقتان تكفي لإحياء حفظك.'
          : 'مرّت $missedDays أيام منذ آخر مراجعة. خُذ مراجعة قصيرة الآن قبل أن يتفلّت المحفوظ.';
      return (t, b);
    }
    final t = pick(['🤍 We miss you', '🌿 Your memorisation is waiting', '📖 Come back to the Quran'], seed);
    final b = missedDays >= 14
        ? '$missedDays days have passed. Don’t give up — a small step today, two minutes is enough to revive it.'
        : '$missedDays days since your last review. Take a short review now before it slips away.';
    return (t, b);
  }
}
