import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../quran_i18n.dart';
import '../quran_meta.dart';
import '../quran_pages.dart';
import '../quran_text_source.dart';

/// Where today stands against the plan.
class KhatmaToday {
  final int day; // 1..days (clamped)
  final bool notStarted; // the plan starts in the future
  final bool overdue; // the planned days are over but pages are left
  final int fromK; // today's wird = plan pages [fromK, toK)
  final int toK;
  final int remaining; // pages still to read to be "on schedule" at the end of today
  final int behind; // pages that were due BEFORE today and are not read
  final int ahead; // pages read beyond the end of today's wird
  final int todayRead; // pages advanced today
  final bool achieved; // today's goal reached
  const KhatmaToday({
    required this.day,
    required this.notStarted,
    required this.overdue,
    required this.fromK,
    required this.toK,
    required this.remaining,
    required this.behind,
    required this.ahead,
    required this.todayRead,
    required this.achieved,
  });
}

class KhatmaPlan {
  String preset; // 'days30' | 'ramadan' | 'months3' | 'custom'
  int days;
  String startDate; // yyyy-MM-dd
  int startPage; // 1..604 — where this plan begins
  int targetPages; // pages this plan covers (604 for a whole Quran)
  int readPages; // pages finished so far (0..targetPages)
  String dayKey; // the day [dayStartRead] belongs to
  int dayStartRead;
  bool finished;
  int createdMs;

  KhatmaPlan({
    required this.preset,
    required this.days,
    required this.startDate,
    required this.startPage,
    required this.targetPages,
    this.readPages = 0,
    required this.dayKey,
    this.dayStartRead = 0,
    this.finished = false,
    int? createdMs,
  }) : createdMs = createdMs ?? DateTime.now().millisecondsSinceEpoch;

  static String keyOf(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static DateTime parseKey(String k) {
    final p = k.split('-');
    return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
  }

  Map<String, dynamic> toJson() => {
        'p': preset,
        'd': days,
        's': startDate,
        'sp': startPage,
        'tp': targetPages,
        'rp': readPages,
        'dk': dayKey,
        'ds': dayStartRead,
        'f': finished,
        'c': createdMs,
      };

  factory KhatmaPlan.fromJson(Map<String, dynamic> j) => KhatmaPlan(
        preset: (j['p'] as String?) ?? 'custom',
        days: (j['d'] as num).toInt().clamp(1, 1000),
        startDate: j['s'] as String,
        startPage: ((j['sp'] as num?)?.toInt() ?? 1).clamp(1, QuranPages.total),
        targetPages: ((j['tp'] as num?)?.toInt() ?? QuranPages.total).clamp(1, QuranPages.total),
        readPages: (j['rp'] as num?)?.toInt() ?? 0,
        dayKey: (j['dk'] as String?) ?? (j['s'] as String),
        dayStartRead: (j['ds'] as num?)?.toInt() ?? 0,
        finished: (j['f'] as bool?) ?? false,
        createdMs: (j['c'] as num?)?.toInt(),
      );

  // ───────────────────────────── maths ─────────────────────────────

  /// Absolute mushaf page (1..604) of the k-th page of this plan (k = 0-based, circular).
  int pageAbs(int k) => ((startPage - 1 + k) % QuranPages.total) + 1;

  /// 1-based day number of [now] (can be < 1 before the start, > days when overdue).
  int dayNumber(DateTime now) {
    final s = parseKey(startDate);
    return DateTime.utc(now.year, now.month, now.day).difference(DateTime.utc(s.year, s.month, s.day)).inDays + 1;
  }

  /// Pages that must be finished by the END of plan day [d].
  int dueEnd(int d) {
    if (d <= 0) return 0;
    if (d >= days) return targetPages;
    return (targetPages * d + days - 1) ~/ days;
  }

  int get minDaily => (targetPages + days - 1) ~/ days;
  double get progress => targetPages == 0 ? 0 : (readPages / targetPages).clamp(0.0, 1.0);

  KhatmaToday today(DateTime now) {
    final raw = dayNumber(now);
    final d = raw.clamp(1, days);
    final from = dueEnd(d - 1);
    final to = dueEnd(d);
    final due = dueEnd(d);
    final remaining = (due - readPages).clamp(0, targetPages);
    final behind = (from - readPages).clamp(0, targetPages);
    final ahead = (readPages - due).clamp(0, targetPages);
    final todayRead = dayKey == keyOf(now) ? (readPages - dayStartRead).clamp(0, targetPages) : 0;
    return KhatmaToday(
      day: d,
      notStarted: raw < 1,
      overdue: raw > days && readPages < targetPages,
      fromK: from,
      toK: to,
      remaining: remaining,
      behind: behind,
      ahead: ahead,
      todayRead: todayRead,
      achieved: readPages >= due || todayRead >= minDaily,
    );
  }

  /// (surah, ayah) where the user should open the Mushaf now.
  (int, int) get resumeAt => QuranPages.firstAyahOfPage(pageAbs(readPages.clamp(0, targetPages - 1)));

  // ───────────────────────────── texts ─────────────────────────────

  static String _surahName(int s, bool ar) {
    final m = QuranTextSource.meta(s);
    return ar ? m.name : m.englishName;
  }

  /// "ص ٢١–٤٠" / "p. 21–40"
  String pagesLabel(int fromK, int toK, bool ar) {
    if (toK <= fromK) return '';
    final a = pageAbs(fromK), b = pageAbs(toK - 1);
    final n = qNum;
    if (a == b) return ar ? 'ص ${n(a, true)}' : 'p. $a';
    return ar ? 'ص ${n(a, true)}–${n(b, true)}' : 'p. $a–$b';
  }

  /// "من سورة البقرة آية ٢٥ إلى سورة البقرة آية ٤٠"
  String rangeLabel(int fromK, int toK, bool ar) {
    if (toK <= fromK) return '';
    final (s1, a1) = QuranPages.firstAyahOfPage(pageAbs(fromK));
    final (s2, a2) = QuranPages.lastAyahOfPage(pageAbs(toK - 1));
    if (ar) {
      return 'من ${_surahName(s1, true)} آية ${qNum(a1, true)} إلى ${_surahName(s2, true)} آية ${qNum(a2, true)}';
    }
    return 'From ${_surahName(s1, false)} $a1 to ${_surahName(s2, false)} $a2';
  }

  static String juzText(int pages, bool ar) {
    final j = pages / 20.13;
    final s = j >= 1 ? j.toStringAsFixed(j % 1 < 0.05 ? 0 : 1) : j.toStringAsFixed(1);
    return ar ? '≈ ${qNum(s, true)} جزء' : '≈ $s juz';
  }
}

class KhatmaRemind {
  final bool on;
  final int afterFajrMin;
  const KhatmaRemind({this.on = true, this.afterFajrMin = 30});
}

/// The user's Quran-completion (khatma) plan, streak and reminders. Device-only.
///
/// Progress = "pages finished": reading page k+1 means page k is done, but only when the user
/// advances CONTINUOUSLY (at most 3 pages at a time) — jumping around does not fake progress.
class KhatmaStore extends ChangeNotifier {
  KhatmaStore._();
  static final KhatmaStore instance = KhatmaStore._();
  static const _key = 'khatma_v1';
  static const ramadanKey = 'ramadan_last10_notify';

