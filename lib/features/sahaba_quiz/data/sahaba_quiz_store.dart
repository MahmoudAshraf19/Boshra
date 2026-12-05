import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';
import 'sahaba_questions.dart';

import 'package:boshra/core/utils/day_utils.dart';

class QuizProgress {
  final int points, correct, streak, startDay, today, userSeed;

  /// dayNumber -> whether that day's question was answered correctly.
  final Map<int, bool> answered;
  const QuizProgress({
    required this.points,
    required this.correct,
    required this.streak,
    required this.startDay,
    required this.today,
    required this.userSeed,
    required this.answered,
  });

  bool get dailyDone => answered.containsKey(today);
  bool get dailyCorrect => answered[today] ?? false;

  /// Past days (since the user started, at most one year back) that are still unanswered, newest first.
  List<int> get missedDays {
    final out = <int>[];
    final from = max(startDay, today - 364);
    for (var d = today - 1; d >= from; d--) {
      if (!answered.containsKey(d)) out.add(d);
    }
    return out;
  }

  int get missed => missedDays.length;
}

class QuizResult {
  final int pointsGained;
  final int totalCorrect; // after this answer
  final int streak;
  final bool newLevelUnlocked;
  const QuizResult(this.pointsGained, this.totalCorrect, this.streak, {this.newLevelUnlocked = false});
}

/// Everything stays on the device (SharedPreferences).
/// Day N's question can be answered on day N or any later day, never before.
class SahabaQuizStore {
  SahabaQuizStore._();

  static const _pts = 'sq_points';
  static const _corr = 'sq_correct';
  static const _streak = 'sq_streak';
  static const _lastOk = 'sq_last_ok_day';
  static const _start = 'sq_start_day';
  static const _answers = 'sq_answers'; // entries like "812:1" (day:correct)
  static const _seed = 'sq_user_seed';

  static Map<int, bool> _readAnswers(SharedPreferences p) {
    final m = <int, bool>{};
    for (final e in p.getStringList(_answers) ?? const <String>[]) {
      final parts = e.split(':');
      if (parts.length != 2) continue;
      final d = int.tryParse(parts[0]);
      if (d != null) m[d] = parts[1] == '1';
    }
    return m;
  }

  static Future<QuizProgress> load() async {
    final p = await SharedPreferences.getInstance();
    final today = DayUtils.dayNumber();
    var start = p.getInt(_start);
    if (start == null) {
      start = today;
      await p.setInt(_start, start);
    }
    var seed = p.getInt(_seed);
    if (seed == null) {
      seed = DateTime.now().millisecondsSinceEpoch ^ Random().nextInt(0x7fffffff);
      await p.setInt(_seed, seed);
    }
    final last = p.getInt(_lastOk) ?? -100;
    final streak = (last == today || last == today - 1) ? (p.getInt(_streak) ?? 0) : 0;
    return QuizProgress(
      points: p.getInt(_pts) ?? 0,
      correct: p.getInt(_corr) ?? 0,
      streak: streak,
      startDay: start,
      today: today,
      userSeed: seed,
      answered: _readAnswers(p),
    );
  }

  /// Records an answer for [day]. Future days are rejected, and a day can be answered only once.
  static Future<QuizResult?> record({required int day, required int level, required bool correct}) async {
    final p = await SharedPreferences.getInstance();
    final today = DayUtils.dayNumber();
    if (day > today) return null;
    final answers = _readAnswers(p);
    if (answers.containsKey(day)) return null;

    answers[day] = correct;
    await p.setStringList(_answers, answers.entries.map((e) => '${e.key}:${e.value ? 1 : 0}').toList());

    final last = p.getInt(_lastOk) ?? -100;
    var streak = (last == today || last == today - 1) ? (p.getInt(_streak) ?? 0) : 0;
    final total = p.getInt(_corr) ?? 0;
    if (!correct) return QuizResult(0, total, streak);

    final isToday = day == today;
    if (isToday) {
      streak = last == today - 1 ? streak + 1 : 1;
      await p.setInt(_streak, streak);
      await p.setInt(_lastOk, today);
    }

    final base = level == 1 ? 10 : (level == 2 ? 15 : 20);
    var gained = isToday ? base : (base / 2).ceil();
    if (isToday && streak >= 3) gained += 5; // streak bonus
    final oldPts = p.getInt(_pts) ?? 0;
    final newPts = oldPts + gained;
    await p.setInt(_corr, total + 1);
    await p.setInt(_pts, newPts);

    final oldLvl = SahabaQuestions.levelFor(oldPts);
    final newLvl = SahabaQuestions.levelFor(newPts);
    return QuizResult(gained, total + 1, streak, newLevelUnlocked: newLvl.minPoints > oldLvl.minPoints);
  }
}
