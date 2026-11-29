import 'post_models.dart';

/// Instant, offline pre-check so the writer gets feedback before any network call.
/// It only covers what is cheap and certain (length, phone numbers, links, e-mails, handles);
/// profanity and names are decided by the server filter (see functions/post/moderation.js),
/// which is the authority. Returns a PostStrings key suffix (err_<code>) or null when fine.
class PostCheck {
  PostCheck._();

  static String clean(String text) {
    var s = text.replaceAll(RegExp(r'\r\n?'), '\n');
    s = s.replaceAll(
      RegExp(r'[\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F]'),
      '',
    );
    s = s
        .replaceAll(RegExp(r'[ \t\u00A0]+'), ' ')
        .replaceAll(RegExp(r' ?\n ?'), '\n')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n');
    return s.trim();
  }

  static String _digits(String s) {
    final b = StringBuffer();
    for (final r in s.runes) {
      if (r >= 0x0660 && r <= 0x0669) {
        b.writeCharCode(0x30 + r - 0x0660);
      } else if (r >= 0x06F0 && r <= 0x06F9) {
        b.writeCharCode(0x30 + r - 0x06F0);
      } else if (r >= 0x0966 && r <= 0x096F) {
        b.writeCharCode(0x30 + r - 0x0966);
      } else if (r == 0x200B ||
          r == 0x200C ||
          r == 0x200D ||
          r == 0x200E ||
          r == 0x200F ||
          r == 0xFEFF) {
        continue;
      } else {
        b.writeCharCode(r);
      }
    }
    return b.toString();
  }

  static final _email = RegExp(
    r'[a-z0-9._%+\-]{2,}\s*(?:@|\(\s*at\s*\)|\[\s*at\s*\]|\sat\s)\s*[a-z0-9\-]{2,}\s*(?:\.|\(\s*dot\s*\)|\[\s*dot\s*\]|\sdot\s)\s*[a-z]{2,}',
  );
  static final _url = RegExp(
    r'(?:https?:\/\/|www\.|\bt\.me\/|\bwa\.me\/|\bbit\.ly|\bdot\s*com\b|دوت\s*كوم|\b[a-z0-9][a-z0-9\-]{1,}\.(?:com|net|org|io|me|co|info|app|xyz|ly|gl|link|click|top|site|online|shop|store|tk|vip|club|ai|gg|fm|to)\b)',
  );
  static final _handle = RegExp(r'(?:^|[\s(])@\s?[a-z0-9_.\u0600-\u06FF]{3,}');
  static final _phoneSeq = RegExp(
    r'(?:\+|00)?\d(?:[\s\-.()/_\uFE0F\u20E3]*\d){6,}',
  );
  static final _date = RegExp(r'^\d{1,2}[/\-.]\d{1,2}[/\-.]\d{2,4}$');

  /// → null when OK, else one of: empty · too_short · too_long · too_many_lines · phone · link · email · handle
  static String? check(String input) {
    final t = clean(input);
    final len = t.runes.length;
    if (len == 0) return 'empty';
    if (len < PostConfig.minChars) return 'too_short';
    if (len > PostConfig.maxChars) return 'too_long';
    if ('\n'.allMatches(t).length + 1 > PostConfig.maxLines) {
      return 'too_many_lines';
    }

    final p = _digits(t).toLowerCase();
    if (_email.hasMatch(p)) return 'email';
    if (_url.hasMatch(p)) return 'link';
    if (_handle.hasMatch(p)) return 'handle';
    for (final m in _phoneSeq.allMatches(p)) {
      final raw = m.group(0)!.trim();
      if (_date.hasMatch(raw)) continue;
      final digits = raw.replaceAll(RegExp(r'\D'), '');
      if (RegExp(r'\d{7,}').hasMatch(raw) || digits.length >= 8) return 'phone';
    }
    return null;
  }
}
