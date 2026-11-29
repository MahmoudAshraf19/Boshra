import 'package:shared_preferences/shared_preferences.dart';

/// User choice for the home-screen widgets. DEFAULT = ON; if the user turns it off the widgets
/// stop showing anything (and on Android the widget component itself is disabled, so it also
/// disappears from the launcher's widget picker and from the home screen).
class WidgetSettings {
  WidgetSettings._();

  static const _key = 'home_widget_enabled';

  static Future<bool> isEnabled() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_key) ?? true;
  }

  static Future<void> setEnabled(bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_key, v);
  }
}
