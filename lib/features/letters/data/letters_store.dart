import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../tracker/data/hijri_calendar.dart';

/// A letter you wrote to yourself, sealed until a Hijri date you chose (e.g. next Ramadan 1st).
class Letter {
  final int id;
  final String text;
  final int createdMs;
  final int month;
  final int day;
  final int targetMs; // the Gregorian date it opens
  final int? openedMs;
  /// The hour/minute the letter reaches you (older letters have none stored → 09:00, as before).
  final int hour;
  final int minute;
  const Letter(this.id, this.text, this.createdMs, this.month, this.day, this.targetMs, this.openedMs, {this.hour = 9, this.minute = 0});

  DateTime get target => DateTime.fromMillisecondsSinceEpoch(targetMs);
  DateTime get created => DateTime.fromMillisecondsSinceEpoch(createdMs);
  bool get opened => openedMs != null;

  /// The exact moment the letter opens (chosen day + chosen time).
  DateTime get opensAt => DateTime(target.year, target.month, target.day, hour, minute);

  bool availableAt(DateTime now) => !opensAt.isAfter(now);

  Map<String, dynamic> toJson() => {'i': id, 't': text, 'c': createdMs, 'm': month, 'd': day, 'g': targetMs, 'o': openedMs, 'h': hour, 'mi': minute};

  factory Letter.fromJson(Map<String, dynamic> j) => Letter(
        j['i'] as int,
        j['t'] as String,
        j['c'] as int,
        j['m'] as int,
        j['d'] as int,
        j['g'] as int,
        j['o'] as int?,
        hour: (j['h'] as int?) ?? 9,
        minute: (j['mi'] as int?) ?? 0,
      );
}

class LetterPreset {
  final String ar;
  final String en;
  final int month;
  final int day;
  const LetterPreset(this.ar, this.en, this.month, this.day);
}

class LettersStore {
  LettersStore._();

  static const _key = 'letters_v1';

  static const presets = [
    LetterPreset('أول رمضان', 'First of Ramadan', 9, 1),
    LetterPreset('ليلة 27 رمضان', 'Night of 27 Ramadan', 9, 27),
    LetterPreset('يوم عرفة', 'Day of Arafah', 12, 9),
    LetterPreset('عاشوراء', 'Ashura', 1, 10),
    LetterPreset('رأس السنة الهجرية', 'Islamic New Year', 1, 1),
    LetterPreset('عيد الفطر', 'Eid al-Fitr', 10, 1),
    LetterPreset('عيد الأضحى', 'Eid al-Adha', 12, 10),
  ];

  /// The next Gregorian date (today or later) of Hijri [month]/[day].
  static DateTime nextTarget(int month, int day, {DateTime? now}) {
    final n = now ?? DateTime.now();
    final today = DateTime(n.year, n.month, n.day);
    final y = HijriCalendar.fromGregorian(today).year;
    for (var i = 0; i < 3; i++) {
      final d = day.clamp(1, HijriCalendar.monthLength(y + i, month)).toInt();
      final g = HijriCalendar.toGregorian(y + i, month, d);
      final gd = DateTime(g.year, g.month, g.day);
      if (!gd.isBefore(today)) return gd;
    }
    return today.add(const Duration(days: 354));
  }

  /// The day the letter opens: the picked [date], or the next occurrence of Hijri [month]/[day]
  /// (if today's occurrence is already past [hour]:[minute], the following one).
  static DateTime resolveTarget(int month, int day, {DateTime? date, int hour = 9, int minute = 0, DateTime? now}) {
    final n = now ?? DateTime.now();
    if (date != null) return DateTime(date.year, date.month, date.day);
    var target = nextTarget(month, day, now: n);
    if (!DateTime(target.year, target.month, target.day, hour, minute).isAfter(n)) {
      target = nextTarget(month, day, now: target.add(const Duration(days: 1)));
    }
    return target;
  }

  static Future<List<Letter>> load() async {
    final p = await SharedPreferences.getInstance();
    try {
      final l = (jsonDecode(p.getString(_key) ?? '[]') as List).map((e) => Letter.fromJson((e as Map).cast<String, dynamic>())).toList();
      l.sort((a, b) => a.targetMs.compareTo(b.targetMs));
      return l;
    } catch (_) {
      return [];
    }
  }

  static Future<void> _save(List<Letter> l) async =>
      (await SharedPreferences.getInstance()).setString(_key, jsonEncode(l.map((e) => e.toJson()).toList()));

  /// [date] = a specific day picked from the calendar; otherwise the next occurrence of Hijri [month]/[day].
  /// [hour]/[minute] = the time the notification arrives (default 09:00).
  static Future<Letter> add(String text, int month, int day, {DateTime? date, int hour = 9, int minute = 0}) async {
    await HijriCalendar.load();
    final all = await load();
    final now = DateTime.now();
    final target = resolveTarget(month, day, date: date, hour: hour, minute: minute, now: now);
    final letter = Letter(now.millisecondsSinceEpoch % 100000000, text.trim(), now.millisecondsSinceEpoch, month, day, target.millisecondsSinceEpoch, null,
        hour: hour, minute: minute);
    all.add(letter);
    await _save(all);
    return letter;
  }

  static Future<void> markOpened(int id) async {
    final all = await load();
    final i = all.indexWhere((e) => e.id == id);
    if (i < 0) return;
    final o = all[i];
    all[i] = Letter(o.id, o.text, o.createdMs, o.month, o.day, o.targetMs, DateTime.now().millisecondsSinceEpoch, hour: o.hour, minute: o.minute);
    await _save(all);
  }

  static Future<void> delete(int id) async {
    final all = await load()..removeWhere((e) => e.id == id);
    await _save(all);
  }
}
