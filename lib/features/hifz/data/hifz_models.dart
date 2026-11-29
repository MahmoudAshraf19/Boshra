import 'dart:math' as math;
import '../../quran/data/quran_meta.dart';
import '../../quran/data/quran_pages.dart';

/// Date helpers (calendar days, device local time).
class HifzDates {
  HifzDates._();

  static String key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static DateTime parse(String k) {
    final p = k.split('-');
    return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
  }

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
  static DateTime today() => dateOnly(DateTime.now());
  static DateTime addDays(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

  /// b - a in whole calendar days.
  static int daysBetween(DateTime a, DateTime b) =>
      DateTime.utc(b.year, b.month, b.day).difference(DateTime.utc(a.year, a.month, a.day)).inDays;
}

/// A memorised portion: ayahs [from]..[to] of one surah, reviewed as one unit (spaced repetition).
class HifzItem {
  final int surah;
  final int from;
  final int to;
  final int createdMs;

  double ease; // 1.3 .. 3.0
  int intervalDays; // current review interval
  int reps; // consecutive successful reviews
  int lapses; // times it was forgotten
  String dueKey; // yyyy-MM-dd of the next review
  String lastKey; // '' = never reviewed yet
  int lastMs;
  int lastGrade; // -1 none, 0 again .. 3 easy
  int examMisses;

  HifzItem({
    required this.surah,
    required this.from,
    required this.to,
    required this.dueKey,
    int? createdMs,
    this.ease = 2.5,
    this.intervalDays = 1,
    this.reps = 0,
    this.lapses = 0,
    this.lastKey = '',
    this.lastMs = 0,
    this.lastGrade = -1,
    this.examMisses = 0,
  }) : createdMs = createdMs ?? DateTime.now().millisecondsSinceEpoch;

  String get id => idOf(surah, from, to);
  static String idOf(int s, int a, int b) => '$s:$a-$b';

  int get count => to - from + 1;
  int get firstGlobal => QuranMeta.globalAyah(surah, from);
  int get lastGlobal => QuranMeta.globalAyah(surah, to);
  int get page => QuranPages.pageOf(surah, from);
  bool get isWholeSurah => from == 1 && to == QuranMeta.ayahCount(surah);

  bool covers(int global) => global >= firstGlobal && global <= lastGlobal;

  bool isDue(DateTime now) => dueKey.compareTo(HifzDates.key(now)) <= 0;

  int overdueDays(DateTime now) {
    final d = HifzDates.daysBetween(HifzDates.parse(dueKey), now);
    return d < 0 ? 0 : d;
  }

  /// Estimated chance (0..1) of recalling it right now. [intervalDays] is the point where it is
  /// ≈ 85 % — so a portion reviewed on time is "strong", and an overdue one fades.
  double strength(DateTime now) {
    final ref = DateTime.fromMillisecondsSinceEpoch(lastMs > 0 ? lastMs : createdMs);
    final elapsed = now.difference(ref).inMinutes / 1440.0;
    final stab = math.max(1.0, intervalDays.toDouble());
    final r = math.exp(math.log(0.85) * elapsed / stab);
    return r.clamp(0.0, 1.0).toDouble();
  }

  Map<String, dynamic> toJson() => {
        's': surah,
        'f': from,
        't': to,
        'c': createdMs,
        'e': double.parse(ease.toStringAsFixed(3)),
        'i': intervalDays,
        'r': reps,
        'l': lapses,
        'd': dueKey,
        'k': lastKey,
        'm': lastMs,
        'g': lastGrade,
        'x': examMisses,
      };

  static HifzItem? fromJson(Map<String, dynamic> j) {
    try {
      final s = (j['s'] as num).toInt();
      final f = (j['f'] as num).toInt();
      final t = (j['t'] as num).toInt();
      if (s < 1 || s > 114 || f < 1 || t < f || t > QuranMeta.ayahCount(s)) return null;
      return HifzItem(
        surah: s,
        from: f,
        to: t,
        createdMs: (j['c'] as num?)?.toInt(),
        ease: ((j['e'] as num?)?.toDouble() ?? 2.5).clamp(1.3, 3.0).toDouble(),
        intervalDays: ((j['i'] as num?)?.toInt() ?? 1).clamp(1, 3650),
        reps: (j['r'] as num?)?.toInt() ?? 0,
        lapses: (j['l'] as num?)?.toInt() ?? 0,
        dueKey: (j['d'] as String?) ?? HifzDates.key(HifzDates.today()),
        lastKey: (j['k'] as String?) ?? '',
        lastMs: (j['m'] as num?)?.toInt() ?? 0,
        lastGrade: (j['g'] as num?)?.toInt() ?? -1,
        examMisses: (j['x'] as num?)?.toInt() ?? 0,
      );
    } catch (_) {
      return null;
    }
  }
}

/// What the user did on one calendar day.
class HifzDay {
  int newAyahs; // ayahs memorised today
  int reviews; // portions reviewed
  int reviewAyahs; // ayahs inside those portions
  int seconds; // time spent in sessions
  int examQ; // exam questions answered
  int examOk; // …answered correctly

