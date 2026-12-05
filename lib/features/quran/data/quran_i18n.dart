import 'package:flutter/widgets.dart';
import '../../../core/utils/app_locale_utils.dart';

/// Legacy ar/en helper retained for secondary modules undergoing ARB migration.
/// Prefer `AppLocalizations.of(context)!` for all UI strings and [AppLocaleUtils]
/// for RTL/LTR directionality, digits, and Hijri month localization.
extension QuranI18n on BuildContext {
  bool get isAr => Localizations.localeOf(this).languageCode == 'ar';
  bool get isRtlLocale =>
      AppLocaleUtils.isRtlCode(Localizations.localeOf(this).languageCode);
  String qt(String ar, String en) => isAr ? ar : en;
}

/// Formats digits according to the Arabic flag (or use [AppLocaleUtils.formatDigits] for all 8 locales).
String qNum(Object n, bool ar) =>
    AppLocaleUtils.formatDigits(n, ar ? 'ar' : 'en');
