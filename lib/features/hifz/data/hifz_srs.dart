import 'dart:math' as math;
import '../../quran/data/quran_i18n.dart';
import 'hifz_models.dart';

class HifzGrade {
  HifzGrade._();
  static const int again = 0; // forgot it
  static const int hard = 1; // recalled with real effort / mistakes
  static const int good = 2; // recalled well
  static const int easy = 3; // perfect, effortless
}

class SrsOutcome {
  final int interval;
  final double ease;
  final int reps;
  final int lapses;
  const SrsOutcome(this.interval, this.ease, this.reps, this.lapses);
}

/// Spaced repetition tuned for the Quran (a modified SM-2):
///  * a new portion is reviewed the next day, then after 3 and 7 days, then it grows by its "ease";
///  * forgetting it sends it back to a 1-day step and lowers its ease (it will come back more often);
///  * on-time reviews grow the gap, late-but-successful reviews are credited for the extra days;
///  * the gap is capped (default 90 days) — a hafiz never leaves a portion untouched for a year.
class HifzSrs {
  HifzSrs._();

  static SrsOutcome next(HifzItem it, int grade, {required DateTime now, int maxInterval = 90}) {
    var ease = it.ease;
    var reps = it.reps;
    var lapses = it.lapses;
    int interval;

    final elapsed = it.lastKey.isEmpty
        ? 0
        : math.max(0, HifzDates.daysBetween(HifzDates.parse(it.lastKey), now));
    // Credit late successful reviews, but never more than double the planned gap.
    final base = math.max(it.intervalDays, math.min(elapsed, it.intervalDays * 2)).toDouble();

    int seq(int r) {
      if (r <= 1) return 3;
      if (r == 2) return 7;
      return (base * ease).round();
    }

    switch (grade) {
      case HifzGrade.again:
        lapses++;
        reps = 0;
        ease = math.max(1.3, ease - 0.2);
        interval = 1;
        break;
      case HifzGrade.hard:
        ease = math.max(1.3, ease - 0.15);
        interval = reps == 0 ? 1 : math.max(1, (it.intervalDays * 1.2).round());
        break;
      case HifzGrade.easy:
        reps++;
        ease = math.min(3.0, ease + 0.1);
        final s = seq(reps);
        interval = math.max(s + 1, (s * 1.3).round());
        break;
      case HifzGrade.good:
      default:
        reps++;
        interval = seq(reps);
        break;
    }
    interval = interval.clamp(1, maxInterval);
    return SrsOutcome(interval, ease, reps, lapses);
  }

  /// "غدًا" / "٣ أيام" / "أسبوعان" … used on the grade buttons.
  static String label(int days, bool ar) {
    if (days <= 1) return ar ? 'غدًا' : 'tomorrow';
    if (days < 7) {
      if (ar) return days == 2 ? 'يومان' : '${qNum(days, true)} أيام';
      return '$days days';
    }
    if (days < 30) {
      final w = (days / 7).round();
      if (ar) return w == 1 ? 'أسبوع' : (w == 2 ? 'أسبوعان' : '${qNum(w, true)} أسابيع');
      return w == 1 ? '1 week' : '$w weeks';
    }
    final m = (days / 30).round();
    if (ar) return m == 1 ? 'شهر' : (m == 2 ? 'شهران' : '${qNum(m, true)} أشهر');
    return m == 1 ? '1 month' : '$m months';
  }
}
