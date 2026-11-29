import 'dart:async';
import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What the user did on one calendar day.
class DayStat {
  int read; // ayahs read by scrolling
  int listened; // ayahs listened to
  int seconds; // active time (reading + listening)
  final Map<int, int> surahs; // surah → ayahs (read + listened)
  DayStat({this.read = 0, this.listened = 0, this.seconds = 0, Map<int, int>? surahs})
      : surahs = surahs ?? <int, int>{};

  int get ayahs => read + listened;
  bool get active => ayahs > 0 || seconds >= 60;

  Map<String, dynamic> toJson() => {
        'r': read,
        'l': listened,
        's': seconds,
        'u': surahs.map((k, v) => MapEntry('$k', v)),
      };

  factory DayStat.fromJson(Map<String, dynamic> j) => DayStat(
        read: (j['r'] as num?)?.toInt() ?? 0,
        listened: (j['l'] as num?)?.toInt() ?? 0,
        seconds: (j['s'] as num?)?.toInt() ?? 0,
        surahs: ((j['u'] as Map?) ?? const {}).map((k, v) => MapEntry(int.parse('$k'), (v as num).toInt())),
      );
}

/// Reading / listening statistics, stored on the device only.
///
/// * Time: counted only while the app is in the foreground AND (the user scrolled in the last
///   75 s OR audio is playing), so leaving the phone open does not inflate it.
/// * Ayahs: a row of the Mushaf counts once it is scrolled past in normal reading speed
///   (jumps/flings do not count); every ayah the audio moves to counts as "listened".
class ReadingStats extends ChangeNotifier {
  ReadingStats._();
  static final ReadingStats instance = ReadingStats._();
  static const _key = 'quran_stats_v1';
  static const _keepDays = 800;

  final Map<String, DayStat> days = {};
  bool _loaded = false;

  /// Set by the playback layer so this class does not depend on it.
  bool Function()? isListening;

  DateTime _lastActivity = DateTime.fromMillisecondsSinceEpoch(0);
  Timer? _tick;
  Timer? _saveTimer;
  int _idleTicks = 0;

  static String keyOf(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      final raw = p.getString(_key);
      if (raw != null && raw.isNotEmpty) {
        final m = jsonDecode(raw) as Map<String, dynamic>;
        m.forEach((k, v) => days[k] = DayStat.fromJson((v as Map).cast<String, dynamic>()));
      }
    } catch (_) {
      days.clear();
    }
    notifyListeners();
  }

  DayStat _today() => days.putIfAbsent(keyOf(DateTime.now()), () => DayStat());
  DayStat get today => days[keyOf(DateTime.now())] ?? DayStat();

  // ───────────────────────────── recording ─────────────────────────────

  void noteActivity() {
    _lastActivity = DateTime.now();
    _ensureTicker();
  }

  void noteRead(int surah, int ayahs) {
    if (ayahs <= 0) return;
    final d = _today();
    d.read += ayahs;
    d.surahs[surah] = (d.surahs[surah] ?? 0) + ayahs;
    _scheduleSave();
  }

  void noteListened(int surah) {
    final d = _today();
    d.listened += 1;
    d.surahs[surah] = (d.surahs[surah] ?? 0) + 1;
    _ensureTicker();
    _scheduleSave();
  }

  void _ensureTicker() {
    if (_tick != null) return;
    _idleTicks = 0;
    _tick = Timer.periodic(const Duration(seconds: 5), (_) {
      final foreground = WidgetsBinding.instance.lifecycleState == null ||
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
      final listening = isListening?.call() ?? false;
      final reading = DateTime.now().difference(_lastActivity) < const Duration(seconds: 75);
      if ((foreground && reading) || listening) {
        _today().seconds += 5;
        _idleTicks = 0;
        _scheduleSave();
      } else if (++_idleTicks > 24) {
        _tick?.cancel(); // two idle minutes → stop the timer until the next activity
        _tick = null;
      }
    });
  }

  void _scheduleSave() {
    _saveTimer ??= Timer(const Duration(seconds: 20), () {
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
      final p = await SharedPreferences.getInstance();
      await p.setString(_key, jsonEncode(days.map((k, v) => MapEntry(k, v.toJson()))));
    } catch (_) {}
    notifyListeners();
  }

  // ───────────────────────────── aggregates ─────────────────────────────

  DayStat of(DateTime d) => days[keyOf(d)] ?? DayStat();

  /// Consecutive active days ending today (or yesterday, so the streak is not lost before the user opens the app today).
  int get streak {
    var d = DateTime.now();
    if (!of(d).active) d = d.subtract(const Duration(days: 1));
    var n = 0;
    while (of(d).active) {
      n++;
      d = d.subtract(const Duration(days: 1));
    }
    return n;
  }

  int get bestStreak {
    final keys = days.entries.where((e) => e.value.active).map((e) => e.key).toList()..sort();
    var best = 0, run = 0;
    DateTime? prev;
    for (final k in keys) {
      final dt = DateTime.parse(k);
      if (prev != null && DateTime.utc(dt.year, dt.month, dt.day).difference(DateTime.utc(prev.year, prev.month, prev.day)).inDays == 1) {
        run++;
      } else {
        run = 1;
      }
      if (run > best) best = run;
      prev = dt;
    }
    return best;
  }

  int secondsInLastDays(int n) {
    var s = 0;
    final now = DateTime.now();
    for (var i = 0; i < n; i++) {
      s += of(now.subtract(Duration(days: i))).seconds;
    }
    return s;
  }

  int get totalSeconds => days.values.fold(0, (a, b) => a + b.seconds);
  int get totalAyahs => days.values.fold(0, (a, b) => a + b.ayahs);
  int get activeDays => days.values.where((d) => d.active).length;

  Iterable<MapEntry<String, DayStat>> _inYear(int year) => days.entries.where((e) => e.key.startsWith('$year-'));

  int yearSeconds(int year) => _inYear(year).fold(0, (a, e) => a + e.value.seconds);
  int yearAyahs(int year) => _inYear(year).fold(0, (a, e) => a + e.value.ayahs);
  int yearActiveDays(int year) => _inYear(year).where((e) => e.value.active).length;

  int yearBestStreak(int year) {
    final keys = _inYear(year).where((e) => e.value.active).map((e) => e.key).toList()..sort();
    var best = 0, run = 0;
    DateTime? prev;
    for (final k in keys) {
      final dt = DateTime.parse(k);
      if (prev != null && DateTime.utc(dt.year, dt.month, dt.day).difference(DateTime.utc(prev.year, prev.month, prev.day)).inDays == 1) {
        run++;
      } else {
        run = 1;
      }
      if (run > best) best = run;
      prev = dt;
    }
    return best;
  }

  /// Surah with the most ayahs in [year] (null when no data).
  (int, int)? yearTopSurah(int year) {
    final m = <int, int>{};
    for (final e in _inYear(year)) {
      e.value.surahs.forEach((s, n) => m[s] = (m[s] ?? 0) + n);
    }
    if (m.isEmpty) return null;
    final top = m.entries.reduce((a, b) => a.value >= b.value ? a : b);
    return (top.key, top.value);
  }
}
