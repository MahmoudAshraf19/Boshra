import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:shared_preferences/shared_preferences.dart';
import '../../tracker/data/prayer_tracker.dart';
import 'tasbih_data.dart';

/// Everything the smart tasbih remembers. Stored on the device only; writes are debounced so
/// that fast tapping never hammers the disk.
class TasbihStore {
  TasbihStore._();
  static final TasbihStore I = TasbihStore._();

  static const _key = 'tasbih_v1';

  bool loaded = false;

  String dhikrId = 'subhan';
  final Map<String, int> counts = {}; // count inside the current round, per dhikr
  final Map<String, int> targets = {}; // the user's own round size per dhikr (0 = open)
  final Map<String, int> lifetime = {}; // all-time per dhikr
  final Map<String, int> daily = {}; // yyyy-mm-dd → total of the day
  final Map<String, int> todayBy = {}; // per dhikr, today only
  String todayKey = '';
  int totalRounds = 0;

  String themeId = 'oud';
  int haptic = 2; // 0 off · 1 soft · 2 strong
  bool tick = false; // system click sound
  int goal = 300;
  int seq = -1; // after-prayer sequence step (-1 = not running)
  final List<TsbDhikr> custom = [];

  // --- rewards & smart helpers
  final Set<String> goalDays = {}; // days on which the daily goal was reached
  final Set<String> earnedBadges = {}; // badges earned (and announced) — never taken back
  final Set<String> seenThemes = {}; // bead materials the user has already looked at / used
  int night = 0; // counts made between 1 and 5 a.m.
  int seqDone = 0; // finished after-prayer sets
  String raiseAsked = ''; // the day we last suggested a bigger goal
  bool _goalHit = false;
  int? _bs; // cached best streak

  Timer? _t;

  // ------------------------------------------------------------------ load / save

  Future<void> load() async {
    if (loaded) return;
    final p = await SharedPreferences.getInstance();
    var hadGoalDays = false;
    var hadBadges = false;
    try {
      final m = jsonDecode(p.getString(_key) ?? '{}');
      if (m is Map) {
        hadGoalDays = m.containsKey('gd');
        hadBadges = m.containsKey('sb');
        goalDays..clear()..addAll(_strs(m['gd']));
        earnedBadges..clear()..addAll(_strs(m['sb']));
        seenThemes..clear()..addAll(_strs(m['sth']));
        night = (m['nc'] as num?)?.toInt() ?? 0;
        seqDone = (m['sd'] as num?)?.toInt() ?? 0;
        raiseAsked = (m['ra'] as String?) ?? '';
        dhikrId = (m['d'] as String?) ?? dhikrId;
        counts..clear()..addAll(_ints(m['c']));
        targets..clear()..addAll(_ints(m['t']));
        lifetime..clear()..addAll(_ints(m['l']));
        daily..clear()..addAll(_ints(m['y']));
        todayBy..clear()..addAll(_ints(m['tb']));
        todayKey = (m['tk'] as String?) ?? '';
        totalRounds = (m['r'] as num?)?.toInt() ?? 0;
        themeId = (m['th'] as String?) ?? themeId;
        haptic = (m['h'] as num?)?.toInt() ?? haptic;
        tick = ((m['k'] as num?)?.toInt() ?? 0) == 1;
        goal = (m['g'] as num?)?.toInt() ?? goal;
        seq = (m['q'] as num?)?.toInt() ?? -1;
        custom.clear();
        final cu = m['cu'];
        if (cu is List) {
          for (final e in cu) {
            if (e is Map) {
              final id = '${e['id']}';
              final text = '${e['n']}';
              if (id.isEmpty || text.isEmpty) continue;
              custom.add(_customDhikr(id, text, (e['t'] as num?)?.toInt() ?? 33));
            }
          }
        }
      }
    } catch (_) {
      // corrupted → start clean, never crash the screen
    }
    if (seq < -1 || seq > 2) seq = -1;
    if (!all.any((d) => d.id == dhikrId)) dhikrId = kTsbDhikr.first.id;
    _rollDay();
    // Upgrading from a version without rewards: rebuild the goal history from the daily totals and
    // quietly mark what is already earned, so the user is not hit with a flood of celebrations.
    if (!hadGoalDays) {
      daily.forEach((k, v) {
        if (v >= goal) goalDays.add(k);
      });
    }
    seenThemes.addAll(const ['oud', 'pearl']);
    if (!hadBadges) {
      for (final b in kTsbBadges) {
        if (earned(b)) earnedBadges.add(b.id);
      }
      for (final t in kTsbThemes) {
        if (unlocked(t)) seenThemes.add(t.id);
      }
      _dirty();
    }
    loaded = true;
  }

  static Set<String> _strs(dynamic l) {
    if (l is! List) return {};
    return {for (final e in l) '$e'};
  }

  static Map<String, int> _ints(dynamic m) {
    if (m is! Map) return {};
    final out = <String, int>{};
    m.forEach((k, v) {
      if (v is num) out['$k'] = v.toInt();
    });
    return out;
  }