  KhatmaPlan? plan;
  final Set<String> achieved = {}; // yyyy-MM-dd of days the daily goal was reached
  int completed = 0; // how many khatmas the user finished
  KhatmaRemind remind = const KhatmaRemind();
  bool _loaded = false;

  Future<void> load({bool fresh = false}) async {
    if (_loaded && !fresh) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      if (fresh) await p.reload();
      final raw = p.getString(_key);
      plan = null;
      achieved.clear();
      if (raw != null && raw.isNotEmpty) {
        final j = jsonDecode(raw) as Map<String, dynamic>;
        if (j['plan'] is Map) plan = KhatmaPlan.fromJson((j['plan'] as Map).cast<String, dynamic>());
        achieved.addAll(((j['ach'] as List?) ?? const []).map((e) => '$e'));
        completed = (j['done'] as num?)?.toInt() ?? 0;
        final r = j['rem'];
        if (r is Map) {
          remind = KhatmaRemind(on: (r['on'] as bool?) ?? true, afterFajrMin: (r['min'] as num?)?.toInt() ?? 30);
        }
      }
    } catch (_) {}
    notifyListeners();
  }

  Future<void> _save() async {
    try {
      final p = await SharedPreferences.getInstance();
      final ach = achieved.toList()..sort();
      final keep = ach.length > 500 ? ach.sublist(ach.length - 500) : ach;
      await p.setString(
          _key,
          jsonEncode({
            'plan': plan?.toJson(),
            'ach': keep,
            'done': completed,
            'rem': {'on': remind.on, 'min': remind.afterFajrMin},
          }));
    } catch (_) {}
  }

  static Future<bool> ramadanNotify() async =>
      (await SharedPreferences.getInstance()).getBool(ramadanKey) ?? true;

  static Future<void> setRamadanNotify(bool v) async =>
      (await SharedPreferences.getInstance()).setBool(ramadanKey, v);

  // ───────────────────────────── actions ─────────────────────────────