  HifzDay({this.newAyahs = 0, this.reviews = 0, this.reviewAyahs = 0, this.seconds = 0, this.examQ = 0, this.examOk = 0});

  bool get active => newAyahs > 0 || reviews > 0 || examQ > 0;

  Map<String, dynamic> toJson() => {'n': newAyahs, 'r': reviews, 'a': reviewAyahs, 's': seconds, 'q': examQ, 'o': examOk};

  factory HifzDay.fromJson(Map<String, dynamic> j) => HifzDay(
        newAyahs: (j['n'] as num?)?.toInt() ?? 0,
        reviews: (j['r'] as num?)?.toInt() ?? 0,
        reviewAyahs: (j['a'] as num?)?.toInt() ?? 0,
        seconds: (j['s'] as num?)?.toInt() ?? 0,
        examQ: (j['q'] as num?)?.toInt() ?? 0,
        examOk: (j['o'] as num?)?.toInt() ?? 0,
      );
}

/// "Memorise X by date Y" — the plan that tells the user how much to learn each day.
class HifzGoal {
  int startGlobal;
  int endGlobal;
  String deadlineKey;
  String startedKey;
  bool backward; // true = from the end of the range towards its start (e.g. An-Nas → An-Naba)
  List<int> rest; // weekdays (DateTime.monday..sunday) with no new memorisation
  String celebrated; // '' or the date the completion was celebrated

  HifzGoal({
    required this.startGlobal,
    required this.endGlobal,
    required this.deadlineKey,
    required this.startedKey,
    this.backward = false,
    List<int>? rest,
    this.celebrated = '',
  }) : rest = rest ?? <int>[];

  int get total => endGlobal - startGlobal + 1;
  bool contains(int global) => global >= startGlobal && global <= endGlobal;

  /// The surah slices of the range, in memorisation order: (surah, firstAyah, lastAyah).
  List<(int, int, int)> segments() {
    final (s1, a1) = QuranMeta.fromGlobal(startGlobal);
    final (s2, a2) = QuranMeta.fromGlobal(endGlobal);
    final out = <(int, int, int)>[];
    for (var s = s1; s <= s2; s++) {
      final lo = s == s1 ? a1 : 1;
      final hi = s == s2 ? a2 : QuranMeta.ayahCount(s);
      out.add((s, lo, hi));
    }
    return backward ? out.reversed.toList() : out;
  }

  Map<String, dynamic> toJson() => {
        'a': startGlobal,
        'b': endGlobal,
        'd': deadlineKey,
        's': startedKey,
        'back': backward,
        'rest': rest,
        'cel': celebrated,
      };

  static HifzGoal? fromJson(Map<String, dynamic> j) {
    try {
      final a = (j['a'] as num).toInt().clamp(1, QuranMeta.totalAyahs);
      final b = (j['b'] as num).toInt().clamp(1, QuranMeta.totalAyahs);
      if (b < a) return null;
      return HifzGoal(
        startGlobal: a,
        endGlobal: b,
        deadlineKey: j['d'] as String,
        startedKey: (j['s'] as String?) ?? HifzDates.key(HifzDates.today()),
        backward: (j['back'] as bool?) ?? false,
        rest: ((j['rest'] as List?) ?? const []).map((e) => (e as num).toInt()).toList(),
        celebrated: (j['cel'] as String?) ?? '',
      );
    } catch (_) {
      return null;
    }
  }
}

/// How the goal stands today.
class HifzGoalStatus {
  final int total;
  final int done;
  final int daysLeft; // study days left, today included (0 = past the deadline)
  final int perDay; // new ayahs per study day needed from now on
  final int expectedDone; // where the user should be today for a perfectly even pace
  final DateTime? projectedFinish; // based on the last 14 days; null without a pace
  final double pace; // ayahs / day over the last 14 days
  final bool restToday;
  const HifzGoalStatus({
    required this.total,
    required this.done,
    required this.daysLeft,
    required this.perDay,
    required this.expectedDone,
    required this.projectedFinish,
    required this.pace,
    required this.restToday,
  });

