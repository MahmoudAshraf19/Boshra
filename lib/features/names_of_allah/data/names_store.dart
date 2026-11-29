import 'package:shared_preferences/shared_preferences.dart';

/// Which of the 99 names the user marked as memorized. Stored only on the device.
class NamesStore {
  NamesStore._();

  static const _key = 'noa_memorized';

  static Future<Set<int>> load() async {
    final p = await SharedPreferences.getInstance();
    return (p.getStringList(_key) ?? const <String>[]).map(int.parse).toSet();
  }

  static Future<Set<int>> toggle(int index) async {
    final p = await SharedPreferences.getInstance();
    final s = await load();
    if (!s.add(index)) s.remove(index);
    await p.setStringList(_key, s.map((e) => '$e').toList());
    return s;
  }
}
