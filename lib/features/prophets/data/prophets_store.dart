import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProphetsProgress {
  /// sceneIndex -> stars (1..3)
  final Map<int, int> stars;
  final int xp;
  final Set<String> badges;
  final int finalBest; // best final-quiz score (0..10)
  final int pairsBest; // fewest moves, 0 = never played
  final int hammer; // total hammer taps in the ark scene
  final int reached; // number of scenes unlocked (>= 1)
  final bool storyDone;

  const ProphetsProgress({
    required this.stars,
    required this.xp,
    required this.badges,
    required this.finalBest,
    required this.pairsBest,
    required this.hammer,
    required this.reached,
    required this.storyDone,
  });

  static const empty = ProphetsProgress(
    stars: {},
    xp: 0,
    badges: {},
    finalBest: 0,
    pairsBest: 0,
    hammer: 0,
    reached: 1,
    storyDone: false,
  );

  int get totalStars => stars.values.fold(0, (a, b) => a + b);
  int get level => 1 + xp ~/ 100;
  double get levelProgress => (xp % 100) / 100.0;

  ProphetsProgress copy({
    Map<int, int>? stars,
    int? xp,
    Set<String>? badges,
    int? finalBest,
    int? pairsBest,
    int? hammer,
    int? reached,
    bool? storyDone,
  }) =>
      ProphetsProgress(
        stars: stars ?? this.stars,
        xp: xp ?? this.xp,
        badges: badges ?? this.badges,
        finalBest: finalBest ?? this.finalBest,
        pairsBest: pairsBest ?? this.pairsBest,
        hammer: hammer ?? this.hammer,
        reached: reached ?? this.reached,
        storyDone: storyDone ?? this.storyDone,
      );
}

/// Everything stays on the device (SharedPreferences).
class ProphetsStore {
  ProphetsStore._();

  static const int sceneCount = 10;
  static final ValueNotifier<ProphetsProgress> progress = ValueNotifier(ProphetsProgress.empty);
  static bool _loaded = false;

  static const _kStars = 'prophets_noah_stars';
  static const _kXp = 'prophets_noah_xp';
  static const _kBadges = 'prophets_noah_badges';
  static const _kFinal = 'prophets_noah_final';
  static const _kPairs = 'prophets_noah_pairs';
  static const _kHammer = 'prophets_noah_hammer';
  static const _kReached = 'prophets_noah_reached';
  static const _kDone = 'prophets_noah_done';

  static Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      final stars = <int, int>{};
      for (final s in p.getStringList(_kStars) ?? const <String>[]) {
        final parts = s.split(':');
        if (parts.length == 2) {
          final i = int.tryParse(parts[0]);
          final v = int.tryParse(parts[1]);
          if (i != null && v != null) stars[i] = v.clamp(0, 3);
        }
      }
      progress.value = ProphetsProgress(
        stars: stars,
        xp: p.getInt(_kXp) ?? 0,
        badges: (p.getStringList(_kBadges) ?? const <String>[]).toSet(),
        finalBest: p.getInt(_kFinal) ?? 0,
        pairsBest: p.getInt(_kPairs) ?? 0,
        hammer: p.getInt(_kHammer) ?? 0,
        reached: (p.getInt(_kReached) ?? 1).clamp(1, sceneCount),
        storyDone: p.getBool(_kDone) ?? false,
      );
    } catch (_) {}
  }

  static Future<void> _save(ProphetsProgress v) async {
    progress.value = v;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setStringList(_kStars, [for (final e in v.stars.entries) '${e.key}:${e.value}']);
      await p.setInt(_kXp, v.xp);
      await p.setStringList(_kBadges, v.badges.toList());
      await p.setInt(_kFinal, v.finalBest);
      await p.setInt(_kPairs, v.pairsBest);
      await p.setInt(_kHammer, v.hammer);
      await p.setInt(_kReached, v.reached);
      await p.setBool(_kDone, v.storyDone);
    } catch (_) {}
  }

  /// Applies badge rules; returns the ids that were just earned.
  static List<String> _badgeCheck(ProphetsProgress v, Set<String> out) {
    final earned = <String>[];
    void give(String id, bool cond) {
      if (cond && !v.badges.contains(id) && !out.contains(id)) {
        out.add(id);
        earned.add(id);
      }
    }

    give('first', v.stars.isNotEmpty);
    give('patient', (v.stars[2] ?? 0) > 0);
    give('builder', v.hammer >= 20);
    give('pairs', v.pairsBest > 0);
    give('scholar', v.finalBest >= 8);
    give('stars', v.totalStars >= 20);
    give('done', v.storyDone);
    return earned;
  }

  static Future<List<String>> _commit(ProphetsProgress next) async {
    final badges = {...next.badges};
    final earned = _badgeCheck(next, badges);
    await _save(next.copy(badges: badges));
    return earned;
  }

  /// A scene was watched. [correct] of [total] challenge answers (total 0 = skipped).
  static Future<List<String>> recordScene(int index, {int correct = 0, int total = 0}) async {
    final v = progress.value;
    final stars = {...v.stars};
    final newStars = total == 0 ? 1 : (correct >= total ? 3 : (correct > 0 ? 2 : 1));
    final old = stars[index] ?? 0;
    final firstTime = old == 0;
    if (newStars > old) stars[index] = newStars;
    final xp = v.xp + (firstTime ? 20 : 0) + (newStars > old ? correct * 10 : 0);
    final done = v.storyDone || (index == sceneCount - 1);
    return _commit(v.copy(
      stars: stars,
      xp: xp,
      reached: index + 2 > v.reached ? (index + 2).clamp(1, sceneCount) : v.reached,
      storyDone: done,
    ));
  }

  static Future<List<String>> recordFinal(int score) async {
    final v = progress.value;
    return _commit(v.copy(
      xp: v.xp + score * 10,
      finalBest: score > v.finalBest ? score : v.finalBest,
    ));
  }

  static Future<List<String>> recordPairs(int moves) async {
    final v = progress.value;
    final better = v.pairsBest == 0 || moves < v.pairsBest;
    return _commit(v.copy(
      xp: v.xp + 30,
      pairsBest: better ? moves : v.pairsBest,
    ));
  }

  static Future<List<String>> addHammer(int taps) async {
    if (taps <= 0) return const [];
    final v = progress.value;
    return _commit(v.copy(hammer: v.hammer + taps));
  }

  static Future<void> resetAll() => _save(ProphetsProgress.empty);
}
