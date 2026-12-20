// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'بشریٰ';

  @override
  String get onboarding1Title => 'بشریٰ... نیکی کی راہ میں آپ کا ساتھی';

  @override
  String get onboarding1Desc =>
      'اپنے دن کو اللہ کے قریب کریں، سادہ اقدامات کے ساتھ۔';

  @override
  String get onboarding2Title => 'آپ کی عبادت کے لیے درکار ہر چیز، ایک جگہ';

  @override
  String get onboarding2Desc => 'قرآن، نماز کے اوقات، اذکار، قبلہ، اور دعائیں۔';

  @override
  String get onboarding3Title => 'ہر روز ایک چھوٹا قدم... بڑا اثر ڈالتا ہے';

  @override
  String get onboarding3Desc =>
      'اپنی ایمانی عادات بنائیں، اور اپنے دن کے لمحات سے فائدہ اٹھائیں۔';

  @override
  String get startJourney => 'اپنا سفر شروع کریں';

  @override
  String get next => 'اگلا';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get navHome => 'ہوم';

  @override
  String get navQuran => 'قرآن';

  @override
  String get navAzkar => 'اذکار';

  @override
  String get navQibla => 'قبلہ';

  @override
  String get navRadio => 'ریڈیو';

  @override
  String get navMore => 'مزید';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return '$prayerName تک';
  }

  @override
  String get greeting => 'السلام علیکم👋';

  @override
  String get surahs => 'سورتیں';

  @override
  String get juzs => 'سپارے';

  @override
  String get prayerSettingsTitle => 'نماز اور اذان کی ترتیبات';

  @override
  String get prePrayerAlertTitle => 'نماز سے پہلے الرٹ';

  @override
  String minutesBeforeAdhan(int minutes) {
    return 'اذان سے $minutes منٹ پہلے';
  }

  @override
  String get enablePrayerAlertsTitle => 'نماز کے الرٹس آن کریں';

  @override
  String get fajr => 'فجر';

  @override
  String get dhuhr => 'ظہر';

  @override
  String get asr => 'عصر';

  @override
  String get maghrib => 'مغرب';

  @override
  String get isha => 'عشاء';

  @override
  String get ayahOfTheDay => 'آج کی آیت';

  @override
  String get listen => 'سنیں';

  @override
  String get tafseer => 'تفسیر';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return 'سورہ $surahName • آیت $verseNumber';
  }

  @override
  String get dailyWird => 'اپنا روزانہ کا ورد مکمل کریں';

  @override
  String get morningAzkar => 'صبح کے اذکار';

  @override
  String get eveningAzkar => 'شام کے اذکار';

  @override
  String get continueReading => 'جاری رکھیں';

  @override
  String get morningAzkarNotificationTitle => 'صبح کے اذکار 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'اپنے دن کا آغاز اللہ کے ذکر سے کریں';

  @override
  String get eveningAzkarNotificationTitle => 'شام کے اذکار 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'اپنے دن کا اختتام اللہ کے ذکر سے کریں';

  @override
  String get quickAccess => 'فوری رسائی';

  @override
  String get qibla => 'قبلہ';

  @override
  String get recitation => 'تلاوت';

  @override
  String get quran => 'قرآن';

  @override
  String get quranRadio => 'قرآن ریڈیو';

  @override
  String get azkar => 'اذکار';

  @override
  String get continueReadingCardTitle => 'پڑھنا جاری رکھیں';

  @override
  String surahName(String surahName) {
    return 'سورۃ $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'آیت $number';
  }

  @override
  String get selectedRecitationTitle => 'منتخب تلاوت';

  @override
  String get live => 'براہِ راست';

  @override
  String get quranScreenTitle => 'قرآن مجید';

  @override
  String get startQuranJourney => 'قرآن کے ساتھ اپنے سفر کا آغاز کریں';

  @override
  String get openSurahAndRead => 'کوئی سورت کھولیں اور پڑھنا شروع کریں';

  @override
  String get browseSurahs => 'سورتیں براؤز کریں';

  @override
  String get searchSurah => 'سورہ تلاش کریں...';

  @override
  String get tabSurahs => 'سورتیں';

  @override
  String get tabJuzs => 'پارے';

  @override
  String get tabHizbs => 'حزب';

  @override
  String get meccan => 'مکی';

  @override
  String get medinan => 'مدنی';

  @override
  String ayahsCount(Object count) {
    return '$count آیات';
  }

  @override
  String get tafsirOption => 'تفسیر';

  @override
  String get recitationOption => 'تلاوت';

  @override
  String get downloadOption => 'ڈاؤن لوڈ';

  @override
  String get shareOption => 'شیئر کریں';

  @override
  String get infoOption => 'معلومات';

  @override
  String get copyOption => 'کاپی';

  @override
  String get copiedSuccessfully => 'آیت کلپ بورڈ پر کاپی ہو گئی';

  @override
  String get azkarScreenTitle => 'اذکار';

  @override
  String get azkarScreenSubtitle => 'اللہ کے قریب… ہر لمحہ';

  @override
  String get azkarCategoryMorning => 'صبح کے اذکار';

  @override
  String get azkarCategoryMorningSub => 'صبح کے اذکار';

  @override
  String get azkarCategoryEvening => 'شام کے اذکار';

  @override
  String get azkarCategoryEveningSub => 'شام کے اذکار';

  @override
  String get azkarCategoryPrayer => 'نماز کے بعد';

  @override
  String get azkarCategoryPrayerSub => 'نماز کے بعد کے اذکار';

  @override
  String get azkarCategorySleep => 'سونے کے اذکار';

  @override
  String get azkarCategorySleepSub => 'سونے سے پہلے کے اذکار';

  @override
  String get azkarCategoryProtection => 'حفاظت کے اذکار';

  @override
  String get azkarCategoryProtectionSub => 'حفاظت اور سکون کے لیے';

  @override
  String get azkarCategoryDaily => 'روزانہ اذکار';

  @override
  String get azkarCategoryDailySub => 'دن بھر کے لیے مختلف اذکار';

  @override
  String get azkarAllCategories => 'تمام زمرے';

  @override
  String get quranMessageNotificationTitle => 'قرآن کا پیغام 🌿';

  @override
  String get saveBookmark => 'بک مارک محفوظ کریں';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'سورہ $surahName آیت $ayahNumber پر بک مارک محفوظ کیا گیا';
  }

  @override
  String get qiblaDirection => 'قبلہ کی سمت';

  @override
  String get qiblaAccurate => 'قبلہ درست ہے';

  @override
  String get youAreFacingQibla => 'اب آپ قبلہ کی طرف رخ کیے ہوئے ہیں';

  @override
  String get qiblaCalibration => 'قبلہ کیلیبریشن';

  @override
  String get qiblaCalibrationDesc =>
      'براہ کرم قطب نما کو کیلیبریٹ کرنے کے لیے اپنے فون کو آہستہ آہستہ 8 کی شکل میں حرکت دیں۔';

  @override
  String get findingLocation => 'مقام تلاش کیا جا رہا ہے...';

  @override
  String get locationPermissionError =>
      'مقام تک رسائی حاصل کرنے سے قاصر۔ براہ کرم GPS آن کریں۔';

  @override
  String get locationPermissionTitle => 'لوکیشن تک رسائی کی اجازت دیں';

  @override
  String get locationPermissionDesc =>
      'آپ کی موجودہ جگہ سے قبلے کی درست سمت معلوم کرنے کے لیے ہمیں آپ کی لوکیشن درکار ہے۔';

  @override
  String get preciseQibla => 'درست قبلہ';

  @override
  String get exactLocation => 'آپ کا درست مقام';

  @override
  String get alwaysUpToDate => 'ہمیشہ اپ ڈیٹ';

  @override
  String get allowLocationBtn => 'اجازت دیں';

  @override
  String get notNow => 'ابھی نہیں';

  @override
  String get startupLocationTitle => 'لوکیشن تک رسائی';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'درست اوقاتِ نماز اور قبلے کی سمت کے لیے ہمیں آپ کی لوکیشن درکار ہے۔\n\nاجازت نہ دینے کی صورت میں ہم آپ کی آخری محفوظ شدہ لوکیشن استعمال کریں گے: $locationName۔';
  }

  @override
  String get startupLocationDescDefault =>
      'درست اوقاتِ نماز اور قبلے کی سمت کے لیے ہمیں آپ کی لوکیشن درکار ہے۔\n\nاجازت نہ دینے کی صورت میں ہم ڈیفالٹ لوکیشن استعمال کریں گے: مکہ مکرمہ، سعودی عرب۔';

  @override
  String get moreScreenTitle => 'مزید';

  @override
  String get generalSettings => 'عمومی';

  @override
  String get appearance => 'ظاہری شکل';

  @override
  String get systemDefault => 'سسٹم ڈیفالٹ';

  @override
  String get appLanguage => 'ایپ کی زبان';

  @override
  String get alertsSettings => 'انتباہات';

  @override
  String get notifications => 'اطلاعات';

  @override
  String get adhanAndReminders => 'اذان اور یاددہانی';

  @override
  String get dataAndStorage => 'ڈیٹا اور اسٹوریج';

  @override
  String get storage => 'اسٹوریج';

  @override
  String get storageDesc => 'ڈاؤن لوڈ کردہ سورتوں کا نظم کریں';

  @override
  String get infoAndSupport => 'معلومات اور تعاون';

  @override
  String get privacyAndPermissions => 'رازداری اور اجازتیں';

  @override
  String get aboutBoshra => 'بشری کے بارے میں';

  @override
  String get downloadedOption => 'ڈاؤن لوڈ کیا گیا';

  @override
  String get totalUsed => 'کل استعمال شدہ';

  @override
  String get systemApp => 'سسٹم (ایپ)';

  @override
  String get downloadedSurahs => 'ڈاؤن لوڈ کردہ سورتیں';

  @override
  String get cache => 'کیشے';

  @override
  String get manageDownloads => 'ڈاؤن لوڈز کا نظم کریں';

  @override
  String get clearCache => 'کیشے صاف کریں';

  @override
  String get clearAllDownloads => 'تمام ڈاؤن لوڈز صاف کریں';

  @override
  String get clearWarning => 'اس سے تمام ڈاؤن لوڈ کردہ مواد حذف ہو جائے گا۔';

  @override
  String get notEnoughSpace => 'کافی جگہ نہیں ہے (3 جی بی کی حد تک پہنچ گیا)۔';

  @override
  String get clearCacheWarning =>
      'کیا آپ کو یقین ہے؟ عارضی ڈیٹا صاف ہو جائے گا۔';

  @override
  String get clearAllData => 'تمام ڈیٹا صاف کریں';

  @override
  String get clearDataWarning =>
      'کیا آپ کو یقین ہے؟ ایپ ابتدائی حالت میں واپس آ جائے گی۔';

  @override
  String get yesClear => 'جی ہاں، صاف کریں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get yourPrivacyMatters => 'آپ کی رازداری ہمارے لیے اہم ہے۔';

  @override
  String get privacyRequestsDesc =>
      'بشرى صرف ان اجازتوں کی درخواست کرتا ہے جو اس کی خصوصیات فراہم کرنے کے لیے ضروری ہیں۔';

  @override
  String get permissions => 'اجازتیں';

  @override
  String get locationPermDesc =>
      'درست نماز کے اوقات معلوم کرنے اور آپ کے مقام کی بنیاد پر قبلہ کی سمت متعین کرنے کے لیے استعمال ہوتا ہے۔';

  @override
  String get statusAllowed => 'اجازت ہے';

  @override
  String get statusDenied => 'انکار';

  @override
  String get notificationsPermDesc =>
      'نماز کے اوقات، اذان کی اطلاعات اور اذکار کی یاد دہانیوں کے لیے استعمال ہوتی ہیں۔';

  @override
  String get yourData => 'آپ کا ڈیٹا';

  @override
  String get yourDataDesc1 => 'بشرى کے لیے اکاؤنٹ یا سائن اِن ضروری نہیں ہے۔';

  @override
  String get yourDataDesc2 =>
      'آپ کی ترجیحات، ڈاؤن لوڈ کیا گیا مواد اور مقامی ترتیبات ایپ کی خصوصیات فراہم کرنے کے لیے آپ کے آلے پر محفوظ کی جا سکتی ہیں۔';

  @override
  String get privacy => 'رازداری';

  @override
  String get privacyPolicyDesc =>
      'جانیں کہ بشرى معلومات کو کیسے جمع، استعمال، محفوظ اور محفوظ رکھتا ہے۔';

  @override
  String get termsAndConditions => 'شرائط و ضوابط';

  @override
  String get termsDesc => 'بشرى کے استعمال سے متعلق شرائط پڑھیں۔';

  @override
  String get dataAndPrivacy => 'ڈیٹا اور رازداری';

  @override
  String get dataPrivacyDesc =>
      'بشرى کے ذریعے پراسیس کیے جانے والے ڈیٹا اور آپ کے رازداری کے اختیارات کے بارے میں جانیں۔';

  @override
  String get permissionManagement => 'اجازتوں کا انتظام';

  @override
  String get manageLocationPerm => 'مقام کی اجازت کا انتظام کریں';

  @override
  String get manageLocationDesc =>
      'مقام تک رسائی تبدیل کرنے کے لیے ڈیوائس کی سیٹنگز کھولیں۔';

  @override
  String get manageNotificationsPerm => 'اطلاعات کی اجازت کا انتظام کریں';

  @override
  String get manageNotificationsDesc =>
      'اطلاعات تک رسائی تبدیل کرنے کے لیے ڈیوائس کی سیٹنگز کھولیں۔';

  @override
  String get localData => 'مقامی ڈیٹا';

  @override
  String get clearLocalDataDesc =>
      'اس ڈیوائس پر محفوظ بشرى کا مقامی ڈیٹا حذف کریں۔';

  @override
  String get clearDownloadsDesc =>
      'قرآن کی ڈاؤن لوڈ کی گئی تلاوتیں اور دیگر آف لائن مواد حذف کریں۔';

  @override
  String get privacyNote => 'رازداری کا نوٹ';

  @override
  String get privacyNoteDesc =>
      'بشرى مقام کی معلومات صرف ان خصوصیات کے لیے استعمال کرتا ہے جنہیں اس کی ضرورت ہوتی ہے، جیسے نماز کے اوقات اور قبلہ کی سمت۔';

  @override
  String get boshraTagline => 'قرآن، نماز اور ذکر کے لیے آپ کا روزانہ ساتھی۔';

  @override
  String get boshraAboutDesc =>
      'بشرى ایک اسلامی ایپ ہے جسے روزمرہ عبادت کو آسان، پُرسکون اور قابلِ رسائی بنانے کے لیے تیار کیا گیا ہے۔';

  @override
  String get whatYouCanDo => 'بشرى کے ساتھ آپ کیا کر سکتے ہیں؟';

  @override
  String get quranDesc => 'صاف اور آرام دہ تجربے کے ساتھ قرآن پڑھیں۔';

  @override
  String get quranRecitation => 'قرآن کی تلاوت';

  @override
  String get quranRecitationDesc => 'اپنے پسندیدہ قاری کی تلاوت سنیں۔';

  @override
  String get azkarDesc =>
      'اپنے روزانہ کے اذکار کو منظم اور آسان انداز میں جاری رکھیں۔';

  @override
  String get prayerTimesDesc =>
      'اپنے مقام کے مطابق درست نماز کے اوقات حاصل کریں۔';

  @override
  String get qiblaDesc =>
      'اپنے آلے کے مقام اور کمپاس کا استعمال کرتے ہوئے خانہ کعبہ کی سمت معلوم کریں۔';

  @override
  String get reminders => 'یاد دہانیاں';

  @override
  String get remindersDesc =>
      'دن بھر اپنی عبادت سے جڑے رہنے کے لیے بروقت یاد دہانیاں حاصل کریں۔';

  @override
  String get appInfo => 'ایپ کی معلومات';

  @override
  String get version => 'ورژن';

  @override
  String get buildNumber => 'Build';

  @override
  String get moreOptions => 'مزید';

  @override
  String get rateBoshra => 'بشرى کو ریٹ کریں';

  @override
  String get rateBoshraDesc => 'اپنا جائزہ دے کر بشرى کی حمایت کریں۔';

  @override
  String get shareBoshra => 'بشرى شیئر کریں';

  @override
  String get shareBoshraDesc => 'بشرى کو خاندان اور دوستوں کے ساتھ شیئر کریں۔';

  @override
  String get contactUs => 'ہم سے رابطہ کریں';

  @override
  String get contactUsDesc => 'Mahmoud Ashraf سے رابطہ کریں۔';

  @override
  String get openSourceLicenses => 'اوپن سورس لائسنسز';

  @override
  String get openSourceDesc =>
      'بشرى میں استعمال ہونے والے تھرڈ پارٹی اوپن سورس سافٹ ویئر کے لائسنس دیکھیں۔';

  @override
  String get madeWithCare =>
      'ان لوگوں کے لیے محبت اور توجہ کے ساتھ بنایا گیا جو قرآن اور ذکر سے مزید قریب ہونا چاہتے ہیں۔';

  @override
  String get locationText => 'مقام';

  @override
  String get privacyPolicyText => 'رازداری کی پالیسی';

  @override
  String get clearLocalDataText => 'مقامی ڈیٹا صاف کریں';

  @override
  String get prayerTimesText => 'نماز کے اوقات';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeLightDesc => 'صاف اور روشن انٹرفیس';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeDarkDesc => 'گہرا اور تاریک انٹرفیس';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeSystemDesc => 'ڈیوائس کی ترتیبات کے مطابق';

  @override
  String get soundType => 'اطلاع کی قسم';

  @override
  String get soundSilent => 'خاموش (بغیر آواز)';

  @override
  String get soundShort => 'مختصر آواز';

  @override
  String get soundAdhan => 'مکمل اذان';

  @override
  String get prePrayerAlertDesc => 'اذان سے پہلے مجھے اطلاع دیں';

  @override
  String prayerNotifTitle(String prayerName) {
    return '$prayerName کی نماز کا وقت ہو گیا';
  }

  @override
  String get prayerNotifBody => 'نماز کی طرف آئیے';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return '$prayerName کی نماز قریب ہے';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'اذان میں $minutes منٹ باقی ہیں';
  }

  @override
  String get notifDisabledTitle => 'اطلاعات بند ہیں';

  @override
  String get notifDisabledDesc =>
      'اطلاعات آن کریں تاکہ اذان اور یاد دہانیاں وقت پر ملیں۔';

  @override
  String get exactAlarmTitle => 'درست الارم بند ہیں';

  @override
  String get exactAlarmDesc =>
      '«الارم اور یاد دہانیاں» کی اجازت دیں تاکہ اذان عین وقت پر آئے۔';

  @override
  String get openSettings => 'سیٹنگز کھولیں';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get errorGeneric => 'کچھ غلط ہو گیا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get errorNoInternet =>
      'انٹرنیٹ کنکشن نہیں ہے۔ کنکشن چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get errorLoadFailed => 'مواد لوڈ نہیں ہو سکا۔';

  @override
  String get downloadingProgress => 'ڈاؤن لوڈ ہو رہا ہے…';

  @override
  String get downloadSuccess => 'کامیابی سے ڈاؤن لوڈ ہو گیا';

  @override
  String get downloadFailed => 'ڈاؤن لوڈ ناکام ہوا۔ دوبارہ کوشش کریں۔';

  @override
  String get shareFailed => 'تصویر نہیں بن سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get audioLoadFailed => 'آڈیو نہیں چل سکی۔ کنکشن چیک کریں۔';

  @override
  String get radioLoadFailed => 'اسٹیشن لوڈ نہیں ہو سکے';

  @override
  String get continueReadingBtn => 'پڑھنا جاری رکھیں';

  @override
  String get permSetupTitle => 'کوئی نماز نہ چھوٹے';

  @override
  String get permSetupSubtitle =>
      'ایک بار چند اجازتیں دے دیں تاکہ اذان اور یاد دہانیاں ہمیشہ عین وقت پر آئیں — ایپ بند ہونے پر بھی۔';

  @override
  String get permNotifTitle => 'اطلاعات';

  @override
  String get permNotifDesc =>
      'اذان، نماز کی یاد دہانی، اذکار اور قرآنی پیغامات دکھانے کے لیے۔';

  @override
  String get permExactTitle => 'الارم اور یاد دہانیاں';

  @override
  String get permExactDesc =>
      'اینڈرائیڈ کو عین مقررہ منٹ پر اذان دینے کی اجازت دیتا ہے۔';

  @override
  String get permBatteryTitle => 'بغیر پابندی بیٹری';

  @override
  String get permBatteryDesc =>
      'سسٹم کو ایپ سلانے اور اطلاعات گرانے سے روکتا ہے۔';

  @override
  String get permAutostartTitle => 'آٹو اسٹارٹ اور بیک گراؤنڈ';

  @override
  String permAutostartDesc(String brand) {
    return 'آپ کا فون ($brand) بیک گراؤنڈ ایپس روک سکتا ہے۔ بشریٰ کو آٹو اسٹارٹ اور بیک گراؤنڈ میں چلنے دیں۔';
  }

  @override
  String get permChannelsTitle => 'اطلاعی زمرے اور آواز';

  @override
  String get permChannelsDesc =>
      'کچھ اطلاعی زمرے بند ہیں۔ اذان سننے کے لیے انہیں آن کریں۔';

  @override
  String get permAllowAll => 'سب کی اجازت دیں';

  @override
  String get permAllow => 'اجازت';

  @override
  String get permGranted => 'اجازت مل گئی';

  @override
  String get permContinue => 'جاری رکھیں';

  @override
  String get permLater => 'بعد میں';

  @override
  String get permAllSet => 'سب تیار! اطلاعات بھروسے سے ملیں گی۔';

  @override
  String get permMissingNote =>
      'کچھ اجازتیں ابھی بند ہیں۔ اطلاعات دیر سے آ سکتی ہیں یا نہیں آئیں گی۔';

  @override
  String get permFix => 'ابھی درست کریں';

  @override
  String get adhanStopAction => 'اذان بند کریں';

  @override
  String get adhanBannerTitle => 'اذان بینر';

  @override
  String get adhanBannerDesc =>
      'اذان کے وقت اسکرین کے اوپر اور لاک اسکرین پر ظاہر ہوتا ہے، جس میں اذان بند کرنے کا بٹن ہوتا ہے۔';

  @override
  String get adhanBannerPreview => 'بینر کا پیش منظر';

  @override
  String get adhanBannerVerse =>
      'بے شک نماز مومنوں پر مقررہ اوقات میں فرض کی گئی ہے۔';

  @override
  String get notifSettingsTitle => 'اطلاعات اور اذان';

  @override
  String get modeSilent => 'خاموش';

  @override
  String get modeShort => 'مختصر الرٹ';

  @override
  String get modeAdhan => 'مکمل اذان';

  @override
  String get modeSilentDesc => 'بغیر آواز کی اطلاع';

  @override
  String get modeShortDesc => 'عام اطلاع کی آواز';

  @override
  String get modeAdhanDesc => 'مکمل اذان، روکنے کے بٹن کے ساتھ';

  @override
  String minutesShort(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get remindersSection => 'روزانہ یاددہانیاں';

  @override
  String afterFajrDesc(int minutes) {
    return 'فجر کے $minutes منٹ بعد';
  }

  @override
  String afterAsrDesc(int minutes) {
    return 'عصر کے $minutes منٹ بعد (غروب سے پہلے)';
  }

  @override
  String get ayahReminderTitle => 'آج کی آیت';

  @override
  String get ayahReminderDesc => 'ہر روز آپ کے منتخب وقت پر ایک نئی آیت';

  @override
  String get reminderTime => 'وقت';

  @override
  String get muadhinTitle => 'مؤذن';

  @override
  String get atAdhanTime => 'اذان کے وقت';

  @override
  String get advancedSection => 'درستگی اور حساب';

  @override
  String get calcMethodTitle => 'حساب کا طریقہ';

  @override
  String get calcMethodAuto => 'خودکار (آپ کے مقام کے مطابق)';

  @override
  String get asrSchoolTitle => 'عصر کا حساب';

  @override
  String get asrStandard => 'معیاری (شافعی، مالکی، حنبلی)';

  @override
  String get asrHanafi => 'حنفی';

  @override
  String get adjustTimesTitle => 'اوقات کی باریک ترتیب (منٹ)';

  @override
  String get testAdhanButton => 'ابھی اذان آزمائیں';

  @override
  String get locationFallbackWarning =>
      'آپ کا مقام دستیاب نہیں، اس لیے اوقات مکہ کے لیے شمار کیے گئے ہیں۔ درست اوقات کے لیے لوکیشن آن کریں۔';

  @override
  String get sadaqaJariyaTitle => 'صدقۂ جاریہ';

  @override
  String get sadaqaHadith =>
      '«جس نے کسی نیکی کی رہنمائی کی اسے نیکی کرنے والے کے برابر اجر ملے گا»';

  @override
  String get narratedByMuslim => 'روایت: مسلم';

  @override
  String get yourInviteCode => 'آپ کا دعوتی کوڈ';

  @override
  String get codeCopied => 'کوڈ کاپی ہو گیا';

  @override
  String get shareAppButton => 'ایپ شیئر کریں';

  @override
  String get shareViaWhatsApp => 'واٹس ایپ پر شیئر کریں';

  @override
  String get startFirstShare => 'اپنی پہلی شیئرنگ شروع کریں 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'آپ نے $count بار ایپ شیئر کی — اللہ قبول فرمائے';
  }

  @override
  String get haveFriendCode => 'کیا دوست کا دعوتی کوڈ ہے؟';

  @override
  String recordedInviteFrom(Object code) {
    return 'دعوت نامہ $code درج ہو گیا — جزاکم اللہ خیراً';
  }

  @override
  String get invalidInviteCode => 'غلط کوڈ (مثال: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'یہ آپ کا اپنا کوڈ ہے 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'میں نے اذان، قرآن اور اذکار کے لیے «بشریٰ» ایپ استعمال کی اور اس کی سفارش کرتا ہوں 🌙\nاسے صدقۂ جاریہ کے طور پر شیئر کریں — «جس نے کسی نیکی کی رہنمائی کی اسے نیکی کرنے والے کے برابر اجر ملے گا»\n\n$link\nدعوتی کوڈ: $code';
  }

  @override
  String get diagTitle => 'کیا اذان کی آواز آئے گی؟';

  @override
  String get diagAllGood => 'سب کچھ درست ہے — اذان ان شاء اللہ وقت پر بجے گی';

  @override
  String diagCanImprove(Object count) {
    return 'اذان غالبًا بجے گی، لیکن $count چیزوں کو بہتر کیا جا سکتا ہے';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count مسائل اذان کو روک سکتے ہیں — نیچے بٹنوں سے حل کریں';
  }

  @override
  String get diagFix => 'درست کریں';

  @override
  String get diagTestAdhanNow => 'ابھی اذان کا ٹیسٹ کریں';

  @override
  String get diagReschedule => 'دوبارہ شیڈول کریں';

  @override
  String get diagRecentEvents => 'حالیہ واقعات';

  @override
  String get diagNoEvents => 'ابھی تک کوئی واقعہ نہیں ہے';

  @override
  String get diagCopyReport => 'سپورٹ کے لیے رپورٹ کاپی کریں';

  @override
  String get diagReportCopied =>
      'سپورٹ رپورٹ کاپی ہو گئی — واٹس ایپ میں پیسٹ کریں';

  @override
  String get diagNotifications => 'اطلاعات (نوٹیفکیشن)';

  @override
  String get diagNotifEnabled => 'فعال';

  @override
  String get diagNotifBlocked => 'بند ہیں — اذان ظاہر نہیں ہو سکے گی';

  @override
  String get diagEnable => 'فعال کریں';

  @override
  String get diagChannels => 'نوٹیفکیشن چینلز';

  @override
  String get diagChannelsAllEnabled => 'تمام فعال ہیں';

  @override
  String get diagChannelMuted => 'موبائل کی ترتیبات میں ایک چینل خاموش ہے';

  @override
  String get diagOpenSettings => 'سیٹنگز کھولیں';

  @override
  String get diagExactAlarms => 'درست الارم';

  @override
  String get diagExactAlarmsAllowed => 'اجازت ہے — اذان بالکل وقت پر بجے گی';

  @override
  String get diagExactAlarmsNotAllowed =>
      'اجازت نہیں — اذان تاخیر سے ہو سکتی ہے';

  @override
  String get diagAllow => 'اجازت دیں';

  @override
  String get diagBattery => 'بیٹری آپٹیمائزیشن';

  @override
  String get diagBatteryExempt => 'ایپ مستثنیٰ ہے';

  @override
  String get diagBatteryMayKill => 'سسٹم بیک گراؤنڈ میں ایپ بند کر سکتا ہے';

  @override
  String get diagExempt => 'استثناء دیں';

  @override
  String get diagPrayerMode => 'نماز موڈ';

  @override
  String get diagPrayerModeFullSilence =>
      'مکمل خاموشی تیار ہے (Do Not Disturb کی اجازت ہے)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'بغیر اجازت ہم صرف وائبریشن موڈ پر جا سکتے ہیں';

  @override
  String get diagGrantPermission => 'اجازت دیں';

  @override
  String get diagAutostart => 'خودکار آغاز (Auto-start)';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'ترتیب دیا گیا ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return '$brand ڈیوائس ایپس کو بند کر دیتی ہے — آٹو سٹارٹ فعال کریں';
  }

  @override
  String get diagOpen => 'کھولیں';

  @override
  String get diagLocation => 'مقام';

  @override
  String diagLocationManual(Object city) {
    return 'دستی منتخب شدہ شہر: $city';
  }

  @override
  String get diagLocationApprox => 'تخمینی';

  @override
  String get diagLocationUnknown =>
      'نامعلوم — پہلے سے طے شدہ شہر استعمال ہو رہا ہے';

  @override
  String get diagLocationGpsOff => 'مقام کی سروس (GPS) بند ہے';

  @override
  String get diagLocationDenied => 'مقام کی اجازت مسترد ہے';

  @override
  String get diagLocationPermanentlyDenied =>
      'اجازت مستقل طور پر مسترد — ترتیبات کھولیں';

  @override
  String get diagLocationNoFix =>
      'ڈیوائس مقام کا تعین نہیں کر سکی (کمزور سگنل)';

  @override
  String get diagLocationMock => 'فرضی لوکیشن فعال ہے — نظر انداز کیا گیا';

  @override
  String get diagLocationTzMismatch => 'مقام ڈیوائس کے ٹائم زون سے متصادم ہے';

  @override
  String get diagFixLocation => 'مقام درست کریں';

  @override
  String get diagSetLocation => 'متعین کریں';

  @override
  String get diagLastScheduling => 'آخری شیڈولنگ';

  @override
  String get diagNeverScheduled => 'ابھی تک شیڈول نہیں ہوا';

  @override
  String get diagScheduleNow => 'ابھی شیڈول کریں';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count تنبیہات';
  }

  @override
  String get diagScheduleIncomplete => 'نامکمل (آف لائن حساب)';

  @override
  String get diagScheduleError => 'خرابی پیش آگئی';

  @override
  String get diagNextAdhan => 'اگلی اذان';

  @override
  String get diagAllPrayersSilent =>
      'تمام نمازیں مختصر/خاموش پر سیٹ ہیں (مکمل اذان نہیں)';

  @override
  String diagArmedAdhansCount(Object count) {
    return 'سسٹم میں $count اذانیں شیڈول ہیں';
  }

  @override
  String get diagNoAdhanArmed =>
      'الارم میں کوئی اذان شیڈول نہیں! شیڈول پر ٹیپ کریں';

  @override
  String get diagOfflineMode => 'آف لائن موڈ';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count ماہ محفوظ ہیں — انٹرنیٹ کے بغیر کام کرے گا';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'صرف $count ماہ محفوظ ہے (آن لائن ہونے پر مکمل ہوگا)';
  }

  @override
  String get diagInternet => 'انٹرنیٹ';

  @override
  String get diagInternetConnected => 'نماز کے اوقات کے سرور سے منسلک ہے';

  @override
  String get diagInternetUnavailable =>
      'ابھی دستیاب نہیں — محفوظ شدہ اوقات کافی ہیں';

  @override
  String get diagTestAdhanTitle => 'اذان کا ٹیسٹ';

  @override
  String get diagTestAdhanBody => 'اگر آپ نے آواز سنی تو سب درست ہے';

  @override
  String get diagStop => 'روکیں';

  @override
  String get diagAgoJustNow => 'ابھی';

  @override
  String diagAgoMinutes(Object m) {
    return '$m منٹ پہلے';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h گھنٹے پہلے';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d دن پہلے';
  }

  @override
  String get zakatCalculatorTitle => 'زکوٰۃ کیلکولیٹر';

  @override
  String get zakatCurrency => 'کرنسی';

  @override
  String get zakatTodayPricesGram => 'آج کی قیمتیں (فی گرام)';

  @override
  String get zakatRefresh => 'تازہ کریں';

  @override
  String get zakatEditManually => 'دستی ترمیم';

  @override
  String get zakatCouldNotLoadPrices =>
      'قیمتیں لوڈ نہیں ہو سکیں (انٹرنیٹ نہیں ہے)۔ فی گرام قیمت درج کرنے کے لیے ✏️ دبائیں۔';

  @override
  String get zakatGold24 => '24 قیراط سونا';

  @override
  String get zakatGold21 => '21 قیراط سونا';

  @override
  String get zakatGold18 => '18 قیراط سونا';

  @override
  String get zakatSilver => 'چاندی';

  @override
  String get zakatGram => 'گرام';

  @override
  String get zakatUsingManualPrices =>
      '✏️ آپ کی دستی درج کردہ قیمتیں استعمال ہو رہی ہیں';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'عالمی قیمت × شرح تبادلہ — اپ ڈیٹ: $date';
  }

  @override
  String get zakatPriceOld => ' (پرانا)';

  @override
  String get zakatNisab => 'نصاب';

  @override
  String get zakatGoldNisab => 'سونا (85 گرام)';

  @override
  String get zakatSilverNisab => 'چاندی (595 گرام)';

  @override
  String get zakatNisabExplanation =>
      'اپنے معتبر دارالافتاء کے فتوے کے مطابق نصاب منتخب کریں۔ چاندی کا نصاب کم قیمت ہے اس لیے زیادہ مستحقین کو فائدہ پہنچاتا ہے۔';

  @override
  String get zakatYourWealth => 'آپ کا مال و دولت';

  @override
  String get zakatCashSavings => 'نقدی، بچت اور بینک اکاؤنٹس';

  @override
  String get zakatSharesInvestments => 'حصص (شیئرز)، سرمایہ کاری اور فنڈز';

  @override
  String get zakatTradeGoods => 'مالِ تجارت (مارکیٹ ویلیو کے مطابق)';

  @override
  String get zakatMoneyOwedToYou => 'وہ قرض جو آپ کو واپس ملنے کی امید ہے';

  @override
  String get zakatDebtsDue =>
      'وہ قرض جو آپ پر ابھی واجب الادا ہیں (منہا کیے جائیں گے)';

  @override
  String get zakatJewelleryNote =>
      'استعمالی زیورات کی زکوٰۃ میں علماء کا اختلاف ہے؛ اگر آپ کے مسلک میں زکوٰۃ نہیں ہے تو سونے کے خانے خالی چھوڑ دیں۔';

  @override
  String get zakatTotalZakatableWealth => 'کل قابلِ زکوٰۃ مال';

  @override
  String get zakatEnterPriceForNisab =>
      'نصاب کا حساب لگانے کے لیے سونے/چاندی کی قیمت درج کریں';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'نصاب: $amount $cur';
  }

  @override
  String get zakatDue25 => 'واجب الادا زکوٰۃ (2.5%)';

  @override
  String get zakatHawlCondition =>
      'بشرطیکہ اس مال پر پورا ایک قمری سال (حول) گزر چکا ہو۔';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'مال نصاب تک نہیں پہنچا ($amount $cur کم ہے) — فی الحال زکوٰۃ واجب نہیں۔';
  }

  @override
  String get zakatCopyResult => 'نتیجہ کاپی کریں';

  @override
  String get zakatResultCopied => 'نتیجہ کاپی ہو گیا';

  @override
  String get zakatYearlyReminder => 'سالانہ زکوٰۃ یاد دہانی';

  @override
  String get zakatReminderExplanation =>
      'وہ تاریخ منتخب کریں جب آپ کا مال نصاب کو پہنچا تھا۔ ہم سال مکمل ہونے سے ایک ہفتہ قبل اور اسی دن یاد دلائیں گے۔';

  @override
  String get zakatSetDate => 'تاریخ منتخب کریں';

  @override
  String zakatNextDue(Object date) {
    return 'اگلا حول: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'تنبیہ: یہ کیلکولیٹر عمومی رہنمائی کے لیے ہے۔ خصوصی معاملات (کمپنی شیئرز، جائیدادِ تجارت وغیرہ) کے لیے علماء سے رجوع فرمائیں۔';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'مقامی دستی قیمتیں ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'آپ کے مقامی صرافہ بازار کی قیمت عالمی قیمت سے مختلف ہو سکتی ہے۔ فی گرام قیمت خود درج کریں یا خودکار رہنے دیں۔';

  @override
  String get zakatGold24PerGram => '24 قیراط سونا فی گرام';

  @override
  String get zakatSilverPerGram => 'چاندی فی گرام';

  @override
  String get zakatPickHawlHelp => 'وہ تاریخ جب آپ کا مال نصاب تک پہنچا';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'زکوٰۃ کیلکولیشن — بُشریٰ ایپ\nکل قابلِ زکوٰۃ مال: $total $cur\nنصاب ($nisabType): $nisabVal $cur\nواجب الادا زکوٰۃ (2.5%): $due $cur';
  }

  @override
  String get trackerTitle => 'نماز ٹریکر';

  @override
  String get trackerTimeNotStarted => 'ابھی اس نماز کا وقت شروع نہیں ہوا 🌙';

  @override
  String get trackerLearningHabits => '🧠 آپ کی عادات کا تجزیہ';

  @override
  String get trackerLearningDesc =>
      'کم از کم 5 دن تک اپنی نمازیں درج کریں، ہم آپ کے مطابق تجاویز دیں گے (سارا تجزیہ صرف آپ کے فون پر ہوتا ہے)۔';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 فجر قضا ہو رہی ہے: آخری $days دنوں میں سے $missed بار';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'جلدی سونے کی یاد دہانی ہر رات $time بجے فعال ہے۔ اللہ مدد فرمائے 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'فجر چھوٹنے کی عام وجہ دیر سے سونا ہے۔ کیا آپ چاہتے ہیں کہ ہم روزانہ رات کو جلدی سونے کی یاد دلائیں؟';

  @override
  String trackerTurnOnTime(Object time) {
    return 'فعال کریں ($time)';
  }

  @override
  String get trackerNotNow => 'ابھی نہیں';

  @override
  String get trackerChangeTime => 'وقت بدلیں';

  @override
  String get trackerTurnOff => 'بند کریں';

  @override
  String get trackerPickAnotherTime => 'کوئی دوسرا وقت منتخب کریں';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer اکثر آخری وقت میں ادا ہو رہی ہے';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'ہم نے $prayer کی ہلکی یاد دہانی کو وقت کے درمیان میں کر دیا تاکہ نماز قضا نہ ہو۔';
  }

  @override
  String get trackerGreatConsistency => '✨ آپ کی پابندی شاندار ہے';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 سب سے زیادہ قضا ہونے والی نماز: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'کوئی نماز بار بار نہیں چھوٹ رہی۔ ماشاءاللہ جاری رکھیں!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'آخری $days دنوں میں $missed بار چھوٹ گئی۔ نرم یاد دہانی اس میں مدد کرے گی۔';
  }

  @override
  String get trackerTurnOffNudge => 'نرم یاد دہانی بند کریں';

  @override
  String get trackerTurnOnNudge => 'نرم یاد دہانی چالو کریں';

  @override
  String get trackerStopLearning => 'میری عادات کا تجزیہ بند کریں';

  @override
  String get trackerStartLearning => 'میری عادات کا تجزیہ فعال کریں';

  @override
  String get trackerStartStreakToday => 'آج سے اپنا سلسلہ شروع کریں';

  @override
  String trackerStreakDays(Object count) {
    return 'مسلسل $count دن تمام پانچوں نمازیں';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'بہترین سلسلہ: $best — اس ہفتے: $pct%';
  }

  @override
  String get trackerToday => 'آج';

  @override
  String get trackerYesterday => 'کل (گزشتہ)';

  @override
  String get trackerYourGarden => 'آپ کا باغ 🌳';

  @override
  String get trackerGardenDesc =>
      'ہر نماز کا ایک درخت ہے جو آپ کی پابندی کے ساتھ بڑھتا ہے';

  @override
  String get trackerDayUnit => 'دن';

  @override
  String get trackerTodayPrayers => 'آج کی نمازیں';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'نمازیں $date';
  }

  @override
  String get trackerPrayedMark => 'پڑھ لی ✓';

  @override
  String get trackerNotMarked => 'درج نہیں ہوئی';

  @override
  String get trackerThisWeek => 'اس ہفتے کے اعداد و شمار';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'کل درج شدہ نمازیں: $count';
  }

  @override
  String get gardenTitle => 'میرا باغ';

  @override
  String get gardenHomeCardTitle => 'آپ کا نماز کا باغ 🌳';

  @override
  String get gardenEnterFull => 'اپنے مکمل باغ میں داخل ہوں 🌿';

  @override
  String get gardenTooEarlySeed => 'ابھی وقت باقی ہے… بیج منتظر ہے 🌱';

  @override
  String get gardenChooseMonth => 'مہینہ منتخب کریں';

  @override
  String get gardenOf => 'باغِ';

  @override
  String get gardenHijriSuffix => 'ھ';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count مکمل دن';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'بہترین سلسلہ $count';
  }

  @override
  String get gardenBlessedForest => 'ایک بابرکت جنگل';

  @override
  String gardenWeekNumber(Object num) {
    return 'ہفتہ $num';
  }

  @override
  String get gardenMsgFlourishing => 'ماشاءاللہ! ایک سرسبز و شاداب باغ 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'آپ کا باغ خوبصورت ہے — جاری رکھیں، یہ ایک بڑا باغ بن جائے گا 🌿';

  @override
  String get gardenMsgWaterToday =>
      'ہر نماز درخت کو پانی دیتی ہے۔ آج ہی سے شروع کریں 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'باغ منتظر ہے… پہلی نماز پہلا پودا لگائے گی 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'پڑھ لی ✓ $time پر';
  }

  @override
  String get plantStatusPrayed => 'پڑھ لی ✓';

  @override
  String get plantStatusPending => 'وقت شروع ہو گیا ہے — ابھی درج نہیں کی 💧';

  @override
  String get plantStatusMissed => 'درج نہیں ہوئی — درخت کو پانی کی ضرورت ہے';

  @override
  String get plantStatusUpcoming => 'ابھی وقت نہیں ہوا 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'پھلدار درخت! $prayer پر مسلسل $streak دن 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return 'ایک ہفتہ یا زائد — $prayer پر مسلسل $streak دن 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return '$prayer کی پابندی کا دن نمبر $streak';
  }

  @override
  String get plantWaterConsistency =>
      'ہر نماز درخت کو بڑا کرتی ہے — آپ کی پابندی اس کا پانی ہے 💧';

  @override
  String get plantUndo => 'منسوخ کریں';

  @override
  String get plantWaterAction => 'میں نے پڑھ لی — پودے کو پانی دیں 💧';

  @override
  String get plantStageSeed => 'بیج';

  @override
  String get plantStageSprout => 'کونپل';

  @override
  String get plantStageSapling => 'پودا';

  @override
  String get plantStageYoungTree => 'چھوٹا درخت';

  @override
  String get plantStageTree => 'درخت';

  @override
  String get plantStageFruitTree => 'پھلدار درخت';

  @override
  String get treeCherryBlossom => 'چیری کا درخت';

  @override
  String get treeDatePalm => 'کھجور کا درخت';

  @override
  String get treeOrangeTree => 'مالٹے کا درخت';

  @override
  String get treePomegranate => 'انار کا درخت';

  @override
  String get treeCypress => 'سرو کا درخت';

  @override
  String get weeklySummaryTitle => 'ہفتہ وار خلاصہ';

  @override
  String get weeklyShareAsImage => 'تصویر کے طور پر شیئر کریں';

  @override
  String get weeklyNoPrayersLogged =>
      'اس ہفتے ابھی تک کوئی نماز درج نہیں ہوئی۔ ہوم اسکرین کے باغیچے سے آغاز کریں 🌱';

  @override
  String get weeklyShareYourTree => 'اپنے ہفتے کا درخت شیئر کریں';

  @override
  String get weeklyNotificationHint =>
      'ہر جمعہ عشاء کے بعد آپ کو ہفتہ وار خلاصے کی اطلاع ملتی ہے۔ دوسروں کی ترغیب کے لیے اسے شیئر کریں۔';

  @override
  String get weeklyImageError => 'تصویر بنانے میں ناکامی، دوبارہ کوشش کریں';

  @override
  String get weeklyCardTitle => 'میرا ہفتہ وار خلاصہ';

  @override
  String get weeklyCardTreeSubtitle => 'اس ہفتے میرا نماز کا درخت 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return 'ان شاء اللہ $pct% نمازیں وقت پر ادا ہوئیں';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'سب سے پابند نماز: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'کمزور ترین: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 مسلسل $count دن تمام نمازیں';
  }

  @override
  String get weeklyCardAppBranding => 'بشریٰ ایپ — اذان، اذکار اور قرآن';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'آپ نے $max میں سے $total نمازیں پڑھیں';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'آپ کی بہترین نماز: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'اور سب سے کمزور: $prayer';
  }

  @override
  String get amLabel => 'صبح';

  @override
  String get pmLabel => 'شام';

  @override
  String get exactAlarmPermissionTitle => 'درست اور بروقت الارم';

  @override
  String get exactAlarmPermissionDesc =>
      'یقینی بناتا ہے کہ اذان عین سیکنڈ پر شروع ہو چاہے فون سلیپ موڈ یا اسکرین بند ہو';

  @override
  String get storagePermissionTitle => 'ڈیوائس اسٹوریج';

  @override
  String get storagePermissionDesc =>
      'آف لائن تلاوت سننے کے لیے ڈاؤن لوڈ کردہ سورتوں کو محفوظ کرنے کے لیے';

  @override
  String get notificationsPermissionFullDesc =>
      'بروقت اذان، نماز سے پہلے کی یاددہانیوں اور روزانہ کے اذکار کے الرٹ بھیجنے کے لیے';

  @override
  String get noCommercialTrackingDesc =>
      'بشریٰ ایپ اشتہارات اور تجارتی ٹریکرز سے مکمل پاک ہے؛ خالصتاً صدقہ جاریہ کے طور پر پیش کی گئی ہے۔';

  @override
  String get quranRecitationsFeatureDesc =>
      'معروف قراء کی دلکش تلاوتیں، تفسیر اور آف لائن ڈاؤن لوڈ کی سہولت کے ساتھ';

  @override
  String get islamicRadiosFeatureTitle => 'اسلامی ریڈیوز';

  @override
  String get islamicRadiosFeatureDesc =>
      '165 سے زائد قرآنی اور اسلامی ریڈیو اسٹیشنز کی 24 گھنٹے براہ راست نشریات';

  @override
  String get prayerTimesFeatureDesc =>
      '9 مؤذنین، نماز سے پہلے کے الرٹس اور اذان روکنے کے بینر کے ساتھ نماز کے درست اوقات';

  @override
  String get smartTasbeehFeatureTitle => 'اسمارٹ تسبیح';

  @override
  String get smartTasbeehFeatureDesc =>
      'ہپٹک وائبریشن اور گنتی محفوظ کرنے کے ساتھ انٹرایکٹو تسبیح کاؤنٹر';

  @override
  String get visitWebsite => 'ہماری ویب سائٹ دیکھیں';

  @override
  String get visitWebsiteDesc => 'خصوصیات، تلاوتیں اور مزید تفصیلات کے لیے';

  @override
  String get viewMoreOnWebsite => 'ویب سائٹ پر مزید دیکھیں';

  @override
  String get pressBackAgainToExit => 'باہر نکلنے کے لیے دوبارہ بیک دبائیں';

  @override
  String get quickZakat => 'زکوٰۃ کیلکولیٹر';

  @override
  String get quickMemorise => 'حفظِ قرآن';

  @override
  String get quickGratitude => 'شکرِ الٰہی';

  @override
  String get quickTheMoon => 'ماہ کا ہلال';

  @override
  String get discoverTitle => 'دریافت کریں';

  @override
  String get prophetsCampaignsTitle => 'غزواتِ رسول ﷺ';

  @override
  String get todaysFunTitle => 'آج کے چیلنجز';

  @override
  String get guessCompanionTitle => 'صحابی کو پہچانیں';

  @override
  String get todaysQuestionReady => 'آج کا سوال تیار ہے';

  @override
  String missedQuestionsCount(String count) {
    return '$count رہ گئے';
  }

  @override
  String get doneCheck => 'مکمل ✓';

  @override
  String get nameOfTheDayTitle => 'آج کا اسمِ حسنیٰ';

  @override
  String get fridayChestTitle => 'جمعہ کا خزانہ';

  @override
  String get readyToOpen => 'کھولنے کے لیے تیار!';

  @override
  String get closedStatus => 'ابھی بند ہے';

  @override
  String get myQuranMarksTitle => 'قرآن میں میرے نشانات';

  @override
  String get viewAll => 'سب دیکھیں';

  @override
  String get prayerModeIqamaTitle => 'نماز موڈ اور اقامت';

  @override
  String get prayerModeIqamaSub => 'اذان کے بعد خودکار خاموشی + اقامت کی تنبیہ';

  @override
  String get vibrationLightAlertsTitle => 'وائبریشن اور روشنی کے الرٹ';

  @override
  String get vibrationLightAlertsSub =>
      'اختیاری — ان کے لیے جو آواز پر انحصار نہیں کرنا چاہتے';

  @override
  String get willAdhanRingTitle => 'کیا اذان چلے گی؟';

  @override
  String get willAdhanRingSub =>
      'اذان میں رکاوٹ بننے والی ہر چیز کی جانچ اور ایک کلک میں اصلاح';

  @override
  String get smartTasbihTitle => 'سمارٹ تسبیح';

  @override
  String get smartTasbihSub =>
      'لمسی دانے • نماز کے بعد کے اذکار • روزانہ ہدف اور اعدادوشمار';

  @override
  String get zakatCalcTitle => 'زکوٰۃ کیلکولیٹر';

  @override
  String get zakatCalcSub =>
      'آپ کی کرنسی میں سونے چاندی کی قیمتوں اور سالانہ یاد دہانی کے ساتھ';

  @override
  String get prayerTrackerTitle => 'نماز ٹریکر';

  @override
  String get prayerTrackerSub => 'اپنی نمازیں درج کریں اور اپنا باغ بڑھائیں';

  @override
  String get myGardenTitle => 'میرا باغ';

  @override
  String get myGardenSub => 'ماہانہ ہجری باغ — ہر روز ہر نماز کے لیے ایک درخت';

  @override
  String get weeklySummarySub =>
      'اس ہفتے کی نمازیں اور شیئر کرنے کے لیے آپ کا درخت';

  @override
  String get shukranLillahTitle => 'شکرِ الٰہی';

  @override
  String get shukranLillahSub =>
      'ہر رات کا سوال: آج آپ نے کون سی نعمت محسوس کی؟';

  @override
  String get letterToMyselfTitle => 'اپنے نام ایک خط';

  @override
  String get letterToMyselfSub => 'آپ کی منتخب کردہ ہجری تاریخ تک محفوظ';

  @override
  String get hijriDayStoryTitle => 'ہجری دن کا واقعہ';

  @override
  String get hijriDayStorySub => 'ہر دن کے لیے ایک تاریخی واقعہ یا فائدہ';

  @override
  String get campaignsBetaTitle => 'غزواتِ رسول ﷺ';

  @override
  String get campaignsBetaSub => 'نقشے پر متحرک مناظر — غزوہ بدر سے آغاز';

  @override
  String get hijrahRoadBetaTitle => 'راہِ ہجرت پر (تجرباتی)';

  @override
  String get hijrahRoadBetaSub => 'تخیلاتی منظر: غارِ ثور کی طرف سفر';

  @override
  String get theMoonTitle => 'ماہ کا ہلال';

  @override
  String get theMoonSub => 'چاند کے مراحل اور رویتِ ہلال کی رات';

  @override
  String get qiblaShadowTitle => 'سایۂ قبلہ';

  @override
  String get qiblaShadowSub => 'وہ دن جب سورج عین کعبہ کے اوپر ہوتا ہے';

  @override
  String get ongoingCharityTitle => 'صدقہ جاریہ';

  @override
  String get ongoingCharitySub => 'اپنے دعوتی کوڈ کے ساتھ ایپ شیئر کریں';

  @override
  String get seasonThemeTitle => 'ماہ کا ماحول';

  @override
  String get seasonThemeSub =>
      'رجب میں: چاندنی آسمان، رجب تا رمضان کارڈ اور پُرسکون رنگ۔';

  @override
  String get openRajabJourney => 'سفرِ رجب کھولیں';

  @override
  String get replayRajabIntro => 'ہلالِ رجب کا منظر دوبارہ دیکھیں';

  @override
  String get livingThemeTitle => 'لائیو تھیم';

  @override
  String get livingThemeSub =>
      'فجر، طلوع، ظہر، غروب… آپ کے شہر کے مطابق سورج اور چاند کی اصل حرکت۔';

  @override
  String get azkarSearchHint => 'اذکار تلاش کریں (مثلاً: سفر، بارش)...';

  @override
  String get azkarNoResults => 'کوئی نتیجہ نہیں ملا';

  @override
  String get azkarEmptyCategory => 'اس زمرے میں کوئی ذکر موجود نہیں۔';

  @override
  String get storageAppData => 'ایپ کا ڈیٹا';

  @override
  String get storageBoshraLimit => 'بُشریٰ اسٹوریج کی حد';

  @override
  String get radioLiveBadge => 'براہِ راست';

  @override
  String get tafsirUnavailableNow => 'معذرت، تفسیر فی الحال دستیاب نہیں ہے۔';

  @override
  String get privacyStatusActive => 'فعال';

  @override
  String get privacyStatusOff => 'بند';

  @override
  String get privacyHeroTitle => 'آپ کی رازداری ہماری امانت ہے';

  @override
  String get privacyHeroBody =>
      'بُشریٰ اللہ کی رضا کے لیے 100% مفت، اشتہارات اور ٹریکنگ سے پاک ہے۔ آپ کا ڈیٹا صرف آپ کے فون پر رہتا ہے، سوائے اختیاری بُشریٰ پوسٹ کے۔';

  @override
  String get privacyBadgeNoAccount => 'بغیر اکاؤنٹ';

  @override
  String get privacyBadgeLocalDefault => 'بنیادی طور پر مقامی';

  @override
  String get privacyBadgeZeroAds => 'بغیر اشتہارات';

  @override
  String get termsOfficialDoc => 'استعمال کی باضابطہ شرائط';

  @override
  String get termsUpdatedDec2026 => 'بُشریٰ • تازہ کاری: دسمبر ۲۰۲۶';

  @override
  String get termsKeyPrinciples => 'بنیادی اصولوں کا خلاصہ:';

  @override
  String get termsPillFree => '100% مفت وقف';

  @override
  String get termsPillNoAds => 'ہمیشہ اشتہارات سے پاک';

  @override
  String get termsPillPrivacy => 'مکمل رازداری';

  @override
  String get termsPillVerified => 'مستند دینی مواد';

  @override
  String get termsPillPost => 'بُشریٰ پوسٹ اختیاری';

  @override
  String get termsPillVoice => 'اختیاری صوتی تلاش';

  @override
  String get termsPostRulesSub => 'استعمال اور محفوظ مواد کے اصول';

  @override
  String get termsPostAutoModeration =>
      'خطوط کی خودکار جانچ کی جاتی ہے تاکہ نامناسب الفاظ، ذاتی معلومات، لنکس اور نام روکے جا سکیں۔ وصول کنندہ فوری ہٹانے کے لیے رپورٹ کر سکتا ہے۔';

  @override
  String get tafsirCachedOffline => 'آف لائن محفوظ';

  @override
  String get tafsirTypeExegesis => 'تفسیر';

  @override
  String get tafsirTypeTranslation => 'ترجمہ معانی';

  @override
  String tafsirSourceLabel(String source) {
    return 'ماخذ: $source';
  }

  @override
  String get tafsirLoadError =>
      'تفسیر لوڈ نہیں ہو سکی۔ انٹرنیٹ چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get tafsirRetry => 'دوبارہ کوشش کریں';

  @override
  String get qiblaUnsupportedTitle => 'کمپاس سینسر دستیاب نہیں';

  @override
  String get qiblaUnsupportedDesc =>
      'آپ کے آلے میں مقناطیسی کمپاس سینسر دستیاب نہیں ہے۔ آپ نیچے دیے گئے درست زاویے (شمالِ حقیقی سے) کے ذریعے قبلہ معلوم کر سکتے ہیں۔';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return 'شمالِ حقیقی سے $degrees°';
  }

  @override
  String get qiblaUsingCachedLocation =>
      'آخری محفوظ کردہ مقام استعمال ہو رہا ہے';

  @override
  String get radioSleepTitle => 'نیند کا ٹائمر';

  @override
  String get radioSleepSubtitle =>
      'آپ کے منتخب کردہ وقت کے بعد ریڈیو خود بخود بند ہو جائے گا';

  @override
  String get radioSleepFade => 'آواز کا بتدریج کم ہونا';

  @override
  String get radioSleepFadeSub =>
      'بند ہونے سے پہلے آواز آہستہ آہستہ کم ہو جاتی ہے';

  @override
  String get radioSleepCancel => 'ٹائمر منسوخ کریں';

  @override
  String get radioSleepAdd15 => '+15 منٹ';

  @override
  String radioSleepLeft(String time) {
    return '$time کے بعد بند ہوگا';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count منٹ';
  }

  @override
  String get radioSleepOneHour => '1 گھنٹہ';

  @override
  String get radioSleepTwoHours => '2 گھنٹے';

  @override
  String radioSleepHours(String count) {
    return '$count گھنٹے';
  }

  @override
  String get radioAdhanPause => 'اذان کے وقت ریڈیو روک دیں';

  @override
  String get radioAdhanPauseSub =>
      'عارضی طور پر رکتا ہے اور اذان کے بعد دوبارہ شروع ہو جاتا ہے';

  @override
  String get radioAdhanPaused => 'اذان کے لیے عارضی طور پر رکا ہوا ہے';

  @override
  String get radioLiveStream => 'براہِ راست نشریات';

  @override
  String get radioStationsTitle => 'اسٹیشنز';

  @override
  String get radioSearchHint => 'قاری یا اسٹیشن تلاش کریں…';

  @override
  String get radioFilterAll => 'سب';

  @override
  String get radioFilterFavorites => 'پسندیدہ';

  @override
  String get radioFilterRecent => 'حالیہ';

  @override
  String get radioNoResults => 'کوئی نتیجہ نہیں ملا';

  @override
  String get radioNoFavorites => 'پسندیدہ میں شامل کرنے کے لیے ♥ پر ٹیپ کریں';

  @override
  String get radioNoRecent => 'آپ نے ابھی تک کوئی اسٹیشن نہیں سنا';

  @override
  String get radioAddFavorite => 'پسندیدہ میں شامل کریں';

  @override
  String get radioRemoveFavorite => 'پسندیدہ سے ہٹائیں';

  @override
  String get radioRiwayaLabel => 'روایت';

  @override
  String get radioReconnecting => 'دوبارہ رابطہ قائم کیا جا رہا ہے…';

  @override
  String get radioPlaybackFailed => 'اس وقت یہ اسٹیشن نہیں چلایا جا سکا';

  @override
  String get radioContinueListening => 'سننا جاری رکھیں';

  @override
  String get radioTapToPlay => 'چلانے کے لیے ٹیپ کریں';

  @override
  String get radioKindQuran => 'قرآن';

  @override
  String get radioKindTafsir => 'تفسیر';

  @override
  String get radioKindLectures => 'سیرت و بیانات';

  @override
  String get radioKindHadith => 'حدیث و فقہ';

  @override
  String get radioKindDhikr => 'اذکار و رقیہ';

  @override
  String get radioKindTranslation => 'تراجم';

  @override
  String get radioKindNasheed => 'نعت و اناشید';

  @override
  String get radioRiwayaWarsh => 'ورش';

  @override
  String get radioRiwayaQalun => 'قالون';

  @override
  String get radioRiwayaDuri => 'الدوری';

  @override
  String get radioRiwayaSusi => 'السوسی';

  @override
  String get radioRiwayaShuba => 'شعبہ';

  @override
  String get radioRiwayaBazzi => 'البزی';

  @override
  String get radioRiwayaQunbul => 'قنبل';

  @override
  String get homeRamadanLetterChip => '✉️ رمضان کے نام خط';

  @override
  String get homeAtYourAgeChip => '🎂 آپ کی عمر میں';

  @override
  String get homeDuaJarChip => '🫙 دعا کا مرتبان';

  @override
  String get homeDailyBlessingsChip => '🌴 آج کی نعمتیں';

  @override
  String get khatmaAcceptedTitle => 'اللہ آپ کا ختمِ قرآن قبول فرمائے 🎉';

  @override
  String get khatmaStartTitle => 'اپنا ختمِ قرآن شروع کریں';

  @override
  String get khatmaStartSub =>
      'آپ کے وقت کے مطابق روزانہ کا ورد — ہم آپ کی پیشرفت کا حساب رکھتے ہیں۔';

  @override
  String get khatmaTodayWirdTitle => 'آج کا قرآنی ورد';

  @override
  String khatmaStartsOn(String date) {
    return '$date کو شروع ہوگا';
  }

  @override
  String get khatmaTodayDone => 'آج کا ورد مکمل ہو گیا ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count صفحات باقی ہیں';
  }

  @override
  String get khatmaContinueBtn => 'پڑھیں';

  @override
  String marksViewAllCount(String count) {
    return 'تمام نشانات دیکھیں ($count)';
  }

  @override
  String get marksEmptyTitle => 'اپنی پسندیدہ آیات محفوظ کریں';

  @override
  String get marksEmptyDesc =>
      'تلاوت کے دوران کسی بھی آیت پر ٹیپ کر کے نشان، ہائی لائٹ یا نوٹ شامل کریں اور یہاں سے آسانی سے کھولیں۔';

  @override
  String get ayahLabel => 'آیت';

  @override
  String get unknownLabel => 'نامعلوم';

  @override
  String get termsQuestionsPrompt => 'ان شرائط کے بارے میں کوئی سوال ہے؟';

  @override
  String get emailAction => 'ای میل';

  @override
  String get sadaqaTitle => 'صدقہ جاریہ';

  @override
  String get sadaqaNarratedMuslim => 'رواہ مسلم';

  @override
  String get sadaqaYourInviteCode => 'آپ کا دعوتی کوڈ';

  @override
  String get sadaqaCodeCopied => 'کوڈ کاپی ہو گیا';

  @override
  String get sadaqaShareApp => 'ایپ شیئر کریں';

  @override
  String get sadaqaShareWhatsApp => 'واٹس ایپ پر شیئر کریں';

  @override
  String get sadaqaFirstSharePrompt => 'اپنی پہلی شیئرنگ کریں 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'آپ نے ایپ $count مرتبہ شیئر کی — اللہ قبول فرمائے';
  }

  @override
  String get sadaqaFriendCodePrompt =>
      'کیا آپ کے پاس کسی دوست کا دعوتی کوڈ ہے؟';

  @override
  String get sadaqaInvalidCode => 'غلط کوڈ (مثال: BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'یہ آپ کا اپنا کوڈ ہے 🙂';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'دعوت $code درج ہو گئی — جزاک اللہ خیراً';
  }

  @override
  String get gratitudeTitle => 'شکرِ الٰہی';

  @override
  String get gratitudePrompt => 'آج آپ نے کون سی نعمت محسوس کی؟ 🤍';

  @override
  String get gratitudeHint => 'مثلاً: سکون سے چائے کا کپ، یا والدہ کی کال…';

  @override
  String get gratitudeSavedLabel => 'محفوظ ہو گیا ✓ — الحمد للہ';

  @override
  String get gratitudeNightlyTitle => 'ہر رات ایک سوال';

  @override
  String get gratitudeNightlySub =>
      'عشاء کے ایک گھنٹے بعد پُرسکون یاد دہانی (اگر آج لکھ لیا ہو تو نہیں آئے گی)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'شکر گزاری کارڈ — $month $year ھ';
  }

  @override
  String get gratitudeMonthEmpty =>
      'اس مہینے ابھی تک کوئی نعمت نہیں لکھی گئی۔ آج کی پہلی سطر سے کارڈ شروع ہوگا 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return 'اس مہینے $count نعمتیں — مہینے کے آخر میں آپ کا کارڈ شیئر کرنے کے لیے تیار ہوگا۔';
  }

  @override
  String get gratitudeShareCard => 'مہینے کا کارڈ شیئر کریں';

  @override
  String get gratitudeHistoryTitle => 'آپ کی نعمتوں کا ریکارڈ';

  @override
  String get gratitudeDeviceOnlyNote =>
      'آپ جو کچھ لکھتے ہیں وہ صرف آپ کے آلے پر محفوظ رہتا ہے۔';

  @override
  String get gratitudeImageError => 'تصویر نہیں بنائی جا سکی';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'ماہِ $month $year ھ کی نعمتیں';
  }

  @override
  String get gratitudeCardSubtitle => 'اس کی نعمتوں پر الحمد للہ 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'اور $count مزید نعمتیں…';
  }

  @override
  String get gratitudeCardFooter => 'بُشرى ایپ';

  @override
  String get treasureTitle => 'خزانے کا صندوق';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ میرا مجموعہ ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'آپ کا جمعے کا صندوق تیار ہے!';

  @override
  String get treasureClosedTitle => 'صندوق بند ہے';

  @override
  String get treasureReadySub =>
      'اس میں ایک تحفہ ہے: نادر دعا، معلوماتی نکتہ یا مختصر قصہ';

  @override
  String treasureNextInDays(String days) {
    return 'اگلا صندوق $days دن بعد';
  }

  @override
  String get treasureOpenBtn => 'صندوق کھولیں';

  @override
  String get treasureLocked => 'بند ہے';

  @override
  String get treasureKindDua => '🤲 دعا';

  @override
  String get treasureKindFact => '💡 معلوماتی نکتہ';

  @override
  String get treasureKindStory => '📖 قصہ';

  @override
  String get treasureRarityRare => 'نادر ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'خاص ⭐⭐';

  @override
  String get treasureRarityCommon => 'عام ⭐';

  @override
  String get treasureNewBanner => '🎉 نیا خزانہ!';

  @override
  String get namesOfAllahTitle => 'اسماء الحسنیٰ';

  @override
  String get namesTestYourself => 'اپنا امتحان لیں';

  @override
  String namesMemorizedProgress(String done, String total) {
    return '$total میں سے $done یاد کیے';
  }

  @override
  String get namesFilterMemorized => 'یاد شدہ';

  @override
  String get namesFilterRemaining => 'باقی';

  @override
  String get namesMemorizedCheck => 'یاد ہو گیا ✓';

  @override
  String get namesMarkMemorized => 'میں نے یاد کر لیا';

  @override
  String get namesLearnMore => 'مزید جانیں';

  @override
  String namesPracticeScore(String score, String total) {
    return 'آپ کا اسکور: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'اللہ کے کس نام کا معنی یہ ہے:';

  @override
  String get copiedToClipboard => 'کاپی ہو گیا';

  @override
  String get copy => 'کاپی کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get back => 'واپس';

  @override
  String get adhanChooseMuadhin => 'مؤذن کا انتخاب';

  @override
  String get adhanMuadhinDesc =>
      'نماز کا وقت ہونے پر منتخب مؤذن کی آواز میں اذان چلے گی۔';

  @override
  String get defaultLabel => 'طے شدہ';

  @override
  String get placeSearchHint => 'شہر، محلہ یا پتہ تلاش کریں…';

  @override
  String get placeLocateFailed =>
      'اس مقام کی نشاندہی نہ ہو سکی، کوئی اور آزمائیں';

  @override
  String placeNoResults(String query) {
    return '«$query» کے لیے کوئی نتیجہ نہیں ملا';
  }

  @override
  String get mapCurrentLocFailed => 'آپ کا موجودہ مقام معلوم نہیں ہو سکا';

  @override
  String get mapPrayerLocationLabel => 'اوقاتِ نماز کا مقام';

  @override
  String get mapFindingName => 'نام تلاش کیا جا رہا ہے…';

  @override
  String get mapPointOnMap => 'نقشے پر مقام';

  @override
  String get mapConfirmLocation => 'اس مقام کی تصدیق کریں';

  @override
  String get locHelpServiceOff => 'لوکیشن سروس (GPS) بند ہے';

  @override
  String get locHelpPermissionDenied => 'لوکیشن کی اجازت نہیں دی گئی';

  @override
  String get locHelpMockLocation => 'فون نقلی (ماک) لوکیشن استعمال کر رہا ہے';

  @override
  String get locHelpTzMismatch => 'مقام آلے کے ٹائم زون سے مطابقت نہیں رکھتا';

  @override
  String get locHelpInaccurate => 'فون درست مقام معلوم نہیں کر سکا';

  @override
  String get locHelpIntro =>
      'ان مراحل کو ترتیب سے آزمائیں (95% مسائل حل ہو جاتے ہیں):';

  @override
  String get locHelpStepCommon =>
      'یقینی بنائیں کہ کوئیک سیٹنگز سے لوکیشن آن ہے۔';

  @override
  String get locHelpStepGoogleAccuracy =>
      'سیٹنگز ← لوکیشن ← Google لوکیشن ایکوریسی آن کریں۔';

  @override
  String get locHelpStepAppPerm =>
      'سیٹنگز ← ایپس ← بُشرى ← اجازتیں ← لوکیشن: استعمال کے دوران + درست مقام۔';

  @override
  String get locHelpStepBattery =>
      'سیٹنگز ← بیٹری ← بُشرى ← بغیر پابندی کے بیک گراؤنڈ سرگرمی کی اجازت دیں۔';

  @override
  String get locHelpStepSamsungAccuracy =>
      'سیٹنگز ← لوکیشن ← لوکیشن سروسز ← درستگی بہتر بنائیں: Wi-Fi اور بلوٹوتھ اسکیننگ آن کریں۔';

  @override
  String get locHelpStepPowerSaving =>
      'پاور سیونگ عارضی طور پر بند کریں، پھر دوبارہ کوشش دبائیں اور کھڑکی کے قریب 20 سیکنڈ انتظار کریں۔';

  @override
  String get locHelpStepMockOff =>
      'اگر ڈیولپر آپشنز میں نقلی لوکیشن آن ہے تو اسے بند کر دیں۔';

  @override
  String get locHelpStepHuawei =>
      'آن کریں: سیٹنگز ← لوکیشن ← ایڈوانسڈ ← لوکیشن کی درستگی بہتر بنائیں۔';

  @override
  String get locHelpOpenAccuracy => 'لوکیشن درستگی کی سیٹنگز کھولیں';

  @override
  String get locHelpOpenAppSettings => 'ایپ سیٹنگز (اجازتیں)';

  @override
  String get locHelpChooseCity => 'شہر خود منتخب کریں (100% قابلِ اعتماد)';

  @override
  String get ayahSajdaNote => 'یہ آیت سجدۂ تلاوت کا مقام ہے۔';

  @override
  String get ayahPlayFromHere => 'یہاں سے چلائیں (تلاوت کے ساتھ چلیں)';

  @override
  String get ayahMarkHighlightNote => 'نشان · ہائی لائٹ · نوٹ';

  @override
  String get surahInfoFetchFailed =>
      'معذرت، اس سورت کی معلومات حاصل نہیں کی جا سکیں۔';

  @override
  String get surahInfoServerError => 'سرور سے رابطہ کرتے وقت خرابی پیش آگئی۔';

  @override
  String get storageOf3Gb => '3 جی بی میں سے';

  @override
  String get prayerLocUpdatedPrecisely =>
      'آپ کا مقام درستگی سے اپ ڈیٹ ہو گیا ✓';

  @override
  String get prayerLocManual => 'دستی منتخب کردہ شہر';

  @override
  String get prayerLocDefault => 'طے شدہ مقام (غیر درست)';

  @override
  String get prayerLocNetwork =>
      'تخمیناً (انٹرنیٹ) — براہِ کرم اپنا شہر منتخب کریں';

  @override
  String get prayerLocCached => 'آخری محفوظ کردہ مقام';

  @override
  String get prayerLocAutoGps => 'خودکار (GPS)';

  @override
  String get prayerAlertTypeTitle => 'ہر نماز کے الرٹ کی قسم';

  @override
  String get prayerAlertTypeSub =>
      'مکمل اذان / مختصر تنبیہ / خاموش — آواز کے نمونے کے ساتھ';

  @override
  String get openAction => 'کھولیں';

  @override
  String get checkNowAction => 'ابھی جانچیں';

  @override
  String get willAdhanWorkSub => 'اجازتیں، بیٹری، مقام اور آخری شیڈول چیک کریں';

  @override
  String get chooseYourCityAction => 'اپنا شہر منتخب کریں';

  @override
  String get updateMyLocationAction => 'میرا مقام اپ ڈیٹ کریں';

  @override
  String get showOnMapAction => 'نقشے پر دیکھیں';

  @override
  String get changeCityAction => 'شہر تبدیل کریں';

  @override
  String get wrongLocationAction => 'مقام غلط ہے؟';

  @override
  String get fridayRemindersTitle => 'جمعہ کی یاد دہانیاں';

  @override
  String get fridayRemindersSub =>
      '5 یاد دہانیاں: نبی ﷺ پر درود اور سورۂ کہف (جمعرات کی رات تا عصر)';

  @override
  String get fridayRemindersTimes =>
      'جمعرات عشاء کے بعد · فجر سے پہلے · طلوعِ آفتاب · ظہر کے بعد · عصر کے بعد';

  @override
  String get aboutTitle => 'بُشرى کے بارے میں';

  @override
  String get aboutTagline =>
      'آپ کا روزانہ اسلامی ساتھی • 100% مفت اور اشتہارات سے پاک';

  @override
  String get aboutMissionTitle => 'ہمارا مشن';

  @override
  String get aboutMissionBody =>
      'بُشرى کو آپ کی پُرسکون روحانی پناہ گاہ کے طور پر تیار کیا گیا ہے؛ درست اوقاتِ نماز و اذان، قرآن کی تلاوت و تدبر، باغِ نماز اور بُشرى پرندے کے ساتھ نماز کی عادت، نیز صحابہ کوئز اور اسماء الحسنیٰ — مکمل طور پر اشتہارات سے پاک ماحول میں۔';

  @override
  String get aboutCoreFeatures => 'بُشرى کی نمایاں خصوصیات';

  @override
  String get aboutFeatQuranTitle => 'قرآنِ کریم اور تفاسیر';

  @override
  String get aboutFeatQuranSub =>
      'مستند عثمانی رسم الخط، آسان تفسیر، سورتوں کی فہرست اور ختمِ قرآن کی منصوبہ بندی۔';

  @override
  String get aboutFeatAudioTitle =>
      'مشہور قاریوں کی تلاوت اور آف لائن ڈاؤن لوڈ';

  @override
  String get aboutFeatAudioSub =>
      'معروف قاریوں کی پُرسوز تلاوت اور بغیر انٹرنیٹ سننے کے لیے مکمل سورتوں کا ڈاؤن لوڈ۔';

  @override
  String get aboutFeatPrayerTitle => 'درست اوقاتِ نماز اور 9 مؤذنین کی اذان';

  @override
  String get aboutFeatPrayerSub =>
      'آپ کے شہر کا درست حساب، 9 معروف مؤذنین کی آوازیں، اسمارٹ بینر اور قبل از نماز تنبیہات۔';

  @override
  String get aboutFeatBirdTitle => 'بُشرى ساتھی پرندہ';

  @override
  String get aboutFeatBirdSub =>
      'ایک انٹرایکٹو ساتھی جو آپ کی نمازوں میں شریک ہوتا ہے، مسجد جاتا ہے اور احادیث کے تحائف لاتا ہے۔';

  @override
  String get aboutFeatGardenTitle => 'باغِ نماز اور تسلسل';

  @override
  String get aboutFeatGardenSub =>
      'ہر نماز کے لیے ایک خاص درخت جو آپ کی روزانہ پابندی کے ساتھ بڑھتا اور پھلتا پھولتا ہے۔';

  @override
  String get aboutFeatQuizTitle => '«صحابی کو پہچانیں» کوئز (365 سوالات)';

  @override
  String get aboutFeatQuizSub =>
      'سیرتِ نبوی سے روزانہ نیا سوال، پوائنٹس اور اعزازی تمغوں کے ساتھ۔';

  @override
  String get aboutFeatNamesTitle => 'اسماء الحسنیٰ اور ان کے معانی';

  @override
  String get aboutFeatNamesSub =>
      'اسماء الحسنیٰ کے معانی، تشریح اور روحانی تدبر کا مطالعہ کریں۔';

  @override
  String get aboutFeatChestTitle => 'جمعے کا صندوق اور ہفتہ وار خزانے';

  @override
  String get aboutFeatChestSub =>
      'ہر جمعے کے لیے نئے تحائف، نبوی سنتیں اور روحانی یاد دہانیاں۔';

  @override
  String get aboutFeatTasbihTitle => 'اسمارٹ تسبیح اور حصن المسلم';

  @override
  String get aboutFeatTasbihSub =>
      'صبح و شام اور سونے کے اذکار، حصن المسلم اور وائبریشن والی ڈیجیٹل تسبیح۔';

  @override
  String get aboutFeatQiblaTitle => 'درست قبلہ کمپاس';

  @override
  String get aboutFeatQiblaSub =>
      'آپ کے فون کے سینسرز کی مدد سے خانہ کعبہ کی بالکل درست سمت۔';

  @override
  String get aboutFeatRadioTitle => '165+ لائیو اسلامی اور قرآنی ریڈیو';

  @override
  String get aboutFeatRadioSub =>
      'قرآنِ کریم، تفسیر اور رقیہ شرعیہ کے اسٹیشنز کی 24 گھنٹے براہِ راست نشریات۔';

  @override
  String get aboutFeatBattlesTitle => 'انٹرایکٹو غزواتِ نبوی';

  @override
  String get aboutFeatBattlesSub =>
      'صدرِ اسلام کے عظیم غزوات کی بصری منظرکشی اور مستند تاریخی تفصیلات۔';

  @override
  String get aboutFeatThemeTitle => 'آسمان کے ساتھ بدلتا زندہ تھیم';

  @override
  String get aboutFeatThemeSub =>
      'طلوع و غروبِ آفتاب اور آپ کے شہر کے آسمان کے مطابق بدلتے ہوئے رنگ۔';

  @override
  String get aboutConnectSection => 'رابطہ اور تعاون';

  @override
  String get aboutRateTitle => 'گوگل پلے پر بُشرى کو ریٹ کریں';

  @override
  String get aboutRateSub =>
      'آپ کی 5 اسٹار ریٹنگ مزید مسلمانوں تک بُشرى پہنچانے میں مدد دیتی ہے';

  @override
  String get aboutShareTitle => 'اپنے پیاروں کے ساتھ بُشرى شیئر کریں';

  @override
  String get aboutShareSub =>
      'خاندان اور دوستوں کے ساتھ ایپ شیئر کر کے اجر میں شریک ہوں';

  @override
  String get aboutShareMessage =>
      'بُشرى: قرآن، اذان اور اذکار کے ساتھ آپ کا روزانہ اسلامی ساتھی — 100% مفت اور اشتہارات سے پاک:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'واٹس ایپ سپورٹ';

  @override
  String get aboutWhatsappSub => 'نئی خصوصیات کی تجویز یا کسی بھی رائے کے لیے';

  @override
  String get aboutEmailTitle => 'ڈیولپر کو ای میل کریں';

  @override
  String get aboutLicensesTitle => 'اوپن سورس لائسنس';

  @override
  String get aboutLicensesSub =>
      'ایپ میں استعمال ہونے والی اوپن سورس لائبریریاں';

  @override
  String get aboutLegalese =>
      'بُشرى اللہ کی رضا کے لیے ایک مفت وقف ہے • امتِ مسلمہ کے نام';

  @override
  String get aboutDevelopedBy => 'تیار کردہ';

  @override
  String get aboutDeveloperName => 'انجینئر محمود اشرف';

  @override
  String get aboutDedicationBadge => 'صدقہ جاریہ • ایصالِ ثواب و دعا';

  @override
  String get aboutDedicationPerson =>
      'براہِ کرم مرحومہ کی مغفرت اور رحمت کے لیے دعا فرمائیں:\nبُشرى محمد';

  @override
  String get aboutDedicationDua =>
      '«اے اللہ ان کی مغفرت فرما، ان پر رحم فرما، ان کی قبر کو جنت کا باغ بنا اور انہیں بغیر حساب جنت الفردوس میں اعلیٰ مقام عطا فرما۔»';

  @override
  String get aboutClosingDua =>
      '«اے اللہ اس کام کو خالص اپنی رضا کے لیے قبول فرما اور میرے، میرے والدین اور اسے پھیلانے والے ہر شخص کے لیے صدقہ جاریہ بنا دے۔»';

  @override
  String aboutVersionLine(String build, String version) {
    return 'ورژن $version (بلڈ $build)';
  }

  @override
  String get aboutFooterLove =>
      'امتِ مسلمہ کی خدمت کے لیے محبت و خلوص سے تیار کردہ 🤍';

  @override
  String get privacyPermsSectionTitle => 'مطلوبہ اجازتیں اور ان کی وجہ';

  @override
  String get privacyPermsSectionSub =>
      'ہم صرف دینی خصوصیات کے درست کام کے لیے ضروری اجازتیں طلب کرتے ہیں:';

  @override
  String get privacyPermLocationTitle => 'مقام تک رسائی (اختیاری)';

  @override
  String get privacyPermLocationReason =>
      'اختیاری — درست اوقاتِ نماز، قبلہ کی سمت اور قریبی مساجد کے لیے استعمال ہوتا ہے۔ آپ کسی بھی وقت اجازت رد کر کے اپنا شہر دستی منتخب کر سکتے ہیں۔';

  @override
  String get privacyPermLocationStatus => 'اختیاری • دستی انتخاب ممکن';

  @override
  String get privacyPermNotifTitle => 'اطلاعات کی اجازت';

  @override
  String get privacyPermNotifReason =>
      'نماز کے اوقات میں اذان، قبل از نماز تنبیہات، صبح و شام کے اذکار اور بُشرى پوسٹ (اگر فعال ہو) کی اطلاع کے لیے۔';

  @override
  String get privacyPermNotifStatus => 'اذان الرٹس';

  @override
  String get privacyPermAlarmTitle => 'درست الارم کی اجازت';

  @override
  String get privacyPermAlarmReason =>
      'اینڈرائیڈ پر فون سلیپ موڈ میں ہونے کے باوجود عین وقت پر اذان چلانے کے لیے ضروری ہے۔';

  @override
  String get privacyPermAlarmStatus => 'درست وقت';

  @override
  String get privacyPermStorageTitle => 'اسٹوریج تک رسائی';

  @override
  String get privacyPermStorageReason =>
      'بغیر انٹرنیٹ سننے کے لیے ڈاؤن لوڈ کردہ قرآنی تلاوتیں محفوظ کرنے کے لیے۔';

  @override
  String get privacyPermStorageStatus => 'آف لائن آڈیو';

  @override
  String get privacyPermMicTitle => 'مائیکروفون اور صوتی تلاش';

  @override
  String get privacyPermMicReason =>
      'اختیاری، صرف قرآنی آیات میں صوتی تلاش کے وقت استعمال ہوتا ہے۔ آپ کی آواز کبھی ریکارڈ یا محفوظ نہیں کی جاتی۔';

  @override
  String get privacyPermMicStatus => 'اختیاری • صرف تلاش';

  @override
  String get privacyPermBatteryTitle => 'بیٹری سیور سے استثنا';

  @override
  String get privacyPermBatteryReason =>
      'اینڈرائیڈ بیٹری مینجمنٹ کو بیک گراؤنڈ میں اذان الارم روکنے یا تاخیر کرنے سے روکتا ہے۔';

  @override
  String get privacyPermBatteryStatus => 'بیک گراؤنڈ سروس';

  @override
  String get privacyGuaranteesTitle => 'آپ کے ڈیٹا اور رازداری کی ضمانتیں';

  @override
  String get privacyGuaranteesSub =>
      'مستقل اصول جن پر ہم کبھی سمجھوتہ نہیں کرتے:';

  @override
  String get privacyGuarLocalTitle =>
      'آپ کا ڈیٹا صرف آپ کے فون پر محفوظ رہتا ہے';

  @override
  String get privacyGuarLocalDesc =>
      'آپ کی نمازیں، باغِ نماز، کوئز اسکور، ختم اور تسبیح صرف آپ کے فون پر محفوظ رہتے ہیں۔ واحد استثنا اختیاری بُشرى پوسٹ ہے۔';

  @override
  String get privacyGuarNoAdsTitle => '100% غیر تجارتی اور اشتہارات سے پاک';

  @override
  String get privacyGuarNoAdsDesc =>
      'کوئی اشتہارات نہیں، کوئی کمرشل ٹریکنگ نہیں۔ خالصتاً اللہ کی رضا کے لیے ایک وقف۔';

  @override
  String get privacyGuarRadioTitle => 'مستند اور عوامی نشریات';

  @override
  String get privacyGuarRadioDesc =>
      'لائیو اسلامی ریڈیو اور قرآنی آڈیو مستند اور عوامی اسلامی ذرائع سے براہِ راست چلتے ہیں۔';

  @override
  String get privacyGuarExternalTitle => 'بیرونی سروسز اور GPS بمقابلہ IP';

  @override
  String get privacyGuarExternalDesc =>
      'بُشرى آپ کا مقام کسی سرور پر محفوظ نہیں کرتا۔ ضرورت پڑنے پر کوآرڈینیٹس صرف AlAdhan، Open-Meteo یا Google Maps/OpenStreetMap کو بھیجے جاتے ہیں۔';

  @override
  String get privacyZeroServerTitle =>
      'آپ کی اجازت کے بغیر سرور سے کوئی رابطہ نہیں';

  @override
  String get privacyZeroServerDesc =>
      'جب تک آپ بُشرى پوسٹ میں واضح اجازت نہ دیں، Firebase یا نوٹیفکیشن ٹوکن کبھی فعال یا ارسال نہیں کیے جاتے۔';

  @override
  String get privacyManageTitle => 'اجازتوں کا انتظام';

  @override
  String get privacyOpenAppPermsTitle => 'ایپ کی اجازتوں کی سیٹنگز کھولیں';

  @override
  String get privacyOpenAppPermsSub =>
      'سسٹم سیٹنگز میں مقام، مائیکروفون، اسٹوریج اور اطلاعات کی اجازتیں تبدیل کریں';

  @override
  String get privacySystemNotifTitle => 'سسٹم اطلاعات کی سیٹنگز';

  @override
  String get privacySystemNotifSub =>
      'نوٹیفکیشن چینلز، اذان کی آواز اور لاک اسکرین بینرز کی ترتیبات';

  @override
  String get privacyReadTermsTitle => 'مکمل شرائط و ضوابط پڑھیں';

  @override
  String get privacyReadTermsSub =>
      'بُشرى ایپ کے استعمال اور دینی مواد کی سرکاری شرائط';

  @override
  String get privacyFooterNote =>
      'ہم آپ کی رازداری اور ڈیٹا کے تحفظ کا اتنا ہی خیال رکھتے ہیں جتنا اپنی رازداری کا۔ اللہ ہم سب کے نیک اعمال قبول فرمائے۔';

  @override
  String get tasbihTitle => 'اسمارٹ تسبیح';

  @override
  String tasbihGoalReached(String goal) {
    return 'ماشاء اللہ! آج کا ہدف $goal مکمل ہو گیا 🎯';
  }

  @override
  String get tasbihNewBadge => 'نیا تمغہ';

  @override
  String get tasbihYourGift => 'آپ کا تحفہ';

  @override
  String get tasbihMayAllahAccept => 'اللہ آپ سے قبول فرمائے 🤍';

  @override
  String get tasbihSeqComplete =>
      'ورد مکمل ہو گیا — اللہ قبول فرمائے۔\nاور سو پورا کرنے کے لیے: «لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير»';

  @override
  String get tasbihNextLabel => 'اگلا';

  @override
  String get tasbihRestartTitle => 'کیا گنتی صفر سے دوبارہ شروع کریں؟';

  @override
  String get tasbihRestartBody =>
      'آپ کی کل تسبیحات اعداد و شمار میں محفوظ رہیں گی۔';

  @override
  String get tasbihRestartAction => 'دوبارہ شروع';

  @override
  String get tasbihSeqFixedToast => 'نماز کے بعد کے ورد میں تعداد مقرر ہوتی ہے';

  @override
  String get tasbihEyesFreeToast => 'بغیر دیکھے گنتی موڈ — کہیں بھی ٹیپ کریں';

  @override
  String get tasbihEyesFreeTip => 'بغیر دیکھے گنتی';

  @override
  String get tasbihStatsTip => 'اعداد و شمار';

  @override
  String get tasbihSugFriday => 'آج جمعہ ہے — نبی ﷺ پر کثرت سے درود بھیجیں';

  @override
  String get tasbihSugMorning => 'صبح کا ورد: سبحان اللہ وبحمدہ 100 مرتبہ';

  @override
  String get tasbihSugEvening => 'شام کا ورد: سبحان اللہ وبحمدہ 100 مرتبہ';

  @override
  String get tasbihSugNight => 'اپنے دن کا اختتام استغفار پر کریں';

  @override
  String get tasbihSugTahlil => 'افضل ذکر: لا إله إلا الله';

  @override
  String get tasbihEndSetTip => 'ورد ختم کریں';

  @override
  String tasbihGoalRaised(String goal) {
    return 'آپ کا روزانہ ہدف $goal کر دیا گیا 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count دور مکمل';
  }

  @override
  String get tasbihUndoTip => 'ایک دانہ واپس کریں';

  @override
  String tasbihRoundPill(String count) {
    return 'دور: $count';
  }

  @override
  String get tasbihOpenCount => 'کھلی گنتی';

  @override
  String get tasbihResetTip => 'صفر کریں';

  @override
  String get tasbihGestureHint =>
      'کہیں بھی ٹیپ کریں · یا دانہ کھینچنے کے لیے اوپر سوائپ کریں';

  @override
  String get tasbihExitTip => 'باہر نکلیں';

  @override
  String get tasbihTodayWord => 'آج';

  @override
  String get tasbihMyOwnDhikr => 'میرا اپنا ذکر';

  @override
  String get tasbihTypeDhikrHint => 'اپنا ذکر یا دعا لکھیں';

  @override
  String get addAction => 'شامل کریں';

  @override
  String get tasbihCustomCountTitle => 'مخصوص تعداد';

  @override
  String get tasbihCustomCountHint => 'مثلاً 700';

  @override
  String get doneAction => 'مکمل';

  @override
  String get tasbihChooseDhikr => 'ذکر منتخب کریں';

  @override
  String get tasbihAfterPrayerSet => 'نماز کے بعد کا ورد';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'آج $today · کل $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'کیا یہ ذکر حذف کریں؟';

  @override
  String get tasbihRoundSizeTitle => 'دور کی تعداد';

  @override
  String get tasbihOpenInfinity => 'کھلا ∞';

  @override
  String get tasbihCustomLabel => 'مخصوص';

  @override
  String get tasbihSettingsTitle => 'تسبیح کی ترتیبات';

  @override
  String get tasbihHapticsLabel => 'ہر دانے پر وائبریشن';

  @override
  String get tasbihHapticOff => 'بند';

  @override
  String get tasbihHapticSoft => 'ہلکا';

  @override
  String get tasbihHapticStrong => 'تیز';

  @override
  String get tasbihClickSound => 'ہلکی کلک آواز';

  @override
  String get tasbihDailyGoalLabel => 'روزانہ ہدف';

  @override
  String get tasbihBeadMaterialLabel =>
      'دانوں کی ساخت — اہداف اور تمغوں سے کھلتی ہے';

  @override
  String get tasbihNewTag => 'نیا';

  @override
  String get tasbihBadgeEarned => 'مبارک ہو — تمغہ حاصل ہو گیا ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'اس تمغے کے تحائف';

  @override
  String get tasbihUseItAction => 'استعمال کریں';

  @override
  String get tasbihStatsTitle => 'تسبیح کے اعداد و شمار';

  @override
  String get tasbihLast7Days => 'گزشتہ 7 دن';

  @override
  String get tasbihLast12Weeks => 'گزشتہ 12 ہفتے';

  @override
  String get tasbihByDhikr => 'ذکر کے مطابق';

  @override
  String get tasbihYourBadges => 'آپ کے تمغے';

  @override
  String get tasbihAllTimeTitle => 'آپ کی کل تسبیحات';

  @override
  String get tasbihTitlePrefix => 'آپ کا لقب';

  @override
  String get tasbihAllMilestonesPassed =>
      'آپ تمام منازل عبور کر چکے — اللہ برکت دے 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$target تک پہنچنے کے لیے $left باقی';
  }

  @override
  String get tasbihThisWeek => 'اس ہفتے';

  @override
  String get tasbihDayStreak => 'مسلسل دن';

  @override
  String get tasbihBestStreak => 'بہترین تسلسل';

  @override
  String get tasbihRoundsLabel => 'مکمل ادوار';

  @override
  String get tasbihBestDay => 'بہترین دن';

  @override
  String get tasbihGoalsReached => 'مکمل اہداف';

  @override
  String get tasbihSalawatLabel => 'درود شریف';

  @override
  String get tasbihBadgesLabel => 'تمغے';

  @override
  String get tasbihLessLabel => 'کم';

  @override
  String get tasbihMoreLabel => 'زیادہ';

  @override
  String get tasbihEmptyStats =>
      'اپنی پہلی تسبیح شروع کریں اور ہر ذکر کا حصہ یہاں نظر آئے گا 🌱';

  @override
  String get tasbihOtherAdhkar => 'دیگر اذکار';

  @override
  String get tasbihNextReward => 'آپ کا اگلا انعام';

  @override
  String get tasbihLeftWord => 'باقی';

  @override
  String get tasbihShareCardTitle => 'بُشرى پر میری تسبیح';

  @override
  String get tasbihShareTodaySub => 'آج کی تسبیح';

  @override
  String get deleteAction => 'حذف کریں';

  @override
  String get settingsLabel => 'ترتیبات';

  @override
  String get todayLabel => 'آج';

  @override
  String get shareAchievementTip => 'شیئر کریں';

  @override
  String get loadingEllipsis => 'لوڈ ہو رہا ہے…';

  @override
  String get stopAction => 'روکیں';

  @override
  String get readerFollowAlongTip => 'تلاوت کے ساتھ چلیں';

  @override
  String get readerRepeatTip => 'دہرائیں';

  @override
  String get readerRepeatEachAyah => 'ہر آیت دہرائیں';

  @override
  String get readerRepeatEachSub => 'حفظ اور دہرائی کے لیے نہایت مفید۔';

  @override
  String get readerRepeatOff => 'بند';

  @override
  String get readerRepeatEndless => 'مسلسل ∞';

  @override
  String get readerLoopSurah => 'سورت دہرائیں';

  @override
  String get readerAutoNextSurah => 'خودکار طور پر اگلی سورت پر جائیں';

  @override
  String get readerSleepChip => 'نیند';

  @override
  String get readerEndOfSurah => 'سورت کے اختتام پر';

  @override
  String get readerAtEndOfSurah => 'سورت کے اختتام پر';

  @override
  String get readerBgLabel => 'پس منظر';

  @override
  String get readerThemeAuto => 'خودکار';

  @override
  String get readerThemePaper => 'گرم کاغذ';

  @override
  String get readerThemeWarmNight => 'گرم رات';

  @override
  String get readerThemeBlack => 'سیاہ';

  @override
  String get readerThemeSky => 'آسمان کے ساتھ';

  @override
  String get readerThemeSkyHint =>
      'آپ کے مقام کے مطابق مغرب سے فجر تک خودکار طور پر گرم شبینہ پس منظر میں بدل جاتا ہے۔';

  @override
  String get readerFontLabel => 'فونٹ';

  @override
  String get readerFontSizeLabel => 'فونٹ سائز';

  @override
  String get readerLineSpacingLabel => 'سطروں کا فاصلہ';

  @override
  String get readerTajweedTitle => 'تجوید کے رنگ';

  @override
  String get readerTajweedSub => 'رنگ مستند تجویدی متن سے لیے گئے ہیں۔';

  @override
  String get readerTajweedMissingTitle => 'تجوید کا ڈیٹا موجود نہیں';

  @override
  String get readerTajweedMissingBody =>
      'درستگی برقرار رکھنے کے لیے تجوید کا ڈیٹا فی الحال شامل نہیں ہے۔';

  @override
  String get readerAutoScrollTitle => 'خودکار اسکرول';

  @override
  String get readerFocusModeTitle => 'توجہ موڈ';

  @override
  String get readerFocusModeSub =>
      'اوپری اور نچلی پٹی چھپاتا ہے۔ واپسی کے لیے آنکھ کے بٹن پر ٹیپ کریں۔';

  @override
  String get okAction => 'ٹھیک ہے';

  @override
  String get marksScreenTitle => 'میرے نشانات';

  @override
  String get marksNewCollection => 'نیا مجموعہ';

  @override
  String get marksCollectionNameHint => 'نام';

  @override
  String get marksCollectionLabel => 'مجموعہ';

  @override
  String get marksHighlightColorLabel => 'ہائی لائٹ رنگ';

  @override
  String get marksNoteOptionalLabel => 'نوٹ (اختیاری)';

  @override
  String get marksDeleteCollectionTitle => 'مجموعہ حذف کریں؟';

  @override
  String get marksDeleteCollectionBody =>
      'اس کے نشانات «بک مارکس» میں منتقل ہو جائیں گے۔';

  @override
  String get marksEmptyScreenHint =>
      'ابھی تک کوئی نشان نہیں۔\nتلاوت کے دوران کسی بھی آیت پر ٹیپ کر کے «نشان · ہائی لائٹ · نوٹ» منتخب کریں۔';

  @override
  String get editAction => 'ترمیم';

  @override
  String get marksListenAndFollow => 'سنیں اور ساتھ چلیں';

  @override
  String get moodAyahTitle => 'آپ کے حال کے مطابق آیت';

  @override
  String get moodHowDoYouFeel => 'اس وقت آپ کیسا محسوس کر رہے ہیں؟';

  @override
  String get moodChooseSub =>
      'منتخب کریں، ہم آپ کے حال کے مطابق آیات پیش کریں گے۔';

  @override
  String get moodWriteGratitude => 'آج کا شکر لکھیں';

  @override
  String get moodShuffle => 'ترتیب بدلیں';

  @override
  String get moodAudioError => 'آڈیو نہیں چل سکی';

  @override
  String get readingStatsTitle => 'میرے اعداد و شمار';

  @override
  String get readingStatsTodayTime => 'آج کا وقت';

  @override
  String get readingStatsAyahsRead => 'پڑھی/سنی گئی آیات';

  @override
  String get readingStatsCalendar => 'تلاوت کا کیلنڈر';

  @override
  String readingStatsYourYear(String year) {
    return 'قرآن کے ساتھ آپ کا $year';
  }

  @override
  String get readingStatsShareSummary => 'اپنا خلاصہ شیئر کریں';

  @override
  String get readingStatsShareFailed => 'شیئر نہیں ہو سکا';

  @override
  String readingStatsMyYear(String year) {
    return 'قرآن کے ساتھ میرا $year';
  }

  @override
  String get readingStatsWithQuran => 'قرآن کے ساتھ';

  @override
  String get readingStatsAyahsWord => 'آیات';

  @override
  String get readingStatsActiveDays => 'فعال دن';

  @override
  String get readingStatsMostVisited => 'سب سے زیادہ پڑھی گئی سورت';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'مکمل ختمِ قرآن: $count';
  }

  @override
  String get khatmaPlanTitle => 'ختمِ قرآن منصوبہ';

  @override
  String get khatmaSetupHeadline => 'اپنے مطابق ختمِ قرآن کا منصوبہ شروع کریں';

  @override
  String get khatmaSetupSub =>
      'ہم مصحف (604 صفحات) کو دنوں پر تقسیم کرتے اور آپ کی پیشرفت خودکار محفوظ رکھتے ہیں۔';

  @override
  String get khatmaPreset30Days => '30 دن کا ختم';

  @override
  String get khatmaPresetRamadan => 'ختمِ رمضان';

  @override
  String get khatmaPreset3Months => '3 ماہ کا ختم';

  @override
  String get khatmaPresetCustom => 'مخصوص مدت';

  @override
  String khatmaDaysCount(String days) {
    return '$days دن';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'آپ کا روزانہ ورد ≈ $pages صفحات';
  }

  @override
  String get khatmaStartDate => 'آغاز کی تاریخ';

  @override
  String get khatmaStartFromLast => 'جہاں رکے تھے وہیں سے شروع کریں';

  @override
  String get khatmaStartFromLastSub => 'ورنہ مصحف کے آغاز سے شروع ہوگا۔';

  @override
  String get khatmaRemindAfterFajr => 'فجر کے بعد ورد کی یاد دہانی';

  @override
  String get khatmaAfterFajrBy => 'فجر کے بعد';

  @override
  String get khatmaStartBtn => 'ختم شروع کریں';

  @override
  String khatmaAheadBy(String pages) {
    return 'ماشاء اللہ! منصوبے سے $pages صفحات آگے ہیں';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'منصوبے سے $pages صفحات پیچھے';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return '$total میں سے دن $day';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target صفحات';
  }

  @override
  String get khatmaTodayWirdShort => 'آج کا ورد';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'آپ کے $behind صفحات رہ گئے ہیں۔ آج $remaining پڑھ لیں یا باقی دنوں میں تقسیم کر لیں ($perDay صفحات روزانہ)۔';
  }

  @override
  String get khatmaRespawnPlan => 'منصوبہ دوبارہ ترتیب دیں';

  @override
  String get khatmaOverdueNotice =>
      'منصوبے کی مدت ختم ہو گئی اور صفحات باقی ہیں۔ 7 دن کے نئے منصوبے سے جاری رکھیں؟';

  @override
  String get yesAction => 'ہاں';

  @override
  String get khatmasWord => 'ختمِ قرآن';

  @override
  String get khatmaLast10NightsTitle => 'رمضان کے آخری عشرے کی یاد دہانی';

  @override
  String get khatmaLast10NightsSub =>
      'عشاء کے بعد ہر رات یاد دہانی، طاق راتوں کی نشاندہی کے ساتھ۔';

  @override
  String get khatmaFinishedBtn => 'ختم مکمل ہو گیا';

  @override
  String get khatmaDeletePlan => 'منصوبہ حذف کریں';

  @override
  String get khatmaDeletePlanBody =>
      'اس منصوبے میں آپ کی پیشرفت حذف ہو جائے گی۔';

  @override
  String get khatmaDuaText =>
      'اے اللہ قرآن کے ذریعے مجھ پر رحم فرما اور اسے میرے لیے امام، نور، ہدایت اور رحمت بنا دے۔';

  @override
  String get khatmaStartNewBtn => 'نیا ختم شروع کریں';

  @override
  String get quranSajdaToast =>
      '۩ سجدۂ تلاوت کا مقام — سننے پر سجدہ کرنا مستحب ہے۔';

  @override
  String get quranCloseSurahTip => 'سورت بند کریں';

  @override
  String get quranSearchTip => 'قرآن میں تلاش کریں';

  @override
  String get quranSurahsListTip => 'سورتوں کی فہرست';

  @override
  String get quranShowBarsTip => 'بارز دکھائیں';

  @override
  String get quranSearchBarPlaceholder =>
      'لفظ، آیت، موضوع یا آواز سے تلاش کریں…';

  @override
  String get quranCardKhatmaSub => 'آپ کے مطابق روزانہ کا ورد';

  @override
  String get quranCardMarksSub => 'نشانات، ہائی لائٹس اور نوٹس';

  @override
  String get quranCardMoodSub => 'آپ کے احساسات کے مطابق آیات';

  @override
  String get quranCardStatsSub => 'قرآن کے ساتھ آپ کا سال';

  @override
  String get recitationBgEnabled =>
      'بیک گراؤنڈ تلاوت فعال ہو گئی، اب آپ اسکرین لاک کر سکتے ہیں';

  @override
  String get recitationCurrentAyah => 'موجودہ آیت';

  @override
  String get recitationSelectReciter => 'قاری منتخب کریں';

  @override
  String get searchRecitationFailed => 'تلاوت نہیں چلائی جا سکی';

  @override
  String get searchPickSecondCompare =>
      'دوسری آیت منتخب کریں اور «موازنہ» دبائیں';

  @override
  String get searchFilterResults => 'نتائج فلٹر کریں';

  @override
  String get searchSurahLabel => 'سورت';

  @override
  String get searchAllSurahs => 'تمام سورتیں';

  @override
  String get searchJuzLabel => 'پارہ';

  @override
  String get searchAllJuz => 'تمام پارے';

  @override
  String get searchMakki => 'مکی';

  @override
  String get searchMadani => 'مدنی';

  @override
  String get clearAction => 'صاف کریں';

  @override
  String get applyAction => 'لاگو کریں';

  @override
  String get searchBoxHint => 'تلاش: لفظ، آیت، سورت، موضوع…';

  @override
  String get searchVoiceTip => 'صوتی تلاش';

  @override
  String get searchFilterTip => 'فلٹر';

  @override
  String get searchPreparingIndex => 'قرآن کا انڈیکس تیار کیا جا رہا ہے…';

  @override
  String get searchModeAnywhere => 'کہیں بھی';

  @override
  String get searchModeStartsWith => 'آیت کے آغاز میں';

  @override
  String get searchModeEndsWith => 'آیت کے آخر میں';

  @override
  String get searchScopeWholeQuran => 'پورا قرآن';

  @override
  String get searchScopeSharedByMe => 'میری شیئر کردہ';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return '$surah $ayah کے ساتھ موازنہ — دوسری آیت منتخب کریں';
  }

  @override
  String get searchNoMarksYet => 'ابھی کوئی نشان نہیں';

  @override
  String get searchNoSharedYet => 'آپ نے ابھی تک کوئی آیت شیئر نہیں کی';

  @override
  String get searchScopeEmptySub =>
      'آپ کی آیات یہاں نظر آئیں گی اور آپ ان میں تلاش کر سکیں گے۔';

  @override
  String searchVoiceClosest(String query) {
    return 'آپ کے الفاظ کے قریب ترین آیات: «$query»';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'کیا آپ کا مطلب ہے: $suggestion؟';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'آپ کے حال کے لیے آیات: $mood';
  }

  @override
  String get searchDirectResult => 'براہِ راست نتیجہ';

  @override
  String get searchFromMarksNotes => 'آپ کے نشانات اور نوٹس سے';

  @override
  String searchPartialResults(String count) {
    return 'کسی آیت میں تمام الفاظ نہیں — قریب ترین $count نتائج';
  }

  @override
  String searchResultsCount(String count) {
    return '$count نتائج';
  }

  @override
  String get searchNoResultsSub =>
      'مختصر لفظ آزمائیں، بغیر اعراب لکھیں یا فلٹر تبدیل کریں۔';

  @override
  String searchShowMore(String count) {
    return 'مزید دکھائیں ($count)';
  }

  @override
  String get searchSurahWordsTip => 'سورت کے الفاظ';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count منتخب آیات';
  }

  @override
  String get searchRecentTitle => 'حالیہ تلاشیں';

  @override
  String get searchTryTyping => 'لکھ کر آزمائیں…';

  @override
  String get searchByMoodTitle => 'اپنے احساس کے مطابق';

  @override
  String get searchTopicsTitle => 'موضوعات';

  @override
  String get searchVoiceTileTitle => 'آیت کا کوئی حصہ یاد ہے؟ تلاوت کریں';

  @override
  String get searchVoiceTileSub => 'ہم آپ کو قریب ترین آیات تجویز کریں گے';

  @override
  String get micConsentTitle => 'قرآن میں صوتی تلاش';

  @override
  String get micConsentSub =>
      'یاد آنے والی آیت کا حصہ تلاوت کریں اور اسے فوراً پائیں';

  @override
  String get micPillNoRecord => 'بغیر ریکارڈنگ';

  @override
  String get micPillInstant => 'فوری تلاش';

  @override
  String get micPillOptional => '100% اختیاری';

  @override
  String get micRow1Title => 'صرف تلاش کے لیے آواز سے متن';

  @override
  String get micRow1Sub =>
      'مائیکروفون صرف صوتی تلاش کا بٹن دبانے پر ہی فعال ہوتا ہے۔';

  @override
  String get micRow2Title => 'آپ کی رازداری مکمل طور پر محفوظ ہے';

  @override
  String get micRow2Sub =>
      'آپ کی آواز کبھی ریکارڈ، محفوظ یا بُشرى کے سرور پر نہیں بھیجی جاتی۔';

  @override
  String get micRow3Title => 'مکمل اختیار آپ کے ہاتھ میں';

  @override
  String get micRow3Sub =>
      'آپ فون کی سیٹنگز سے کسی بھی وقت مائیکروفون کی اجازت ختم کر سکتے ہیں۔';

  @override
  String get micPermDeniedBanner =>
      'مائیکروفون کی اجازت پہلے مسترد کی گئی تھی۔ ایپ سیٹنگز سے فعال کریں۔';

  @override
  String get micDeniedOnceNote =>
      'اجازت نہیں ملی۔ آپ دوبارہ کوشش کر سکتے ہیں یا لکھ کر تلاش کر سکتے ہیں۔';

  @override
  String get micAllowBtn => 'صوتی تلاش کی اجازت دیں';

  @override
  String get micOpenSettingsBtn => 'ایپ سیٹنگز کھولیں';

  @override
  String get notNowAction => 'ابھی نہیں';

  @override
  String get voiceUnavailableErr =>
      'صوتی شناخت دستیاب نہیں یا مائیکروفون کی اجازت مسترد کر دی گئی۔';

  @override
  String get voiceRecitePrompt => 'جو آیت یاد ہے اس کی تلاوت کریں';

  @override
  String get voiceListening => 'سن رہا ہوں…';

  @override
  String get searchContextTip => 'سیاق و سباق';

  @override
  String get searchSimilarAyahsTip => 'ملتی جلتی آیات';

  @override
  String get searchCompareAction => 'موازنہ';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'تمام صورتوں میں $surahs سورتوں کی $ayahs آیات میں $occurrences مرتبہ آیا ہے';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'مکی: $makki · مدنی: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return 'اور $count مزید سورتیں';
  }

  @override
  String get searchCompareTwoTitle => 'دو آیات کا موازنہ';

  @override
  String get searchCompareDiffHint => 'مختلف الفاظ سرخ رنگ میں نمایاں ہیں';

  @override
  String get searchSimilarSheetTitle => 'اس آیت سے ملتی جلتی آیات';

  @override
  String get searchNoSimilarFound => 'کوئی ملتی جلتی آیت نہیں ملی۔';

  @override
  String searchTopWordsTitle(String surah) {
    return '$surah میں سب سے زیادہ دہرائے جانے والے الفاظ';
  }

  @override
  String get searchTopWordsSub =>
      'مشتق الفاظ یکجا ہیں · سورت میں تلاش کے لیے کسی لفظ پر ٹیپ کریں';

  @override
  String get hifzSystemBtn => 'نظامِ حفظ';

  @override
  String get hifzSettingsTitle => 'حفظ کی ترتیبات';

  @override
  String get hifzDailyTargets => 'روزانہ کے اہداف';

  @override
  String get hifzTimeLabel => 'وقت';

  @override
  String hifzDailyNewLabel(String count) {
    return 'نیا حفظ (بغیر ہدف): $count آیات روزانہ';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'ہر دہرائی سیشن میں حصے: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'دو دہرائیوں کے درمیان زیادہ سے زیادہ وقفہ: $days دن';
  }

  @override
  String get hifzWhileLearning => 'حفظ اور دہرائی کے دوران';

  @override
  String hifzRepeatListen(String count) {
    return 'ہر آیت کی تکرار: $count مرتبہ';
  }

  @override
  String get hifzHintInReviews => 'دہرائی میں اشارہ';

  @override
  String get hifzHintInReviewsSub =>
      'سنانے سے پہلے حصے کے ابتدائی الفاظ دکھائیں۔';

  @override
  String get hifzRemindersSection => 'یاد دہانیاں اور حوصلہ افزائی';

  @override
  String get hifzDailyNewReminder => 'روزانہ نئے سبق کی یاد دہانی';

  @override
  String get hifzReviewReminder => 'دہرائی کی یاد دہانی';

  @override
  String get hifzStreakProtection => 'تسلسل کا تحفظ (اگر دہرائی نہ کی ہو)';

  @override
  String get hifzComebackTitle => 'وقفے کے بعد «ہمیں آپ کی یاد آئی» پیغامات';

  @override
  String get hifzComebackSub =>
      'بغیر دہرائی کے 2، 4، 7 اور 14 دن بعد نرم یاد دہانی۔';

  @override
  String get hifzReminderFootnote =>
      'ہر یاد دہانی میں حوصلہ افزا حدیث یا آیت ہوتی ہے اور کام مکمل ہونے پر خودکار منسوخ ہو جاتی ہے۔';

  @override
  String get hifzStatsTitle => 'اعداد و شمار اور کامیابیاں';

  @override
  String get hifzAyahsMemorised => 'حفظ شدہ آیات';

  @override
  String get hifzStrengthLabel => 'حفظ کی مضبوطی';

  @override
  String get hifzReviewsDone => 'مکمل دہرائیاں';

  @override
  String get hifzNewThisWeek => 'اس ہفتے کی نئی آیات';

  @override
  String get hifzTotalTime => 'کل وقت';

  @override
  String get hifzExamAverage => 'امتحانات کا اوسط';

  @override
  String get hifzLast30Days => 'گزشتہ 30 دن';

  @override
  String get hifzLegendNew => 'نیا حفظ';

  @override
  String get hifzLegendReview => 'دہرائی';

  @override
  String get hifzExamsSection => 'امتحانات';

  @override
  String get hifzExamOral => 'زبانی';

  @override
  String get hifzExamQuiz => 'سوالات';

  @override
  String get hifzAchievementsSection => 'کامیابیاں';

  @override
  String get hifzSearchSurahHint => 'سورت تلاش کریں…';

  @override
  String get hifzNewAchievementTitle => 'نئی کامیابی!';

  @override
  String get alhamdulillahAction => 'الحمد للہ';

  @override
  String get hifzToReviewLabel => 'دہرائی کے لیے';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'آج: $newAyahs نئی · $reviews دہرائیاں';
  }

  @override
  String get hifzBeginJourney => 'پہلے حصے سے اپنا سفر شروع کریں 🌱';

  @override
  String get hifzReviewNowPrompt => 'بھولنے سے پہلے ابھی دہرا لیں';

  @override
  String get hifzReviewsDoneMsg => 'دہرائی مکمل ہوئی — بارک اللہ فیک 🌟';

  @override
  String get hifzStartReview => 'دہرائی شروع کریں';

  @override
  String get hifzLearnNewBtn => 'نیا حفظ کریں';

  @override
  String get hifzYourGoalSection => 'آپ کا ہدف';

  @override
  String get hifzSetGoalTitle => 'حفظ کا ہدف مقرر کریں';

  @override
  String get hifzSetGoalSub =>
      'منتخب کریں کیا اور کب تک حفظ کرنا ہے — ہم روزانہ کا ورد نکال کر یاد دلائیں گے۔';

  @override
  String get hifzToolsSection => 'آلات';

  @override
  String get hifzQuizTitle => 'سوالات کا امتحان';

  @override
  String get hifzQuizSub => 'اپنا حفظ آزمائیں';

  @override
  String get hifzOralSub => 'استاد یا والدین کے لیے';

  @override
  String get hifzMyMapTitle => 'میرے حفظ کا نقشہ';

  @override
  String get hifzMyMapSub => 'سورتیں اور پارے';

  @override
  String get hifzLast14Days => 'پچھلے 14 دن';

  @override
  String get hifzWeakestPortions => 'آپ کے سب سے کمزور حصے';

  @override
  String get hifzReviewThem => 'انہیں دہرائیں';

  @override
  String get hifzGoalComplete => 'ہدف مکمل ہو گیا — الحمد للہ 🎉';

  @override
  String get hifzGoalOverdue => 'مدت گزر گئی — ہدف میں ترمیم یا توسیع کریں';

  @override
  String hifzGoalAhead(String amount) {
    return 'درست راستے پر — $amount آگے';
  }

  @override
  String hifzGoalBehind(String amount) {
    return '$amount پیچھے — رفتار تھوڑی بڑھائیں';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days تعلیمی دن باقی';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'آپ کی رفتار سے اختتام $date';
  }

  @override
  String get hifzRestDayToday => 'آج آرام کا دن ہے 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'آج کا ورد: $perDay · مکمل $done';
  }

  @override
  String get hifzEditGoal => 'ہدف میں ترمیم';

  @override
  String get hifzGoalScreenTitle => 'حفظ کا ہدف';

  @override
  String get hifzWhatToMemorise => 'آپ کیا حفظ کرنا چاہتے ہیں؟';

  @override
  String get hifzRangeAmma => 'پارہ عمّ';

  @override
  String get hifzRangeJuz2930 => 'پارہ 29 اور 30';

  @override
  String get hifzRangeWholeQuran => 'مکمل قرآن';

  @override
  String get hifzRangeJuzRange => 'پارہ سے پارہ';

  @override
  String get hifzRangeSurahRange => 'سورت سے سورت';

  @override
  String get hifzFromJuz => 'پارہ سے';

  @override
  String get hifzToJuz => 'پارہ تک';

  @override
  String get hifzStartFromEnd => 'دائرے کے آخر سے شروع کریں';

  @override
  String get hifzStartFromEndSub =>
      'ابتدائی طلبہ کا عام طریقہ: الناس سے النباء تک (چھوٹی سورتیں پہلے)۔';

  @override
  String get hifzTimeframeSection => 'آپ کا دورانیہ';

  @override
  String get hifzPickDateMode => 'میں تاریخ منتخب کروں';

  @override
  String get hifzPickPaceMode => 'میں روزانہ کا ورد منتخب کروں';

  @override
  String get hifzFinishByLabel => 'میں اس تاریخ تک مکمل کرنا چاہتا ہوں';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'میرا ورد: $amount روزانہ';
  }

  @override
  String get hifzRestDaysLabel => 'آرام کے دن (کوئی نیا حفظ نہیں)';

  @override
  String get hifzDaySat => 'ہفتہ';

  @override
  String get hifzDaySun => 'اتوار';

  @override
  String get hifzDayMon => 'پیر';

  @override
  String get hifzDayTue => 'منگل';

  @override
  String get hifzDayWed => 'بدھ';

  @override
  String get hifzDayThu => 'جمعرات';

  @override
  String get hifzDayFri => 'جمعہ';

  @override
  String get hifzYourPlanSection => 'آپ کا منصوبہ';

  @override
  String get hifzAlreadyMemorisedRange =>
      'آپ یہ پورا دائرہ پہلے ہی حفظ کر چکے ہیں 🎉 کوئی اور منتخب کریں۔';

  @override
  String get hifzPlanTotalLabel => 'کل';

  @override
  String get hifzPlanDoneLabel => 'محفوظ';

  @override
  String get hifzPlanRemainingLabel => 'باقی';

  @override
  String get hifzPlanNewEachDay => 'روزانہ نیا ورد';

  @override
  String get hifzPageUnit => 'صفحہ';

  @override
  String get hifzPlanFinishLabel => 'اختتام';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days تعلیمی دن';
  }

  @override
  String get hifzDailyTimeLabel => 'روزانہ وقت';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes منٹ (تخمینہ)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ یہ ورد زیادہ ہے — پختگی کے لیے روزانہ 12 آیات سے کم بہتر ہے۔ مدت تھوڑی بڑھا لیں۔';

  @override
  String get hifzSetGoalBtn => 'ہدف مقرر کریں';

  @override
  String get hifzUpdateGoalBtn => 'ہدف اپڈیٹ کریں';

  @override
  String get hifzGoalSavedSnack =>
      'آپ کا ہدف مقرر ہو گیا — ہم روزانہ یاد دلائیں گے 💚';

  @override
  String get hifzRemoveGoalBtn => 'ہدف حذف کریں';

  @override
  String get hifzAlsoSection => 'اور بھی';

  @override
  String get hifzCurrentGoalLabel => 'آپ کا موجودہ ہدف';

  @override
  String get hifzCompleteTag => 'مکمل 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return '$amount آگے';
  }

  @override
  String hifzBehindByShort(String amount) {
    return '$amount پیچھے';
  }

  @override
  String get hifzAddWhatIKnow => 'پہلے سے محفوظ شامل کریں';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz مکمل پارے  ·  $surahs مکمل سورتیں';
  }

  @override
  String get hifzJuzPlural => 'پارے';

  @override
  String get hifzSurahsPlural => 'سورتیں';

  @override
  String get hifzTapSurahHint => 'تفصیل کے لیے سورت پر ٹیپ کریں';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total آیات محفوظ';
  }

  @override
  String get hifzNothingInSurahYet => 'اس سورت میں ابھی کچھ حفظ نہیں ہوا۔';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'آیات $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'اگلی دہرائی';

  @override
  String get hifzNowLabel => 'ابھی';

  @override
  String get hifzReviewAction => 'دہرائیں';

  @override
  String get hifzRemovePortionTitle => 'محفوظات سے حذف کریں؟';

  @override
  String get hifzRemovePortionBody => 'یہ حصہ دہرائی کے نظام سے نکل جائے گا۔';

  @override
  String get hifzImportTitle => 'پہلے سے حفظ شدہ شامل کریں';

  @override
  String get hifzImportSub =>
      'ہم اسے حصوں میں بانٹ کر آنے والے دنوں میں دہرائی تقسیم کر دیں گے تاکہ بوجھ نہ بنے۔';

  @override
  String hifzJuzNum(String num) {
    return 'پارہ $num';
  }

  @override
  String get hifzFromPrefix => 'سے';

  @override
  String get hifzToPrefix => 'تک';

  @override
  String get hifzHowWellKnow => 'آپ کا حفظ کیسا ہے؟';

  @override
  String get hifzLevelWeak => 'کمزور';

  @override
  String get hifzLevelMedium => 'درمیانہ';

  @override
  String get hifzLevelStrong => 'مضبوط';

  @override
  String get hifzAlreadyAddedRange => 'یہ پورا دائرہ پہلے ہی شامل ہے۔';

  @override
  String hifzPortionsAddedSnack(String count) {
    return 'آپ کی دہرائی میں $count حصے شامل ہو گئے 💚';
  }

  @override
  String get hifzReviewTitle => 'دہرائی';

  @override
  String get hifzAudioPlayError => 'آواز چلانے میں دشواری ہوئی';

  @override
  String get hifzAudioConnError => 'آواز نہیں چل سکی — انٹرنیٹ چیک کریں';

  @override
  String get hifzNothingToReview => 'آج کوئی دہرائی نہیں 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'آپ کا حفظ محفوظ ہے۔ نیا حصہ یاد کریں یا امتحان دیں۔';

  @override
  String get hifzPracticeAgain => 'دوبارہ مشق';

  @override
  String get hifzReciteThenShow =>
      'پورا حصہ زبانی پڑھیں، پھر «دکھائیں» پر ٹیپ کریں';

  @override
  String get hifzHintLabel => 'اشارہ';

  @override
  String get hifzShowBtn => 'دکھائیں';

  @override
  String get hifzRepeatedNext => 'دہرا لیا — اگلا';

  @override
  String get hifzHowWellRecalled => 'یادداشت کیسی رہی؟';

  @override
  String get hifzGradeForgot => 'بھول گیا';

  @override
  String get hifzGradeHard => 'مشکل سے';

  @override
  String get hifzGradeGood => 'اچھا';

  @override
  String get hifzGradeEasy => 'بہترین';

  @override
  String get hifzSolidLabel => 'پختہ';

  @override
  String get hifzSessionTime => 'نشست کا وقت';

  @override
  String hifzLeftKeepGoing(String count) {
    return '$count باقی — جاری رکھیں';
  }

  @override
  String get hifzLearnTitle => 'نیا حفظ';

  @override
  String get hifzLearnIntro =>
      'ہم قدم بہ قدم رہنمائی کرتے ہیں: سنیں، پڑھیں، پھر کم سے کم اشاروں کے ساتھ سنائیں۔';

  @override
  String get hifzSuggestedToday => 'آج کی تجویز';

  @override
  String get hifzGoalShortLabel => 'ہدف';

  @override
  String get hifzDayUnit => 'دن';

  @override
  String get hifzFromAyah => 'آیت سے';

  @override
  String get hifzToAyah => 'آیت تک';

  @override
  String get hifzLongPortionWarn =>
      'یہ حصہ طویل ہے — 15 آیات یا کم یاد کرنا آسان ہوتا ہے۔';

  @override
  String get hifzOverlapWarn =>
      'اس دائرے کی کچھ آیات پہلے سے محفوظ ہیں۔ دوسرا دائرہ منتخب کریں۔';

  @override
  String get hifzStartMemorising => 'حفظ شروع کریں';

  @override
  String get hifzStep1Listen => '1) سنیں';

  @override
  String hifzStep1Hint(String times) {
    return 'متن دیکھتے ہوئے توجہ سے سنیں۔ یہ $times بار دہرایا جائے گا۔';
  }

  @override
  String get hifzStep2Read => '2) بلند آواز سے پڑھیں';

  @override
  String get hifzStep2Hint =>
      'آیت کو 3 بار بلند آواز سے پڑھیں اور ہر بار «پڑھ لیا» دبائیں۔';

  @override
  String hifzStep3Recall(String level) {
    return '3) سنانا — درجہ $level از 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'آیت مکمل پوشیدہ ہے۔ زبانی پڑھیں، پھر چیک کریں۔';

  @override
  String get hifzStep3PartialHidden =>
      'کچھ الفاظ پوشیدہ ہیں۔ زبانی آیت مکمل کریں، پھر چیک کریں۔';

  @override
  String get hifzStep4Chain => '4) آیات کو ملائیں';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'آیت $from سے $to تک لگاتار زبانی پڑھیں، پھر چیک کریں۔';
  }

  @override
  String get hifzKnowItTestMe => 'مجھے یاد ہے — امتحان لیں';

  @override
  String get hifzPlayBtn => 'چلائیں';

  @override
  String get hifzIListenedNext => 'سن لیا — اگلا';

  @override
  String get hifzSkipAudio => 'آواز چھوڑیں';

  @override
  String hifzIReadItCount(String count) {
    return 'پڑھ لیا ($count/3)';
  }

  @override
  String get hifzGreatNext => 'شاباش — اگلا';

  @override
  String get hifzCheckBtn => 'چیک کریں';

  @override
  String get hifzTryAgainBtn => 'دوبارہ کوشش کریں';

  @override
  String get hifzGotItBtn => 'درست رہا';

  @override
  String get hifzOverlapSaveErr =>
      'محفوظ نہ ہو سکا: یہ پہلے سے محفوظ حصے سے ملتا ہے۔';

  @override
  String get hifzMemorisedDoneTitle => 'ماشاء اللہ! آپ نے حفظ مکمل کر لیا';

  @override
  String get hifzSrsReminderInfo =>
      'ہم کل، پھر 3 دن بعد، پھر ایک ہفتے بعد یاد دلائیں گے تاکہ ان شاء اللہ پختہ ہو جائے۔';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'آج کا حفظ: $todayNew · ہدف کی پیش رفت $pct';
  }

  @override
  String get hifzLearnNextPortion => 'اگلا حصہ حفظ کریں';

  @override
  String get hifzExamTitle => 'امتحان';

  @override
  String get hifzScopeMine => 'میرے محفوظات';

  @override
  String get hifzScopeWeakest => 'سب سے کمزور';

  @override
  String get hifzExamTooLittle =>
      'امتحان کے لیے مواد بہت کم ہے۔ مزید حفظ کریں یا کوئی سورت/پارہ منتخب کریں۔';

  @override
  String get hifzExamPrepError => 'اس دائرے کے لیے سوالات تیار نہ ہو سکے۔';

  @override
  String get hifzExamTestHeading => 'اپنا حفظ آزمائیں';

  @override
  String get hifzOralExaminerTab => 'زبانی (ممتحن)';

  @override
  String get hifzOralDesc =>
      'استاد یا والدین کے لیے: طالب علم پڑھتا ہے اور ممتحن 100 میں سے نمبر دیتا ہے۔';

  @override
  String get hifzQuizDesc =>
      'حقیقی حفظ پرکھنے کے لیے ملتے جلتے اختیارات والے متنوع سوالات۔';

  @override
  String get hifzScopeSection => 'دائرہ';

  @override
  String get hifzNumPrompts => 'مقامات کی تعداد';

  @override
  String get hifzNumQuestions => 'سوالات کی تعداد';

  @override
  String get hifzOralAyahsPrompt => 'ہر اشارے کے بعد کتنی آیات پڑھنی ہیں';

  @override
  String get hifzQuestionTypes => 'سوالات کی اقسام';

  @override
  String get hifzTimedLabel => 'وقت کے ساتھ (فی سوال 30 سیکنڈ)';

  @override
  String get hifzStartExamBtn => 'امتحان شروع کریں';

  @override
  String get hifzRecentExams => 'حالیہ امتحانات';

  @override
  String get hifzPlayAgain => 'دوبارہ سنیں';

  @override
  String get hifzCorrectFeedback => 'درست جواب! ✓';

  @override
  String get hifzTimeUpFeedback => 'وقت ختم ⏱';

  @override
  String get hifzRightAnswerLabel => 'درست جواب:';

  @override
  String get hifzSeeResultBtn => 'نتیجہ دیکھیں';

  @override
  String get hifzNextBtn => 'اگلا';

  @override
  String get hifzReadToStudent => 'یہ آیت طالب علم کو پڑھ کر سنائیں:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'طالب علم سے کہیں کہ آیت $from سے $to تک زبانی آگے سنائے۔';
  }

  @override
  String get hifzShowAnswerExaminer => 'ممتحن کے لیے جواب دکھائیں';

  @override
  String get hifzScoreStudent => 'طالب علم کی تلاوت کا جائزہ لیں:';

  @override
  String get hifzOralFlawless => 'بے عیب';

  @override
  String get hifzOralHesitant => 'تردد';

  @override
  String get hifzOralMistakes => 'غلطیاں';

  @override
  String get hifzOralFailed => 'نہیں آیا';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$total میں سے $score نمبر';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$total میں سے $score درست';
  }

  @override
  String get hifzResultExcellent => 'ماشاء اللہ، مضبوط حفظ 🌟';

  @override
  String get hifzResultGood =>
      'اچھی کارکردگی — کمزور مقامات دہرا کر پختہ کریں۔';

  @override
  String get hifzResultNeedsWork =>
      'کوئی بات نہیں — یہ امتحان بتاتا ہے کہ کہاں محنت کی ضرورت ہے۔ یہ جلد واپس آئے گا۔';

  @override
  String get hifzYourAverage => 'آپ کا اوسط';

  @override
  String hifzYourMistakesCount(String count) {
    return 'آپ کی غلطیاں ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'جن حصوں میں غلطی ہوئی وہ خودکار طور پر آج کی دہرائی میں شامل ہو گئے۔';

  @override
  String get hifzSpotsToRevise => 'دہرائی کے مقامات';

  @override
  String get hifzNewExamBtn => 'نیا امتحان';

  @override
  String hifzReviewNowCount(String count) {
    return 'ابھی دہرائیں ($count)';
  }

  @override
  String get sahabaTitle => 'صحابی کو پہچانیں';

  @override
  String get sahabaDiffEasy => 'آسان';

  @override
  String get sahabaDiffMedium => 'درمیانہ';

  @override
  String get sahabaDiffHard => 'مشکل';

  @override
  String sahabaTodayDate(String date) {
    return 'آج • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'کل • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return '2 دن پہلے • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days دن پہلے • $date';
  }

  @override
  String get sahabaGreetMorning => 'صبح بخیر';

  @override
  String get sahabaGreetAfternoon => 'آپ کا دن بخیر';

  @override
  String get sahabaGreetEvening => 'شام بخیر';

  @override
  String get sahabaJourneyBeginsTitle => 'آپ کا سفر اب شروع ہوتا ہے';

  @override
  String get sahabaJourneyBeginsBody =>
      'اپنا پہلا تمغہ حاصل کرنے کے لیے آج کے سوال کا جواب دیں۔';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'آپ کا $days دن کا تسلسل منتظر ہے';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'اسے برقرار رکھنے اور +5 اضافی پوائنٹس کے لیے آدھی رات سے پہلے جواب دیں۔';

  @override
  String get sahabaTodayReadyBody =>
      'آج کا سوال تیار ہے، چند منٹ بڑا فرق ڈالتے ہیں۔';

  @override
  String get sahabaChestReadyTitle => 'آپ کا صندوق تیار ہے!';

  @override
  String get sahabaChestReadyBody =>
      'آج کے کام مکمل ہو گئے، میدان میں صندوق کھول کر مفت مدد حاصل کریں۔';

  @override
  String get sahabaAlmostRankTitle => 'نئے درجے کے قریب';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return '«$rank» تک پہنچنے کے لیے صرف $pts پوائنٹس باقی ہیں۔';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'آپ کے $count چھوٹے ہوئے سوالات ہیں';
  }

  @override
  String get sahabaMissedCountBody =>
      'ہر درست جواب، خواہ پرانا ہو، نیا تمغہ کھولتا ہے۔';

  @override
  String get sahabaOutstandingTitle => 'شاندار کارکردگی';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'اب تک آپ کی درستگی $pct% ہے۔ شاباش!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'آج خوب کیا';

  @override
  String get sahabaWellDoneTodayBody =>
      'ہر سوال آپ کو سیرتِ صحابہ کے مزید قریب لاتا ہے۔ کل ملیں گے ان شاء اللہ۔';

  @override
  String get sahabaSeerahRanks => 'سیرت کے درجات';

  @override
  String get sahabaSeerahRanksSub =>
      'ہر درست جواب آپ کو اگلے درجے کے قریب لاتا ہے';

  @override
  String get sahabaYourRankUpper => 'آپ کا درجہ';

  @override
  String get sahabaPointsUnit => 'پوائنٹس';

  @override
  String get sahabaPtsShort => 'پوائنٹس';

  @override
  String get sahabaHighestRankReached => '👑 آپ اعلیٰ ترین درجے تک پہنچ گئے';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$rank تک $pts پوائنٹس';
  }

  @override
  String get sahabaStatAnswered => 'جواب دیے';

  @override
  String get sahabaStatAccuracy => 'درستگی';

  @override
  String get sahabaStatMedals => 'تمغے';

  @override
  String get sahabaArenaTitle => 'چیلنج میدان';

  @override
  String get sahabaArenaDefaultSub => 'روزانہ 10 • بقاء • کام اور انعامات';

  @override
  String get sahabaArenaChestSub => '🎁 آپ کا صندوق تیار ہے! ابھی کھولیں';

  @override
  String get sahabaArenaDailyWaiting => 'روزانہ 10 چیلنج آپ کا منتظر ہے';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'روزانہ 10 مکمل کریں • $left باقی';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'بقاء میں آپ کا بہترین اسکور: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 آج کا سوال';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts پوائنٹس';
  }

  @override
  String get sahabaWellDone => 'شاباش!';

  @override
  String get sahabaNotThisTime => 'اس بار نہیں';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'جواب: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'کیا آپ جانتے ہیں؟';

  @override
  String get sahabaNiceTry => 'اچھی کوشش! ہر دن ایک نیا موقع ہے 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'چھوٹا ہوا سوال ($count باقی)';
  }

  @override
  String get sahabaFinishedAll => '🎉 آپ نے تمام دستیاب سوالات مکمل کر لیے';

  @override
  String get sahabaNewQuestionIn => 'نیا سوال ';

  @override
  String get sahabaAcedToday => 'آپ نے آج کا چیلنج کامیابی سے مکمل کیا!';

  @override
  String get sahabaAttemptDone => 'آج کی کوشش مکمل ہوئی';

  @override
  String get sahabaKeepStreakTomorrow =>
      'اپنا تسلسل برقرار رکھنے کے لیے کل پھر آئیں 🔥';

  @override
  String get sahabaTomorrowNewChance => 'کل ایک نیا موقع ہے ان شاء اللہ';

  @override
  String get sahabaTomorrowQuestionIn => 'کل کا سوال ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'چھوٹے سوال کا جواب دیں ($count)';
  }

  @override
  String get sahabaYourJourney => 'آپ کا سفر';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'پچھلے $days دن • $ok درست';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 چھوٹے ہوئے سوالات ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'جب چاہیں آدھے پوائنٹس کے لیے جواب دیں اور تمغے کھولیں';

  @override
  String get sahabaStartBtn => 'شروع';

  @override
  String get sahabaShowMoreBtn => 'مزید دکھائیں';

  @override
  String get sahabaMedalsTitle => '🏅 تمغے اور انعامات';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 آپ نے تمام تمغے جمع کر لیے، ماشاء اللہ!';

  @override
  String get sahabaNextMedalHint => 'ایک درست جواب اگلا تمغہ کھولتا ہے';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 یہ تمغہ کھولنے کے لیے مزید $count درست جوابات درکار ہیں';
  }

  @override
  String get sahabaCorrectExcl => 'درست جواب!';

  @override
  String get sahabaNewMedal => 'نیا تمغہ';

  @override
  String get sahabaNewRankUnlocked => 'نیا درجہ کھل گیا!';

  @override
  String get sahabaThanksBtn => 'شکریہ!';

  @override
  String get sahabaMedalWord => 'تمغہ';

  @override
  String get sahabaYouBadge => 'آپ';

  @override
  String get sahabaStartingRank => 'ابتدائی درجہ';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts پوائنٹس باقی';
  }

  @override
  String get sahabaGotItBadge => 'درست جواب';

  @override
  String get sahabaMissedBadge => 'غلط ہوا';

  @override
  String sahabaDiffUpToast(String level) {
    return 'مشکل بڑھ گئی: $level';
  }

  @override
  String get sahabaCombo5Toast => 'کومبو! مسلسل 5 درست';

  @override
  String get sahabaOnFire3Toast => 'شاندار! مسلسل 3';

  @override
  String sahabaInARowToast(String count) {
    return 'مسلسل $count، زبردست!';
  }

  @override
  String get sahabaLeaveTitle => 'چیلنج چھوڑیں؟';

  @override
  String get sahabaLeaveDailyBody =>
      'موجودہ سوال غلط شمار ہوگا، باقی سوالات آج بعد میں مکمل کر سکتے ہیں۔ وقت نہیں رکتا۔';

  @override
  String get sahabaLeaveSurvivalBody =>
      'آپ کی موجودہ کوشش ختم ہو جائے گی، بہترین اسکور محفوظ ہے۔ وقت نہیں رکتا۔';

  @override
  String get sahabaKeepPlaying => 'کھیل جاری رکھیں';

  @override
  String get sahabaLeaveBtn => 'باہر نکلیں';

  @override
  String get sahabaArenaSubtitle =>
      'وقت کے دباؤ میں صحابہ کے بارے میں اپنا علم آزمائیں';

  @override
  String sahabaBestLabel(String best) {
    return 'بہترین $best';
  }

  @override
  String get sahabaSkipWord => 'چھوڑیں';

  @override
  String get sahabaDaily10Title => 'روزانہ 10';

  @override
  String get sahabaDaily10Sub => 'سب کے لیے ایک جیسے سوالات • ایک کوشش';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'جاری رکھیں • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'چیلنج شروع کریں';

  @override
  String get sahabaDaily10Rule =>
      'فی سوال 20 سیکنڈ۔ درمیان میں نکلنے پر غلط شمار ہوگا۔';

  @override
  String get sahabaNextChallengeIn => 'اگلا چیلنج ';

  @override
  String get sahabaCopyChallengeFriends =>
      'نتیجہ کاپی کریں اور دوستوں کو چیلنج کریں';

  @override
  String get sahabaSurvivalTitle => 'بقاء کا چیلنج';

  @override
  String get sahabaSurvivalDesc =>
      '3 زندگیاں اور آسان سے مشکل ہوتے سوالات۔ آپ کہاں تک جا سکتے ہیں؟';

  @override
  String get sahabaStartSurvivalBtn => 'بقاء شروع کریں';

  @override
  String get sahabaDailyQuestsTitle => 'آج کے کام';

  @override
  String get sahabaDailyQuestsSub => 'صندوق کھولنے کے لیے سب مکمل کریں';

  @override
  String get sahabaQuestAnswerToday => 'آج کے سوال کا جواب دیں';

  @override
  String get sahabaQuestFinishDaily10 => 'روزانہ 10 مکمل کریں';

  @override
  String get sahabaQuest5InRow => 'مسلسل 5 درست جواب';

  @override
  String get sahabaChestStreak => '🔥 صندوق کا تسلسل';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • 7ویں دن بڑا صندوق';
  }

  @override
  String get sahabaChestOpenedToday => 'آج کا صندوق کھل چکا';

  @override
  String get sahabaOpenChestBtn => 'صندوق کھولیں (مفت مدد)';

  @override
  String get sahabaFinishQuestsChest => 'صندوق کھولنے کے لیے کام مکمل کریں';

  @override
  String get sahabaGetReady => 'تیار ہو جائیں…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec سیکنڈ';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'سوال $num از $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'سوال $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'وقت ختم!';

  @override
  String get sahabaWrongAnswer => 'غلط جواب';

  @override
  String get sahabaResultsBtn => 'نتائج';

  @override
  String get sahabaGradePerfect => 'بے مثال!';

  @override
  String get sahabaGradeExcellent => 'بہترین!';

  @override
  String get sahabaGradeGood => 'اچھی کارکردگی';

  @override
  String get sahabaGradeTomorrow => 'کل بہتر ہوگا ان شاء اللہ';

  @override
  String get sahabaGradeNewRecord => 'نیا ریکارڈ!';

  @override
  String get sahabaGradeChampion => 'سیرت کا ہیرو';

  @override
  String get sahabaGradeWarrior => 'بہادر مجاہد';

  @override
  String get sahabaGradeGoodStart => 'اچھا آغاز';

  @override
  String get sahabaDaily10ResultTitle => 'روزانہ 10 کا نتیجہ';

  @override
  String get sahabaSurvivalOverTitle => 'بقاء کی کوشش ختم';

  @override
  String get sahabaPersonalBestBadge => 'ذاتی ریکارڈ';

  @override
  String get sahabaCombo5TodayBadge => 'آج کومبو ×5';

  @override
  String get sahabaStatCorrect => 'درست';

  @override
  String get sahabaStatWrong => 'غلط';

  @override
  String get sahabaStatYourBest => 'آپ کا ریکارڈ';

  @override
  String get sahabaStatTopStage => 'بلند ترین مرحلہ';

  @override
  String get sahabaPlayAgainBtn => 'دوبارہ کھیلیں';

  @override
  String get sahabaBackToArena => 'میدان میں واپس جائیں';

  @override
  String get sahabaGrandChest => 'بڑا صندوق!';

  @override
  String get sahabaChestOpened => 'صندوق کھل گیا!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 صندوق کا تسلسل: $days دن';
  }

  @override
  String get sahabaAwesomeBtn => 'زبردست!';

  @override
  String get lifeUndoAction => 'واپس لیں';

  @override
  String get lifeRamadanTitle => 'رمضان کی نیتیں';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 ماشاء اللہ! آپ نے آج کی نیتیں مکمل کر لیں';

  @override
  String get lifeIntentionRemoved => 'نیت حذف ہو گئی';

  @override
  String get lifeSealTitle => 'اپنی نیتیں مہر بند کریں 🔒';

  @override
  String get lifeSealBody =>
      'مہر بند نیتیں یکم رمضان تک پوشیدہ اور مقفل رہیں گی، پھر روزانہ پیروی کے لیے کھل جائیں گی۔ بعد میں نئی نیتیں شامل کی جا سکتی ہیں۔';

  @override
  String get lifeNotYetBtn => 'ابھی نہیں';

  @override
  String get lifeSealBtn => 'مہر بند کریں';

  @override
  String get lifeNextRamadanTitle => 'اگلا رمضان 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'آپ کا نتیجہ ($pct%) تاریخ میں محفوظ ہوگا۔ کیا $count نامکمل نیتیں اگلے سال منتقل کریں؟';
  }

  @override
  String get lifeStartFreshBtn => 'نئے سرے سے شروع';

  @override
  String get lifeCarryOverBtn => 'نامکمل منتقل کریں';

  @override
  String get lifeNewIntention => 'نئی نیت';

  @override
  String get lifeEditIntention => 'نیت میں ترمیم';

  @override
  String get lifeIntentionHint => 'مثلاً: دو مرتبہ قرآن ختم کرنا';

  @override
  String get lifeTrackDailyTitle => 'رمضان کے ہر دن پیروی کریں';

  @override
  String get lifeTrackDailySub => '30 خانے، ہر دن ایک نشان لگائیں';

  @override
  String get lifeOneTimeGoalSub => 'ایک بار کا ہدف';

  @override
  String get lifeQuickIdeas => 'فوری تجاویز';

  @override
  String get lifeWriteFirstIntention =>
      'اپنی پہلی نیت لکھیں۔\nہر نیت کو آپ ٹریک اور ترمیم کر سکتے ہیں۔';

  @override
  String get lifeAddOneTap => 'ایک ٹیپ سے شامل کریں';

  @override
  String lifeUntilRamadan(String year) {
    return 'رمضان $year ہجری میں باقی';
  }

  @override
  String get lifeDaysWord => 'دن';

  @override
  String get lifePrepareRamadanSub =>
      'ابھی سے تیاری کریں؛ جو رمضان کی منصوبہ بندی کرتا ہے وہ صاف دل اور واضح نیت کے ساتھ اس کا استقبال کرتا ہے۔';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count مہر بند نیتیں یکم رمضان کی منتظر ہیں';
  }

  @override
  String get lifeSealWrittenBtn => 'لکھی ہوئی نیتیں مہر بند کریں';

  @override
  String get lifeRamadanKareem => 'رمضان کریم 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'دن $day از 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 آخری عشرہ: کمر کس لیں اور طاق راتوں میں لیلۃ القدر تلاش کریں۔';

  @override
  String get lifeSmallDeedToday => 'آج کا چھوٹا نیک عمل';

  @override
  String get lifeEidMubarakHeading => '🌙 عید مبارک۔ کیسا رہا؟';

  @override
  String get lifeAfterMsgGreat =>
      'ماشاء اللہ! بابرکت رمضان۔ اللہ آپ کو اس کے بعد بھی ثابت قدم رکھے۔';

  @override
  String get lifeAfterMsgGood =>
      'اچھے قدم۔ جو رہ گیا وہ رمضان کے بعد استقامت سے پورا ہو جائے گا۔';

  @override
  String get lifeAfterMsgGentle =>
      'اداس نہ ہوں؛ اللہ تھوڑے مگر مستقل عمل کو پسند فرماتا ہے۔ اگلے رمضان نئی شروعات کریں۔';

  @override
  String get lifeWriteNextRamadan => 'اگلے رمضان کے لیے لکھیں';

  @override
  String get lifeNoIntentionsThisYear =>
      'اس سال کوئی نیت نہیں تھی۔ اگلے رمضان کے لیے ابھی سے شروع کریں۔';

  @override
  String get lifePastRamadans => 'آپ کے گزشتہ رمضان';

  @override
  String lifeIntentionsCount(String count) {
    return '$count نیتیں';
  }

  @override
  String get lifeSealedIntention => 'مہر بند نیت';

  @override
  String get lifeDailyFreq => 'روزانہ';

  @override
  String get lifeOnceFreq => 'ایک بار';

  @override
  String get lifeYourAgeTitle => 'آپ کی عمر میں';

  @override
  String lifeGoalAtAge(String age) {
    return '$age سال کی عمر میں میرا ہدف';
  }

  @override
  String get lifeGoalYearHint => 'اس سال آپ کیا حاصل کرنا چاہتے ہیں؟';

  @override
  String get lifeChangeBirthDate => 'تاریخِ پیدائش تبدیل کریں';

  @override
  String get lifeGridTitle => 'آپ کی عمر کا نقشہ';

  @override
  String get lifeGridSub =>
      'ہر دائرہ ایک سال ہے۔ سنہری سالوں میں سیرت کے واقعات ہیں۔ کسی بھی سال پر ٹیپ کریں۔';

  @override
  String get lifeDuaFortyTitle => 'چالیس سال کی دعا';

  @override
  String get lifeHadithLifespan =>
      '«میری امت کی عمریں ساٹھ اور ستر کے درمیان ہیں، اور کم ہی اس سے آگے جاتے ہیں» — ترمذی';

  @override
  String get lifeAgesApproxNote =>
      'عمریں تقریباً ہیں، اور بعض میں اہلِ سیر کا اختلاف ہے۔';

  @override
  String get lifeAgeIntro =>
      'جانیں کہ صحابہ اور علماء نے آپ کی عمر میں کیا کارنامے انجام دیے';

  @override
  String get lifePickBirthDate => 'اپنی تاریخِ پیدائش منتخب کریں';

  @override
  String get lifeChirp1 =>
      'ہر دن ایک موقع ہے۔ خود سے پوچھیں: میں نے اس میں کیا کیا؟';

  @override
  String get lifeChirp2 =>
      'صحابہ بھی آپ جیسے انسان تھے، بس انہوں نے جلدی شروعات کی۔';

  @override
  String get lifeChirp3 => 'بڑھاپے سے پہلے اپنی جوانی کو غنیمت جانیں۔';

  @override
  String get lifeHappyBirthday => '🎂 سالگرہ مبارک! نیا سال، نیا ہدف';

  @override
  String get lifeYouAreLabel => 'آپ کی عمر';

  @override
  String get lifeYearsUnit => 'سال';

  @override
  String get lifeDaysLived => 'دن گزارے';

  @override
  String get lifePrayersPassed => 'نمازیں گزریں';

  @override
  String get lifeRamadansPassed => 'رمضان گزرے';

  @override
  String lifeDaysToBirthday(String days) {
    return 'آپ کی سالگرہ میں $days دن باقی';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'آج کی مثال · عمر $age';
  }

  @override
  String get lifeSavedFilter => 'محفوظ';

  @override
  String get lifeSavedStoriesTitle => '⭐ آپ کے محفوظ واقعات';

  @override
  String lifeAtAgeHeading(String age) {
    return 'عمر $age میں';
  }

  @override
  String get lifeYourAgeTag => ' (آپ)';

  @override
  String get lifeNothingSavedYet =>
      'ابھی کچھ محفوظ نہیں۔ کسی بھی واقعے پر ⭐ دبائیں۔';

  @override
  String get lifeNoStoryAtAge =>
      'اس عمر کا کوئی واقعہ درج نہیں، مگر قریب ترین واقعات یہ ہیں:';

  @override
  String lifeAgeTagShort(String age) {
    return 'عمر $age';
  }

  @override
  String get lifeWhatLiesAhead => 'آگے کیا منتظر ہے';

  @override
  String get lifeGoalThisYear => 'اس سال میرا ہدف';

  @override
  String get lifeWriteOneGoalHint =>
      'ایک ہدف لکھیں جس کا آپ اس عمر میں عہد کریں';

  @override
  String get lifeGoalYearPassed =>
      'ایک سال گزر گیا۔ کیا پورا ہوا؟ نیا ہدف لکھنے کے لیے ٹیپ کریں';

  @override
  String get lifeDuaJarTitle => 'دعا کا مرتبان';

  @override
  String get lifeJarFullSnack => '🫙 آج آپ کا مرتبان بھر گیا۔ اللہ قبول فرمائے';

  @override
  String get lifeWhoPrayFor => 'آپ کس کے لیے دعا کرنا چاہتے ہیں؟';

  @override
  String get lifeNameOrDescHint => 'نام یا تعارف';

  @override
  String get lifeAddToJarBtn => 'مرتبان میں شامل کریں';

  @override
  String get lifeRemovedFromJar => 'مرتبان سے ہٹا دیا گیا';

  @override
  String get lifeAddSomeoneBtn => 'کسی کو شامل کریں';

  @override
  String get lifeJarEmptyTitle => 'آپ کا مرتبان خالی ہے';

  @override
  String lifePrayedForCount(String done, String total) {
    return '$total میں سے $done کے لیے دعا کی';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'بہترین تسلسل: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'سب کے لیے دعا کی 🤲';

  @override
  String get lifeTodayJarComplete => '✨ آج کا مرتبان مکمل ہوا';

  @override
  String get lifeSuggestedDuaTap => 'تجویز کردہ دعا · دوسری کے لیے ٹیپ کریں';

  @override
  String get lifeJarEmptyBody =>
      'اپنے پیاروں کو شامل کریں اور روزانہ ان کے لیے دعا کریں۔ غائبانہ دعا قبول ہوتی ہے اور فرشتہ کہتا ہے: «آمین، اور تمہارے لیے بھی ویسا ہی ہو۔»';

  @override
  String lifePrayedTimes(String count) {
    return '$count مرتبہ دعا کی';
  }

  @override
  String get lifeBlessingsTitle => 'آج کی نعمتیں';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 الحمد للہ، آج کی 3 نعمتیں مکمل ہو گئیں';

  @override
  String get lifeNoOldBlessings =>
      'ابھی پرانی نعمتیں نہیں ہیں۔ یادوں کے لیے کل پھر آئیں۔';

  @override
  String get lifeStageSeed => 'شکر کا بیج';

  @override
  String get lifeStageSprout => 'شکر کا پودا';

  @override
  String get lifeStageTree => 'شکر کا درخت';

  @override
  String get lifeStagePalm => 'شکر کا نخل';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count نعمتیں شمار کی گئیں';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'آج کی نعمتیں ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '﴿وَإِن تَعُدُّوا نِعْمَةَ اللَّهِ لَا تُحْصُوهَا﴾ (النحل: 18)\nاللہ کی نعمتیں بے شمار ہیں؛ ہم روزانہ صرف تین اس لیے لکھتے ہیں تاکہ اپنے دل کو اس کا فضل یاد دلاتے رہیں۔';

  @override
  String get lifeAlhamdulillahForHint => 'الحمد للہ اس پر…';

  @override
  String get lifeBlessingsDoneBanner =>
      'الحمد للہ، آج آپ نے 3 نعمتیں درج کیں — اور اللہ کی نعمتیں کبھی ختم نہیں ہوتیں۔ کل پھر شکر گزار دل کے ساتھ ملیں گے۔';

  @override
  String get lifeRemindOldBlessing => '💌 پرانی نعمت یاد دلائیں';

  @override
  String get lifePreviousDays => 'پچھلے دن';

  @override
  String get ghazawatTitle => 'غزواتِ رسول اللہ ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'تجرباتی';

  @override
  String get ghazawatSoonBadge => 'جلد';

  @override
  String get ghazawatIntroBanner =>
      'تجرباتی: نقشے پر متحرک مناظر۔ یہ تخیلاتی نقل ہے؛ اس میں نبی ﷺ، صحابہ یا فرشتوں کی تصویر کشی نہیں کی جاتی۔';

  @override
  String get ghazwaBadrName => 'غزوہ بدر الکبریٰ';

  @override
  String get ghazwaUhudName => 'غزوہ اُحد';

  @override
  String get ghazwaKhandaqName => 'غزوہ احزاب (خندق)';

  @override
  String get ghazwaFathName => 'فتحِ مکہ';

  @override
  String get ghazwaHunaynName => 'غزوہ حنین';

  @override
  String get ghazwaMuslimsSide => 'مسلمان';

  @override
  String get ghazwaQurayshSide => 'قریش';

  @override
  String get ghazwaConfederatesSide => 'احزاب';

  @override
  String get ghazwaIdolsSide => 'بت';

  @override
  String get ghazwaMartyrsLabel => 'شہداء';

  @override
  String get ghazwaSlainLabel => 'مقتولین';

  @override
  String get ghazwaCaptivesLabel => 'قیدی';

  @override
  String get ghazwaSlainKhandama => 'خندمہ کے مقتولین';

  @override
  String ghazwaSceneNum(String num) {
    return 'منظر $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'تخیلاتی نقل — اس میں نبی ﷺ، صحابہ اور فرشتوں کی تصویر کشی نہیں؛ سپاہی نقطے اور نور محض علامت ہے۔';

  @override
  String get ghazwaDisclaimer2 =>
      'تخیلاتی نقل — سپاہی نقطے ہیں (ہر نقطہ = دو مجاہد) اور نور محض علامت ہے۔';

  @override
  String get ghazwaBadrEndTitle => '17 رمضان کی فتح';

  @override
  String get ghazwaBadrEndNote =>
      'عبیدہ بن حارث رضی اللہ عنہ بھی چودہ شہداء میں شامل ہیں جو جنگ کے بعد زخموں کی تاب نہ لا کر شہید ہوئے۔';

  @override
  String get ghazwaUhudEndTitle => 'ناقابلِ فراموش سبق';

  @override
  String get ghazwaUhudArchersStat => 'تیر انداز جنہوں نے مورچہ چھوڑا';

  @override
  String get ghazwaUhudEndNote =>
      'حکم کی پابندی فتح لاتی ہے اور مخالفت — خواہ مالِ غنیمت کے لیے ہو — پانسہ پلٹ دیتی ہے۔ اُحد صبر و فداکاری کا سبق ہے۔';

  @override
  String get ghazwaKhandaqEndTitle => 'صبر اور تدبیر سے فتح';

  @override
  String get ghazwaKhandaqSiegeStat => 'محاصرے کی راتیں';

  @override
  String get ghazwaKhandaqEndNote =>
      'ایک خندق جو مسلمانوں نے کھودی، صبر جس نے انہیں ثابت قدم رکھا، تدبیر جس نے احزاب کو بکھیر دیا اور آندھی جس نے محاصرہ ختم کر دیا۔';

  @override
  String get ghazwaFathEndTitle => 'فتحِ عظیم';

  @override
  String get ghazwaFathIdolsStat => 'بت توڑے گئے';

  @override
  String get ghazwaFathDaysStat => 'مکہ میں قیام کے دن';

  @override
  String get ghazwaFathEndNote =>
      'وہ تقریباً بغیر جنگ کے مکہ میں داخل ہوئے اور آپ ﷺ نے فرمایا: «جاؤ، تم سب آزاد ہو۔»';

  @override
  String get weeklyShareTooltip => 'تصویر کے طور پر شیئر کریں';

  @override
  String get weeklyEmptyPrompt =>
      'اس ہفتے ابھی کوئی نماز درج نہیں ہوئی۔ ہوم پر اپنے باغ سے شروع کریں 🌱';

  @override
  String get weeklyShareTreeBtn => 'اپنے ہفتے کا درخت شیئر کریں';

  @override
  String get weeklyFridayNote =>
      'ہر جمعہ کی شام آپ کو اپنے ہفتہ وار خلاصے کا نوٹیفکیشن ملتا ہے۔';

  @override
  String get ornamentScreenTitle => 'مہینے کا نقش';

  @override
  String ornamentShareHeader(String month, String year) {
    return '$month $year ہجری کا نقش';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'آپ نے اس ماہ $possible میں سے $prayed نمازیں روشن کیں';
  }

  @override
  String get ornamentDesc =>
      'ہر دائرہ ایک نماز اور ہر پنکھڑی ایک دن ہے۔ جتنی پابندی، اتنی روشنی — ہر ماہ نیا نقش۔ اسے شیئر کریں یا وال پیپر بنائیں۔';

  @override
  String get ornamentShareSaveBtn => 'شیئر / تصویر محفوظ کریں';

  @override
  String get hijriEraSuffix => 'ہجری';
}
