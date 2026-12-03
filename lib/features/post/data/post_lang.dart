import 'package:shared_preferences/shared_preferences.dart';

import 'post_strings.dart';

/// The language the person chose INSIDE the app (LocaleProvider stores it as `language_code`, default Arabic) –
/// NOT the phone's language. This is the language of the letter, of the matching queue and of the push
/// notification, so it must be the one the app is showing.
class PostLang {
  PostLang._();

  static String _cached = 'ar';
  static String get cached => _cached;

  static Future<String> load() async {
    final p = await SharedPreferences.getInstance();
    _cached = PostStrings.normalize(p.getString('language_code') ?? 'ar');
    return _cached;
  }

  static void set(String code) => _cached = PostStrings.normalize(code);
}
