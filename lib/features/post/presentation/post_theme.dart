import 'package:flutter/material.dart';

/// Colors of Bushra's Post. Follows the app theme (light / dark): surfaces and text come from the app's
/// [ColorScheme]; the "paper" and the warm gold accents are the post's own identity.
class PostPalette {
  PostPalette._(this.dark, this.cs);
  final bool dark;
  final ColorScheme cs;

  static PostPalette of(BuildContext context) {
    final t = Theme.of(context);
    return PostPalette._(t.brightness == Brightness.dark, t.colorScheme);
  }

  // ── app surfaces
  Color get surface => cs.surface;
  Color get card => dark
      ? Color.alphaBlend(Colors.white.withValues(alpha: 0.05), cs.surface)
      : Colors.white;
  Color get onSurface => cs.onSurface;
  Color get muted => cs.onSurfaceVariant;
  Color get primary => cs.primary;
  Color get divider => dark
      ? Colors.white.withValues(alpha: 0.10)
      : Colors.black.withValues(alpha: 0.08);

  // ── gold accent (the app's golden)
  static const gold = Color(0xFFDDA15E);
  static const goldDeep = Color(0xFFBC6C25);
  static const goldLight = Color(0xFFF2B866);
  Color get goldTint => gold.withValues(alpha: dark ? 0.16 : 0.20);
  Color get accent => dark ? gold : goldDeep;

  // ── paper (a letter is always paper: warm parchment in light mode, aged dim paper in dark mode)
  Color get paperTop =>
      dark ? const Color(0xFF3B3025) : const Color(0xFFFBEFD0);
  Color get paperBottom =>
      dark ? const Color(0xFF2D241B) : const Color(0xFFEFD9A3);
  Color get ink => dark ? const Color(0xFFEFE2C4) : const Color(0xFF3B2A1A);
  Color get paperBorder => dark
      ? const Color(0xFFBFA67E).withValues(alpha: 0.35)
      : const Color(0xFF8D6E63).withValues(alpha: 0.45);
  Color get paperRule => dark
      ? const Color(0xFFD7C3A0).withValues(alpha: 0.13)
      : const Color(0xFF8D6E63).withValues(alpha: 0.20);

  // ── states
  Color get danger => dark ? const Color(0xFFEF9A9A) : const Color(0xFFC62828);
  Color get dangerBg =>
      dark ? const Color(0xFF3B1F1F) : const Color(0xFFFFEBEE);
  Color get success => dark ? const Color(0xFF9CCC65) : const Color(0xFF558B2F);
}

/// Text direction handling: the UI follows the app language, but TEXT follows its own content
/// (an Arabic app with an English letter must read left-to-right, and the other way round).
class PostText {
  PostText._();

  static bool _rtlChar(int r) =>
      (r >= 0x0590 && r <= 0x08FF) ||
      (r >= 0xFB1D && r <= 0xFDFF) ||
      (r >= 0xFE70 && r <= 0xFEFF);

  static bool _ltrLetter(int r) =>
      (r >= 0x41 && r <= 0x5A) ||
      (r >= 0x61 && r <= 0x7A) ||
      (r >= 0xC0 && r <= 0x24F) ||
      (r >= 0x900 && r <= 0x97F);

  /// First strong character decides. null = no letters yet.
  static TextDirection? detect(String s) {
    for (final r in s.runes) {
      if (_rtlChar(r)) return TextDirection.rtl;
      if (_ltrLetter(r)) return TextDirection.ltr;
    }
    return null;
  }

  static TextDirection of(String s, TextDirection fallback) =>
      detect(s) ?? fallback;
}