  Future<void> create({
    required String preset,
    required int days,
    required DateTime start,
    required int startPage,
    KhatmaRemind? remind0,
  }) async {
    final now = DateTime.now();
    plan = KhatmaPlan(
      preset: preset,
      days: days.clamp(1, 365),
      startDate: KhatmaPlan.keyOf(start),
      startPage: startPage.clamp(1, QuranPages.total),
      targetPages: QuranPages.total,
      dayKey: KhatmaPlan.keyOf(now),
      dayStartRead: 0,
    );
    if (remind0 != null) remind = remind0;
    notifyListeners();
    await _save();
  }

  Future<void> setRemind(KhatmaRemind r) async {
    remind = r;
    notifyListeners();
    await _save();
  }

  Future<void> deletePlan() async {
    plan = null;
    notifyListeners();
    await _save();
  }

  /// Re-spread the REMAINING pages over the remaining days (or [days] when given / when overdue).
  Future<void> rebalance(DateTime now, {int? days}) async {
    final p = plan;
    if (p == null || p.finished) return;
    final dayNo = p.dayNumber(now);
    var left = p.days - dayNo + 1; // today included
    if (left < 1) left = 7;
    final remaining = (p.targetPages - p.readPages).clamp(1, QuranPages.total);
    plan = KhatmaPlan(
      preset: 'custom',
      days: (days ?? left).clamp(1, 365),
      startDate: KhatmaPlan.keyOf(now),
      startPage: p.pageAbs(p.readPages),
      targetPages: remaining,
      readPages: 0,
      dayKey: KhatmaPlan.keyOf(now),
      dayStartRead: 0,
    );
    notifyListeners();
    await _save();
  }

  Future<void> finishManually() async {
    final p = plan;
    if (p == null || p.finished) return;
    p.readPages = p.targetPages;
    p.finished = true;
    completed++;
    achieved.add(KhatmaPlan.keyOf(DateTime.now()));
    notifyListeners();
    await _save();
  }

  /// Called (debounced) by the reader with the top visible ayah and the last fully visible ayah.
  Future<void> onPosition({required int surah, required int ayah, required int bottomGlobal}) async {
    final p = plan;
    if (p == null || p.finished) return;
    final now = DateTime.now();
    if (p.dayNumber(now) < 1) return; // plan has not started yet
    var changed = false;

    if (p.dayKey != KhatmaPlan.keyOf(now)) {
      p.dayKey = KhatmaPlan.keyOf(now);
      p.dayStartRead = p.readPages;
      changed = true;
    }

    final page = QuranPages.pageOf(surah, ayah);
    final k = (page - p.startPage + QuranPages.total) % QuranPages.total;
    if (k >= p.readPages && k <= p.readPages + 3 && k < p.targetPages && k != p.readPages) {
      p.readPages = k;
      changed = true;
    }

    // On the last page of the plan with its last ayah fully on screen → khatma complete.
    if (p.readPages >= p.targetPages - 1) {
      final finalPage = p.pageAbs(p.targetPages - 1);
      if (k == p.targetPages - 1 && bottomGlobal >= QuranPages.lastGlobalOfPage(finalPage)) {
        p.readPages = p.targetPages;
        p.finished = true;
        completed++;
        changed = true;
      }
    }

    if (p.today(now).achieved && achieved.add(KhatmaPlan.keyOf(now))) changed = true;

    if (changed) {
      notifyListeners();
      await _save();
    }
  }

  // ───────────────────────────── streak ─────────────────────────────

  /// Consecutive achieved days ending today (or yesterday).
  int get streak {
    var d = DateTime.now();
    if (!achieved.contains(KhatmaPlan.keyOf(d))) d = d.subtract(const Duration(days: 1));
    var n = 0;
    while (achieved.contains(KhatmaPlan.keyOf(d))) {
      n++;
      d = d.subtract(const Duration(days: 1));
    }
    return n;
  }

  int get bestStreak {
    final keys = achieved.toList()..sort();
    var best = 0, run = 0;
    DateTime? prev;
    for (final k in keys) {
      final dt = KhatmaPlan.parseKey(k);
      if (prev != null &&
          DateTime.utc(dt.year, dt.month, dt.day).difference(DateTime.utc(prev.year, prev.month, prev.day)).inDays == 1) {
        run++;
      } else {
        run = 1;
      }
      if (run > best) best = run;
      prev = dt;
    }
    return best;
  }

  /// Convenience: the global ayah number of the page the user should open now.
  int? get resumeGlobal {
    final p = plan;
    if (p == null) return null;
    final (s, a) = p.resumeAt;
    return QuranMeta.globalAyah(s, a);
  }
}
