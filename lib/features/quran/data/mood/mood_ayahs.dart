import 'package:flutter/material.dart';

/// A state of the heart and a hand-picked set of ayahs for it.
///
/// Only the REFERENCES (surah, ayah) are stored here: the text is always read from the bundled
/// Quran so it can never be mistyped. Add moods / ayahs freely — just keep them reviewed.
class MoodDef {
  final String id;
  final String ar;
  final String en;
  final IconData icon;
  final Color color;
  final String introAr;
  final String introEn;
  final List<(int, int)> ayahs;
  const MoodDef(this.id, this.ar, this.en, this.icon, this.color, this.introAr, this.introEn, this.ayahs);
}

class MoodAyahs {
  MoodAyahs._();

  static const List<MoodDef> all = [
    MoodDef(
      'anxiety', 'قلق وخوف', 'Anxious', Icons.air_rounded, Color(0xFF5B9BD5),
      'اطمئن… الأمر كله بيد الله.', 'Be at ease — everything is in Allah’s hands.',
      [(13, 28), (65, 3), (3, 173), (9, 51), (2, 286), (94, 6)],
    ),
    MoodDef(
      'sadness', 'حزن', 'Sad', Icons.water_drop_rounded, Color(0xFF7E8FD1),
      'الله يرى حزنك ويسمع شكواك.', 'Allah sees your sorrow and hears your plea.',
      [(12, 86), (9, 40), (3, 139), (93, 3), (93, 5), (2, 156)],
    ),
    MoodDef(
      'gratitude', 'شكر', 'Grateful', Icons.favorite_rounded, Color(0xFFE07A8A),
      'للشكر بركة تزيد النِّعَم.', 'Gratitude invites more blessing.',
      [(14, 7), (2, 152), (16, 18), (55, 13), (31, 12)],
    ),
    MoodDef(
      'exam', 'قبل الامتحان', 'Before an exam', Icons.school_rounded, Color(0xFFDDA15E),
       'اسأل الله العلم والتيسير، ثم توكّل.', 'Ask Allah for knowledge and ease, then trust Him.',
      [(20, 114), (20, 25), (20, 26), (2, 32), (18, 10), (96, 5)],
    ),
    MoodDef(
      'repent', 'توبة وذنوب', 'Seeking forgiveness', Icons.spa_rounded, Color(0xFF6FB98F),
      'باب التوبة مفتوح لا يُغلق في وجهك.', 'The door of repentance is open to you.',
      [(39, 53), (3, 135), (66, 8), (4, 110), (7, 23), (25, 70)],
    ),
    MoodDef(
      'provision', 'رزق وضيق حال', 'Seeking provision', Icons.wallet_rounded, Color(0xFFBC6C25),
      'الرزق بيد الرزّاق، وعليك السعي.', 'Provision is with the Provider; yours is the effort.',
      [(65, 2), (11, 6), (51, 22), (71, 10), (28, 24)],
    ),
    MoodDef(
      'patience', 'صبر وابتلاء', 'Patience in trials', Icons.hourglass_bottom_rounded, Color(0xFF8A9A5B),
      'بعد الصبر فرج، وبعد العسر يسر.', 'After patience comes relief.',
      [(2, 153), (39, 10), (21, 83), (3, 200), (11, 115), (16, 127)],
    ),
    MoodDef(
      'closeness', 'وحدة وطمأنينة', 'Lonely', Icons.nightlight_round, Color(0xFF4F7CAC),
      'لست وحدك، فالله قريب منك.', 'You are never alone — Allah is near.',
      [(2, 186), (50, 16), (20, 46), (57, 4), (2, 257)],
    ),
    MoodDef(
      'steadfast', 'ثبات وهداية', 'Seeking steadfastness', Icons.explore_rounded, Color(0xFF2A9D8F),
      'اسأل الله الثبات حتى تلقاه.', 'Ask Allah to keep you firm until you meet Him.',
      [(3, 8), (1, 6), (2, 201), (14, 40), (25, 74)],
    ),
  ];

  static MoodDef byId(String id) => all.firstWhere((m) => m.id == id, orElse: () => all.first);
}
