import 'package:flutter/widgets.dart';
import 'ib_strings.dart';

/// Tiny localization helper for the "Ibtada Lillah" world.
/// Supports every language of the app (ar, en, es, fa, fr, hi, it, ur); falls back to English.
class Ib {
  Ib._();

  static const _langs = ['ar', 'en', 'es', 'fa', 'fr', 'hi', 'it', 'ur'];

  static int _idx(BuildContext c) {
    final i = _langs.indexOf(Localizations.localeOf(c).languageCode);
    return i < 0 ? 1 : i;
  }

  /// Translate [key]; `{name}` placeholders are replaced from [args].
  static String t(BuildContext c, String key, [Map<String, Object> args = const {}]) {
    final row = ibStrings[key];
    if (row == null) return key;
    var s = row[_idx(c)];
    args.forEach((k, v) => s = s.replaceAll('{$k}', '$v'));
    return s;
  }
}
