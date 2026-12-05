import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/season/season_service.dart';
import '../../tracker/data/hijri_calendar.dart';

/// Language helper: Arabic gets Arabic, every other language gets English (for now).
bool rjAr(BuildContext c) => Localizations.localeOf(c).languageCode == 'ar';
String rj(BuildContext c, String ar, String en) => rjAr(c) ? ar : en;

class RajabHabit {
  final String id;
  final String ar, en;
  final IconData icon;
  const RajabHabit(this.id, this.ar, this.en, this.icon);
}

/// Small daily deeds the user plants during Rajab. None of them is claimed to be "specific to Rajab":
/// they are good habits to build before Ramadan.
const List<RajabHabit> kRajabHabits = [
  RajabHabit('wird', 'وِرد من القرآن', 'A Quran portion', Icons.menu_book_rounded),
  RajabHabit('istighfar', 'استغفار ١٠٠ مرة', '100 istighfar', Icons.favorite_rounded),
  RajabHabit('duha', 'ركعتا الضحى', 'Duha prayer', Icons.wb_sunny_rounded),
  RajabHabit('azkar', 'أذكار الصباح والمساء', 'Morning & evening azkar', Icons.spa_rounded),
  RajabHabit('qiyam', 'ركعتان قبل النوم', 'Two rak‘ahs before sleep', Icons.nightlight_round),
  RajabHabit('sadaqa', 'صدقة ولو يسيرة', 'A small charity', Icons.volunteer_activism_rounded),
];

/// On-device store for the Rajab journey: chosen habits, ticks, white-days fasting, reminder switch.
class RajabStore extends ChangeNotifier {
  RajabStore._();
  static final RajabStore instance = RajabStore._();

  static const _key = 'rajab_v1';
  static const notifyKey = 'white_days_notify';
  static const maxHabits = 3;

  bool _loaded = false;
  List<String> habits = [];
  final Set<String> _done = {}; // "yyyy-MM-dd|habitId"
  final Set<String> _fasted = {}; // "yyyy-MM-dd"
  bool whiteNotify = true;

  static String key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> load({bool fresh = false}) async {
    if (_loaded && !fresh) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      if (fresh) await p.reload();
      whiteNotify = p.getBool(notifyKey) ?? true;
      final raw = p.getString(_key);
      habits = [];
      _done.clear();
      _fasted.clear();
      if (raw != null && raw.isNotEmpty) {
        final j = jsonDecode(raw) as Map<String, dynamic>;
        habits = ((j['h'] as List?) ?? const []).map((e) => '$e').toList();
        _done.addAll(((j['d'] as List?) ?? const []).map((e) => '$e'));
        _fasted.addAll(((j['f'] as List?) ?? const []).map((e) => '$e'));
      }
    } catch (_) {}
    notifyListeners();
  }

  Future<void> _save() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_key, jsonEncode({'h': habits, 'd': _done.toList(), 'f': _fasted.toList()}));
    } catch (_) {}
  }

  // ---------------------------------------------------------------- habits
  bool get hasHabits => habits.isNotEmpty;

  Future<bool> toggleHabit(String id) async {
    if (habits.contains(id)) {
      habits.remove(id);
    } else {
      if (habits.length >= maxHabits) return false;
      habits.add(id);
    }
    notifyListeners();
    await _save();
    return true;
  }

  bool isDone(DateTime d, String id) => _done.contains('${key(d)}|$id');

  int doneCountOn(DateTime d) => habits.where((h) => isDone(d, h)).length;

  Future<void> toggleDone(DateTime d, String id) async {
    final k = '${key(d)}|$id';
    if (!_done.remove(k)) _done.add(k);
    notifyListeners();
    await _save();
  }

  /// All ticks of the chosen habits inside Rajab of [info]'s year.
  int pointsInRajab(SeasonInfo info) {
    if (habits.isEmpty) return 0;
    final start = HijriCalendar.toGregorian(info.hijriYear, 7, 1);
    final len = HijriCalendar.monthLength(info.hijriYear, 7);
    var n = 0;
    for (var i = 0; i < len; i++) {
      final d = DateTime(start.year, start.month, start.day + i);
      for (final h in habits) {
        if (_done.contains('${key(d)}|$h')) n++;
      }
    }
    return n;
  }

  /// 0..1: how much the tree has grown. The target is 80 % of "every habit, every day",
  /// so a person who is mostly regular still sees a full, fruiting tree.
  double growth(SeasonInfo info) {
    if (habits.isEmpty) return 0;
    final len = HijriCalendar.monthLength(info.hijriYear, 7);
    final target = habits.length * len * 0.8;
    return (pointsInRajab(info) / target).clamp(0.0, 1.0);
  }

  /// Consecutive days (ending today, or yesterday if today is not finished) with at least one tick.
  int streak(DateTime today) {
    if (habits.isEmpty) return 0;
    var d = DateTime(today.year, today.month, today.day);
    if (doneCountOn(d) == 0) d = d.subtract(const Duration(days: 1));
    var n = 0;
    while (doneCountOn(d) > 0 && n < 400) {
      n++;
      d = d.subtract(const Duration(days: 1));
    }
    return n;
  }

  // ---------------------------------------------------------------- white days
  bool isFasted(DateTime d) => _fasted.contains(key(d));

  Future<void> toggleFasted(DateTime d) async {
    final k = key(d);
    if (!_fasted.remove(k)) _fasted.add(k);
    notifyListeners();
    await _save();
  }

  /// Dates of the 13th, 14th and 15th of the Hijri month of [info].
  List<DateTime> whiteDates(SeasonInfo info) => [for (final d in [13, 14, 15]) info.dateOfDay(d)];

  int whiteFasted(SeasonInfo info) => whiteDates(info).where(isFasted).length;

  Future<void> setWhiteNotify(bool v) async {
    whiteNotify = v;
    notifyListeners();
    try {
      (await SharedPreferences.getInstance()).setBool(notifyKey, v);
    } catch (_) {}
  }

  /// Total white days fasted since the app started tracking (for the badge).
  int get totalFasted => _fasted.length;
}