  int get remaining => (total - done).clamp(0, total);
  bool get finished => done >= total;
  double get progress => total == 0 ? 0 : (done / total).clamp(0.0, 1.0).toDouble();
  int get delta => done - expectedDone; // > 0 ahead, < 0 behind
  bool get overdue => !finished && daysLeft == 0;
}

class HifzSettings {
  int dailyNew; // ayahs per day when there is no goal
  int reviewPerSession; // portions per review session
  int maxInterval; // days

  bool reviewOn;
  int reviewH;
  int reviewM;
  bool planOn;
  int planH;
  int planM;
  bool streakOn;
  int streakH;
  int streakM;
  bool comebackOn;
  bool hint; // show the first words as a hint in review
  int repeatListen; // times each ayah is played while learning

  HifzSettings({
    this.dailyNew = 5,
    this.reviewPerSession = 15,
    this.maxInterval = 90,
    this.reviewOn = true,
    this.reviewH = 17,
    this.reviewM = 30,
    this.planOn = true,
    this.planH = 7,
    this.planM = 30,
    this.streakOn = true,
    this.streakH = 21,
    this.streakM = 0,
    this.comebackOn = true,
    this.hint = true,
    this.repeatListen = 3,
  });

  Map<String, dynamic> toJson() => {
        'dn': dailyNew,
        'rs': reviewPerSession,
        'mi': maxInterval,
        'ro': reviewOn,
        'rh': reviewH,
        'rm': reviewM,
        'po': planOn,
        'ph': planH,
        'pm': planM,
        'so': streakOn,
        'sh': streakH,
        'sm': streakM,
        'co': comebackOn,
        'hi': hint,
        'rl': repeatListen,
      };

  factory HifzSettings.fromJson(Map<String, dynamic> j) {
    final d = HifzSettings();
    int i(String k, int def) => (j[k] as num?)?.toInt() ?? def;
    bool b(String k, bool def) => (j[k] as bool?) ?? def;
    return HifzSettings(
      dailyNew: i('dn', d.dailyNew).clamp(1, 60),
      reviewPerSession: i('rs', d.reviewPerSession).clamp(3, 100),
      maxInterval: i('mi', d.maxInterval).clamp(14, 365),
      reviewOn: b('ro', d.reviewOn),
      reviewH: i('rh', d.reviewH).clamp(0, 23),
      reviewM: i('rm', d.reviewM).clamp(0, 59),
      planOn: b('po', d.planOn),
      planH: i('ph', d.planH).clamp(0, 23),
      planM: i('pm', d.planM).clamp(0, 59),
      streakOn: b('so', d.streakOn),
      streakH: i('sh', d.streakH).clamp(0, 23),
      streakM: i('sm', d.streakM).clamp(0, 59),
      comebackOn: b('co', d.comebackOn),
      hint: b('hi', d.hint),
      repeatListen: i('rl', d.repeatListen).clamp(1, 10),
    );
  }
}

class HifzExamResult {
  final int ms;
  final String kind; // 'quiz' | 'oral'
  final String scope; // human readable
  final int total;
  final int score; // quiz: correct answers · oral: points out of total*10
  final int seconds;
  const HifzExamResult({
    required this.ms,
    required this.kind,
    required this.scope,
    required this.total,
    required this.score,
    required this.seconds,
  });

  /// 0..100
  double get percent {
    if (total == 0) return 0;
    final max = kind == 'oral' ? total * 10 : total;
    return (score / max * 100).clamp(0.0, 100.0).toDouble();
  }

  Map<String, dynamic> toJson() => {'m': ms, 'k': kind, 'c': scope, 't': total, 's': score, 'd': seconds};

  static HifzExamResult? fromJson(Map<String, dynamic> j) {
    try {
      return HifzExamResult(
        ms: (j['m'] as num).toInt(),
        kind: (j['k'] as String?) ?? 'quiz',
        scope: (j['c'] as String?) ?? '',
        total: (j['t'] as num).toInt(),
        score: (j['s'] as num).toInt(),
        seconds: (j['d'] as num?)?.toInt() ?? 0,
      );
    } catch (_) {
      return null;
    }
  }
}
