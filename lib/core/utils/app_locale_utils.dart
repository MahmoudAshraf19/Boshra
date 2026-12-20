import 'package:flutter/widgets.dart';

/// Unified locale, directionality, digit, and Hijri month utilities for all 12 supported languages:
/// ar (RTL), en (LTR), es (LTR), fr (LTR), it (LTR), fa (RTL), ur (RTL), hi (LTR),
/// id (LTR), tr (LTR), bn (LTR), de (LTR).
class AppLocaleUtils {
  AppLocaleUtils._();

  static const Set<String> rtlLanguages = {'ar', 'fa', 'ur'};
  static const List<String> supportedLanguageCodes = [
    'ar',
    'en',
    'es',
    'fr',
    'it',
    'fa',
    'ur',
    'hi',
    'id',
    'tr',
    'bn',
    'de',
  ];

  /// Returns true for Arabic, Persian, and Urdu.
  static bool isRtlCode(String languageCode) =>
      rtlLanguages.contains(languageCode.toLowerCase());

  /// Returns true when the script connects letters (no positive letterSpacing should be applied).
  static bool isConnectedScript(String languageCode) {
    final code = languageCode.toLowerCase();
    return rtlLanguages.contains(code) || code == 'hi' || code == 'bn';
  }

  /// Returns the proper [TextDirection] for a language code.
  static TextDirection textDirectionOf(String languageCode) =>
      isRtlCode(languageCode) ? TextDirection.rtl : TextDirection.ltr;

  /// Formats Western digits according to the active language script:
  /// - Arabic (`ar`): Arabic-Indic digits `٠١٢٣٤٥٦٧٨٩`
  /// - Persian (`fa`) & Urdu (`ur`): Eastern Arabic-Indic digits `۰۱۲۳۴۵۶۷۸۹`
  /// - Other languages (`en`, `es`, `fr`, `it`, `hi`): Western digits `0-9`
  static String formatDigits(Object value, String languageCode) {
    final s = value.toString();
    final code = languageCode.toLowerCase();
    if (code == 'ar') {
      const d = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
      return s.replaceAllMapped(RegExp(r'\d'), (m) => d[int.parse(m.group(0)!)]);
    }
    if (code == 'fa' || code == 'ur') {
      const d = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
      return s.replaceAllMapped(RegExp(r'\d'), (m) => d[int.parse(m.group(0)!)]);
    }
    return s;
  }

  static const Map<String, List<String>> _hijriMonths = {
    'ar': [
      'محرم',
      'صفر',
      'ربيع الأول',
      'ربيع الآخر',
      'جمادى الأولى',
      'جمادى الآخرة',
      'رجب',
      'شعبان',
      'رمضان',
      'شوال',
      'ذو القعدة',
      'ذو الحجة',
    ],
    'fa': [
      'محرم',
      'صفر',
      'ربیع‌الاول',
      'ربیع‌الثانی',
      'جمادی‌الاول',
      'جمادی‌الثانی',
      'رجب',
      'شعبان',
      'رمضان',
      'شوال',
      'ذیقعده',
      'ذیحجه',
    ],
    'ur': [
      'محرم',
      'صفر',
      'ربیع الاول',
      'ربیع الثانی',
      'جمادی الاول',
      'جمادی الثانی',
      'رجب',
      'شعبان',
      'رمضان',
      'شوال',
      'ذو القعدہ',
      'ذو الحجہ',
    ],
    'en': [
      'Muharram',
      'Safar',
      'Rabi al-Awwal',
      'Rabi al-Thani',
      'Jumada al-Ula',
      'Jumada al-Akhirah',
      'Rajab',
      'Sha\'ban',
      'Ramadan',
      'Shawwal',
      'Dhu al-Qi\'dah',
      'Dhu al-Hijjah',
    ],
    'fr': [
      'Mouharram',
      'Safar',
      'Rabi\' al-Awwal',
      'Rabi\' al-Thani',
      'Joumada al-Oula',
      'Joumada al-Akhira',
      'Rajab',
      'Cha\'ban',
      'Ramadan',
      'Chawwal',
      'Dhou al-Qi\'da',
      'Dhou al-Hijja',
    ],
    'es': [
      'Muharram',
      'Safar',
      'Rabi\' al-Awwal',
      'Rabi\' al-Thani',
      'Yumada al-Ula',
      'Yumada al-Ajira',
      'Rayab',
      'Sha\'ban',
      'Ramadán',
      'Shawwal',
      'Dhu al-Qi\'dah',
      'Dhu al-Hiyyah',
    ],
    'it': [
      'Muharram',
      'Safar',
      'Rabi\' al-Awwal',
      'Rabi\' al-Thani',
      'Jumada al-Ula',
      'Jumada al-Akhira',
      'Rajab',
      'Sha\'ban',
      'Ramadan',
      'Shawwal',
      'Dhu al-Qi\'dah',
      'Dhu al-Hijjah',
    ],
    'hi': [
      'मुहर्रम',
      'सफ़र',
      'रबीउल-अव्वल',
      'रबीउस-सानी',
      'जमादिउल-अव्वल',
      'जमादिउस-सानी',
      'रजब',
      'शाबान',
      'रमज़ान',
      'शव्वाल',
      'ज़ुल-क़ादा',
      'ज़ुल-हिज्जा',
    ],
    'id': [
      'Muharram',
      'Safar',
      'Rabiul Awal',
      'Rabiul Akhir',
      'Jumadil Awal',
      'Jumadil Akhir',
      'Rajab',
      'Syaban',
      'Ramadan',
      'Syawal',
      'Zulkaidah',
      'Zulhijah',
    ],
    'tr': [
      'Muharrem',
      'Safer',
      'Rebiülevvel',
      'Rebiülahir',
      'Cemaziyelevvel',
      'Cemaziyelahir',
      'Recep',
      'Şaban',
      'Ramazan',
      'Şevval',
      'Zilkade',
      'Zilhicce',
    ],
    'bn': [
      'মহররম',
      'সফর',
      'রবিউল আউয়াল',
      'রবিউস সানি',
      'জমাদিউল আউয়াল',
      'জমাদিউস সানি',
      'রজব',
      'শাবান',
      'রমজান',
      'শাওয়াল',
      'জিলকদ',
      'জিলহজ',
    ],
    'de': [
      'Muharram',
      'Safar',
      'Rabi al-Awwal',
      'Rabi ath-Thani',
      'Dschumada l-Ula',
      'Dschumada th-Thaniya',
      'Radschab',
      'Schaban',
      'Ramadan',
      'Schawwal',
      'Dhu l-Qa\'da',
      'Dhu l-Hiddscha',
    ],
  };

  /// Returns the localized Hijri month name (1..12) for any of the 12 supported languages.
  static String hijriMonthName(int monthNumber, String languageCode) {
    final idx = (monthNumber - 1).clamp(0, 11);
    final list = _hijriMonths[languageCode.toLowerCase()] ?? _hijriMonths['en']!;
    return list[idx];
  }
}
