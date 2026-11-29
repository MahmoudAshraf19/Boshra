import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../quran/data/quran_meta.dart';
import '../../quran/data/quran_pages.dart';
import '../../quran/data/quran_text_source.dart';
import 'hifz_models.dart';
import 'hifz_srs.dart';

/// Where the user should memorise next: [surah] ayahs [from]..[to].
class HifzSuggestion {
  final int surah;
  final int from;
  final int to;
  const HifzSuggestion(this.surah, this.from, this.to);
  int get count => to - from + 1;
}

/// The memorisation system's single source of truth (device-only, SharedPreferences).
///
/// Data: portions (spaced-repetition items), a per-day log, the goal, settings, exam history and
/// unlocked achievements. The set of memorised ayahs is derived from the portions (never stored twice).
class HifzStore extends ChangeNotifier {
  HifzStore._();
  static final HifzStore instance = HifzStore._();

  static const _key = 'hifz_v1';
  static const _keepDays = 900;

  final Map<String, HifzItem> _items = {};
  final Map<String, HifzDay> days = {};
  final List<HifzExamResult> exams = [];
  final Map<String, String> unlocked = {}; // achievement id → yyyy-MM-dd
  HifzGoal? goal;
  HifzSettings settings = HifzSettings();
  int totalReviews = 0;
  int totalSessions = 0;
  int bestStreakEver = 0;

  Uint8List _mem = Uint8List(QuranMeta.totalAyahs + 2);
  int _memCount = 0;
  bool _loaded = false;
  Timer? _saveTimer;

  bool get loaded => _loaded;

  // ───────────────────────────── load / save ─────────────────────────────

