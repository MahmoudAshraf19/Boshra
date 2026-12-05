import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../astro/moon.dart';
import '../../features/tracker/data/hijri_calendar.dart';


class SeasonConfig {
  SeasonConfig._();
  static const bool alwaysOn = false;
  static const int previewDay = 13; // 1..30 — which day of Rajab to simulate while alwaysOn
}

/// The special "moments" of the Hijri year the app can dress itself for.
/// Only Rajab is built today; Sha'ban / Ramadan can be added as new values + a palette.
enum Occasion { none, rajab }

/// A snapshot of where today sits in the Hijri calendar, relative to Rajab and Ramadan.
/// Pure function of the date → nothing is stored.
@immutable
class SeasonInfo {
  final Occasion occasion;
  final int hijriYear;
  final int hijriMonth; // 1..12
  final int hijriDay; // 1..30
  final int monthLength; // 29 | 30
  final int daysToRamadan; // 0 once Ramadan started
  final bool isPreview;

  const SeasonInfo({
    required this.occasion,
    required this.hijriYear,
    required this.hijriMonth,
    required this.hijriDay,
    required this.monthLength,
    required this.daysToRamadan,
    this.isPreview = false,
  });

  bool get isRajab => occasion == Occasion.rajab;

  /// Hijri 13-15 (not in Ramadan, and not in Dhu al-Hijjah where the 13th is a Tashreeq day: no fasting).
  bool get isWhiteDay => hijriDay >= 13 && hijriDay <= 15 && hijriMonth != 9 && hijriMonth != 12;

  int get daysLeftInMonth => monthLength - hijriDay;

  /// 0..1 inside the current month.
  double get monthProgress => (hijriDay / monthLength).clamp(0.0, 1.0);

  /// Progress along the road Rajab 1 → Ramadan 1 (only meaningful during Rajab).
  double get roadProgress {
    final done = (hijriDay - 1).toDouble();
    final total = done + daysToRamadan;
    return total <= 0 ? 1.0 : (done / total).clamp(0.0, 1.0);
  }

  /// Where Sha'ban starts on that road (0..1).
  double get shabanMark {
    final total = (hijriDay - 1) + daysToRamadan;
    return total <= 0 ? 0.5 : (monthLength / total).clamp(0.0, 1.0);
  }

  /// Calendar date of Hijri [day] in the current month (local midnight).
  DateTime dateOfDay(int day) => HijriCalendar.toGregorian(hijriYear, hijriMonth, day);

  /// [maghrib] = today's Maghrib instant. From that moment the Hijri date is already tomorrow's,
  /// so the month (and Rajab) begins/ends at Maghrib, not at midnight. Null → plain calendar date.
  static SeasonInfo of(DateTime now, {DateTime? maghrib}) {
    final afterMaghrib = maghrib != null && !now.isBefore(maghrib);
    final eff = afterMaghrib ? now.add(const Duration(days: 1)) : now;
    final h = HijriCalendar.fromGregorian(eff);
    final ry = h.month <= 9 ? h.year : h.year + 1;
    final ramadan1 = HijriCalendar.toGregorian(ry, 9, 1);
    final a = DateTime.utc(eff.year, eff.month, eff.day);
    final b = DateTime.utc(ramadan1.year, ramadan1.month, ramadan1.day);
    final left = b.difference(a).inDays;
    return SeasonInfo(
      occasion: h.month == 7 ? Occasion.rajab : Occasion.none,
      hijriYear: h.year,
      hijriMonth: h.month,
      hijriDay: h.day,
      monthLength: HijriCalendar.monthLength(h.year, h.month),
      daysToRamadan: left < 0 ? 0 : left,
    );
  }

  /// Simulated Rajab day for design review ([SeasonConfig.alwaysOn]).
  factory SeasonInfo.preview(int day) {
    final real = SeasonInfo.of(DateTime.now());
    final d = day.clamp(1, 30);
    return SeasonInfo(
      occasion: Occasion.rajab,
      hijriYear: real.hijriYear,
      hijriMonth: 7,
      hijriDay: d,
      monthLength: 30,
      daysToRamadan: 30 - d + 29,
      isPreview: true,
    );
  }
}

/// Tells the whole app which occasion is active. Recomputes at Maghrib, after midnight and on resume.
/// The user can switch the seasonal look off (More → Month of the moment).
class SeasonProvider extends ChangeNotifier with WidgetsBindingObserver {
  static const _prefKey = 'season_theme';
  static const _maghribKey = 'season_maghrib'; // "H:M" — last Maghrib the app saw (local time)

  static SeasonProvider? _instance;

  bool _enabled = true;
  SeasonInfo _info = SeasonInfo.of(DateTime.now());
  Timer? _timer;
  int? _mh, _mm; // Maghrib hour / minute
  bool _introPending = false;
  bool _introShownThisRun = false;

