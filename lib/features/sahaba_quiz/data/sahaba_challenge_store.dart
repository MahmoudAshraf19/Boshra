import 'package:shared_preferences/shared_preferences.dart';
import 'package:boshra/core/utils/day_utils.dart';

class ChallengeState {
  int day = 0, best = 0, fifty = 3, skip = 2, chestStreak = 0, lastChest = -100;
  String marks = ''; // daily gauntlet: one '1'/'0' per consumed question
  bool combo = false; // 5 correct in a row today
  bool get chestClaimed => lastChest >= day;
  int get liveStreak => day - lastChest <= 1 ? chestStreak : 0;

  /// Read-only helpers for the UI (no stored data involved).
  bool get dailyTenDone => marks.length >= SahabaChallengeStore.dailyCount;
  int get dailyTenCorrect => '1'.allMatches(marks).length;
}

class SahabaChallengeStore {
  static const dailyCount = 10;

  static Future<ChallengeState> load() async {
    final p = await SharedPreferences.getInstance();
    final today = DayUtils.dayNumber();
    final saved = p.getInt('sc_day') ?? today;
    final s = ChallengeState()
      // Moving the device clock back must not reopen an older challenge.
      ..day = today > saved ? today : saved
      ..best = p.getInt('sc_best') ?? 0
      ..fifty = p.getInt('sc_fifty') ?? 3
      ..skip = p.getInt('sc_skip') ?? 2
      ..chestStreak = p.getInt('sc_chest_streak') ?? 0
      ..lastChest = p.getInt('sc_last_chest') ?? -100;
    if (s.day == saved) {
      s.marks = p.getString('sc_marks') ?? '';
      s.combo = p.getBool('sc_combo') ?? false;
    }
    return s;
  }

  static Future<void> save(ChallengeState s) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('sc_day', s.day);
    await p.setString('sc_marks', s.marks);
    await p.setBool('sc_combo', s.combo);
    await p.setInt('sc_best', s.best);
    await p.setInt('sc_fifty', s.fifty);
    await p.setInt('sc_skip', s.skip);
    await p.setInt('sc_chest_streak', s.chestStreak);
    await p.setInt('sc_last_chest', s.lastChest);
  }
}
