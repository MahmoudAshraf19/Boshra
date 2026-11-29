import 'package:flutter/material.dart';
import '../../tracker/data/prayer_tracker.dart';
import 'tasbih_data.dart';
import 'tasbih_store.dart';

enum TsbNudgeAction { none, raiseGoal }

/// One gentle, encouraging line the tasbih shows at the right moment.
class TsbNudge {
  final IconData icon;
  final String text;
  final TsbNudgeAction action;
  final int value; // e.g. the suggested new goal

  const TsbNudge(this.icon, this.text, {this.action = TsbNudgeAction.none, this.value = 0});
}

/// A tiny on-device "coach": looks at the user's own numbers and picks the most useful nudge.
/// Never nags — the screen shows one line, and the user can dismiss it.
class TsbCoach {
  static TsbNudge? pick(TasbihStore s, {required bool ar, DateTime? now}) {
    final n = now ?? DateTime.now();
    String t(String a, String e) => ar ? a : e;
    String num(int v) => tsbNum(v, ar);
    final today = s.today;
    final goal = s.goal;
    final streak = s.streak;

    // 1 — the streak is about to be lost
    if (streak >= 2 && today == 0 && n.hour >= 17) {
      return TsbNudge(
        Icons.local_fire_department_rounded,
        t('سلسلتك ${num(streak)} أيام 🔥 — دقيقة تسبيح تحفظها', 'Your ${num(streak)}-day streak 🔥 is waiting — one minute keeps it alive'),
      );
    }

    // 2 — has been away for a few days: an easy way back
    if (today == 0 && s.lifetimeTotal > 0 && streak == 0) {
      var gap = 0;
      for (var i = 1; i <= 30; i++) {
        if (s.dayTotal(DateTime(n.year, n.month, n.day - i)) > 0) break;
        gap++;
      }
      if (gap >= 3) {
        return TsbNudge(
          Icons.favorite_rounded,
          t('افتقدناك 🤍 — ابدأ بـ٣٣ تسبيحة فقط وارجع لعادتك', 'We missed you 🤍 — start with just 33 and ease back in'),
        );
      }
    }

    // 3 — close to today's goal
    if (today > 0 && today < goal && today >= goal * 0.6) {
      return TsbNudge(
        Icons.flag_rounded,
        t('باقي ${num(goal - today)} على هدف اليوم — اقتربت 🎯', '${num(goal - today)} left for today’s goal — almost there 🎯'),
      );
    }

    // 4 — close to the next badge (and its gift)
    final nb = s.nextBadge;
    if (nb != null && s.fraction(nb) >= 0.8) {
      final reward = tsbRewardText(nb, ar);
      return TsbNudge(
        Icons.card_giftcard_rounded,
        t('باقي ${num(s.remaining(nb))} ${tsbMetricUnit(nb.metric, true)} على وسام «${nb.ar}»${reward.isEmpty ? '' : ' — جائزتك: $reward'}',
            '${num(s.remaining(nb))} ${tsbMetricUnit(nb.metric, false)} to the “${nb.en}” badge${reward.isEmpty ? '' : ' — your gift: $reward'}'),
      );
    }

    // 5 — the goal has become easy: offer a bigger one (once a day)
    final bigger = kTsbGoals.where((g) => g > goal);
    if (bigger.isNotEmpty && s.raiseAsked != PrayerTracker.dayKey(n)) {
      var hit = 0;
      for (var i = 0; i < 7; i++) {
        if (s.goalDays.contains(PrayerTracker.dayKey(DateTime(n.year, n.month, n.day - i)))) hit++;
      }
      if (hit >= 5) {
        final next = bigger.first;
        return TsbNudge(
          Icons.trending_up_rounded,
          t('حققت هدفك ${num(hit)} من ٧ أيام 💪 — جرّب هدف ${num(next)}', 'You hit your goal ${num(hit)} of 7 days 💪 — try ${num(next)}'),
          action: TsbNudgeAction.raiseGoal,
          value: next,
        );
      }
    }
    return null;
  }
}