  SeasonProvider() {
    _instance = this;
    WidgetsBinding.instance.addObserver(this);
    _init();
  }

  bool get enabled => _enabled;
  SeasonInfo get info => _info;

  /// The occasion the UI should dress for right now.
  Occasion get occasion => _enabled ? _info.occasion : Occasion.none;
  bool get active => occasion != Occasion.none;

  /// Moon phase (0..1 of the cycle) to draw: the real one, or — in design review — the phase of the simulated day.
  double get moonFraction => _info.isPreview
      ? ((_info.hijriDay - 0.5) / Moon.synodic).clamp(0.0, 1.0)
      : Moon.at(DateTime.now()).fraction;

  /// True when the "the crescent of Rajab appeared" scene should play now.
  bool get introPending => _introPending && active;

  // ------------------------------------------------------------------ Maghrib
  /// Called by Home every time prayer times load: raw is "17:05" or "17:05 (EET)".
  static Future<void> reportMaghrib(String raw) async {
    final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
    if (m == null) return;
    final h = int.parse(m.group(1)!), mi = int.parse(m.group(2)!);
    try {
      (await SharedPreferences.getInstance()).setString(_maghribKey, '$h:$mi');
    } catch (_) {}
    _instance?._setMaghrib(h, mi);
  }

  void _setMaghrib(int h, int m) {
    if (_mh == h && _mm == m) {
      _refresh();
      return;
    }
    _mh = h;
    _mm = m;
    _refresh();
    _scheduleNext();
  }

  /// Today's Maghrib instant. Falls back to 18:00 until the app has seen a real one.
  DateTime _maghribToday() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day, _mh ?? 18, _mm ?? 0);
  }

  // ------------------------------------------------------------------ lifecycle
  Future<void> _init() async {
    try {
      await HijriCalendar.load();
      final p = await SharedPreferences.getInstance();
      _enabled = p.getBool(_prefKey) ?? true;
      final raw = p.getString(_maghribKey);
      if (raw != null) {
        final parts = raw.split(':');
        if (parts.length == 2) {
          _mh = int.tryParse(parts[0]);
          _mm = int.tryParse(parts[1]);
        }
      }
    } catch (_) {}
    _refresh(force: true);
    _scheduleNext();
  }

  SeasonInfo _compute() => SeasonConfig.alwaysOn
      ? SeasonInfo.preview(SeasonConfig.previewDay)
      : SeasonInfo.of(DateTime.now(), maghrib: _maghribToday());

  void _refresh({bool force = false}) {
    final next = _compute();
    final changed = force ||
        next.hijriDay != _info.hijriDay ||
        next.hijriMonth != _info.hijriMonth ||
        next.occasion != _info.occasion ||
        next.daysToRamadan != _info.daysToRamadan;
    _info = next;
    if (changed) {
      _checkIntro();
      notifyListeners();
    }
  }

  /// Wakes up at today's Maghrib (the Hijri day flips) or at midnight, whichever is next.
  void _scheduleNext() {
    _timer?.cancel();
    final now = DateTime.now();
    var at = DateTime(now.year, now.month, now.day + 1, 0, 0, 5);
    final mg = _maghribToday().add(const Duration(seconds: 3));
    if (mg.isAfter(now) && mg.isBefore(at)) at = mg;
    _timer = Timer(at.difference(now), () {
      _refresh();
      _scheduleNext();
    });
  }

  // ------------------------------------------------------------------ opening scene
  /// Plays once per Hijri year, in the first days of Rajab. In design review it plays on every cold start.
  Future<void> _checkIntro() async {
    if (_info.occasion != Occasion.rajab) {
      _introPending = false;
      return;
    }
    if (SeasonConfig.alwaysOn) {
      if (!_introShownThisRun) _introPending = true;
      return;
    }
    if (_info.hijriDay > 3) return;
    try {
      final p = await SharedPreferences.getInstance();
      final seen = p.getBool('rajab_intro_${_info.hijriYear}') ?? false;
      if (!seen && !_introShownThisRun) {
        _introPending = true;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> markIntroSeen() async {
    _introPending = false;
    _introShownThisRun = true;
    notifyListeners();
    if (SeasonConfig.alwaysOn) return;
    try {
      (await SharedPreferences.getInstance()).setBool('rajab_intro_${_info.hijriYear}', true);
    } catch (_) {}
  }

  /// "Watch the Rajab scene again" (More → Month of the moment).
  void replayIntro() {
    _introPending = true;
    notifyListeners();
  }

  Future<void> setEnabled(bool v) async {
    if (_enabled == v) return;
    _enabled = v;
    notifyListeners();
    try {
      (await SharedPreferences.getInstance()).setBool(_prefKey, v);
    } catch (_) {}
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refresh();
      _scheduleNext();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (identical(_instance, this)) _instance = null;
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
