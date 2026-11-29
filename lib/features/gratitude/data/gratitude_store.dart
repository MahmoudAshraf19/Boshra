import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../tracker/data/prayer_tracker.dart';

/// "Shukran lillah": one line a night about a blessing you noticed. Stored only on the device.
class GratitudeStore {
  GratitudeStore._();

  static const _key = 'gratitude_v1';

  static Future<Map<String, String>> load() async {
    final p = await SharedPreferences.getInstance();
    try {
      return (jsonDecode(p.getString(_key) ?? '{}') as Map).map((k, v) => MapEntry('$k', '$v'));
    } catch (_) {
      return {};
    }
  }

  static Future<void> save(DateTime date, String text) async {
    final p = await SharedPreferences.getInstance();
    final m = await load();
    final k = PrayerTracker.dayKey(date);
    final t = text.trim();
    if (t.isEmpty) {
      m.remove(k);
    } else {
      m[k] = t.length > 200 ? t.substring(0, 200) : t;
    }
    await p.setString(_key, jsonEncode(m));
  }

  static Future<bool> reminderOn() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool('gratitude_on') ?? true; // the nightly question is on unless the user switched it off
  }

  static Future<void> setReminder(bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('gratitude_on', v);
    await p.setBool('gratitude_touched', true);
  }
}
