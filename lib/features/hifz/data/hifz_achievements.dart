import 'package:flutter/material.dart';
import '../../quran/data/quran_meta.dart';
import 'hifz_store.dart';

class HifzAchievement {
  final String id;
  final IconData icon;
  final String ar;
  final String en;
  final String descAr;
  final String descEn;
  final bool Function(HifzStore s) test;
  const HifzAchievement(this.id, this.icon, this.ar, this.en, this.descAr, this.descEn, this.test);
}

/// Badges. They are computed from the store, never stored as facts: only the date of unlocking is kept.
final List<HifzAchievement> hifzAchievements = [
  HifzAchievement('first', Icons.flag_rounded, 'البداية المباركة', 'Blessed start', 'حفظت أول مقطع', 'Memorised your first portion',
      (s) => s.itemCount >= 1),
  HifzAchievement('ayahs50', Icons.auto_awesome_rounded, '٥٠ آية', '50 ayahs', 'حفظت ٥٠ آية', 'Memorised 50 ayahs',
      (s) => s.memorizedAyahs >= 50),
  HifzAchievement('ayahs300', Icons.workspace_premium_rounded, '٣٠٠ آية', '300 ayahs', 'حفظت ٣٠٠ آية', 'Memorised 300 ayahs',
      (s) => s.memorizedAyahs >= 300),
  HifzAchievement('ayahs1000', Icons.military_tech_rounded, '١٠٠٠ آية', '1000 ayahs', 'حفظت ألف آية', 'Memorised 1000 ayahs',
      (s) => s.memorizedAyahs >= 1000),
  HifzAchievement('surah', Icons.menu_book_rounded, 'أتممت سورة', 'A full surah', 'حفظت سورة كاملة', 'Memorised a whole surah',
      (s) => s.completedSurahs >= 1),
  HifzAchievement('juz', Icons.auto_stories_rounded, 'أتممت جزءًا', 'A full juz', 'حفظت جزءًا كاملًا', 'Memorised a whole juz',
      (s) => s.completedJuz >= 1),
  HifzAchievement('juz10', Icons.stars_rounded, 'عشرة أجزاء', 'Ten juz', 'حفظت ١٠ أجزاء', 'Memorised 10 juz',
      (s) => s.completedJuz >= 10),
  HifzAchievement('hafiz', Icons.emoji_events_rounded, 'حافظ للقرآن', 'Hafiz of the Quran', 'حفظت القرآن كاملًا — بارك الله فيك', 'Memorised the whole Quran',
      (s) => s.memorizedAyahs >= QuranMeta.totalAyahs),
  HifzAchievement('streak3', Icons.local_fire_department_rounded, '٣ أيام متتالية', '3-day streak', 'داومت ٣ أيام', 'Practised 3 days in a row',
      (s) => s.bestStreak >= 3),
  HifzAchievement('streak7', Icons.local_fire_department_rounded, 'أسبوع متواصل', 'A week', 'داومت ٧ أيام', 'Practised 7 days in a row',
      (s) => s.bestStreak >= 7),
  HifzAchievement('streak30', Icons.whatshot_rounded, 'شهر كامل', 'A month', 'داومت ٣٠ يومًا', 'Practised 30 days in a row',
      (s) => s.bestStreak >= 30),
  HifzAchievement('streak100', Icons.whatshot_rounded, 'مئة يوم', '100 days', 'داومت ١٠٠ يوم', 'Practised 100 days in a row',
      (s) => s.bestStreak >= 100),
  HifzAchievement('rev100', Icons.repeat_rounded, '١٠٠ مراجعة', '100 reviews', 'أتممت ١٠٠ مراجعة', 'Completed 100 reviews',
      (s) => s.totalReviews >= 100),
  HifzAchievement('rev500', Icons.repeat_on_rounded, '٥٠٠ مراجعة', '500 reviews', 'أتممت ٥٠٠ مراجعة', 'Completed 500 reviews',
      (s) => s.totalReviews >= 500),
  HifzAchievement('exam1', Icons.quiz_rounded, 'أول اختبار', 'First exam', 'أجريت اختبارك الأول', 'Took your first exam',
      (s) => s.exams.isNotEmpty),
  HifzAchievement('exam90', Icons.school_rounded, 'متفوّق', 'Top score', 'حصلت على ٩٠٪ أو أكثر في اختبار', 'Scored 90%+ in an exam',
      (s) => s.exams.any((e) => e.total >= 8 && e.percent >= 90)),
  HifzAchievement('goalHalf', Icons.timeline_rounded, 'نصف الطريق', 'Halfway', 'بلغت نصف هدفك', 'Reached half of your goal', (s) {
    final g = s.goalStatus();
    return g != null && g.progress >= 0.5;
  }),
  HifzAchievement('goalDone', Icons.verified_rounded, 'أتممت هدفك', 'Goal complete', 'أنجزت هدف الحفظ', 'Completed your memorisation goal', (s) {
    final g = s.goalStatus();
    return g != null && g.finished;
  }),
];

extension HifzAchievements on HifzStore {
  /// Unlocks every badge that is now earned and returns the NEW ones (to celebrate once).
  Future<List<HifzAchievement>> checkAchievements() async {
    final fresh = <HifzAchievement>[];
    final key = DateTime.now().toIso8601String().substring(0, 10);
    for (final a in hifzAchievements) {
      if (unlocked.containsKey(a.id)) continue;
      bool ok;
      try {
        ok = a.test(this);
      } catch (_) {
        ok = false;
      }
      if (ok) {
        unlocked[a.id] = key;
        fresh.add(a);
      }
    }
    if (fresh.isNotEmpty) {
      await commit();
    }
    return fresh;
  }
}