  Future<void> load({bool fresh = false}) async {
    if (_loaded && !fresh) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      if (fresh) await p.reload();
      final raw = p.getString(_key);
      _items.clear();
      days.clear();
      exams.clear();
      unlocked.clear();
      goal = null;
      settings = HifzSettings();
      if (raw != null && raw.isNotEmpty) {
        final j = jsonDecode(raw) as Map<String, dynamic>;
        for (final e in (j['items'] as List? ?? const [])) {
          final it = HifzItem.fromJson((e as Map).cast<String, dynamic>());
          if (it != null) _items[it.id] = it;
        }
        ((j['days'] as Map?) ?? const {}).forEach((k, v) {
          days['$k'] = HifzDay.fromJson((v as Map).cast<String, dynamic>());
        });
        if (j['goal'] is Map) goal = HifzGoal.fromJson((j['goal'] as Map).cast<String, dynamic>());
        if (j['set'] is Map) settings = HifzSettings.fromJson((j['set'] as Map).cast<String, dynamic>());
        for (final e in (j['exams'] as List? ?? const [])) {
          final r = HifzExamResult.fromJson((e as Map).cast<String, dynamic>());
          if (r != null) exams.add(r);
        }
        ((j['ach'] as Map?) ?? const {}).forEach((k, v) => unlocked['$k'] = '$v');
        totalReviews = (j['tr'] as num?)?.toInt() ?? 0;
        totalSessions = (j['ts'] as num?)?.toInt() ?? 0;
        bestStreakEver = (j['bs'] as num?)?.toInt() ?? 0;
      }
    } catch (_) {
      // A corrupted blob must never break the app: start clean (the old value is overwritten on next save).
    }
    _rebuild();
    notifyListeners();
  }

  void _scheduleSave() {
    _saveTimer ??= Timer(const Duration(seconds: 1), () {
      _saveTimer = null;
      unawaited(flush());
    });
  }

  Future<void> flush() async {
    _saveTimer?.cancel();
    _saveTimer = null;
    try {
      if (days.length > _keepDays) {
        final keys = days.keys.toList()..sort();
        for (final k in keys.take(days.length - _keepDays)) {
          days.remove(k);
        }
      }
      final ex = exams.length > 60 ? exams.sublist(exams.length - 60) : exams;
      final p = await SharedPreferences.getInstance();
      await p.setString(
        _key,
        jsonEncode({
          'items': _items.values.map((e) => e.toJson()).toList(),
          'days': days.map((k, v) => MapEntry(k, v.toJson())),
          'goal': goal?.toJson(),
          'set': settings.toJson(),
          'exams': ex.map((e) => e.toJson()).toList(),
          'ach': unlocked,
          'tr': totalReviews,
          'ts': totalSessions,
          'bs': bestStreakEver,
        }),
      );
    } catch (_) {}
  }

  /// Public hook for extensions: notify listeners and persist right away.
  Future<void> commit() async {
    notifyListeners();
    await flush();
  }

  void _changed() {
    notifyListeners();
    _scheduleSave();
  }

  void _rebuild() {
    _mem = Uint8List(QuranMeta.totalAyahs + 2);
    for (final it in _items.values) {
      for (var g = it.firstGlobal; g <= it.lastGlobal; g++) {
        _mem[g] = 1;
      }
    }
    var c = 0;
    for (var g = 1; g <= QuranMeta.totalAyahs; g++) {
      if (_mem[g] == 1) c++;
    }
    _memCount = c;
  }

  // ───────────────────────────── portions ─────────────────────────────

  List<HifzItem> get items => _items.values.toList()
    ..sort((a, b) => a.firstGlobal.compareTo(b.firstGlobal));

  int get itemCount => _items.length;
  bool get hasAnything => _items.isNotEmpty || goal != null;
  int get memorizedAyahs => _memCount;
  double get memorizedFraction => _memCount / QuranMeta.totalAyahs;

  bool isMemorized(int surah, int ayah) => _mem[QuranMeta.globalAyah(surah, ayah)] == 1;
  bool isMemorizedGlobal(int g) => g >= 1 && g <= QuranMeta.totalAyahs && _mem[g] == 1;

  /// True when any ayah of surah:[from]..[to] is already memorised.
  bool overlaps(int surah, int from, int to) {
    for (var a = from; a <= to; a++) {
      if (isMemorized(surah, a)) return true;
    }
    return false;
  }

  int memorizedInSurah(int surah) {
    var c = 0;
    final n = QuranMeta.ayahCount(surah);
    for (var a = 1; a <= n; a++) {
      if (_mem[QuranMeta.globalAyah(surah, a)] == 1) c++;
    }
    return c;
  }

  int memorizedInRange(int startG, int endG) {
    var c = 0;
    for (var g = math.max(1, startG); g <= math.min(QuranMeta.totalAyahs, endG); g++) {
      if (_mem[g] == 1) c++;
    }
    return c;
  }

  static int juzStartGlobal(int juz) {
    final (s, a) = QuranMeta.juzStarts[(juz - 1).clamp(0, 29)];
    return QuranMeta.globalAyah(s, a);
  }

  static int juzEndGlobal(int juz) =>
      juz >= 30 ? QuranMeta.totalAyahs : juzStartGlobal(juz + 1) - 1;

  double juzCoverage(int juz) {
    final a = juzStartGlobal(juz), b = juzEndGlobal(juz);
    return memorizedInRange(a, b) / (b - a + 1);
  }

  int get completedJuz {
    var n = 0;
    for (var j = 1; j <= 30; j++) {
      if (juzCoverage(j) >= 0.999) n++;
    }
    return n;
  }

  int get completedSurahs {
    var n = 0;
    for (var s = 1; s <= 114; s++) {
      if (memorizedInSurah(s) == QuranMeta.ayahCount(s)) n++;
    }
    return n;
  }

  /// Items overlapping surah [s].
  List<HifzItem> itemsOfSurah(int s) =>
      items.where((i) => i.surah == s).toList();

  HifzItem? itemCovering(int global) {
    for (final it in _items.values) {
      if (it.covers(global)) return it;
    }
    return null;
  }

  /// Registers a freshly memorised portion. Returns null when it overlaps something already memorised.
  Future<HifzItem?> addPortion(
    int surah,
    int from,
    int to, {
    int firstDueInDays = 1,
    int intervalDays = 1,
    int reps = 0,
    double ease = 2.5,
    bool countAsNew = true,
  }) async {
    if (surah < 1 || surah > 114 || from < 1 || to < from || to > QuranMeta.ayahCount(surah)) return null;
    if (overlaps(surah, from, to)) return null;
    final today = HifzDates.today();
    final it = HifzItem(
      surah: surah,
      from: from,
      to: to,
      dueKey: HifzDates.key(HifzDates.addDays(today, firstDueInDays)),
      intervalDays: intervalDays,
      reps: reps,
      ease: ease,
    );
    _items[it.id] = it;
    for (var g = it.firstGlobal; g <= it.lastGlobal; g++) {
      _mem[g] = 1;
    }
    _memCount += it.count;
    if (countAsNew) _day().newAyahs += it.count;
    _changed();
    return it;
  }

  /// Splits [startG]..[endG] into review-sized portions (≤ [maxAyahs], never across a surah,
  /// preferably ending where a mushaf page ends) and skips what is already memorised.
  List<(int, int, int)> chunkRange(int startG, int endG, {int maxAyahs = 15}) {
    final out = <(int, int, int)>[];
    int? cs, ca, cb;
    var cPage = 0;
    void close() {
      if (cs != null) out.add((cs!, ca!, cb!));
      cs = null;
    }

    for (var g = math.max(1, startG); g <= math.min(QuranMeta.totalAyahs, endG); g++) {
      if (_mem[g] == 1) {
        close();
        continue;
      }
      final (s, a) = QuranMeta.fromGlobal(g);
      final page = QuranPages.pageOf(s, a);
      if (cs != null) {
        final count = cb! - ca! + 1;
        if (s != cs || count >= maxAyahs || (page != cPage && count >= 6)) close();
      }
      if (cs == null) {
        cs = s;
        ca = a;
        cb = a;
      } else {
        cb = a;
      }
      cPage = page;
    }
    close();
    return out;
  }

  /// "I already know this" — adds a whole range as memorised, staggering the first reviews over
  /// the next days so the user is not hit by hundreds of reviews on day one.
  /// [level]: 0 = weak (review within a day or two), 1 = medium, 2 = strong.
  Future<int> importRange(int startG, int endG, {int level = 1}) async {
    final chunks = chunkRange(startG, endG);
    if (chunks.isEmpty) return 0;
    final today = HifzDates.today();
    final spread = (chunks.length / 3).ceil().clamp(3, 30);
    final interval = const [2, 7, 21][level.clamp(0, 2)];
    final ease = const [1.9, 2.3, 2.6][level.clamp(0, 2)];
    var i = 0;
    for (final (s, a, b) in chunks) {
      final it = HifzItem(
        surah: s,
        from: a,
        to: b,
        dueKey: HifzDates.key(HifzDates.addDays(today, i % spread)),
        intervalDays: interval,
        reps: level == 0 ? 0 : (level == 1 ? 2 : 3),
        ease: ease,
      );
      _items[it.id] = it;
      i++;
    }
    _rebuild();
    _changed();
    return chunks.length;
  }

  Future<void> deleteItem(HifzItem it) async {
    _items.remove(it.id);
    _rebuild();
    _changed();
  }

  Future<void> deleteSurah(int surah) async {
    _items.removeWhere((_, v) => v.surah == surah);
    _rebuild();
    _changed();
  }

  // ───────────────────────────── review ─────────────────────────────

  List<HifzItem> dueItems([DateTime? now]) {
    final n = now ?? DateTime.now();
    final k = HifzDates.key(n);
    final l = _items.values.where((i) => i.dueKey.compareTo(k) <= 0).toList();
    l.sort((a, b) {
      final c = a.dueKey.compareTo(b.dueKey);
      return c != 0 ? c : a.strength(n).compareTo(b.strength(n));
    });
    return l;
  }

  int dueCount([DateTime? now]) => dueItems(now).length;

  /// How many portions are due on [date] if nothing is reviewed before then (used by notifications).
  int dueCountOn(DateTime date) {
    final k = HifzDates.key(date);
    return _items.values.where((i) => i.dueKey.compareTo(k) <= 0).length;
  }

  int dueAyahsOn(DateTime date) {
    final k = HifzDates.key(date);
    var n = 0;
    for (final i in _items.values) {
      if (i.dueKey.compareTo(k) <= 0) n += i.count;
    }
    return n;
  }

  /// The weakest portions first (lowest estimated recall).
  List<HifzItem> weakest(int n) {
    final now = DateTime.now();
    final l = _items.values.toList()..sort((a, b) => a.strength(now).compareTo(b.strength(now)));
    return l.take(n).toList();
  }

  double get averageStrength {
    if (_items.isEmpty) return 0;
    final now = DateTime.now();
    var w = 0.0, c = 0;
    for (final i in _items.values) {
      w += i.strength(now) * i.count;
      c += i.count;
    }
    return c == 0 ? 0 : w / c;
  }

  Future<SrsOutcome> grade(HifzItem it, int grade) async {
    final now = DateTime.now();
    final o = HifzSrs.next(it, grade, now: now, maxInterval: settings.maxInterval);
    it.ease = o.ease;
    it.reps = o.reps;
    it.lapses = o.lapses;
    it.intervalDays = o.interval;
    it.dueKey = HifzDates.key(HifzDates.addDays(HifzDates.dateOnly(now), o.interval));
    it.lastKey = HifzDates.key(now);
    it.lastMs = now.millisecondsSinceEpoch;
    it.lastGrade = grade;
    final d = _day();
    d.reviews++;
    d.reviewAyahs += it.count;
    totalReviews++;
    _changed();
    return o;
  }

  /// An exam mistake inside [global]: the portion comes back today and gets a bit "heavier".
  void penalize(int global) {
    final it = itemCovering(global);
    if (it == null) return;
    it.examMisses++;
    it.ease = math.max(1.3, it.ease - 0.1);
    it.intervalDays = math.max(1, it.intervalDays ~/ 2);
    final today = HifzDates.key(HifzDates.today());
    if (it.dueKey.compareTo(today) > 0) it.dueKey = today;
    _changed();
  }

  // ───────────────────────────── day log / streak ─────────────────────────────

  HifzDay _day() => days.putIfAbsent(HifzDates.key(DateTime.now()), () => HifzDay());
  HifzDay get today => days[HifzDates.key(DateTime.now())] ?? HifzDay();
  HifzDay dayOf(DateTime d) => days[HifzDates.key(d)] ?? HifzDay();

  void addSeconds(int s) {
    if (s <= 0) return;
    _day().seconds += s;
    _changed();
  }

  void sessionDone() {
    totalSessions++;
    final s = streak;
    if (s > bestStreakEver) bestStreakEver = s;
    _changed();
  }

  void logExamAnswers(int asked, int correct) {
    final d = _day();
    d.examQ += asked;
    d.examOk += correct;
    _changed();
  }

  Future<void> recordExam(HifzExamResult r) async {
    exams.add(r);
    _changed();
  }

  bool activeOn(DateTime d) => dayOf(d).active;

  /// Consecutive active days ending today (or yesterday, so it is not lost before today's practice).
  int get streak {
    var d = HifzDates.today();
    if (!activeOn(d)) d = HifzDates.addDays(d, -1);
    var n = 0;
    while (activeOn(d)) {
      n++;
      d = HifzDates.addDays(d, -1);
    }
    return n;
  }

  int get bestStreak {
    final keys = days.entries.where((e) => e.value.active).map((e) => e.key).toList()..sort();
    var best = 0, run = 0;
    DateTime? prev;
    for (final k in keys) {
      final dt = HifzDates.parse(k);
      run = (prev != null && HifzDates.daysBetween(prev, dt) == 1) ? run + 1 : 1;
      if (run > best) best = run;
      prev = dt;
    }
    return math.max(best, bestStreakEver);
  }

  /// The most recent day with any activity (null when never).
  DateTime? get lastActiveDay {
    String? best;
    days.forEach((k, v) {
      if (v.active && (best == null || k.compareTo(best!) > 0)) best = k;
    });
    return best == null ? null : HifzDates.parse(best!);
  }

  int get totalSecondsSpent => days.values.fold(0, (a, b) => a + b.seconds);
  int newAyahsInLastDays(int n) {
    var s = 0;
    final t = HifzDates.today();
    for (var i = 0; i < n; i++) {
      s += dayOf(HifzDates.addDays(t, -i)).newAyahs;
    }
    return s;
  }

  double get examAverage {
    if (exams.isEmpty) return 0;
    return exams.fold<double>(0, (a, e) => a + e.percent) / exams.length;
  }

  // ───────────────────────────── goal ─────────────────────────────

  Future<void> setGoal(HifzGoal? g) async {
    goal = g;
    _changed();
  }

  Future<void> markGoalCelebrated() async {
    if (goal == null) return;
    goal!.celebrated = HifzDates.key(HifzDates.today());
    _changed();
  }

  Future<void> updateSettings(HifzSettings s) async {
    settings = s;
    _changed();
    await flush();
  }

  int _studyDays(HifzGoal g, DateTime from, DateTime to) {
    if (to.isBefore(from)) return 0;
    var n = 0;
    var d = from;
    var guard = 0;
    while (!d.isAfter(to) && guard++ < 2000) {
      if (!g.rest.contains(d.weekday)) n++;
      d = HifzDates.addDays(d, 1);
    }
    return n;
  }

  HifzGoalStatus? goalStatus([DateTime? now]) {
    final g = goal;
    if (g == null) return null;
    final t = HifzDates.dateOnly(now ?? DateTime.now());
    final done = memorizedInRange(g.startGlobal, g.endGlobal);
    final deadline = HifzDates.parse(g.deadlineKey);
    final start = HifzDates.parse(g.startedKey);
    final daysLeft = _studyDays(g, t, deadline);
    final remaining = (g.total - done).clamp(0, g.total);
    final perDay = remaining == 0 ? 0 : (remaining / math.max(1, daysLeft)).ceil();
    final totalStudy = math.max(1, _studyDays(g, start, deadline));
    final elapsed = _studyDays(g, start, HifzDates.addDays(t, -1));
    final expected = (g.total * (elapsed / totalStudy)).round().clamp(0, g.total);
    final pace = newAyahsInLastDays(14) / 14.0;
    DateTime? projected;
    if (remaining == 0) {
      projected = t;
    } else if (pace > 0) {
      projected = HifzDates.addDays(t, (remaining / pace).ceil());
    }
    return HifzGoalStatus(
      total: g.total,
      done: done,
      daysLeft: daysLeft,
      perDay: perDay,
      expectedDone: expected,
      projectedFinish: projected,
      pace: pace,
      restToday: g.rest.contains(t.weekday),
    );
  }

  /// What to memorise next: follows the goal's order when there is one, otherwise continues
  /// after the latest portion (starting from An-Nas the first time — the classic beginner path).
  HifzSuggestion? nextPortion({int? maxAyahs}) {
    final st = goalStatus();
    var size = maxAyahs ?? (st != null ? st.perDay - today.newAyahs : settings.dailyNew);
    if (maxAyahs == null && size < 1) size = st?.perDay ?? settings.dailyNew;
    size = size.clamp(1, 15);

    HifzSuggestion? run(int s, int lo, int hi) {
      var a = lo;
      while (a <= hi && isMemorized(s, a)) {
        a++;
      }
      if (a > hi) return null;
      var b = a;
      var words = 0;
      while (b <= hi && !isMemorized(s, b) && (b - a + 1) <= size) {
        words += QuranTextSource.surah(s).ayahs[b - 1].text.split(' ').length;
        if (b > a && words > 140) break;
        b++;
      }
      return HifzSuggestion(s, a, b - 1);
    }

    final g = goal;
    if (g != null) {
      for (final (s, lo, hi) in g.segments()) {
        final r = run(s, lo, hi);
        if (r != null) return r;
      }
      return null; // the whole goal is memorised
    }
    if (_items.isNotEmpty) {
      final last = _items.values.reduce((a, b) => a.createdMs >= b.createdMs ? a : b);
      for (var s = last.surah; s >= 1; s--) {
        final r = run(s, s == last.surah ? last.to + 1 : 1, QuranMeta.ayahCount(s));
        if (r != null) return r;
      }
      for (var s = 114; s > last.surah; s--) {
        final r = run(s, 1, QuranMeta.ayahCount(s));
        if (r != null) return r;
      }
      return null;
    }
    return run(114, 1, QuranMeta.ayahCount(114));
  }
}
