import 'package:flutter/widgets.dart';

/// Tiny ar/en helper for the new Quran features (every other language falls back to English).
/// Kept out of the ARB files on purpose: no `flutter gen-l10n` run is needed.
/// If you later want the 6 other languages, move these strings into the ARB files.
extension QuranI18n on BuildContext {
  bool get isAr => Localizations.localeOf(this).languageCode == 'ar';
  String qt(String ar, String en) => isAr ? ar : en;
}

/// Arabic-Indic digits for Arabic UI, plain digits otherwise.
String qNum(Object n, bool ar) {
  final s = n.toString();
  if (!ar) return s;
  const d = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  return s.replaceAllMapped(RegExp(r'\d'), (m) => d[int.parse(m.group(0)!)]);
}