  static TsbDhikr _customDhikr(String id, String text, int target) =>
      TsbDhikr(id: id, ar: text, en: text, target: target, custom: true);

  void _dirty() {
    _t?.cancel();
    _t = Timer(const Duration(milliseconds: 700), flush);
  }

  /// Write now (also called when the screen closes or the app goes to the background).
  Future<void> flush() async {
    _t?.cancel();
    _t = null;
    final p = await SharedPreferences.getInstance();
    await p.setString(
      _key,
      jsonEncode({
        'd': dhikrId,
        'c': counts,
        't': targets,
        'l': lifetime,
        'y': daily,
        'tb': todayBy,
        'tk': todayKey,
        'r': totalRounds,
        'th': themeId,
        'h': haptic,
        'k': tick ? 1 : 0,
        'g': goal,
        'q': seq,
        'gd': goalDays.toList(),
        'sb': earnedBadges.toList(),
        'sth': seenThemes.toList(),
        'nc': night,
        'sd': seqDone,
        'ra': raiseAsked,
        'cu': [
          for (final c in custom) {'id': c.id, 'n': c.ar, 't': c.target}
        ],
      }),
    );
  }

  void _rollDay() {
    final k = PrayerTracker.dayKey(DateTime.now());
    if (k != todayKey) {
      todayKey = k;
      todayBy.clear();
    }
  }

  // ------------------------------------------------------------------ dhikr lookup

  List<TsbDhikr> get all => [...kTsbDhikr, ...custom];

  TsbDhikr byId(String id) {
    for (final d in all) {
      if (d.id == id) return d;
    }
    return kTsbDhikr.first;
  }

  TsbDhikr get current => byId(dhikrId);

  int targetOf(TsbDhikr d) => targets[d.id] ?? d.target;

  int countOf(String id) => counts[id] ?? 0;

  // ------------------------------------------------------------------ counting

  void add(String id, int n) {
    _rollDay();
    counts[id] = (counts[id] ?? 0) + n;
    lifetime[id] = (lifetime[id] ?? 0) + n;
    final before = daily[todayKey] ?? 0;
    final after = before + n;
    daily[todayKey] = after;
    if (before == 0) _bs = null; // a new day with counts → the streaks may have changed
    todayBy[id] = (todayBy[id] ?? 0) + n;
    final h = DateTime.now().hour;
    if (h >= 1 && h < 5) night += n;
    if (after >= goal && goalDays.add(todayKey)) _goalHit = true;
    _dirty();
  }

  /// True once, right after the daily goal has been reached for the first time today.
  bool takeGoalHit() {
    final v = _goalHit;
    _goalHit = false;
    return v;
  }

  /// Takes back one count. Returns false when there is nothing to take back in this round.
  bool undo(String id) {
    final c = counts[id] ?? 0;
    if (c <= 0) return false;
    _rollDay();
    counts[id] = c - 1;
    lifetime[id] = math.max(0, (lifetime[id] ?? 0) - 1);
    final d = daily[todayKey] ?? 0;
    if (d > 0) daily[todayKey] = d - 1;
    if (d == 1) _bs = null;
    final t = todayBy[id] ?? 0;
    if (t > 0) todayBy[id] = t - 1;
    _dirty();
    return true;
  }

  void completeRound(String id) {
    counts[id] = 0;
    totalRounds++;
    _dirty();
  }

  void completeSeq() {
    seqDone++;
    _dirty();
  }

  void resetCount(String id) {
    counts[id] = 0;
    _dirty();
  }

  // ------------------------------------------------------------------ settings

  void setDhikr(String id) {
    dhikrId = id;
    _dirty();
  }

  void setTarget(String id, int t) {
    targets[id] = t;
    _dirty();
  }

  void setSeq(int s) {
    seq = s;
    _dirty();
  }

  void setTheme(String id) {
    themeId = id;
    seenThemes.add(id);
    _dirty();
  }

  void markThemeSeen(String id) {
    if (seenThemes.add(id)) _dirty();
  }

  void setRaiseAsked() {
    raiseAsked = todayKey;
    _dirty();
  }

  void setHaptic(int v) {
    haptic = v;
    _dirty();
  }

  void setTick(bool v) {
    tick = v;
    _dirty();
  }

  void setGoal(int v) {
    goal = v;
    _dirty();
  }

  String addCustom(String text, int target) {
    final id = 'c_${DateTime.now().millisecondsSinceEpoch}';
    custom.add(_customDhikr(id, text.trim(), target));
    _dirty();
    return id;
  }

  void removeCustom(String id) {
    custom.removeWhere((d) => d.id == id);
    counts.remove(id);
    targets.remove(id);
    todayBy.remove(id);
    // keep the all-time total, filed under "other", so the statistics never go down
    final l = lifetime.remove(id);
    if (l != null && l > 0) lifetime['other'] = (lifetime['other'] ?? 0) + l;
    if (dhikrId == id) dhikrId = kTsbDhikr.first.id;
    _dirty();
  }

  // ------------------------------------------------------------------ statistics

