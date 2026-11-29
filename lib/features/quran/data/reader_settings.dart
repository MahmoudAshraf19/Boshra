import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../prayer/data/repositories/prayer_repository.dart';

/// Reading backgrounds. [sky] = warm dark page after sunset / before Fajr (real prayer times),
/// the normal app theme during the day.
enum ReaderTheme { auto, paper, warmNight, black, sky }

class ReaderPalette {
  final Color bg;
  final Color fg;
  final Color accent;
  final Color headerBg;
  final Color headerFg;
  final Color muted;
  final bool dark;
  const ReaderPalette({
    required this.bg,
    required this.fg,
    required this.accent,
    required this.headerBg,
    required this.headerFg,
    required this.muted,
    required this.dark,
  });
}

/// Is it night at the user's place right now? Driven by the real Maghrib/Fajr times
/// (the same data behind the Living Sky on Home). Falls back to the clock when offline.
class ReaderSky {
  ReaderSky._();
  static final ValueNotifier<bool> night = ValueNotifier<bool>(false);
  static DateTime _last = DateTime.fromMillisecondsSinceEpoch(0);

  static DateTime? _parse(String raw, DateTime day) {
    final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
    if (m == null) return null;
    return DateTime(day.year, day.month, day.day, int.parse(m.group(1)!), int.parse(m.group(2)!));
  }

  static Future<void> refresh({bool force = false}) async {
    final now = DateTime.now();
    if (!force && now.difference(_last) < const Duration(minutes: 10)) return;
    _last = now;
    var isNight = now.hour >= 19 || now.hour < 5; // fallback
    try {
      final m = await PrayerRepository()
          .getTodayPrayerTimes(skipLocationFetch: true)
          .timeout(const Duration(seconds: 4));
      if (m != null) {
        final fajr = _parse(m.timings.fajr, now);
        final maghrib = _parse(m.timings.maghrib, now);
        if (fajr != null && maghrib != null) {
          isNight = now.isBefore(fajr) || !now.isBefore(maghrib.add(const Duration(minutes: 30)));
        }
      }
    } catch (_) {/* keep the clock fallback */}
    night.value = isNight;
  }
}

/// User-adjustable reading preferences (persisted).
class ReaderSettings {
  ReaderSettings._();

  static const double minFont = 22;
  static const double maxFont = 44;
  static const double minLine = 1.4;
  static const double maxLine = 2.6;

  static final ValueNotifier<double> fontSize = ValueNotifier<double>(28);
  static final ValueNotifier<double> lineHeight = ValueNotifier<double>(1.8);

  /// '' = the platform's default Arabic font. To offer more fonts: declare them in
  /// pubspec.yaml and append a (family, arabic label, english label) entry to [fonts].
  static final ValueNotifier<String> fontFamily = ValueNotifier<String>('AmiriQuran');
  static const List<(String, String, String)> fonts = [
    ('AmiriQuran', 'خط المصحف (أميري)', 'Mushaf (Amiri)'),
    ('', 'خط النظام', 'System font'),
  ];

  static final ValueNotifier<ReaderTheme> theme = ValueNotifier<ReaderTheme>(ReaderTheme.auto);
  static final ValueNotifier<bool> tajweed = ValueNotifier<bool>(false);

  /// Auto-scroll speed in pixels / second (0 = off). Not persisted as "on", only the last speed.
  static final ValueNotifier<double> autoScroll = ValueNotifier<double>(0);
  static double lastAutoSpeed = 40;

  /// Focus mode: hides the app bar and the bottom navigation.
  static final ValueNotifier<bool> focus = ValueNotifier<bool>(false);

  /// Everything the text/background depends on.
  static final Listenable look =
      Listenable.merge([fontSize, lineHeight, fontFamily, theme, tajweed, ReaderSky.night]);

  static bool _loaded = false;

  static Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      fontSize.value = (p.getDouble('reader_font_size') ?? 28).clamp(minFont, maxFont);
      lineHeight.value = (p.getDouble('reader_line_height') ?? 1.8).clamp(minLine, maxLine);
      final fam = p.getString('reader_font_family');
      if (fam != null && fonts.any((f) => f.$1 == fam)) fontFamily.value = fam;
      final ti = p.getInt('reader_theme') ?? 0;
      theme.value = ReaderTheme.values[ti.clamp(0, ReaderTheme.values.length - 1)];
      tajweed.value = p.getBool('reader_tajweed') ?? false;
      lastAutoSpeed = p.getDouble('reader_auto_speed') ?? 40;
    } catch (_) {}
    unawaited(ReaderSky.refresh(force: true));
  }

  static Future<void> setFontSize(double v) async {
    fontSize.value = v.clamp(minFont, maxFont);
    try {
      final p = await SharedPreferences.getInstance();
      await p.setDouble('reader_font_size', fontSize.value);
    } catch (_) {}
  }

  static Future<void> setLineHeight(double v) async {
    lineHeight.value = v.clamp(minLine, maxLine);
    try {
      final p = await SharedPreferences.getInstance();
      await p.setDouble('reader_line_height', lineHeight.value);
    } catch (_) {}
  }

  static Future<void> setFontFamily(String v) async {
    fontFamily.value = v;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString('reader_font_family', v);
    } catch (_) {}
  }

  static Future<void> setTheme(ReaderTheme t) async {
    theme.value = t;
    if (t == ReaderTheme.sky) unawaited(ReaderSky.refresh(force: true));
    try {
      final p = await SharedPreferences.getInstance();
      await p.setInt('reader_theme', t.index);
    } catch (_) {}
  }

  static Future<void> setTajweed(bool v) async {
    tajweed.value = v;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool('reader_tajweed', v);
    } catch (_) {}
  }

  static Future<void> setAutoScroll(double pxPerSec) async {
    autoScroll.value = pxPerSec;
    if (pxPerSec > 0) {
      lastAutoSpeed = pxPerSec;
      try {
        final p = await SharedPreferences.getInstance();
        await p.setDouble('reader_auto_speed', pxPerSec);
      } catch (_) {}
    }
  }

  /// Resolved colours for the current reading theme.
  static ReaderPalette paletteOf(BuildContext c) {
    final theme0 = Theme.of(c);
    final cs = theme0.colorScheme;
    var t = theme.value;
    if (t == ReaderTheme.sky) t = ReaderSky.night.value ? ReaderTheme.warmNight : ReaderTheme.auto;
    switch (t) {
      case ReaderTheme.paper:
        return const ReaderPalette(
          bg: Color(0xFFF4ECD8),
          fg: Color(0xFF3B2F1E),
          accent: Color(0xFF8A5A2B),
          headerBg: Color(0xFFE7D9B8),
          headerFg: Color(0xFF4A3920),
          muted: Color(0xFF7A6A52),
          dark: false,
        );
      case ReaderTheme.warmNight:
        return const ReaderPalette(
          bg: Color(0xFF1B1611),
          fg: Color(0xFFE8DCC3),
          accent: Color(0xFFDDA15E),
          headerBg: Color(0xFF2A2218),
          headerFg: Color(0xFFE8DCC3),
          muted: Color(0xFFA89A80),
          dark: true,
        );
      case ReaderTheme.black:
        return const ReaderPalette(
          bg: Color(0xFF000000),
          fg: Color(0xFFD8D2C4),
          accent: Color(0xFFB58F58),
          headerBg: Color(0xFF14110C),
          headerFg: Color(0xFFD8D2C4),
          muted: Color(0xFF8C8576),
          dark: true,
        );
      case ReaderTheme.auto:
      case ReaderTheme.sky:
        return ReaderPalette(
          bg: theme0.scaffoldBackgroundColor,
          fg: cs.onSurface,
          accent: cs.primary,
          headerBg: cs.primaryContainer,
          headerFg: cs.onPrimaryContainer,
          muted: cs.onSurfaceVariant,
          dark: theme0.brightness == Brightness.dark,
        );
    }
  }
}