  int get lifetimeTotal => lifetime.values.fold(0, (a, b) => a + b);

  int get today {
    _rollDay();
    return daily[todayKey] ?? 0;
  }

  int dayTotal(DateTime d) => daily[PrayerTracker.dayKey(d)] ?? 0;

  /// Consecutive days with at least one count, ending today (or yesterday if today is still empty).
  int get streak {
    final n = DateTime.now();
    var d = DateTime(n.year, n.month, n.day);
    if (dayTotal(d) == 0) d = DateTime(d.year, d.month, d.day - 1);
    var s = 0;
    while (dayTotal(d) > 0) {
      s++;
      d = DateTime(d.year, d.month, d.day - 1);
    }
    return s;
  }

  int get bestStreak => _bs ??= _computeBestStreak();

  int _computeBestStreak() {
    final days = <DateTime>[];
    daily.forEach((k, v) {
      if (v <= 0) return;
      final p = k.split('-');
      if (p.length != 3) return;
      final y = int.tryParse(p[0]);
      final m = int.tryParse(p[1]);
      final d = int.tryParse(p[2]);
      if (y == null || m == null || d == null) return;
      days.add(DateTime.utc(y, m, d));
    });
    if (days.isEmpty) return 0;
    days.sort();
    var best = 1, run = 1;
    for (var i = 1; i < days.length; i++) {
      if (days[i].difference(days[i - 1]).inDays == 1) {
        run++;
      } else {
        run = 1;
      }
      if (run > best) best = run;
    }
    return best;
  }

  int get bestDay => daily.values.fold(0, math.max);

  /// Totals of the last [n] days, oldest first (today is last).
  List<int> lastDays(int n) {
    final now = DateTime.now();
    return [
      for (var i = n - 1; i >= 0; i--) dayTotal(DateTime(now.year, now.month, now.day - i)),
    ];
  }

  /// First milestone above [total]; null once the biggest one is passed.
  static int? nextMilestone(int total) {
    for (final m in kTsbMilestones) {
      if (total < m) return m;
    }
    return null;
  }

  // ------------------------------------------------------------------ badges & rewards

  int _metricValue(TsbMetric m) {
    switch (m) {
      case TsbMetric.life:
        return lifetimeTotal;
      case TsbMetric.streak:
        return bestStreak;
      case TsbMetric.rounds:
        return totalRounds;
      case TsbMetric.bestDay:
        return bestDay;
      case TsbMetric.goalDays:
        return goalDays.length;
      case TsbMetric.salawat:
        return lifetime['salawat'] ?? 0;
      case TsbMetric.istighfar:
        return lifetime['istighfar'] ?? 0;
      case TsbMetric.night:
        return night;
      case TsbMetric.seqDone:
        return seqDone;
      case TsbMetric.variety:
        return kTsbDhikr.where((d) => (lifetime[d.id] ?? 0) >= 33).length;
    }
  }

  /// Progress toward a badge, never above its target.
  int progress(TsbBadge b) {
    if (earnedBadges.contains(b.id)) return b.target;
    return math.min(_metricValue(b.metric), b.target);
  }

  double fraction(TsbBadge b) => (progress(b) / b.target).clamp(0.0, 1.0).toDouble();

  int remaining(TsbBadge b) => b.target - progress(b);

  bool earned(TsbBadge b) => earnedBadges.contains(b.id) || _metricValue(b.metric) >= b.target;

  bool earnedId(String id) {
    final b = tsbBadgeById(id);
    return b != null && earned(b);
  }

  int get earnedCount => kTsbBadges.where(earned).length;

  /// Badges that were just earned (each is returned once, then remembered forever).
  List<TsbBadge> takeNewBadges() {
    final out = <TsbBadge>[];
    for (final b in kTsbBadges) {
      if (!earnedBadges.contains(b.id) && _metricValue(b.metric) >= b.target) {
        earnedBadges.add(b.id);
        out.add(b);
      }
    }
    if (out.isNotEmpty) _dirty();
    return out;
  }

  /// The not-yet-earned badge that is closest to being earned (by percentage).
  TsbBadge? get nextBadge {
    TsbBadge? best;
    var bf = -1.0;
    for (final b in kTsbBadges) {
      if (earned(b)) continue;
      final f = fraction(b);
      if (f > bf) {
        bf = f;
        best = b;
      }
    }
    return best;
  }

  /// The title of the highest-ranked earned badge (null before the first one).
  TsbBadge? get titleBadge {
    TsbBadge? best;
    for (final b in kTsbBadges) {
      if (b.titleAr == null || !earned(b)) continue;
      if (best == null || b.titleRank > best.titleRank) best = b;
    }
    return best;
  }

  /// A material is free, or opens by lifetime count, or is the reward of a badge.
  bool unlocked(TsbTheme t) {
    final bid = t.badge;
    if (bid != null) return earnedId(bid);
    return lifetimeTotal >= t.unlockAt;
  }

  /// Unlocked but not yet looked at.
  bool isNewTheme(TsbTheme t) => unlocked(t) && !seenThemes.contains(t.id);
}
