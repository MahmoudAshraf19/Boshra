// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'بشرى';

  @override
  String get onboarding1Title => 'بُشرى… رفيقك في طريق الخير';

  @override
  String get onboarding1Desc =>
      'اجعل يومك أقرب إلى الله، بخطوات بسيطة وعبادات حاضرة معك في كل وقت.';

  @override
  String get onboarding2Title => 'كل ما تحتاجه لعبادتك، في مكان واحد';

  @override
  String get onboarding2Desc =>
      'القرآن، أوقات الصلاة، الأذكار، القبلة، والأدعية… بتجربة بسيطة تساعدك على الاستمرار.';

  @override
  String get onboarding3Title => 'خطوة صغيرة كل يوم… تصنع أثرًا كبيرًا';

  @override
  String get onboarding3Desc =>
      'ابنِ عاداتك الإيمانية، واغتنم لحظات يومك بما يقربك إلى الله.';

  @override
  String get startJourney => 'ابدأ رحلتك';

  @override
  String get next => 'التالي';

  @override
  String get skip => 'تخطي';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navQuran => 'القرآن';

  @override
  String get navAzkar => 'الأذكار';

  @override
  String get navQibla => 'القبلة';

  @override
  String get navRadio => 'الإذاعة';

  @override
  String get navMore => 'المزيد';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'حتى صلاة $prayerName';
  }

  @override
  String get greeting => 'السلام عليكم👋';

  @override
  String get surahs => 'السور';

  @override
  String get juzs => 'الأجزاء';

  @override
  String get prayerSettingsTitle => 'إعدادات الصلاة والأذان';

  @override
  String get prePrayerAlertTitle => 'التنبيه المسبق (قبل الصلاة)';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes دقيقة قبل الأذان';
  }

  @override
  String get enablePrayerAlertsTitle => 'تفعيل التنبيهات للصلوات';

  @override
  String get fajr => 'الفجر';

  @override
  String get dhuhr => 'الظهر';

  @override
  String get asr => 'العصر';

  @override
  String get maghrib => 'المغرب';

  @override
  String get isha => 'العشاء';

  @override
  String get ayahOfTheDay => 'آية اليوم';

  @override
  String get listen => 'استماع';

  @override
  String get tafseer => 'تفسير';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return 'سورة $surahName • الآية $verseNumber';
  }

  @override
  String get dailyWird => 'أكمل وردك اليومي';

  @override
  String get morningAzkar => 'أذكار الصباح';

  @override
  String get eveningAzkar => 'أذكار المساء';

  @override
  String get continueReading => 'متابعة';

  @override
  String get morningAzkarNotificationTitle => 'أذكار الصباح 🌅';

  @override
  String get morningAzkarNotificationBody => 'ابدأ يومك بذكر الله وتوفيقه';

  @override
  String get eveningAzkarNotificationTitle => 'أذكار المساء 🌙';

  @override
  String get eveningAzkarNotificationBody => 'اختم يومك بذكر الله وطمأنينة';

  @override
  String get quickAccess => 'الوصول السريع';

  @override
  String get qibla => 'القبلة';

  @override
  String get recitation => 'التلاوة';

  @override
  String get quran => 'القرآن';

  @override
  String get quranRadio => 'إذاعة القرآن';

  @override
  String get azkar => 'الأذكار';

  @override
  String get continueReadingCardTitle => 'متابعة القراءة';

  @override
  String surahName(String surahName) {
    return 'سورة $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'الآية $number';
  }

  @override
  String get selectedRecitationTitle => 'تلاوة مختارة';

  @override
  String get live => 'Live';

  @override
  String get quranScreenTitle => 'القرآن الكريم';

  @override
  String get startQuranJourney => 'ابدأ رحلتك مع القرآن';

  @override
  String get openSurahAndRead => 'افتح سورة وابدأ القراءة';

  @override
  String get browseSurahs => 'تصفح السور';

  @override
  String get searchSurah => 'البحث عن سورة...';

  @override
  String get tabSurahs => 'السور';

  @override
  String get tabJuzs => 'الأجزاء';

  @override
  String get tabHizbs => 'الأحزاب';

  @override
  String get meccan => 'مكية';

  @override
  String get medinan => 'مدنية';

  @override
  String ayahsCount(Object count) {
    return '$count آيات';
  }

  @override
  String get tafsirOption => 'تفسير';

  @override
  String get recitationOption => 'تلاوة';

  @override
  String get downloadOption => 'تنزيل';

  @override
  String get shareOption => 'مشاركة';

  @override
  String get infoOption => 'معلومات';

  @override
  String get copyOption => 'نسخ';

  @override
  String get copiedSuccessfully => 'تم نسخ الآية للحافظة';

  @override
  String get azkarScreenTitle => 'أذكار';

  @override
  String get azkarScreenSubtitle => 'قرب من الله... في كل لحظة';

  @override
  String get azkarCategoryMorning => 'أذكار الصباح';

  @override
  String get azkarCategoryMorningSub => 'أذكار و أذكار الصباح';

  @override
  String get azkarCategoryEvening => 'أذكار المساء';

  @override
  String get azkarCategoryEveningSub => 'أذكار و أذكار المساء';

  @override
  String get azkarCategoryPrayer => 'بعد الصلاة';

  @override
  String get azkarCategoryPrayerSub => 'أذكار بعد الصلاة';

  @override
  String get azkarCategorySleep => 'أذكار النوم';

  @override
  String get azkarCategorySleepSub => 'أذكار قبل النوم';

  @override
  String get azkarCategoryProtection => 'أذكار الحماية';

  @override
  String get azkarCategoryProtectionSub => 'أذكار للحماية والطمأنينة';

  @override
  String get azkarCategoryDaily => 'أذكار يومية';

  @override
  String get azkarCategoryDailySub => 'أذكار متنوعة لليوم';

  @override
  String get azkarAllCategories => 'كل الأقسام';

  @override
  String get quranMessageNotificationTitle => 'رسالة من القرآن 🌿';

  @override
  String get saveBookmark => 'حفظ العلامة';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'تم حفظ العلامة عند سورة $surahName آية $ayahNumber';
  }

  @override
  String get qiblaDirection => 'اتجاه القبلة';

  @override
  String get qiblaAccurate => 'القبلة صحيحة';

  @override
  String get youAreFacingQibla => 'أنت متجه الآن إلى قبلة المسلمين';

  @override
  String get qiblaCalibration => 'معايرة القبلة';

  @override
  String get qiblaCalibrationDesc =>
      'يرجى تحريك الهاتف ببطء في شكل رقم 8 حتى تتم معايرة البوصلة';

  @override
  String get findingLocation => 'تحديد الموقع...';

  @override
  String get locationPermissionError =>
      'تعذر الوصول للموقع. يرجى تفعيل الـ GPS.';

  @override
  String get locationPermissionTitle => 'السماح بالوصول للموقع';

  @override
  String get locationPermissionDesc =>
      'نحتاج إلى موقعك الجغرافي لنتمكن من حساب اتجاه القبلة بدقة متناهية بناءً على مكانك الحالي.';

  @override
  String get preciseQibla => 'قبلة دقيقة';

  @override
  String get exactLocation => 'موقعك الفعلي';

  @override
  String get alwaysUpToDate => 'تحديث مستمر';

  @override
  String get allowLocationBtn => 'السماح بالوصول للموقع';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get startupLocationTitle => 'السماح بالوصول للموقع';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'نحتاج إلى موقعك الجغرافي لتحديد مواقيت الصلاة واتجاه القبلة بدقة فائقة.\n\nإذا لم تسمح بذلك، سنستخدم آخر موقع محفوظ لك وهو: $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'نحن بحاجة إلى موقعك لتحديد مواقيت الصلاة واتجاه القبلة بدقة.\n\nإذا اخترت عدم السماح، سنستخدم الموقع الافتراضي: مكة المكرمة، المملكة العربية السعودية.';

  @override
  String get moreScreenTitle => 'المزيد';

  @override
  String get generalSettings => 'الإعدادات العامة';

  @override
  String get appearance => 'المظهر';

  @override
  String get systemDefault => 'النظام الافتراضي';

  @override
  String get appLanguage => 'لغة التطبيق';

  @override
  String get alertsSettings => 'الإشعارات';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get adhanAndReminders => 'الأذان وتنبيهات الصلاة';

  @override
  String get dataAndStorage => 'البيانات والتخزين';

  @override
  String get storage => 'التخزين والتحميلات';

  @override
  String get storageDesc => 'إدارة السور المحملة';

  @override
  String get infoAndSupport => 'معلومات إضافية';

  @override
  String get privacyAndPermissions => 'الخصوصية والصلاحيات';

  @override
  String get aboutBoshra => 'عن تطبيق بشرى';

  @override
  String get downloadedOption => 'تم التحميل';

  @override
  String get totalUsed => 'المساحة المستخدمة';

  @override
  String get systemApp => 'نظام التطبيق';

  @override
  String get downloadedSurahs => 'السور المحملة';

  @override
  String get cache => 'الذاكرة المؤقتة';

  @override
  String get manageDownloads => 'إدارة التحميلات';

  @override
  String get clearCache => 'مسح الذاكرة المؤقتة';

  @override
  String get clearAllDownloads => 'مسح جميع التحميلات';

  @override
  String get clearWarning =>
      'هذا الإجراء سيقوم بحذف جميع الملفات المحملة ولا يمكن التراجع عنه.';

  @override
  String get notEnoughSpace =>
      'لا توجد مساحة تخزين كافية (تم الوصول للحد الأقصى 3 جيجا).';

  @override
  String get clearCacheWarning =>
      'هل أنت متأكد؟ سيؤدي ذلك إلى مسح بعض البيانات المؤقتة مثل موقعك الجغرافي.';

  @override
  String get clearAllData => 'مسح كل بيانات التطبيق';

  @override
  String get clearDataWarning =>
      'هل أنت متأكد؟ سيؤدي ذلك إلى مسح جميع البيانات والإعدادات والتحميلات، وسيعود التطبيق لشكله الأول كأنك قمت بتنزيله للتو.';

  @override
  String get yesClear => 'نعم، مسح';

  @override
  String get cancel => 'إلغاء';

  @override
  String get yourPrivacyMatters => 'خصوصيتك تهمنا.';

  @override
  String get privacyRequestsDesc =>
      'يطلب بشرى فقط الأذونات اللازمة لتوفير ميزاته.';

  @override
  String get permissions => 'الأذونات';

  @override
  String get locationPermDesc =>
      'يُستخدم لحساب مواقيت الصلاة بدقة وتحديد اتجاه القبلة بناءً على موقعك.';

  @override
  String get statusAllowed => 'مسموح';

  @override
  String get statusDenied => 'مرفوض';

  @override
  String get notificationsPermDesc =>
      'تُستخدم لإرسال مواقيت الصلاة وتنبيهات الأذان وتذكيرات الأذكار.';

  @override
  String get yourData => 'بياناتك';

  @override
  String get yourDataDesc1 => 'لا يحتاج بشرى إلى إنشاء حساب أو تسجيل الدخول.';

  @override
  String get yourDataDesc2 =>
      'قد يتم حفظ تفضيلاتك والمحتوى الذي تم تنزيله وإعدادات التطبيق محليًا على جهازك لتوفير ميزات التطبيق.';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get privacyPolicyDesc =>
      'تعرّف على كيفية جمع المعلومات واستخدامها وتخزينها وحمايتها في بشرى.';

  @override
  String get termsAndConditions => 'الشروط والأحكام';

  @override
  String get termsDesc => 'اطلع على الشروط المنظمة لاستخدامك لتطبيق بشرى.';

  @override
  String get dataAndPrivacy => 'البيانات والخصوصية';

  @override
  String get dataPrivacyDesc =>
      'تعرّف على المعلومات التي تتم معالجتها في بشرى وخيارات الخصوصية المتاحة لك.';

  @override
  String get permissionManagement => 'إدارة الأذونات';

  @override
  String get manageLocationPerm => 'إدارة إذن الموقع';

  @override
  String get manageLocationDesc =>
      'افتح إعدادات الجهاز لتغيير صلاحية الوصول إلى الموقع.';

  @override
  String get manageNotificationsPerm => 'إدارة إذن الإشعارات';

  @override
  String get manageNotificationsDesc =>
      'افتح إعدادات الجهاز لتغيير صلاحية الإشعارات.';

  @override
  String get localData => 'البيانات المحلية';

  @override
  String get clearLocalDataDesc =>
      'حذف بيانات بشرى المخزنة محليًا على هذا الجهاز.';

  @override
  String get clearDownloadsDesc =>
      'حذف التلاوات والمحتوى الآخر الذي تم تنزيله للاستخدام دون اتصال.';

  @override
  String get privacyNote => 'ملاحظة الخصوصية';

  @override
  String get privacyNoteDesc =>
      'يستخدم بشرى الموقع فقط للميزات التي تحتاج إليه، مثل مواقيت الصلاة واتجاه القبلة.';

  @override
  String get boshraTagline => 'رفيقك اليومي للقرآن والصلاة والذكر.';

  @override
  String get boshraAboutDesc =>
      'بشرى تطبيق إسلامي صُمم ليجعل عبادتك اليومية أسهل وأكثر هدوءًا وسهولة في الوصول.';

  @override
  String get whatYouCanDo => 'ماذا يمكنك أن تفعل مع بشرى؟';

  @override
  String get quranDesc => 'اقرأ القرآن الكريم بتجربة قراءة مريحة وواضحة.';

  @override
  String get quranRecitation => 'تلاوة القرآن';

  @override
  String get quranRecitationDesc =>
      'استمع إلى تلاوات القرآن الكريم بصوت القارئ المفضل لديك.';

  @override
  String get azkarDesc =>
      'حافظ على أذكارك اليومية بطريقة منظمة وسهلة الاستخدام.';

  @override
  String get prayerTimesDesc => 'احصل على مواقيت صلاة دقيقة بناءً على موقعك.';

  @override
  String get qiblaDesc => 'حدد اتجاه الكعبة باستخدام موقع جهازك والبوصلة.';

  @override
  String get reminders => 'التذكيرات';

  @override
  String get remindersDesc =>
      'استقبل التذكيرات في الوقت المناسب لتبقى قريبًا من عبادتك طوال اليوم.';

  @override
  String get appInfo => 'معلومات التطبيق';

  @override
  String get version => 'الإصدار';

  @override
  String get buildNumber => 'رقم البناء';

  @override
  String get moreOptions => 'المزيد';

  @override
  String get rateBoshra => 'قيّم بشرى';

  @override
  String get rateBoshraDesc => 'ادعم بشرى من خلال ترك تقييمك.';

  @override
  String get shareBoshra => 'شارك بشرى';

  @override
  String get shareBoshraDesc => 'شارك بشرى مع العائلة والأصدقاء.';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get contactUsDesc => 'تواصل مع Mahmoud Ashraf.';

  @override
  String get openSourceLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get openSourceDesc =>
      'اطلع على تراخيص البرمجيات مفتوحة المصدر المستخدمة في بشرى.';

  @override
  String get madeWithCare =>
      'صُمم بعناية لكل من يبحث عن علاقة أقرب بالقرآن والذكر.';

  @override
  String get locationText => 'الموقع';

  @override
  String get privacyPolicyText => 'سياسة الخصوصية';

  @override
  String get clearLocalDataText => 'مسح البيانات المحلية';

  @override
  String get prayerTimesText => 'مواقيت الصلاة';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeLightDesc => 'واجهة بيضاء دافئة ونظيفة';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeDarkDesc => 'واجهة ليلية مريحة للعين';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeSystemDesc => 'متابعة إعدادات الجهاز';

  @override
  String get soundType => 'نوع الإشعار';

  @override
  String get soundSilent => 'صامت (بدون صوت)';

  @override
  String get soundShort => 'تنبيه قصير';

  @override
  String get soundAdhan => 'أذان كامل';

  @override
  String get prePrayerAlertDesc => 'نبهني قبل الأذان بـ';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'حان الآن موعد صلاة $prayerName';
  }

  @override
  String get prayerNotifBody => 'حيّ على الصلاة';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return 'صلاة $prayerName قريبًا';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'باقي $minutes دقيقة على الأذان';
  }

  @override
  String get notifDisabledTitle => 'الإشعارات متوقفة';

  @override
  String get notifDisabledDesc =>
      'فعّل الإشعارات ليصلك الأذان والتذكيرات في وقتها.';

  @override
  String get exactAlarmTitle => 'التنبيهات الدقيقة متوقفة';

  @override
  String get exactAlarmDesc =>
      'اسمح بـ «المنبهات والتذكيرات» حتى يصل الأذان في وقته بالضبط.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get errorGeneric => 'حدث خطأ غير متوقع. حاول مرة أخرى.';

  @override
  String get errorNoInternet =>
      'لا يوجد اتصال بالإنترنت. تحقق من الاتصال وحاول مجددًا.';

  @override
  String get errorLoadFailed => 'تعذّر تحميل المحتوى.';

  @override
  String get downloadingProgress => 'جارٍ التحميل...';

  @override
  String get downloadSuccess => 'تم التحميل بنجاح';

  @override
  String get downloadFailed => 'فشل التحميل. حاول مرة أخرى.';

  @override
  String get shareFailed => 'تعذّر إنشاء الصورة. حاول مرة أخرى.';

  @override
  String get audioLoadFailed => 'تعذّر تشغيل الصوت. تحقق من الاتصال.';

  @override
  String get radioLoadFailed => 'تعذّر جلب الإذاعات';

  @override
  String get continueReadingBtn => 'متابعة القراءة';

  @override
  String get permSetupTitle => 'لا تفوّت أي صلاة';

  @override
  String get permSetupSubtitle =>
      'اسمح ببعض الأذونات مرة واحدة ليصلك الأذان والتذكيرات في وقتها بالضبط، حتى لو كان التطبيق مغلقًا.';

  @override
  String get permNotifTitle => 'الإشعارات';

  @override
  String get permNotifDesc =>
      'لعرض الأذان وتذكيرات الصلاة والأذكار ورسائل القرآن.';

  @override
  String get permExactTitle => 'المنبهات والتذكيرات';

  @override
  String get permExactDesc =>
      'يسمح لأندرويد بإطلاق الأذان في الدقيقة المحددة بالضبط.';

  @override
  String get permBatteryTitle => 'بطارية غير مقيّدة';

  @override
  String get permBatteryDesc =>
      'يمنع النظام من إيقاف التطبيق وإسقاط الإشعارات لتوفير الطاقة.';

  @override
  String get permAutostartTitle => 'التشغيل التلقائي والخلفية';

  @override
  String permAutostartDesc(String brand) {
    return 'هاتفك ($brand) قد يمنع التطبيقات في الخلفية. اسمح لبشرى بالتشغيل التلقائي والعمل في الخلفية.';
  }

  @override
  String get permChannelsTitle => 'أقسام الإشعارات والصوت';

  @override
  String get permChannelsDesc =>
      'بعض أقسام الإشعارات متوقفة. فعّلها لتسمع الأذان.';

  @override
  String get permAllowAll => 'السماح بالكل';

  @override
  String get permAllow => 'سماح';

  @override
  String get permGranted => 'تم السماح';

  @override
  String get permContinue => 'متابعة';

  @override
  String get permLater => 'لاحقًا';

  @override
  String get permAllSet => 'كل شيء جاهز! ستصلك الإشعارات بشكل موثوق.';

  @override
  String get permMissingNote =>
      'بعض الأذونات ما زالت متوقفة، وقد تتأخر الإشعارات أو لا تصل.';

  @override
  String get permFix => 'إصلاح الآن';

  @override
  String get adhanStopAction => 'إيقاف الأذان';

  @override
  String get adhanBannerTitle => 'شريط الأذان العلوي';

  @override
  String get adhanBannerDesc =>
      'يظهر أعلى الشاشة وعلى شاشة القفل وقت الأذان، مع زر لإيقافه.';

  @override
  String get adhanBannerPreview => 'معاينة الشريط';

  @override
  String get adhanBannerVerse =>
      '﴿ إِنَّ الصَّلَاةَ كَانَتْ عَلَى الْمُؤْمِنِينَ كِتَابًا مَّوْقُوتًا ﴾';

  @override
  String get notifSettingsTitle => 'الإشعارات والأذان';

  @override
  String get modeSilent => 'صامت';

  @override
  String get modeShort => 'تنبيه قصير';

  @override
  String get modeAdhan => 'أذان كامل';

  @override
  String get modeSilentDesc => 'إشعار بدون صوت';

  @override
  String get modeShortDesc => 'صوت إشعار عادي';

  @override
  String get modeAdhanDesc => 'الأذان كاملاً مع زر إيقاف';

  @override
  String minutesShort(int minutes) {
    return '$minutes د';
  }

  @override
  String get remindersSection => 'التذكيرات اليومية';

  @override
  String afterFajrDesc(int minutes) {
    return 'بعد الفجر بـ $minutes دقيقة';
  }

  @override
  String afterAsrDesc(int minutes) {
    return 'بعد العصر بـ $minutes دقيقة (قبل الغروب)';
  }

  @override
  String get ayahReminderTitle => 'آية اليوم';

  @override
  String get ayahReminderDesc => 'آية جديدة كل يوم في الوقت الذي تختاره';

  @override
  String get reminderTime => 'الوقت';

  @override
  String get muadhinTitle => 'المؤذن';

  @override
  String get atAdhanTime => 'مع الأذان مباشرة';

  @override
  String get advancedSection => 'الدقة والحساب';

  @override
  String get calcMethodTitle => 'طريقة حساب المواقيت';

  @override
  String get calcMethodAuto => 'تلقائي (حسب موقعك)';

  @override
  String get asrSchoolTitle => 'حساب العصر';

  @override
  String get asrStandard => 'الجمهور (الشافعي والمالكي والحنبلي)';

  @override
  String get asrHanafi => 'الحنفي';

  @override
  String get adjustTimesTitle => 'ضبط دقيق للمواقيت (بالدقائق)';

  @override
  String get testAdhanButton => 'جرّب الأذان الآن';

  @override
  String get locationFallbackWarning =>
      'تعذّر تحديد موقعك، فالمواقيت محسوبة لمكة المكرمة. فعّل الموقع للحصول على مواقيت دقيقة.';

  @override
  String get sadaqaJariyaTitle => 'صدقة جارية';

  @override
  String get sadaqaHadith =>
      '«مَنْ دَلَّ عَلَى خَيْرٍ فَلَهُ مِثْلُ أَجْرِ فَاعِلِهِ»';

  @override
  String get narratedByMuslim => 'رواه مسلم';

  @override
  String get yourInviteCode => 'كود الدعوة الخاص بك';

  @override
  String get codeCopied => 'تم نسخ الكود';

  @override
  String get shareAppButton => 'شارك التطبيق';

  @override
  String get shareViaWhatsApp => 'مشاركة عبر واتساب';

  @override
  String get startFirstShare => 'ابدأ أول مشاركة لك 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'شاركت التطبيق $count مرة — تقبّل الله منك';
  }

  @override
  String get haveFriendCode => 'عندك كود دعوة من صديق؟';

  @override
  String recordedInviteFrom(Object code) {
    return 'تم تسجيل دعوة $code — جزاه الله خيرًا';
  }

  @override
  String get invalidInviteCode => 'الكود غير صحيح (مثال: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'ده كودك أنت 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'حمّلت تطبيق «بُشرى» للأذان والقرآن والأذكار وأنصحك به 🌙\nانشره صدقة جارية — «مَنْ دَلَّ عَلَى خَيْرٍ فَلَهُ مِثْلُ أَجْرِ فَاعِلِهِ»\n\n$link\nكود الدعوة: $code';
  }

  @override
  String get diagTitle => 'هل الأذان هيشتغل؟';

  @override
  String get diagAllGood => 'كل شيء سليم — الأذان هيشتغل في وقته إن شاء الله';

  @override
  String diagCanImprove(Object count) {
    return 'الأذان غالبًا هيشتغل، لكن في $count نقطة تحسين';
  }

  @override
  String diagProblemsFound(Object count) {
    return 'في $count مشكلة ممكن تمنع الأذان — صلّحها بالأزرار تحت';
  }

  @override
  String get diagFix => 'إصلاح';

  @override
  String get diagTestAdhanNow => 'تجربة الأذان الآن';

  @override
  String get diagReschedule => 'إعادة الجدولة';

  @override
  String get diagRecentEvents => 'آخر الأحداث';

  @override
  String get diagNoEvents => 'لا توجد أحداث بعد';

  @override
  String get diagCopyReport => 'نسخ تقرير للدعم الفني';

  @override
  String get diagReportCopied => 'تم نسخ تقرير الدعم — الصقه في واتساب';

  @override
  String get diagNotifications => 'الإشعارات';

  @override
  String get diagNotifEnabled => 'مفعّلة';

  @override
  String get diagNotifBlocked => 'مقفولة — الأذان مش هيظهر';

  @override
  String get diagEnable => 'تفعيل';

  @override
  String get diagChannels => 'قنوات الإشعار';

  @override
  String get diagChannelsAllEnabled => 'كلها شغالة';

  @override
  String get diagChannelMuted => 'في قناة مكتومة من إعدادات الموبايل';

  @override
  String get diagOpenSettings => 'فتح الإعدادات';

  @override
  String get diagExactAlarms => 'المنبّهات الدقيقة';

  @override
  String get diagExactAlarmsAllowed => 'مسموحة — الأذان في الثانية المضبوطة';

  @override
  String get diagExactAlarmsNotAllowed => 'غير مسموحة — الأذان ممكن يتأخر';

  @override
  String get diagAllow => 'السماح';

  @override
  String get diagBattery => 'تحسين البطارية';

  @override
  String get diagBatteryExempt => 'التطبيق مستثنى';

  @override
  String get diagBatteryMayKill => 'النظام ممكن يوقف التطبيق في الخلفية';

  @override
  String get diagExempt => 'استثناء';

  @override
  String get diagPrayerMode => 'وضع الصلاة';

  @override
  String get diagPrayerModeFullSilence =>
      'الكتم الكامل جاهز (عدم الإزعاج مسموح)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'بدون صلاحية «عدم الإزعاج» هنكتفي بوضع الاهتزاز';

  @override
  String get diagGrantPermission => 'منح الصلاحية';

  @override
  String get diagAutostart => 'التشغيل التلقائي';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'تم ضبطه ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return 'جهاز $brand بيقفل التطبيقات — فعّل التشغيل التلقائي';
  }

  @override
  String get diagOpen => 'فتح';

  @override
  String get diagLocation => 'الموقع';

  @override
  String diagLocationManual(Object city) {
    return 'مدينة مختارة يدويًا: $city';
  }

  @override
  String get diagLocationApprox => 'تقريبي';

  @override
  String get diagLocationUnknown => 'مش متحدد — بنستخدم مدينة افتراضية';

  @override
  String get diagLocationGpsOff => 'خدمة الموقع (GPS) مقفولة';

  @override
  String get diagLocationDenied => 'إذن الموقع مرفوض';

  @override
  String get diagLocationPermanentlyDenied =>
      'إذن الموقع مرفوض نهائيًا — افتحه من الإعدادات';

  @override
  String get diagLocationNoFix =>
      'الجهاز ما قدرش يحدد موقعك (إشارة ضعيفة / دقة الموقع مقفولة)';

  @override
  String get diagLocationMock => 'في موقع وهمي مفعّل على الجهاز — بنتجاهله';

  @override
  String get diagLocationTzMismatch =>
      'الموقع متعارض مع المنطقة الزمنية للجهاز (موقع وهمي؟)';

  @override
  String get diagFixLocation => 'تحديد دقيق';

  @override
  String get diagSetLocation => 'تحديد';

  @override
  String get diagLastScheduling => 'آخر جدولة';

  @override
  String get diagNeverScheduled => 'لسه ما اتجدولش';

  @override
  String get diagScheduleNow => 'جدولة الآن';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count تنبيه';
  }

  @override
  String get diagScheduleIncomplete => 'ناقصة (اتحسب أوفلاين)';

  @override
  String get diagScheduleError => 'حصل خطأ';

  @override
  String get diagNextAdhan => 'الأذان القادم';

  @override
  String get diagAllPrayersSilent =>
      'كل الصلوات مضبوطة على إشعار قصير/صامت (مش أذان كامل)';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count أذان مجدول في النظام';
  }

  @override
  String get diagNoAdhanArmed => 'مفيش أذان مجدول في المنبّه! اضغط جدولة';

  @override
  String get diagOfflineMode => 'الوضع الأوفلاين';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count أشهر محفوظة — يشتغل بدون إنترنت';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'محفوظ $count شهر فقط (هيتكمّل تلقائيًا مع الإنترنت)';
  }

  @override
  String get diagInternet => 'الإنترنت';

  @override
  String get diagInternetConnected => 'متصل بخادم المواعيد';

  @override
  String get diagInternetUnavailable =>
      'غير متاح الآن — مش مشكلة، المواعيد المحفوظة تكفي';

  @override
  String get diagTestAdhanTitle => 'تجربة الأذان';

  @override
  String get diagTestAdhanBody => 'لو سمعت الأذان يبقى كل حاجة تمام';

  @override
  String get diagStop => 'إيقاف';

  @override
  String get diagAgoJustNow => 'الآن';

  @override
  String diagAgoMinutes(Object m) {
    return 'من $m دقيقة';
  }

  @override
  String diagAgoHours(Object h) {
    return 'من $h ساعة';
  }

  @override
  String diagAgoDays(Object d) {
    return 'من $d يوم';
  }

  @override
  String get zakatCalculatorTitle => 'حاسبة الزكاة';

  @override
  String get zakatCurrency => 'العملة';

  @override
  String get zakatTodayPricesGram => 'أسعار اليوم (للجرام)';

  @override
  String get zakatRefresh => 'تحديث';

  @override
  String get zakatEditManually => 'تعديل يدوي';

  @override
  String get zakatCouldNotLoadPrices =>
      'تعذّر جلب الأسعار (لا إنترنت). اضغط ✏️ لإدخال سعر الجرام يدويًا.';

  @override
  String get zakatGold24 => 'ذهب عيار 24';

  @override
  String get zakatGold21 => 'ذهب عيار 21';

  @override
  String get zakatGold18 => 'ذهب عيار 18';

  @override
  String get zakatSilver => 'فضة';

  @override
  String get zakatGram => 'جرام';

  @override
  String get zakatUsingManualPrices => '✏️ تستخدم أسعارك اليدوية';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'سعر عالمي × سعر الصرف — محدّث $date';
  }

  @override
  String get zakatPriceOld => ' (قديم)';

  @override
  String get zakatNisab => 'النصاب';

  @override
  String get zakatGoldNisab => 'ذهب (85 جم)';

  @override
  String get zakatSilverNisab => 'فضة (595 جم)';

  @override
  String get zakatNisabExplanation =>
      'اعتمد النصاب الذي تفتي به الجهة التي تثق بها (دار الإفتاء في بلدك). نصاب الفضة أقل قيمة فيشمل عددًا أكبر من الناس.';

  @override
  String get zakatYourWealth => 'أموالك';

  @override
  String get zakatCashSavings => 'النقد والمدخرات والحسابات البنكية';

  @override
  String get zakatSharesInvestments => 'أسهم واستثمارات وصناديق';

  @override
  String get zakatTradeGoods => 'بضاعة تجارة (بسعر السوق)';

  @override
  String get zakatMoneyOwedToYou => 'ديون لك مضمونة السداد';

  @override
  String get zakatDebtsDue => 'ديون عليك مستحقة الآن (تُخصم)';

  @override
  String get zakatJewelleryNote =>
      'اختلف العلماء في زكاة الحلي المستعمل للزينة؛ الحاسبة تحسبه، فإن كان رأي من تقلّده عدم الزكاة فيه فاترك خانات الذهب فارغة.';

  @override
  String get zakatTotalZakatableWealth => 'إجمالي المال الخاضع للزكاة';

  @override
  String get zakatEnterPriceForNisab => 'أدخل سعر الذهب/الفضة لحساب النصاب';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'النصاب: $amount $cur';
  }

  @override
  String get zakatDue25 => 'الزكاة الواجبة (2.5%)';

  @override
  String get zakatHawlCondition =>
      'بشرط أن يمرّ على مالك حَوْل كامل (سنة هجرية).';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'لم يبلغ مالك النصاب (ينقصك $amount $cur) فلا زكاة عليك الآن.';
  }

  @override
  String get zakatCopyResult => 'نسخ النتيجة';

  @override
  String get zakatResultCopied => 'تم نسخ النتيجة';

  @override
  String get zakatYearlyReminder => 'تذكير سنوي بالزكاة';

  @override
  String get zakatReminderExplanation =>
      'اختر تاريخ ما بلغ مالك النصاب، وسنذكّرك قبل تمام الحول بأسبوع ويوم تمامه كل عام (سنة قمرية تقريبية 354 يومًا).';

  @override
  String get zakatSetDate => 'تحديد التاريخ';

  @override
  String zakatNextDue(Object date) {
    return 'الحَوْل القادم: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'تنبيه: الحاسبة للإرشاد العام. للحالات الخاصة (أسهم، شركات، ديون، عقارات للتجارة…) راجع أهل العلم في بلدك.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'أسعار محلية يدوية ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'سعر جرام السوق عندك قد يختلف عن السعر العالمي (علاوة الصاغة وفرق سعر الصرف). اكتب سعر الجرام من محلات الصاغة لو حبيت. اتركه فارغًا لاستخدام السعر التلقائي.';

  @override
  String get zakatGold24PerGram => 'جرام الذهب عيار 24';

  @override
  String get zakatSilverPerGram => 'جرام الفضة';

  @override
  String get zakatPickHawlHelp => 'تاريخ ما بلغ مالك النصاب';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'زكاة المال — بُشرى\nإجمالي المال الخاضع للزكاة: $total $cur\nالنصاب ($nisabType): $nisabVal $cur\nالزكاة الواجبة (2.5%): $due $cur';
  }

  @override
  String get trackerTitle => 'متتبّع الصلوات';

  @override
  String get trackerTimeNotStarted => 'لسه ما دخلش وقتها 🌙';

  @override
  String get trackerLearningHabits => '🧠 بنتعرّف على أنماطك';

  @override
  String get trackerLearningDesc =>
      'سجّل صلواتك 5 أيام على الأقل، وهنقترح عليك تحسينات تناسبك أنت (كل التحليل على جهازك فقط).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 الفجر بيفوتك: $missed من آخر $days يوم';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'تذكير النوم المبكر شغال الساعة $time كل ليلة. الله يعينك 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'أغلب اللي بيفوّتوا الفجر بيكون السبب السهر. تحب نذكّرك كل ليلة تنام بدري؟';

  @override
  String trackerTurnOnTime(Object time) {
    return 'فعّل ($time)';
  }

  @override
  String get trackerNotNow => 'مش دلوقتي';

  @override
  String get trackerChangeTime => 'غيّر الوقت';

  @override
  String get trackerTurnOff => 'إيقاف';

  @override
  String get trackerPickAnotherTime => 'اختر وقتًا آخر';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer غالبًا في آخر وقتها';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'خلّينا التذكير اللطيف لـ $prayer يجيلك أبكر من المعتاد (منتصف الوقت بدل آخره).';
  }

  @override
  String get trackerGreatConsistency => '✨ مواظبتك ممتازة';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 أضعف صلواتك: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping => 'مفيش صلاة بتفوتك بشكل متكرر. استمر!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'فاتتك $missed مرات في آخر $days يوم. التذكير اللطيف بيساعدك عليها.';
  }

  @override
  String get trackerTurnOffNudge => 'إيقاف التذكير اللطيف';

  @override
  String get trackerTurnOnNudge => 'تفعيل التذكير اللطيف';

  @override
  String get trackerStopLearning => 'إيقاف تعلّم أنماطي';

  @override
  String get trackerStartLearning => 'تفعيل تعلّم أنماطي';

  @override
  String get trackerStartStreakToday => 'ابدأ سلسلتك اليوم';

  @override
  String trackerStreakDays(Object count) {
    return '$count أيام متتالية بكل الصلوات';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'أفضل سلسلة: $best — هذا الأسبوع: $pct%';
  }

  @override
  String get trackerToday => 'اليوم';

  @override
  String get trackerYesterday => 'أمس';

  @override
  String get trackerYourGarden => 'حديقتك 🌳';

  @override
  String get trackerGardenDesc =>
      'كل صلاة ليها شجرة بتكبر مع كل يوم تواظب فيه عليها';

  @override
  String get trackerDayUnit => 'يوم';

  @override
  String get trackerTodayPrayers => 'صلوات اليوم';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'صلوات $date';
  }

  @override
  String get trackerPrayedMark => 'صلّيت ✓';

  @override
  String get trackerNotMarked => 'لم تُسجَّل';

  @override
  String get trackerThisWeek => 'إحصائيات الأسبوع';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'إجمالي ما سجّلته: $count صلاة';
  }

  @override
  String get gardenTitle => 'حديقتي';

  @override
  String get gardenHomeCardTitle => 'حديقة صلواتك 🌳';

  @override
  String get gardenEnterFull => 'ادخل حديقتك الكاملة 🌿';

  @override
  String get gardenTooEarlySeed => 'لسه بدري… البذرة بتستنّاك 🌱';

  @override
  String get gardenChooseMonth => 'اختر الشهر';

  @override
  String get gardenOf => 'حديقة';

  @override
  String get gardenHijriSuffix => 'هـ';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count أيام كاملة';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'أفضل سلسلة $count';
  }

  @override
  String get gardenBlessedForest => 'غابة مباركة';

  @override
  String gardenWeekNumber(Object num) {
    return 'الأسبوع $num';
  }

  @override
  String get gardenMsgFlourishing => 'ما شاء الله! حديقة عامرة مباركة 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing => 'حديقتك جميلة — كمّل وهتبقى غابة 🌿';

  @override
  String get gardenMsgWaterToday => 'كل صلاة بتسقي شجرة. ابدأ من النهارده 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'الحديقة مستنياك… أول صلاة تزرع أول شجرة 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'صلّيتها ✓ الساعة $time';
  }

  @override
  String get plantStatusPrayed => 'صلّيتها ✓';

  @override
  String get plantStatusPending => 'وقتها دخل ولسه ما سجّلتهاش 💧';

  @override
  String get plantStatusMissed => 'لم تُسجَّل — الشجرة محتاجة سقاية';

  @override
  String get plantStatusUpcoming => 'لسه وقتها ما جاش 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'شجرة مثمرة! $streak يوم متواصل على $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return 'أسبوع فأكثر — $streak يوم متواصل على $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'اليوم رقم $streak من مواظبتك على $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'كل صلاة بتكبّر الشجرة — مواظبتك هي مياهها 💧';

  @override
  String get plantUndo => 'إلغاء التسجيل';

  @override
  String get plantWaterAction => 'سجّلتها — اسقِ الشجرة 💧';

  @override
  String get plantStageSeed => 'بذرة';

  @override
  String get plantStageSprout => 'برعم';

  @override
  String get plantStageSapling => 'شتلة';

  @override
  String get plantStageYoungTree => 'شجرة صغيرة';

  @override
  String get plantStageTree => 'شجرة';

  @override
  String get plantStageFruitTree => 'شجرة مثمرة';

  @override
  String get treeCherryBlossom => 'شجرة الكرز';

  @override
  String get treeDatePalm => 'النخلة';

  @override
  String get treeOrangeTree => 'شجرة البرتقال';

  @override
  String get treePomegranate => 'شجرة الرمان';

  @override
  String get treeCypress => 'السروة';

  @override
  String get weeklySummaryTitle => 'ملخّصك الأسبوعي';

  @override
  String get weeklyShareAsImage => 'مشاركة كصورة';

  @override
  String get weeklyNoPrayersLogged =>
      'لسه ما سجّلتش صلوات هذا الأسبوع. ابدأ من «حديقة صلواتك» في الرئيسية 🌱';

  @override
  String get weeklyShareYourTree => 'شارك شجرة أسبوعك';

  @override
  String get weeklyNotificationHint =>
      'كل جمعة بعد العشاء بيجيلك إشعار بملخّص أسبوعك. تقدر تشاركه صدقة جارية لتشجيع غيرك.';

  @override
  String get weeklyImageError => 'تعذّر إنشاء الصورة، حاول مرة أخرى';

  @override
  String get weeklyCardTitle => 'ملخّصي الأسبوعي';

  @override
  String get weeklyCardTreeSubtitle => 'شجرة صلواتي هذا الأسبوع 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct% من صلواتي في وقتها بإذن الله';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'أفضل صلاة: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'أضعفها: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 $count أيام متتالية بكل الصلوات';
  }

  @override
  String get weeklyCardAppBranding => 'تطبيق بُشرى — الأذان والأذكار والقرآن';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'صليت $total من $max';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'أفضل صلاة عندك: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'وأضعفها: $prayer';
  }

  @override
  String get amLabel => 'ص';

  @override
  String get pmLabel => 'م';

  @override
  String get exactAlarmPermissionTitle => 'المنبهات الدقيقة';

  @override
  String get exactAlarmPermissionDesc =>
      'لضمان انطلاق صوت الأذان في التوقيت الفعلي الدقيق بالثانية حتى عند قفل الشاشة أو سكون الهاتف';

  @override
  String get storagePermissionTitle => 'ذاكرة التخزين';

  @override
  String get storagePermissionDesc =>
      'لحفظ تلاوات السور القرآنية المحملة على هاتفك لتشغيلها والاستماع إليها دون اتصال بالإنترنت';

  @override
  String get notificationsPermissionFullDesc =>
      'لإرسال تنبيهات الأذان، تنبيهات ما قبل الصلاة، والأذكار اليومية في أوقاتها المحددة بدقة';

  @override
  String get noCommercialTrackingDesc =>
      'تطبيق بشرى خالٍ تماماً من الإعلانات ومن أي أدوات تتبع تجارية أو تحليلات ربحية؛ التطبيق صدقة جارية ولوجه الله تعالى.';

  @override
  String get quranRecitationsFeatureDesc =>
      'تلاوات خاشعة لكبار القراء (المنشاوي، عبد الباسط، الحصري...) مع التفسير والتحميل بلا إنترنت';

  @override
  String get islamicRadiosFeatureTitle => 'الإذاعات الإسلامية';

  @override
  String get islamicRadiosFeatureDesc =>
      'بث مباشر لأكثر من 165 محطة إذاعية قرآنية وإسلامية على مدار 24 ساعة';

  @override
  String get prayerTimesFeatureDesc =>
      'مواقيت دقيقة مع 9 مؤذنين، وتنبيهات قبل الصلاة، وبانر تفاعلي لإيقاف الأذان';

  @override
  String get smartTasbeehFeatureTitle => 'السبحة الإلكترونية';

  @override
  String get smartTasbeehFeatureDesc =>
      'عداد تسبيح ذكي مع تفاعل اهتزازي، أذكار مسبقة، وحفظ عدد التسبيحات تلقائياً';

  @override
  String get visitWebsite => 'قم بزيارة موقعنا';

  @override
  String get visitWebsiteDesc =>
      'استكشف المميزات، التلاوات، والمزيد عبر موقعنا الرسمي';

  @override
  String get viewMoreOnWebsite => 'للاطلاع على المزيد عبر الموقع';

  @override
  String get pressBackAgainToExit => 'اضغط مرة أخرى للخروج من التطبيق';

  @override
  String get quickZakat => 'حاسبة الزكاة';

  @override
  String get quickMemorise => 'حفظ القرآن';

  @override
  String get quickGratitude => 'شكرًا لله';

  @override
  String get quickTheMoon => 'هلال الشهر';

  @override
  String get discoverTitle => 'اكتشف';

  @override
  String get prophetsCampaignsTitle => 'غزوات الرسول ﷺ';

  @override
  String get todaysFunTitle => 'تحدّيات اليوم';

  @override
  String get guessCompanionTitle => 'اعرف الصحابي';

  @override
  String get todaysQuestionReady => 'سؤال اليوم جاهز';

  @override
  String missedQuestionsCount(String count) {
    return 'فاتتك $count';
  }

  @override
  String get doneCheck => 'تم ✓';

  @override
  String get nameOfTheDayTitle => 'اسم اليوم';

  @override
  String get fridayChestTitle => 'صندوق الجمعة';

  @override
  String get readyToOpen => 'جاهز للفتح!';

  @override
  String get closedStatus => 'مغلق الآن';

  @override
  String get myQuranMarksTitle => 'علاماتي في القرآن';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get prayerModeIqamaTitle => 'وضع الصلاة والإقامة';

  @override
  String get prayerModeIqamaSub =>
      'كتم تلقائي بعد الأذان + تنبيه بعد الأذان بدقائق محددة';

  @override
  String get vibrationLightAlertsTitle => 'تنبيه بالاهتزاز والضوء';

  @override
  String get vibrationLightAlertsSub =>
      'اختياري — لمن يفضّل عدم الاعتماد على الصوت';

  @override
  String get willAdhanRingTitle => 'هل سيعمل الأذان؟';

  @override
  String get willAdhanRingSub =>
      'فحص شامل لكل ما قد يمنع الأذان مع إصلاح بضغطة واحدة';

  @override
  String get smartTasbihTitle => 'المسبحة الذكية';

  @override
  String get smartTasbihSub =>
      'خرز تفاعلي بالاهتزاز • أذكار بعد الصلاة • هدف يومي وإحصائيات';

  @override
  String get zakatCalcTitle => 'حاسبة الزكاة';

  @override
  String get zakatCalcSub => 'بأسعار الذهب والفضة بعملتك + تذكير سنوي بالحول';

  @override
  String get prayerTrackerTitle => 'متتبّع الصلوات';

  @override
  String get prayerTrackerSub => 'سجّل صلواتك وكبّر شجرتك';

  @override
  String get myGardenTitle => 'حديقتي';

  @override
  String get myGardenSub => 'حديقة شهرية بالهجري — شجرة لكل صلاة في كل يوم';

  @override
  String get weeklySummarySub => 'صلواتك هذا الأسبوع + شجرتك للمشاركة';

  @override
  String get shukranLillahTitle => 'شكرًا لله';

  @override
  String get shukranLillahSub => 'سؤال كل ليلة: ما النعمة التي لاحظتها اليوم؟';

  @override
  String get letterToMyselfTitle => 'رسالة لنفسي';

  @override
  String get letterToMyselfSub => 'تُفتح في تاريخ هجري تختاره';

  @override
  String get hijriDayStoryTitle => 'قصة اليوم الهجري';

  @override
  String get hijriDayStorySub => 'حدث تاريخي أو فائدة لكل يوم';

  @override
  String get campaignsBetaTitle => 'غزوات رسول الله ﷺ';

  @override
  String get campaignsBetaSub => 'مشاهد متحركة على الخريطة — تبدأ بغزوة بدر';

  @override
  String get hijrahRoadBetaTitle => 'على درب الهجرة (تجريبي)';

  @override
  String get hijrahRoadBetaSub => 'محاكاة تخيّلية: امشِ نحو غار ثور';

  @override
  String get theMoonTitle => 'هلال الشهر';

  @override
  String get theMoonSub => 'طور القمر وليلة تحري الهلال';

  @override
  String get qiblaShadowTitle => 'ظل القبلة';

  @override
  String get qiblaShadowSub => 'يوم تكون الشمس متعامدة فوق الكعبة';

  @override
  String get ongoingCharityTitle => 'صدقة جارية';

  @override
  String get ongoingCharitySub => 'شارك التطبيق بكود الدعوة الخاص بك';

  @override
  String get seasonThemeTitle => 'أجواء الشهر';

  @override
  String get seasonThemeSub =>
      'في رجب: سماء مقمرة في الرئيسية، وكارت رحلة رجب ← رمضان، وألوان هادئة.';

  @override
  String get openRajabJourney => 'افتح رحلة رجب';

  @override
  String get replayRajabIntro => 'شاهد مشهد «هلّ هلال رجب»';

  @override
  String get livingThemeTitle => 'المظهر الحي';

  @override
  String get livingThemeSub =>
      'فجر، شروق، ظهر، غروب… الشمس والقمر في مكانهما الحقيقي بمدينتك.';

  @override
  String get azkarSearchHint => 'ابحث عن أذكار (مثال: السفر، المطر)...';

  @override
  String get azkarNoResults => 'لا توجد نتائج';

  @override
  String get azkarEmptyCategory => 'لا توجد أذكار في هذا القسم.';

  @override
  String get storageAppData => 'بيانات التطبيق';

  @override
  String get storageBoshraLimit => 'حد تخزين بُشرى';

  @override
  String get radioLiveBadge => 'مباشر';

  @override
  String get tafsirUnavailableNow => 'عذرًا، التفسير غير متوفر حاليًا.';

  @override
  String get privacyStatusActive => 'مفعّل';

  @override
  String get privacyStatusOff => 'غير مفعّل';

  @override
  String get privacyHeroTitle => 'أمانك وخصوصيتك أمانة ومسؤولية';

  @override
  String get privacyHeroBody =>
      'تطبيق بُشرى مجاني بالكامل لوجه الله تعالى، صُمّم بلا إعلانات، وبلا تتبع، وبلا جمع لبياناتك الشخصية. كل ما تقوم به يبقى على جهازك فقط، باستثناء ميزة «بريد بُشرى» الاختيارية إن فعّلتها.';

  @override
  String get privacyBadgeNoAccount => 'بدون حسابات';

  @override
  String get privacyBadgeLocalDefault => 'محلي افتراضيًا';

  @override
  String get privacyBadgeZeroAds => 'بدون إعلانات';

  @override
  String get termsOfficialDoc => 'وثيقة الاستخدام الرسمية';

  @override
  String get termsUpdatedDec2026 => 'بُشرى • آخر تحديث: ديسمبر 2026';

  @override
  String get termsKeyPrinciples => 'ملخص المبادئ الأساسية:';

  @override
  String get termsPillFree => 'مجاني 100% لوجه الله';

  @override
  String get termsPillNoAds => 'خلو تام من الإعلانات';

  @override
  String get termsPillPrivacy => 'حماية كاملة للخصوصية';

  @override
  String get termsPillVerified => 'محتوى شرعي مراجع';

  @override
  String get termsPillPost => 'بريد بُشرى اختياري';

  @override
  String get termsPillVoice => 'بحث صوتي اختياري';

  @override
  String get termsPostRulesSub => 'قواعد الاستخدام والمحتوى الآمن';

  @override
  String get termsPostAutoModeration =>
      'تُفحص الرسائل تلقائيًا لمنع الألفاظ غير اللائقة وبيانات التواصل والروابط والأسماء، ويحق للمستلم الإبلاغ عن أي رسالة لإزالتها فورًا وحظر المسيء عند تكرار المخالفات.';

  @override
  String get tafsirCachedOffline => 'محفوظ محليًا';

  @override
  String get tafsirTypeExegesis => 'تفسير';

  @override
  String get tafsirTypeTranslation => 'ترجمة المعاني';

  @override
  String tafsirSourceLabel(String source) {
    return 'المصدر: $source';
  }

  @override
  String get tafsirLoadError =>
      'تعذّر تحميل التفسير. تحقّق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get tafsirRetry => 'إعادة المحاولة';

  @override
  String get qiblaUnsupportedTitle => 'مستشعر البوصلة غير متوفر';

  @override
  String get qiblaUnsupportedDesc =>
      'هذا الجهاز لا يدعم مستشعر البوصلة المغناطيسية. يمكنك تحديد القبلة بدقة عبر الزاوية الرقمية من الشمال الجغرافي أدناه.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° من الشمال الجغرافي';
  }

  @override
  String get qiblaUsingCachedLocation => 'باستخدام آخر موقع محفوظ';

  @override
  String get radioSleepTitle => 'مؤقّت النوم';

  @override
  String get radioSleepSubtitle =>
      'تتوقف الإذاعة تلقائياً بعد المدة التي تختارها';

  @override
  String get radioSleepFade => 'تخفيت تدريجي للصوت';

  @override
  String get radioSleepFadeSub => 'ينخفض الصوت بهدوء قبل التوقف';

  @override
  String get radioSleepCancel => 'إلغاء المؤقّت';

  @override
  String get radioSleepAdd15 => '+١٥ دقيقة';

  @override
  String radioSleepLeft(String time) {
    return 'يتوقف بعد $time';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count دقيقة';
  }

  @override
  String get radioSleepOneHour => 'ساعة';

  @override
  String get radioSleepTwoHours => 'ساعتان';

  @override
  String radioSleepHours(String count) {
    return '$count ساعات';
  }

  @override
  String get radioAdhanPause => 'إيقاف الإذاعة وقت الأذان';

  @override
  String get radioAdhanPauseSub => 'تتوقف مؤقتاً وتُستأنف بعد الأذان';

  @override
  String get radioAdhanPaused => 'متوقفة مؤقتاً للأذان';

  @override
  String get radioLiveStream => 'بث مباشر';

  @override
  String get radioStationsTitle => 'الإذاعات';

  @override
  String get radioSearchHint => 'ابحث عن قارئ أو إذاعة…';

  @override
  String get radioFilterAll => 'الكل';

  @override
  String get radioFilterFavorites => 'المفضلة';

  @override
  String get radioFilterRecent => 'الأخيرة';

  @override
  String get radioNoResults => 'لا توجد نتائج';

  @override
  String get radioNoFavorites => 'اضغط على ♥ لإضافة إذاعة إلى المفضلة';

  @override
  String get radioNoRecent => 'لم تستمع إلى إذاعة بعد';

  @override
  String get radioAddFavorite => 'إضافة إلى المفضلة';

  @override
  String get radioRemoveFavorite => 'إزالة من المفضلة';

  @override
  String get radioRiwayaLabel => 'الرواية';

  @override
  String get radioReconnecting => 'جارٍ إعادة الاتصال…';

  @override
  String get radioPlaybackFailed => 'تعذّر تشغيل هذه الإذاعة الآن';

  @override
  String get radioContinueListening => 'تابع الاستماع';

  @override
  String get radioTapToPlay => 'اضغط للتشغيل';

  @override
  String get radioKindQuran => 'القرآن';

  @override
  String get radioKindTafsir => 'تفسير';

  @override
  String get radioKindLectures => 'سيرة ومحاضرات';

  @override
  String get radioKindHadith => 'حديث وفقه';

  @override
  String get radioKindDhikr => 'أذكار ورقية';

  @override
  String get radioKindTranslation => 'ترجمات';

  @override
  String get radioKindNasheed => 'أناشيد';

  @override
  String get radioRiwayaWarsh => 'ورش';

  @override
  String get radioRiwayaQalun => 'قالون';

  @override
  String get radioRiwayaDuri => 'الدوري';

  @override
  String get radioRiwayaSusi => 'السوسي';

  @override
  String get radioRiwayaShuba => 'شعبة';

  @override
  String get radioRiwayaBazzi => 'البزي';

  @override
  String get radioRiwayaQunbul => 'قنبل';

  @override
  String get homeRamadanLetterChip => '✉️ رسالة لرمضان';

  @override
  String get homeAtYourAgeChip => '🎂 في سنّك';

  @override
  String get homeDuaJarChip => '🫙 جرّة الدعاء';

  @override
  String get homeDailyBlessingsChip => '🌴 نِعَم اليوم';

  @override
  String get khatmaAcceptedTitle => 'تقبّل الله ختمتك 🎉';

  @override
  String get khatmaStartTitle => 'ابدأ ختمتك';

  @override
  String get khatmaStartSub => 'ورد يومي يناسب وقتك، ونتابع تقدّمك.';

  @override
  String get khatmaTodayWirdTitle => 'ورد القرآن اليوم';

  @override
  String khatmaStartsOn(String date) {
    return 'تبدأ في $date';
  }

  @override
  String get khatmaTodayDone => 'أتممت ورد اليوم ✓';

  @override
  String khatmaPagesLeft(String count) {
    return 'متبقي $count صفحة';
  }

  @override
  String get khatmaContinueBtn => 'تابع';

  @override
  String marksViewAllCount(String count) {
    return 'عرض جميع العلامات ($count)';
  }

  @override
  String get marksEmptyTitle => 'احفظ آياتك المفضلة';

  @override
  String get marksEmptyDesc =>
      'اضغط على أي آية أثناء القراءة لإضافة علامة أو تظليل أو ملاحظة والرجوع إليها من هنا.';

  @override
  String get ayahLabel => 'آية';

  @override
  String get unknownLabel => 'غير معروف';

  @override
  String get termsQuestionsPrompt => 'أي استفسار بخصوص الشروط؟';

  @override
  String get emailAction => 'مراسلة';

  @override
  String get sadaqaTitle => 'صدقة جارية';

  @override
  String get sadaqaNarratedMuslim => 'رواه مسلم';

  @override
  String get sadaqaYourInviteCode => 'كود الدعوة الخاص بك';

  @override
  String get sadaqaCodeCopied => 'تم نسخ الكود';

  @override
  String get sadaqaShareApp => 'شارك التطبيق';

  @override
  String get sadaqaShareWhatsApp => 'مشاركة عبر واتساب';

  @override
  String get sadaqaFirstSharePrompt => 'ابدأ أول مشاركة لك 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'شاركت التطبيق $count مرة — تقبّل الله منك';
  }

  @override
  String get sadaqaFriendCodePrompt => 'عندك كود دعوة من صديق؟';

  @override
  String get sadaqaInvalidCode => 'الكود غير صحيح (مثال: BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'هذا الكود الخاص بك 🙂';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'تم تسجيل دعوة $code — جزاه الله خيرًا';
  }

  @override
  String get gratitudeTitle => 'شكرًا لله';

  @override
  String get gratitudePrompt => 'ما النعمة التي لاحظتها اليوم؟ 🤍';

  @override
  String get gratitudeHint => 'مثلًا: كوب شاي في هدوء، أو مكالمة من أمي…';

  @override
  String get gratitudeSavedLabel => 'تم الحفظ ✓ — الحمد لله';

  @override
  String get gratitudeNightlyTitle => 'سؤال كل ليلة';

  @override
  String get gratitudeNightlySub =>
      'إشعار هادئ بعد العشاء بساعة (يُلغى إذا كتبت نعمة اليوم)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'بطاقة امتنان $month $year هـ';
  }

  @override
  String get gratitudeMonthEmpty =>
      'لم تكتب نِعَمًا هذا الشهر بعد. أول سطر اليوم يبدأ البطاقة 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count نعمة هذا الشهر — في آخر الشهر ستجد بطاقتك جاهزة للمشاركة.';
  }

  @override
  String get gratitudeShareCard => 'شارك بطاقة الشهر';

  @override
  String get gratitudeHistoryTitle => 'سجل نِعَمك';

  @override
  String get gratitudeDeviceOnlyNote => 'كل ما تكتبه محفوظ على جهازك فقط.';

  @override
  String get gratitudeImageError => 'تعذّر إنشاء الصورة';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'نِعَم شهر $month $year هـ';
  }

  @override
  String get gratitudeCardSubtitle => 'الحمد لله على ما أنعم 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'و$count نعمة أخرى…';
  }

  @override
  String get gratitudeCardFooter => 'تطبيق بُشرى';

  @override
  String get treasureTitle => 'صندوق الكنز';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ مجموعتي ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'صندوق الجمعة جاهز!';

  @override
  String get treasureClosedTitle => 'الصندوق مغلق';

  @override
  String get treasureReadySub => 'فيه مفاجأة: دعاء نادر أو معلومة أو قصة قصيرة';

  @override
  String treasureNextInDays(String days) {
    return 'الصندوق القادم بعد $days يوم';
  }

  @override
  String get treasureOpenBtn => 'افتح الصندوق';

  @override
  String get treasureLocked => 'مغلق';

  @override
  String get treasureKindDua => '🤲 دعاء';

  @override
  String get treasureKindFact => '💡 معلومة';

  @override
  String get treasureKindStory => '📖 قصة';

  @override
  String get treasureRarityRare => 'نادر ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'مميّز ⭐⭐';

  @override
  String get treasureRarityCommon => 'عادي ⭐';

  @override
  String get treasureNewBanner => '🎉 كنز جديد!';

  @override
  String get namesOfAllahTitle => 'أسماء الله الحسنى';

  @override
  String get namesTestYourself => 'اختبر نفسك';

  @override
  String namesMemorizedProgress(String done, String total) {
    return 'حفظت $done من $total';
  }

  @override
  String get namesFilterMemorized => 'محفوظ';

  @override
  String get namesFilterRemaining => 'المتبقي';

  @override
  String get namesMemorizedCheck => 'حفظته ✓';

  @override
  String get namesMarkMemorized => 'حفظته';

  @override
  String get namesLearnMore => 'اعرف أكثر';

  @override
  String namesPracticeScore(String score, String total) {
    return 'نتيجتك $score من $total';
  }

  @override
  String get namesPracticeQuestion => 'أي اسم من أسماء الله معناه:';

  @override
  String get copiedToClipboard => 'تم النسخ';

  @override
  String get copy => 'نسخ';

  @override
  String get save => 'حفظ';

  @override
  String get back => 'رجوع';

  @override
  String get adhanChooseMuadhin => 'اختيار المؤذن';

  @override
  String get adhanMuadhinDesc =>
      'يُشغَّل الأذان بصوت المؤذن المختار عند دخول وقت الصلاة.';

  @override
  String get defaultLabel => 'الافتراضي';

  @override
  String get placeSearchHint => 'ابحث عن مدينة أو حي أو عنوان…';

  @override
  String get placeLocateFailed => 'تعذّر تحديد هذا المكان، جرّب غيره';

  @override
  String placeNoResults(String query) {
    return 'لا نتائج لـ «$query»';
  }

  @override
  String get mapCurrentLocFailed => 'تعذّر تحديد موقعك الحالي';

  @override
  String get mapPrayerLocationLabel => 'موقع مواعيد الصلاة';

  @override
  String get mapFindingName => 'جارٍ تحديد الاسم…';

  @override
  String get mapPointOnMap => 'موقع على الخريطة';

  @override
  String get mapConfirmLocation => 'تأكيد هذا الموقع';

  @override
  String get locHelpServiceOff => 'خدمة الموقع (GPS) مغلقة';

  @override
  String get locHelpPermissionDenied => 'إذن الموقع غير مسموح';

  @override
  String get locHelpMockLocation => 'الجهاز يستخدم موقعًا وهميًا';

  @override
  String get locHelpTzMismatch => 'الموقع متعارض مع المنطقة الزمنية للجهاز';

  @override
  String get locHelpInaccurate => 'تعذّر تحديد موقعك بدقة';

  @override
  String get locHelpIntro => 'جرّب هذه الخطوات بالترتيب (تحل 95% من الحالات):';

  @override
  String get locHelpStepCommon => 'تأكد أن «الموقع» مفعّل من شريط الإشعارات.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'الإعدادات ← الموقع ← فعّل «دقة الموقع من Google».';

  @override
  String get locHelpStepAppPerm =>
      'الإعدادات ← التطبيقات ← بُشرى ← الأذونات ← الموقع: «أثناء الاستخدام» + الموقع الدقيق.';

  @override
  String get locHelpStepBattery =>
      'الإعدادات ← البطارية ← بُشرى ← اسمح بالنشاط في الخلفية بدون قيود.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'الإعدادات ← الموقع ← خدمات الموقع ← «تحسين الدقة»: فعّل البحث عن Wi-Fi وBluetooth.';

  @override
  String get locHelpStepPowerSaving =>
      'أوقف «توفير الطاقة» مؤقتًا، ثم اضغط إعادة المحاولة وانتظر 20 ثانية قرب نافذة.';

  @override
  String get locHelpStepMockOff =>
      'إذا كان هناك «موقع وهمي» (Mock location) في خيارات المطوّر، أوقفه.';

  @override
  String get locHelpStepHuawei =>
      'فعّل: الإعدادات ← الموقع ← متقدم ← «تحسين دقة الموقع».';

  @override
  String get locHelpOpenAccuracy => 'فتح إعدادات دقة الموقع';

  @override
  String get locHelpOpenAppSettings => 'إعدادات التطبيق (الأذونات)';

  @override
  String get locHelpChooseCity => 'اختيار المدينة يدويًا (مضمون 100%)';

  @override
  String get ayahSajdaNote => 'هذه الآية موضع سجدة تلاوة.';

  @override
  String get ayahPlayFromHere => 'تشغيل من هنا (تابع التلاوة)';

  @override
  String get ayahMarkHighlightNote => 'علامة · تظليل · ملاحظة';

  @override
  String get surahInfoFetchFailed =>
      'عذرًا، لم نتمكن من جلب معلومات هذه السورة.';

  @override
  String get surahInfoServerError => 'حدث خطأ أثناء الاتصال بالخادم.';

  @override
  String get storageOf3Gb => 'من 3 جيجابايت';

  @override
  String get prayerLocUpdatedPrecisely => 'تم تحديث موقعك بدقة ✓';

  @override
  String get prayerLocManual => 'مدينة مختارة يدويًا';

  @override
  String get prayerLocDefault => 'موقع افتراضي (غير دقيق)';

  @override
  String get prayerLocNetwork => 'تقريبي عبر الإنترنت — يُفضّل تحديد مدينتك';

  @override
  String get prayerLocCached => 'آخر موقع محفوظ';

  @override
  String get prayerLocAutoGps => 'تلقائي (GPS)';

  @override
  String get prayerAlertTypeTitle => 'نوع إشعار كل صلاة';

  @override
  String get prayerAlertTypeSub =>
      'أذان كامل / تنبيه قصير / صامت — مع تجربة صوتية';

  @override
  String get openAction => 'فتح';

  @override
  String get checkNowAction => 'فحص الآن';

  @override
  String get willAdhanWorkSub => 'افحص الأذونات والبطارية والموقع وآخر جدولة';

  @override
  String get chooseYourCityAction => 'اختر مدينتك';

  @override
  String get updateMyLocationAction => 'تحديث موقعي الآن';

  @override
  String get showOnMapAction => 'عرض على الخريطة';

  @override
  String get changeCityAction => 'تغيير المدينة';

  @override
  String get wrongLocationAction => 'الموقع غير دقيق؟';

  @override
  String get fridayRemindersTitle => 'تذكيرات يوم الجمعة';

  @override
  String get fridayRemindersSub =>
      '٥ تنبيهات: الصلاة على النبي ﷺ وسورة الكهف (من ليلة الجمعة حتى العصر)';

  @override
  String get fridayRemindersTimes =>
      'الخميس بعد العشاء · قبل الفجر · الشروق · بعد الظهر · بعد العصر';

  @override
  String get aboutTitle => 'عن تطبيق بُشرى';

  @override
  String get aboutTagline => 'رفيقك الإسلامي اليومي • خالصٌ لوجه الله تعالى';

  @override
  String get aboutMissionTitle => 'رسالة تطبيق بُشرى';

  @override
  String get aboutMissionBody =>
      'صُمّم تطبيق بُشرى ليكون واحتك الإيمانية الهادئة؛ يجمع بين دقة مواقيت الصلاة والأذان، وحلاوة تلاوة القرآن الكريم وتدبره، وبناء عادات الصلاة من خلال حديقة صلواتك ورفيقك طائر بُشرى، مع إثراء معرفتك بالسيرة النبوية ومسابقة الصحابة وأسماء الله الحسنى، في تجربة راقية خالية تماماً من الإعلانات والتشتيت.';

  @override
  String get aboutCoreFeatures => 'أبرز مميزات بُشرى';

  @override
  String get aboutFeatQuranTitle => 'القرآن الكريم والتفاسير';

  @override
  String get aboutFeatQuranSub =>
      'المصحف الشريف بالرسم العثماني الموثوق، التفسير الميسر، الفهارس، ومتابعة الختمات.';

  @override
  String get aboutFeatAudioTitle => 'تلاوات كبار القراء وتنزيل الأوفلاين';

  @override
  String get aboutFeatAudioSub =>
      'استماع خاشع بأصوات كبار المشايخ مع إمكانية تحميل السور كاملة للاستماع دون إنترنت.';

  @override
  String get aboutFeatPrayerTitle => 'مواقيت الصلاة والأذان بصوت 9 مؤذنين';

  @override
  String get aboutFeatPrayerSub =>
      'حساب دقيق لمدينتك، أصوات أذان عذبة لكبار المؤذنين، بانر الإيقاف الذكي، وتنبيهات مسبقة.';

  @override
  String get aboutFeatBirdTitle => 'طائر بُشرى الرفيق التفاعلي';

  @override
  String get aboutFeatBirdSub =>
      'رفيق تفاعلي يشاركك صلواتك، يذهب للمسجد بعد صلاتك، ويعود بهدايا نبوية وأحاديث شريفة.';

  @override
  String get aboutFeatGardenTitle => 'حديقة صلواتك وتتابع الصلوات';

  @override
  String get aboutFeatGardenSub =>
      'شجرة خاصة لكل صلاة تنمو وتزهر مع التزامك اليومي، محفزة لك على أداء الفروض في وقتها.';

  @override
  String get aboutFeatQuizTitle => 'مسابقة «اعرف الصحابي» (365 سؤال)';

  @override
  String get aboutFeatQuizSub =>
      'سؤال يومي متجدد من السيرة النبوية مع نظام النقاط والأوسمة التكريمية الفاخرة.';

  @override
  String get aboutFeatNamesTitle => 'أسماء الله الحسنى ومعانيها';

  @override
  String get aboutFeatNamesSub =>
      'شرح معاني أسماء الله الحسنى وتدبرها وفضائل الدعاء بها.';

  @override
  String get aboutFeatChestTitle => 'صندوق الجمعة والكنوز الأسبوعية';

  @override
  String get aboutFeatChestSub =>
      'كنوز وسنن نبوية متجددة في كل جمعة لتذكيرك بسنن وبركات يوم الجمعة المبارك.';

  @override
  String get aboutFeatTasbihTitle => 'المسبحة الذكية وحصن المسلم';

  @override
  String get aboutFeatTasbihSub =>
      'أذكار الصباح والمساء، أذكار النوم والصلاة، مع مسبحة إلكترونية تفاعلية باهتزاز لمسي.';

  @override
  String get aboutFeatQiblaTitle => 'بوصلة اتجاه القبلة الدقيقة';

  @override
  String get aboutFeatQiblaSub =>
      'تحديد اتجاه الكعبة المشرفة بدقة عالية بالاعتماد على مستشعرات جهازك.';

  @override
  String get aboutFeatRadioTitle => '165+ إذاعة إسلامية وقرآنية';

  @override
  String get aboutFeatRadioSub =>
      'بث مباشر على مدار 24 ساعة لإذاعات القرآن الكريم والتفسير والرقية الشرعية.';

  @override
  String get aboutFeatBattlesTitle => 'الغزوات النبوية التفاعلية';

  @override
  String get aboutFeatBattlesSub =>
      'محاكاة مرئية وتفاصيل تاريخية مشوقة لأعظم معارك صدر الإسلام.';

  @override
  String get aboutFeatThemeTitle => 'المظهر الحي التفاعلي مع السماء';

  @override
  String get aboutFeatThemeSub =>
      'تدرجات لونية تتناغم تلقائياً مع أوقات الشروق والغروب وحالة سماء مدينتك.';

  @override
  String get aboutConnectSection => 'المشاركة والتواصل';

  @override
  String get aboutRateTitle => 'تقييم تطبيق بُشرى على جوجل بلاي';

  @override
  String get aboutRateSub =>
      'دعمك بالتقييم الطيب يسهم في وصول التطبيق للمزيد من المسلمين';

  @override
  String get aboutShareTitle => 'مشاركة التطبيق (الدال على الخير كفاعله)';

  @override
  String get aboutShareSub => 'شارك الأجر وانشر التطبيق مع عائلتك وأصدقائك';

  @override
  String get aboutShareMessage =>
      'تطبيق «بُشرى» رفيقك الإسلامي اليومي: قرآن، أذكار، مواقيت صلاة، أذان، وحديقة صلواتك بدون أي إعلانات لوجه الله تعالى:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'تواصل معنا عبر واتساب';

  @override
  String get aboutWhatsappSub => 'لاقتراح ميزات جديدة أو الإبلاغ عن أي ملاحظة';

  @override
  String get aboutEmailTitle => 'مراسلة المطور عبر البريد الإلكتروني';

  @override
  String get aboutLicensesTitle => 'تراخيص المصادر المفتوحة';

  @override
  String get aboutLicensesSub =>
      'المكتبات والبرمجيات مفتوحة المصدر المستخدمة في التطبيق';

  @override
  String get aboutLegalese =>
      'تطبيق بُشرى وقف لوجه الله تعالى • جميع الحقوق محفوظة لخدمة المسلمين';

  @override
  String get aboutDevelopedBy => 'تطوير وبرمجة';

  @override
  String get aboutDeveloperName => 'المهندس / محمود أشرف';

  @override
  String get aboutDedicationBadge => 'صدقة جارية • إهداء ودعاء';

  @override
  String get aboutDedicationPerson =>
      'برجاء الدعاء بالرحمة والمغفرة للمرحومة بإذن الله:\nبُشرى محمد';

  @override
  String get aboutDedicationDua =>
      '«اللهم اغفر لها وارحمها، وعافها واعفُ عنها، واجعل قبرها روضةً من رياض الجنة، وأسكنها الفردوس الأعلى بغير حساب ولا سابقة عذاب.»';

  @override
  String get aboutClosingDua =>
      '«اللهم اجعل هذا العمل خالصاً لوجهك الكريم، وصدقةً جارية عني وعن والديّ وعن كل من ساهم في نشره واستخدامه.»';

  @override
  String aboutVersionLine(String build, String version) {
    return 'الإصدار $version (البناء $build)';
  }

  @override
  String get aboutFooterLove => 'صُنِع بحب وإتقان لخدمة أمة الإسلام 🤍';

  @override
  String get privacyPermsSectionTitle => 'الصلاحيات المطلوبة وسبب استخدامها';

  @override
  String get privacyPermsSectionSub =>
      'نطلب فقط الصلاحيات الضرورية لتشغيل الخصائص الدينية بدقة:';

  @override
  String get privacyPermLocationTitle => 'الموقع الجغرافي (Location)';

  @override
  String get privacyPermLocationReason =>
      'اختياري لحساب مواقيت الصلاة بدقة واتجاه القبلة (محليًا) وأقرب مسجد. عند الاتصال بالإنترنت، تُرسل الإحداثيات فقط لمزود الخدمة المطلوب (AlAdhan، Open-Meteo، وGoogle Maps/Places أو OpenStreetMap فقط عند فتح الخريطة أو أقرب مسجد). يمكنك رفض الإذن واختيار مدينتك يدويًا في أي وقت.';

  @override
  String get privacyPermLocationStatus => 'اختياري • يدعم الاختيار اليدوي';

  @override
  String get privacyPermNotifTitle => 'الإشعارات (Notifications)';

  @override
  String get privacyPermNotifReason =>
      'لتشغيل الأذان الصوتي في أوقات الصلوات، وتذكيرات ما قبل الأذان، وأذكار الصباح والمساء، وتنبيه وصول رسالة من بريد بُشرى إن فعّلته.';

  @override
  String get privacyPermNotifStatus => 'تنبيهات الأذان';

  @override
  String get privacyPermAlarmTitle => 'المنبهات الدقيقة (Exact Alarms)';

  @override
  String get privacyPermAlarmReason =>
      'ضرورية لرفع الأذان بالثانية المحددة حتى لو كان الهاتف في وضع السكون التام.';

  @override
  String get privacyPermAlarmStatus => 'دقة الأذان';

  @override
  String get privacyPermStorageTitle => 'التخزين والملفات (Storage)';

  @override
  String get privacyPermStorageReason =>
      'لحفظ تلاوات القرآن الكريم الكاملة وسور المصحف للاستماع الخاشع دون اتصال بالإنترنت.';

  @override
  String get privacyPermStorageStatus => 'تلاوات أوفلاين';

  @override
  String get privacyPermMicTitle => 'الميكروفون والبحث الصوتي (Microphone)';

  @override
  String get privacyPermMicReason =>
      'يُستخدم اختياريًا عند الضغط على زر البحث الصوتي للبحث داخل آيات القرآن الكريم فقط. لا يتم تسجيل صوتك أو حفظه أو إرساله لأي خادم خاص بنا.';

  @override
  String get privacyPermMicStatus => 'اختياري • للبحث فقط';

  @override
  String get privacyPermBatteryTitle =>
      'استثناء تحسين البطارية (Battery Saver)';

  @override
  String get privacyPermBatteryReason =>
      'لمنع نظام أندرويد من إيقاف الأذان والتنبيهات في الخلفية لتوفير الطاقة.';

  @override
  String get privacyPermBatteryStatus => 'عمل الخلفية';

  @override
  String get privacyGuaranteesTitle => 'ضمانات بياناتك وخصوصيتك';

  @override
  String get privacyGuaranteesSub => 'مبادئ ثابتة لا نحيد عنها أبداً:';

  @override
  String get privacyGuarLocalTitle => 'بياناتك ملكك ومخزنة على هاتفك فقط';

  @override
  String get privacyGuarLocalDesc =>
      'سجل صلواتك، حديقتك، درجات مسابقة الصحابة، ختماتك، وأذكارك مخزنة محلياً في ذاكرة جهازك فقط ولا ترفع لأي قاعدة بيانات سحابية. الاستثناء الوحيد هو «بريد بُشرى» الاختياري الموضّح أدناه.';

  @override
  String get privacyGuarNoAdsTitle => 'خالٍ تماماً من الإعلانات والاستغلال';

  @override
  String get privacyGuarNoAdsDesc =>
      'لا توجد أي إعلانات، ولا شبكات تسويقية، ولا حزم برمجية لتحليل السلوك التجاري. التطبيق وقف لوجه الله تعالى.';

  @override
  String get privacyGuarRadioTitle => 'إذاعات وتلاوات مفتوحة ومصرح بها';

  @override
  String get privacyGuarRadioDesc =>
      'الإذاعات والتلاوات تعتمد على بثوث ومصادر إسلامية موثوقة ومفتوحة للعامة دون أي وسائط إعلانية.';

  @override
  String get privacyGuarExternalTitle => 'الخدمات الخارجية وفرق GPS عن IP';

  @override
  String get privacyGuarExternalDesc =>
      'لا يملك بُشرى خادمًا لتخزين موقعك. عند الحاجة للميزة تُرسل الإحداثيات مباشرة إلى: AlAdhan (مواقيت الصلاة)، Open-Meteo (طقس حديقة الصلاة وتوقيت السفر)، وGoogle Maps/Places أو OpenStreetMap (عند فتح الخريطة أو أقرب مسجد فقط). إذا رفضت GPS قد يُستعلم عن المدينة التقريبية عبر IP فقط دون إحداثيات GPS. وتُجلب أسعار الذهب والعملات في حاسبة الزكاة من مزودين عامين عند فتحها فقط.';

  @override
  String get privacyZeroServerTitle => 'لا يتصل بالسيرفر قبل موافقتك';

  @override
  String get privacyZeroServerDesc =>
      'لا يتم تهيئة Firebase أو إرسال أي رمز إشعارات أو معرف مجهول إلا بعد موافقتك الصريحة داخل ميزة بريد بُشرى.';

  @override
  String get privacyManageTitle => 'التحكم وإدارة الصلاحيات';

  @override
  String get privacyOpenAppPermsTitle => 'فتح إعدادات صلاحيات التطبيق';

  @override
  String get privacyOpenAppPermsSub =>
      'تعديل إذن الموقع، الميكروفون، التخزين، والإشعارات من النظام';

  @override
  String get privacySystemNotifTitle => 'إعدادات إشعارات النظام';

  @override
  String get privacySystemNotifSub => 'التحكم في قنوات صوت الأذان وشاشات القفل';

  @override
  String get privacyReadTermsTitle => 'قراءة الشروط والأحكام الكاملة';

  @override
  String get privacyReadTermsSub => 'وثيقة الاستخدام الرسمية لتطبيق بُشرى';

  @override
  String get privacyFooterNote =>
      'نحن نحرص على خصوصيتك وأمان بياناتك كما نحرص على خصوصيتنا. نسأل الله أن يتقبل منا ومنكم صالح الأعمال.';

  @override
  String get tasbihTitle => 'المسبحة الذكية';

  @override
  String tasbihGoalReached(String goal) {
    return 'ما شاء الله! حققت هدف اليوم $goal 🎯';
  }

  @override
  String get tasbihNewBadge => 'وسام جديد';

  @override
  String get tasbihYourGift => 'جائزتك';

  @override
  String get tasbihMayAllahAccept => 'تقبّل الله منك 🤍';

  @override
  String get tasbihSeqComplete =>
      'أتممت الورد — تقبّل الله.\nوتمام المئة: «لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير»';

  @override
  String get tasbihNextLabel => 'التالي';

  @override
  String get tasbihRestartTitle => 'إعادة العدّ من الصفر؟';

  @override
  String get tasbihRestartBody => 'يبقى إجمالي تسبيحك في الإحصائيات كما هو.';

  @override
  String get tasbihRestartAction => 'إعادة';

  @override
  String get tasbihSeqFixedToast => 'عدد الجولة ثابت أثناء ورد ما بعد الصلاة';

  @override
  String get tasbihEyesFreeToast => 'وضع العدّ بدون نظر — اضغط في أي مكان';

  @override
  String get tasbihEyesFreeTip => 'عدّ بدون نظر';

  @override
  String get tasbihStatsTip => 'الإحصائيات';

  @override
  String get tasbihSugFriday => 'يوم الجمعة — أكثِروا من الصلاة على النبي ﷺ';

  @override
  String get tasbihSugMorning => 'ورد الصباح: سبحان الله وبحمده ١٠٠ مرة';

  @override
  String get tasbihSugEvening => 'ورد المساء: سبحان الله وبحمده ١٠٠ مرة';

  @override
  String get tasbihSugNight => 'اختم يومك بالاستغفار';

  @override
  String get tasbihSugTahlil => 'أفضل الذكر: لا إله إلا الله';

  @override
  String get tasbihEndSetTip => 'إنهاء الورد';

  @override
  String tasbihGoalRaised(String goal) {
    return 'تم رفع هدفك اليومي إلى $goal 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count جولة مكتملة';
  }

  @override
  String get tasbihUndoTip => 'تراجع عن حبّة';

  @override
  String tasbihRoundPill(String count) {
    return 'الجولة: $count';
  }

  @override
  String get tasbihOpenCount => 'عدّ مفتوح';

  @override
  String get tasbihResetTip => 'تصفير';

  @override
  String get tasbihGestureHint =>
      'اضغط في أي مكان · أو اسحب لأعلى كأنك تسحب حبّة';

  @override
  String get tasbihExitTip => 'خروج';

  @override
  String get tasbihTodayWord => 'اليوم';

  @override
  String get tasbihMyOwnDhikr => 'ذكر خاص بي';

  @override
  String get tasbihTypeDhikrHint => 'اكتب الذكر أو الدعاء';

  @override
  String get addAction => 'إضافة';

  @override
  String get tasbihCustomCountTitle => 'عدد مخصص';

  @override
  String get tasbihCustomCountHint => 'مثلًا ٧٠٠';

  @override
  String get doneAction => 'تم';

  @override
  String get tasbihChooseDhikr => 'اختر الذكر';

  @override
  String get tasbihAfterPrayerSet => 'ورد ما بعد الصلاة';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'اليوم $today · الإجمالي $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'حذف هذا الذكر؟';

  @override
  String get tasbihRoundSizeTitle => 'كم مرة في الجولة؟';

  @override
  String get tasbihOpenInfinity => 'مفتوح ∞';

  @override
  String get tasbihCustomLabel => 'مخصص';

  @override
  String get tasbihSettingsTitle => 'إعدادات المسبحة';

  @override
  String get tasbihHapticsLabel => 'الاهتزاز مع كل حبّة';

  @override
  String get tasbihHapticOff => 'إيقاف';

  @override
  String get tasbihHapticSoft => 'خفيف';

  @override
  String get tasbihHapticStrong => 'قوي';

  @override
  String get tasbihClickSound => 'صوت نقرة خفيف';

  @override
  String get tasbihDailyGoalLabel => 'هدفك اليومي';

  @override
  String get tasbihBeadMaterialLabel => 'خامة الخرز — تُفتح بالأهداف والأوسمة';

  @override
  String get tasbihNewTag => 'جديد';

  @override
  String get tasbihBadgeEarned => 'مبروك — وسام مكتمل ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'جوائز هذا الوسام';

  @override
  String get tasbihUseItAction => 'استخدمها';

  @override
  String get tasbihStatsTitle => 'إحصائيات المسبحة';

  @override
  String get tasbihLast7Days => 'آخر ٧ أيام';

  @override
  String get tasbihLast12Weeks => 'آخر ١٢ أسبوعًا';

  @override
  String get tasbihByDhikr => 'حسب الذكر';

  @override
  String get tasbihYourBadges => 'أوسمتك';

  @override
  String get tasbihAllTimeTitle => 'إجمالي تسبيحك';

  @override
  String get tasbihTitlePrefix => 'لقبك';

  @override
  String get tasbihAllMilestonesPassed =>
      'بلغتَ أعلى الأوسمة — بارك الله لك 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return 'باقي $left على $target';
  }

  @override
  String get tasbihThisWeek => 'هذا الأسبوع';

  @override
  String get tasbihDayStreak => 'أيام متتالية';

  @override
  String get tasbihBestStreak => 'أطول سلسلة';

  @override
  String get tasbihRoundsLabel => 'جولة مكتملة';

  @override
  String get tasbihBestDay => 'أفضل يوم';

  @override
  String get tasbihGoalsReached => 'أهداف محققة';

  @override
  String get tasbihSalawatLabel => 'صلاة على النبي ﷺ';

  @override
  String get tasbihBadgesLabel => 'أوسمة';

  @override
  String get tasbihLessLabel => 'أقل';

  @override
  String get tasbihMoreLabel => 'أكثر';

  @override
  String get tasbihEmptyStats => 'ابدأ أول تسبيحة وستظهر هنا حصّة كل ذكر 🌱';

  @override
  String get tasbihOtherAdhkar => 'أذكار أخرى';

  @override
  String get tasbihNextReward => 'جائزتك القادمة';

  @override
  String get tasbihLeftWord => 'باقي';

  @override
  String get tasbihShareCardTitle => 'مسبحتي في بُشرى';

  @override
  String get tasbihShareTodaySub => 'تسبيحة اليوم';

  @override
  String get deleteAction => 'حذف';

  @override
  String get settingsLabel => 'الإعدادات';

  @override
  String get todayLabel => 'اليوم';

  @override
  String get shareAchievementTip => 'شارك إنجازك';

  @override
  String get loadingEllipsis => 'جارٍ التحميل…';

  @override
  String get stopAction => 'إيقاف';

  @override
  String get readerFollowAlongTip => 'تابع التلاوة';

  @override
  String get readerRepeatTip => 'التكرار';

  @override
  String get readerRepeatEachAyah => 'تكرار كل آية';

  @override
  String get readerRepeatEachSub => 'مفيد جدًا في الحفظ والمراجعة.';

  @override
  String get readerRepeatOff => 'بدون';

  @override
  String get readerRepeatEndless => 'مستمر ∞';

  @override
  String get readerLoopSurah => 'إعادة السورة';

  @override
  String get readerAutoNextSurah => 'الانتقال تلقائيًا للسورة التالية';

  @override
  String get readerSleepChip => 'نوم';

  @override
  String get readerEndOfSurah => 'نهاية السورة';

  @override
  String get readerAtEndOfSurah => 'عند نهاية السورة';

  @override
  String get readerBgLabel => 'الخلفية';

  @override
  String get readerThemeAuto => 'تلقائي';

  @override
  String get readerThemePaper => 'ورقي دافئ';

  @override
  String get readerThemeWarmNight => 'ليل دافئ';

  @override
  String get readerThemeBlack => 'أسود';

  @override
  String get readerThemeSky => 'مع السماء';

  @override
  String get readerThemeSkyHint =>
      'يتحوّل تلقائيًا لخلفية ليلية دافئة بعد المغرب وحتى الفجر حسب موقعك.';

  @override
  String get readerFontLabel => 'الخط';

  @override
  String get readerFontSizeLabel => 'حجم الخط';

  @override
  String get readerLineSpacingLabel => 'تباعد الأسطر';

  @override
  String get readerTajweedTitle => 'تلوين أحكام التجويد';

  @override
  String get readerTajweedSub => 'الألوان من نص تجويد موثوق.';

  @override
  String get readerTajweedMissingTitle => 'بيانات التجويد غير مضافة';

  @override
  String get readerTajweedMissingBody =>
      'لا تتوفر بيانات تلوين التجويد حاليًا حفاظًا على دقة الأحكام.';

  @override
  String get readerAutoScrollTitle => 'قراءة تلقائية (تمرير)';

  @override
  String get readerFocusModeTitle => 'وضع التركيز';

  @override
  String get readerFocusModeSub =>
      'يخفي الشريط العلوي والسفلي. اضغط زر العين للعودة.';

  @override
  String get okAction => 'حسنًا';

  @override
  String get marksScreenTitle => 'علاماتي';

  @override
  String get marksNewCollection => 'مجموعة جديدة';

  @override
  String get marksCollectionNameHint => 'اسم المجموعة';

  @override
  String get marksCollectionLabel => 'المجموعة';

  @override
  String get marksHighlightColorLabel => 'لون التظليل';

  @override
  String get marksNoteOptionalLabel => 'ملاحظة (اختياري)';

  @override
  String get marksDeleteCollectionTitle => 'حذف المجموعة؟';

  @override
  String get marksDeleteCollectionBody =>
      'ستنتقل علاماتها إلى «علامات مرجعية».';

  @override
  String get marksEmptyScreenHint =>
      'لا علامات هنا بعد.\nاضغط على أي آية أثناء القراءة ثم «علامة · تظليل · ملاحظة».';

  @override
  String get editAction => 'تعديل';

  @override
  String get marksListenAndFollow => 'استمع وتابع';

  @override
  String get moodAyahTitle => 'آية لحالتك';

  @override
  String get moodHowDoYouFeel => 'كيف تشعر الآن؟';

  @override
  String get moodChooseSub => 'اختر، وسنعرض عليك آيات تناسب حالك.';

  @override
  String get moodWriteGratitude => 'سجّل امتنانك اليوم';

  @override
  String get moodShuffle => 'رتّبها بشكل آخر';

  @override
  String get moodAudioError => 'تعذّر تشغيل الصوت';

  @override
  String get readingStatsTitle => 'إحصائياتي';

  @override
  String get readingStatsTodayTime => 'وقت اليوم';

  @override
  String get readingStatsAyahsRead => 'آيات قرأتها/سمعتها';

  @override
  String get readingStatsCalendar => 'تقويم القراءة';

  @override
  String readingStatsYourYear(String year) {
    return 'سنتك مع القرآن $year';
  }

  @override
  String get readingStatsShareSummary => 'شارك ملخصك';

  @override
  String get readingStatsShareFailed => 'تعذّرت المشاركة';

  @override
  String readingStatsMyYear(String year) {
    return 'سنتي مع القرآن $year';
  }

  @override
  String get readingStatsWithQuran => 'مع القرآن';

  @override
  String get readingStatsAyahsWord => 'آية';

  @override
  String get readingStatsActiveDays => 'يوم نشط';

  @override
  String get readingStatsMostVisited => 'أكثر سورة صحبتها';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'ختمات مكتملة: $count';
  }

  @override
  String get khatmaPlanTitle => 'خطة الختمة';

  @override
  String get khatmaSetupHeadline => 'ابدأ ختمتك بخطة تناسبك';

  @override
  String get khatmaSetupSub =>
      'نوزّع المصحف (٦٠٤ صفحات) على الأيام، ونتابع تقدّمك تلقائيًا أثناء قراءتك.';

  @override
  String get khatmaPreset30Days => 'ختمة في 30 يومًا';

  @override
  String get khatmaPresetRamadan => 'ختمة رمضان';

  @override
  String get khatmaPreset3Months => 'ختمة في 3 شهور';

  @override
  String get khatmaPresetCustom => 'مدة مخصصة';

  @override
  String khatmaDaysCount(String days) {
    return '$days يومًا';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'وردك اليومي ≈ $pages صفحة';
  }

  @override
  String get khatmaStartDate => 'تاريخ البداية';

  @override
  String get khatmaStartFromLast => 'البدء من حيث توقفت';

  @override
  String get khatmaStartFromLastSub => 'وإلا نبدأ من أول المصحف.';

  @override
  String get khatmaRemindAfterFajr => 'ذكّرني بالورد بعد الفجر';

  @override
  String get khatmaAfterFajrBy => 'بعد الفجر بـ';

  @override
  String get khatmaStartBtn => 'ابدأ الختمة';

  @override
  String khatmaAheadBy(String pages) {
    return 'ما شاء الله! سبقت الخطة بـ $pages صفحة';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'متأخر $pages صفحة عن الخطة';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'اليوم $day من $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target صفحة';
  }

  @override
  String get khatmaTodayWirdShort => 'ورد اليوم';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'فاتك $behind صفحة. اقرأ $remaining صفحة اليوم لتلحق بالخطة، أو وزّعها على باقي الأيام ($perDay صفحة يوميًا).';
  }

  @override
  String get khatmaRespawnPlan => 'أعد توزيع الخطة';

  @override
  String get khatmaOverdueNotice =>
      'انتهت مدة الخطة وما زال هناك صفحات. نكمل بخطة جديدة على ٧ أيام؟';

  @override
  String get yesAction => 'نعم';

  @override
  String get khatmasWord => 'ختمات';

  @override
  String get khatmaLast10NightsTitle => 'تذكير ليالي العشر الأواخر من رمضان';

  @override
  String get khatmaLast10NightsSub =>
      'إشعار كل ليلة بعد العشاء، مع تمييز الليالي الوتر.';

  @override
  String get khatmaFinishedBtn => 'أتممت الختمة';

  @override
  String get khatmaDeletePlan => 'حذف الخطة';

  @override
  String get khatmaDeletePlanBody => 'سيتم حذف تقدّمك في هذه الخطة.';

  @override
  String get khatmaDuaText =>
      'اللهم ارحمني بالقرآن واجعله لي إمامًا ونورًا وهدًى ورحمة.';

  @override
  String get khatmaStartNewBtn => 'ابدأ ختمة جديدة';

  @override
  String get quranSajdaToast => '۩ موضع سجدة تلاوة — يُستحب السجود عند سماعها.';

  @override
  String get quranCloseSurahTip => 'إغلاق السورة';

  @override
  String get quranSearchTip => 'بحث في القرآن';

  @override
  String get quranSurahsListTip => 'قائمة السور';

  @override
  String get quranShowBarsTip => 'إظهار الشريط';

  @override
  String get quranSearchBarPlaceholder =>
      'ابحث بكلمة، أو آية، أو موضوع، أو بصوتك…';

  @override
  String get quranCardKhatmaSub => 'ورد يومي يناسبك';

  @override
  String get quranCardMarksSub => 'علامات وتظليل وملاحظات';

  @override
  String get quranCardMoodSub => 'آيات تناسب ما تشعر به';

  @override
  String get quranCardStatsSub => 'سنتك مع القرآن';

  @override
  String get recitationBgEnabled =>
      'تم تفعيل التلاوة في الخلفية، يمكنك قفل الشاشة الآن';

  @override
  String get recitationCurrentAyah => 'الآية الحالية';

  @override
  String get recitationSelectReciter => 'اختر القارئ';

  @override
  String get searchRecitationFailed => 'تعذّر تشغيل التلاوة';

  @override
  String get searchPickSecondCompare => 'اختر آية ثانية واضغط «قارن»';

  @override
  String get searchFilterResults => 'تصفية النتائج';

  @override
  String get searchSurahLabel => 'السورة';

  @override
  String get searchAllSurahs => 'كل السور';

  @override
  String get searchJuzLabel => 'الجزء';

  @override
  String get searchAllJuz => 'كل الأجزاء';

  @override
  String get searchMakki => 'مكية';

  @override
  String get searchMadani => 'مدنية';

  @override
  String get clearAction => 'مسح';

  @override
  String get applyAction => 'تطبيق';

  @override
  String get searchBoxHint => 'ابحث: كلمة، آية، سورة، موضوع…';

  @override
  String get searchVoiceTip => 'بحث بالصوت';

  @override
  String get searchFilterTip => 'تصفية';

  @override
  String get searchPreparingIndex => 'جارٍ تجهيز فهرس القرآن…';

  @override
  String get searchModeAnywhere => 'أي مكان';

  @override
  String get searchModeStartsWith => 'بداية الآية';

  @override
  String get searchModeEndsWith => 'نهاية الآية';

  @override
  String get searchScopeWholeQuran => 'كل القرآن';

  @override
  String get searchScopeSharedByMe => 'ما شاركته';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'المقارنة مع $surah $ayah — اختر آية ثانية';
  }

  @override
  String get searchNoMarksYet => 'لا علامات بعد';

  @override
  String get searchNoSharedYet => 'لم تشارك آيات بعد';

  @override
  String get searchScopeEmptySub => 'ستظهر هنا آياتك ويمكنك البحث داخلها.';

  @override
  String searchVoiceClosest(String query) {
    return 'أقرب الآيات لما قلته: «$query»';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'هل تقصد: $suggestion؟';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'آيات لحالتك: $mood';
  }

  @override
  String get searchDirectResult => 'نتيجة مباشرة';

  @override
  String get searchFromMarksNotes => 'من علاماتك وملاحظاتك';

  @override
  String searchPartialResults(String count) {
    return 'لا توجد آية فيها كل الكلمات — أقرب $count نتيجة';
  }

  @override
  String searchResultsCount(String count) {
    return '$count نتيجة';
  }

  @override
  String get searchNoResultsSub =>
      'جرّب كلمة أقصر، أو اكتبها بدون تشكيل، أو غيّر وضع البحث والتصفية.';

  @override
  String searchShowMore(String count) {
    return 'عرض المزيد ($count)';
  }

  @override
  String get searchSurahWordsTip => 'كلمات السورة';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count آيات مختارة';
  }

  @override
  String get searchRecentTitle => 'بحثك الأخير';

  @override
  String get searchTryTyping => 'جرّب أن تكتب…';

  @override
  String get searchByMoodTitle => 'بحسب حالتك';

  @override
  String get searchTopicsTitle => 'مواضيع';

  @override
  String get searchVoiceTileTitle => 'تتذكر جزءًا من آية؟ اتلُه بصوتك';

  @override
  String get searchVoiceTileSub => 'نقترح عليك أقرب الآيات';

  @override
  String get micConsentTitle => 'البحث الصوتي في القرآن';

  @override
  String get micConsentSub =>
      'اتلُ جزءًا من الآية التي تتذكرها وسنصل إليها فورًا';

  @override
  String get micPillNoRecord => 'بدون تسجيل';

  @override
  String get micPillInstant => 'بحث فوري';

  @override
  String get micPillOptional => 'اختياري 100%';

  @override
  String get micRow1Title => 'تحويل الصوت إلى نص للبحث فقط';

  @override
  String get micRow1Sub =>
      'يُستخدم الميكروفون فقط لحظة ضغطك على زر البحث الصوتي.';

  @override
  String get micRow2Title => 'خصوصيتك محفوظة بالكامل';

  @override
  String get micRow2Sub =>
      'لا يُسجَّل صوتك ولا يُحفظ ولا يُرسل لأي خادم خاص ببُشرى.';

  @override
  String get micRow3Title => 'تحكم كامل في الصلاحية';

  @override
  String get micRow3Sub => 'يمكنك إلغاء الإذن في أي وقت من إعدادات الهاتف.';

  @override
  String get micPermDeniedBanner =>
      'تم رفض إذن الميكروفون سابقًا من النظام. يمكنك تفعيله من إعدادات التطبيق.';

  @override
  String get micDeniedOnceNote =>
      'لم يتم منح الصلاحية. يمكنك المحاولة مجددًا أو استخدام البحث الكتابي.';

  @override
  String get micAllowBtn => 'موافق، تفعيل البحث الصوتي';

  @override
  String get micOpenSettingsBtn => 'فتح إعدادات التطبيق';

  @override
  String get notNowAction => 'ليس الآن';

  @override
  String get voiceUnavailableErr =>
      'التعرف على الصوت غير متاح على هذا الجهاز أو لم تُمنح صلاحية الميكروفون.';

  @override
  String get voiceRecitePrompt => 'اتلُ الآية التي تتذكرها';

  @override
  String get voiceListening => 'أنا أستمع…';

  @override
  String get searchContextTip => 'السياق';

  @override
  String get searchSimilarAyahsTip => 'آيات تشبهها';

  @override
  String get searchCompareAction => 'قارن';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'وردت بصيغها $occurrences مرة في $ayahs آية من $surahs سورة';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'مكية: $makki · مدنية: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return 'و$count سورة أخرى';
  }

  @override
  String get searchCompareTwoTitle => 'مقارنة آيتين';

  @override
  String get searchCompareDiffHint => 'الكلمات المختلفة مظللة بالأحمر';

  @override
  String get searchSimilarSheetTitle => 'آيات تشبه هذه الآية';

  @override
  String get searchNoSimilarFound => 'لا توجد آيات متشابهة بدرجة كافية.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'أكثر الكلمات تكراراً في $surah';
  }

  @override
  String get searchTopWordsSub =>
      'الصيغ المشتقة مجمّعة معاً · اضغط كلمة للبحث عنها داخل السورة';

  @override
  String get hifzSystemBtn => 'نظام الحفظ';

  @override
  String get hifzSettingsTitle => 'إعدادات الحفظ';

  @override
  String get hifzDailyTargets => 'الأهداف اليومية';

  @override
  String get hifzTimeLabel => 'الوقت';

  @override
  String hifzDailyNewLabel(String count) {
    return 'الحفظ الجديد (دون هدف): $count آية يوميًا';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'المقاطع في كل جلسة مراجعة: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'أطول فاصل بين مراجعتين: $days يومًا';
  }

  @override
  String get hifzWhileLearning => 'أثناء الحفظ والمراجعة';

  @override
  String hifzRepeatListen(String count) {
    return 'تكرار سماع الآية: $count مرات';
  }

  @override
  String get hifzHintInReviews => 'تلميح في المراجعة';

  @override
  String get hifzHintInReviewsSub => 'عرض أول كلمات المقطع قبل التسميع.';

  @override
  String get hifzRemindersSection => 'التذكيرات والتشجيع';

  @override
  String get hifzDailyNewReminder => 'وردك الجديد كل صباح';

  @override
  String get hifzReviewReminder => 'تذكير المراجعة';

  @override
  String get hifzStreakProtection => 'حماية سلسلة الأيام (إن لم تراجع)';

  @override
  String get hifzComebackTitle => 'رسائل «اشتقنا إليك» بعد الانقطاع';

  @override
  String get hifzComebackSub => 'تذكير لطيف بعد ٢ و٤ و٧ و١٤ يومًا بلا مراجعة.';

  @override
  String get hifzReminderFootnote =>
      'كل تذكير يحمل حديثًا أو آية تشجيعية، ويُلغى تلقائيًا إن كنت قد أنجزت ما يخصه.';

  @override
  String get hifzStatsTitle => 'إحصائيات وإنجازات';

  @override
  String get hifzAyahsMemorised => 'آية محفوظة';

  @override
  String get hifzStrengthLabel => 'قوة الحفظ';

  @override
  String get hifzReviewsDone => 'مراجعات';

  @override
  String get hifzNewThisWeek => 'آيات هذا الأسبوع';

  @override
  String get hifzTotalTime => 'إجمالي الوقت';

  @override
  String get hifzExamAverage => 'متوسط الاختبارات';

  @override
  String get hifzLast30Days => 'آخر ٣٠ يومًا';

  @override
  String get hifzLegendNew => 'حفظ جديد';

  @override
  String get hifzLegendReview => 'مراجعة';

  @override
  String get hifzExamsSection => 'الاختبارات';

  @override
  String get hifzExamOral => 'شفهي';

  @override
  String get hifzExamQuiz => 'أسئلة';

  @override
  String get hifzAchievementsSection => 'الإنجازات';

  @override
  String get hifzSearchSurahHint => 'ابحث عن سورة…';

  @override
  String get hifzNewAchievementTitle => 'إنجاز جديد!';

  @override
  String get alhamdulillahAction => 'الحمد لله';

  @override
  String get hifzToReviewLabel => 'للمراجعة';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'اليوم: $newAyahs جديدة · $reviews مراجعة';
  }

  @override
  String get hifzBeginJourney => 'ابدأ رحلتك بأول مقطع 🌱';

  @override
  String get hifzReviewNowPrompt => 'راجع الآن قبل أن يتفلّت المحفوظ';

  @override
  String get hifzReviewsDoneMsg => 'أنجزت مراجعاتك — بارك الله فيك 🌟';

  @override
  String get hifzStartReview => 'ابدأ المراجعة';

  @override
  String get hifzLearnNewBtn => 'احفظ جديدًا';

  @override
  String get hifzYourGoalSection => 'هدفك';

  @override
  String get hifzSetGoalTitle => 'حدّد هدف حفظك';

  @override
  String get hifzSetGoalSub =>
      'اختر ما تريد حفظه والمدة، ونحسب لك وردك اليومي ونذكّرك به.';

  @override
  String get hifzToolsSection => 'أدواتك';

  @override
  String get hifzQuizTitle => 'اختبار أسئلة';

  @override
  String get hifzQuizSub => 'اختبر حفظك';

  @override
  String get hifzOralSub => 'لمُسمِّع أو معلّم';

  @override
  String get hifzMyMapTitle => 'خريطة حفظي';

  @override
  String get hifzMyMapSub => 'السور والأجزاء';

  @override
  String get hifzLast14Days => 'آخر ١٤ يومًا';

  @override
  String get hifzWeakestPortions => 'أضعف محفوظاتك';

  @override
  String get hifzReviewThem => 'راجعها';

  @override
  String get hifzGoalComplete => 'أتممت هدفك — الحمد لله 🎉';

  @override
  String get hifzGoalOverdue => 'تجاوزت الموعد — عدّل الهدف أو مدّده';

  @override
  String hifzGoalAhead(String amount) {
    return 'أنت في المسار — متقدّم بـ $amount';
  }

  @override
  String hifzGoalBehind(String amount) {
    return 'متأخر $amount — زد وردك قليلًا';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days يوم دراسة متبقٍّ';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'بوتيرتك تنتهي $date';
  }

  @override
  String get hifzRestDayToday => 'اليوم يوم راحة 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'وردك اليوم: $perDay · أنجزت $done';
  }

  @override
  String get hifzEditGoal => 'تعديل الهدف';

  @override
  String get hifzGoalScreenTitle => 'هدف الحفظ';

  @override
  String get hifzWhatToMemorise => 'ماذا تريد أن تحفظ؟';

  @override
  String get hifzRangeAmma => 'جزء عمّ';

  @override
  String get hifzRangeJuz2930 => 'الجزآن ٢٩ و٣٠';

  @override
  String get hifzRangeWholeQuran => 'القرآن كاملًا';

  @override
  String get hifzRangeJuzRange => 'من جزء إلى جزء';

  @override
  String get hifzRangeSurahRange => 'من سورة إلى سورة';

  @override
  String get hifzFromJuz => 'من جزء';

  @override
  String get hifzToJuz => 'إلى جزء';

  @override
  String get hifzStartFromEnd => 'ابدأ من آخر النطاق';

  @override
  String get hifzStartFromEndSub =>
      'الطريقة المعتادة للمبتدئين: من الناس إلى النبأ (سور قصيرة أولًا).';

  @override
  String get hifzTimeframeSection => 'الوقت الذي تحتاجه';

  @override
  String get hifzPickDateMode => 'أحدّد التاريخ';

  @override
  String get hifzPickPaceMode => 'أحدّد وردي اليومي';

  @override
  String get hifzFinishByLabel => 'أريد أن أنهي بحلول';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'وردي: $amount يوميًا';
  }

  @override
  String get hifzRestDaysLabel => 'أيام الراحة (بلا حفظ جديد)';

  @override
  String get hifzDaySat => 'السبت';

  @override
  String get hifzDaySun => 'الأحد';

  @override
  String get hifzDayMon => 'الاثنين';

  @override
  String get hifzDayTue => 'الثلاثاء';

  @override
  String get hifzDayWed => 'الأربعاء';

  @override
  String get hifzDayThu => 'الخميس';

  @override
  String get hifzDayFri => 'الجمعة';

  @override
  String get hifzYourPlanSection => 'خطتك';

  @override
  String get hifzAlreadyMemorisedRange =>
      'هذا النطاق محفوظ بالكامل عندك بالفعل 🎉 اختر نطاقًا آخر.';

  @override
  String get hifzPlanTotalLabel => 'المطلوب';

  @override
  String get hifzPlanDoneLabel => 'محفوظ';

  @override
  String get hifzPlanRemainingLabel => 'المتبقي';

  @override
  String get hifzPlanNewEachDay => 'وردك الجديد';

  @override
  String get hifzPageUnit => 'صفحة';

  @override
  String get hifzPlanFinishLabel => 'تنتهي في';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days يوم دراسة';
  }

  @override
  String get hifzDailyTimeLabel => 'الوقت اليومي';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes دقيقة (تقديري)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ الورد كبير — للثبات ننصح بأقل من ١٢ آية يوميًا. مدّد المدة قليلًا.';

  @override
  String get hifzSetGoalBtn => 'اعتمد الهدف';

  @override
  String get hifzUpdateGoalBtn => 'حدّث الهدف';

  @override
  String get hifzGoalSavedSnack => 'تم اعتماد هدفك — وسنذكّرك بوردك كل يوم 💚';

  @override
  String get hifzRemoveGoalBtn => 'حذف الهدف';

  @override
  String get hifzAlsoSection => 'وأيضًا';

  @override
  String get hifzCurrentGoalLabel => 'هدفك الحالي';

  @override
  String get hifzCompleteTag => 'مكتمل 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return 'متقدّم بـ $amount';
  }

  @override
  String hifzBehindByShort(String amount) {
    return 'متأخر $amount';
  }

  @override
  String get hifzAddWhatIKnow => 'أضف ما أحفظه';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz جزء كامل  ·  $surahs سورة كاملة';
  }

  @override
  String get hifzJuzPlural => 'الأجزاء';

  @override
  String get hifzSurahsPlural => 'السور';

  @override
  String get hifzTapSurahHint => 'اضغط على سورة للتفاصيل';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total آية محفوظة';
  }

  @override
  String get hifzNothingInSurahYet => 'لا يوجد محفوظ في هذه السورة بعد.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'الآيات $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'المراجعة';

  @override
  String get hifzNowLabel => 'الآن';

  @override
  String get hifzReviewAction => 'راجع';

  @override
  String get hifzRemovePortionTitle => 'حذف من المحفوظ؟';

  @override
  String get hifzRemovePortionBody => 'سيُحذف هذا المقطع من نظام المراجعة.';

  @override
  String get hifzImportTitle => 'أضف ما تحفظه مسبقًا';

  @override
  String get hifzImportSub =>
      'نقسّمه إلى مقاطع ونوزّع مراجعتها على الأيام القادمة كي لا تتراكم عليك.';

  @override
  String hifzJuzNum(String num) {
    return 'الجزء $num';
  }

  @override
  String get hifzFromPrefix => 'من';

  @override
  String get hifzToPrefix => 'إلى';

  @override
  String get hifzHowWellKnow => 'كيف حفظك لها؟';

  @override
  String get hifzLevelWeak => 'ضعيف';

  @override
  String get hifzLevelMedium => 'متوسط';

  @override
  String get hifzLevelStrong => 'قوي';

  @override
  String get hifzAlreadyAddedRange => 'كل هذا النطاق مضاف مسبقًا.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return 'أُضيف $count مقطعًا إلى مراجعتك 💚';
  }

  @override
  String get hifzReviewTitle => 'المراجعة';

  @override
  String get hifzAudioPlayError => 'تعذّر تشغيل الصوت';

  @override
  String get hifzAudioConnError => 'تعذّر تشغيل الصوت — تأكد من الاتصال';

  @override
  String get hifzNothingToReview => 'لا مراجعات اليوم 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'محفوظك في أمان. يمكنك حفظ مقطع جديد أو إجراء اختبار.';

  @override
  String get hifzPracticeAgain => 'إعادة';

  @override
  String get hifzReciteThenShow => 'اقرأ المقطع كاملًا من حفظك ثم اضغط «أظهر»';

  @override
  String get hifzHintLabel => 'تلميح';

  @override
  String get hifzShowBtn => 'أظهر';

  @override
  String get hifzRepeatedNext => 'كرّرتها، التالي';

  @override
  String get hifzHowWellRecalled => 'كيف كان تذكّرك؟';

  @override
  String get hifzGradeForgot => 'نسيت';

  @override
  String get hifzGradeHard => 'بصعوبة';

  @override
  String get hifzGradeGood => 'جيد';

  @override
  String get hifzGradeEasy => 'ممتاز';

  @override
  String get hifzSolidLabel => 'متقنة';

  @override
  String get hifzSessionTime => 'وقت الجلسة';

  @override
  String hifzLeftKeepGoing(String count) {
    return 'تبقّى $count — تابع المراجعة';
  }

  @override
  String get hifzLearnTitle => 'حفظ جديد';

  @override
  String get hifzLearnIntro =>
      'نمشي معك خطوة بخطوة: استماع، قراءة، ثم تسميع بتلميحات أقل فأقل.';

  @override
  String get hifzSuggestedToday => 'المقترح لك اليوم';

  @override
  String get hifzGoalShortLabel => 'هدفك';

  @override
  String get hifzDayUnit => 'يوم';

  @override
  String get hifzFromAyah => 'من آية';

  @override
  String get hifzToAyah => 'إلى آية';

  @override
  String get hifzLongPortionWarn =>
      'المقطع طويل — الأفضل أن يكون ١٥ آية فأقل ليسهل ضبطه.';

  @override
  String get hifzOverlapWarn =>
      'في هذا النطاق آيات محفوظة بالفعل. اختر نطاقًا آخر.';

  @override
  String get hifzStartMemorising => 'ابدأ الحفظ';

  @override
  String get hifzStep1Listen => '١) استمع';

  @override
  String hifzStep1Hint(String times) {
    return 'استمع للآية بتركيز وانظر إلى نطقها. ستُكرَّر $times مرات.';
  }

  @override
  String get hifzStep2Read => '٢) اقرأ بصوت مسموع';

  @override
  String get hifzStep2Hint =>
      'اقرأ الآية بصوتك ٣ مرات، وعدّ كل مرة بزر «قرأتها».';

  @override
  String hifzStep3Recall(String level) {
    return '٣) تسميع — المستوى $level من ٤';
  }

  @override
  String get hifzStep3FullHidden =>
      'الآية مخفية بالكامل. اتلُها من حفظك ثم تحقّق.';

  @override
  String get hifzStep3PartialHidden =>
      'بعض الكلمات مخفية. أكمل الآية من حفظك ثم تحقّق.';

  @override
  String get hifzStep4Chain => '٤) اربط الآيات';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'اتلُ من الآية $from إلى $to متصلةً من حفظك، ثم تحقّق.';
  }

  @override
  String get hifzKnowItTestMe => 'أعرفها — اختبرني';

  @override
  String get hifzPlayBtn => 'تشغيل';

  @override
  String get hifzIListenedNext => 'سمعتها — التالي';

  @override
  String get hifzSkipAudio => 'تخطّي الصوت';

  @override
  String hifzIReadItCount(String count) {
    return 'قرأتها ($count/٣)';
  }

  @override
  String get hifzGreatNext => 'أحسنت — التالي';

  @override
  String get hifzCheckBtn => 'تحقّق';

  @override
  String get hifzTryAgainBtn => 'أعد المحاولة';

  @override
  String get hifzGotItBtn => 'أصبت';

  @override
  String get hifzOverlapSaveErr =>
      'تعذّر حفظ المقطع لأنه يتداخل مع محفوظ سابق.';

  @override
  String get hifzMemorisedDoneTitle => 'ما شاء الله! أتممت الحفظ';

  @override
  String get hifzSrsReminderInfo =>
      'سنذكّرك بمراجعته غدًا، ثم بعد ٣ أيام، ثم أسبوع… حتى يثبت بإذن الله.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'اليوم حفظت $todayNew · تقدّم هدفك $pct';
  }

  @override
  String get hifzLearnNextPortion => 'احفظ المقطع التالي';

  @override
  String get hifzExamTitle => 'الاختبار';

  @override
  String get hifzScopeMine => 'محفوظاتي';

  @override
  String get hifzScopeWeakest => 'الأضعف عندي';

  @override
  String get hifzExamTooLittle =>
      'النطاق صغير جدًا للاختبار. احفظ المزيد أو اختر سورة/جزءًا.';

  @override
  String get hifzExamPrepError => 'تعذّر تجهيز الأسئلة لهذا النطاق.';

  @override
  String get hifzExamTestHeading => 'اختبر حفظك';

  @override
  String get hifzOralExaminerTab => 'شفهي (مُسمِّع)';

  @override
  String get hifzOralDesc =>
      'للمُحفِّظ أو الوالد: يقرأ الطالب والمُمتحِن يتابع ويقيّم، والدرجة من ١٠٠.';

  @override
  String get hifzQuizDesc =>
      'أسئلة متنوعة بخيارات متشابهة عن قصد، لتكشف الحفظ الحقيقي.';

  @override
  String get hifzScopeSection => 'النطاق';

  @override
  String get hifzNumPrompts => 'عدد المقاطع';

  @override
  String get hifzNumQuestions => 'عدد الأسئلة';

  @override
  String get hifzOralAyahsPrompt => 'كم آية يتلو الطالب بعد كل مقطع؟';

  @override
  String get hifzQuestionTypes => 'أنواع الأسئلة';

  @override
  String get hifzTimedLabel => 'اختبار بوقت (٣٠ ثانية للسؤال)';

  @override
  String get hifzStartExamBtn => 'ابدأ الاختبار';

  @override
  String get hifzRecentExams => 'آخر اختباراتك';

  @override
  String get hifzPlayAgain => 'أعد الاستماع';

  @override
  String get hifzCorrectFeedback => 'أحسنت! إجابة صحيحة ✓';

  @override
  String get hifzTimeUpFeedback => 'انتهى الوقت ⏱';

  @override
  String get hifzRightAnswerLabel => 'الإجابة الصحيحة:';

  @override
  String get hifzSeeResultBtn => 'عرض النتيجة';

  @override
  String get hifzNextBtn => 'التالي';

  @override
  String get hifzReadToStudent => 'اقرأ هذه الآية على الطالب:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'اطلب من الطالب أن يكمل من الآية $from إلى $to من حفظه.';
  }

  @override
  String get hifzShowAnswerExaminer => 'أظهر الإجابة للمُمتحِن';

  @override
  String get hifzScoreStudent => 'قيّم تلاوة الطالب:';

  @override
  String get hifzOralFlawless => 'متقن';

  @override
  String get hifzOralHesitant => 'تردّد';

  @override
  String get hifzOralMistakes => 'أخطاء';

  @override
  String get hifzOralFailed => 'لم يعرف';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score من $total درجة';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score صحيحة من $total';
  }

  @override
  String get hifzResultExcellent => 'ما شاء الله، حفظ متقن 🌟';

  @override
  String get hifzResultGood => 'أداء جيد — راجع مواضع الخطأ لتثبيتها.';

  @override
  String get hifzResultNeedsWork =>
      'لا بأس، هذا الاختبار يكشف ما يحتاج مراجعة. سنعيده لك قريبًا.';

  @override
  String get hifzYourAverage => 'متوسط اختباراتك';

  @override
  String hifzYourMistakesCount(String count) {
    return 'أخطاؤك ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'الأجزاء التي أخطأت فيها أُعيدت إلى مراجعة اليوم تلقائيًا.';

  @override
  String get hifzSpotsToRevise => 'مواضع تحتاج مراجعة';

  @override
  String get hifzNewExamBtn => 'اختبار جديد';

  @override
  String hifzReviewNowCount(String count) {
    return 'راجع الآن ($count)';
  }

  @override
  String get sahabaTitle => 'اعرف الصحابي';

  @override
  String get sahabaDiffEasy => 'سهل';

  @override
  String get sahabaDiffMedium => 'متوسط';

  @override
  String get sahabaDiffHard => 'صعب';

  @override
  String sahabaTodayDate(String date) {
    return 'اليوم • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'أمس • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return 'أول أمس • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return 'قبل $days أيام • $date';
  }

  @override
  String get sahabaGreetMorning => 'صباح النور';

  @override
  String get sahabaGreetAfternoon => 'طاب يومك';

  @override
  String get sahabaGreetEvening => 'مساء الخير';

  @override
  String get sahabaJourneyBeginsTitle => 'رحلتك تبدأ الآن';

  @override
  String get sahabaJourneyBeginsBody =>
      'جاوب سؤال اليوم واحصل على أول وسام لك.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'سلسلة $days أيام في انتظارك';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'جاوب قبل منتصف الليل لتحافظ عليها وتنال ٥ نقاط إضافية.';

  @override
  String get sahabaTodayReadyBody =>
      'سؤال اليوم جاهز، وقت قصير يصنع فرقًا كبيرًا.';

  @override
  String get sahabaChestReadyTitle => 'صندوقك جاهز!';

  @override
  String get sahabaChestReadyBody =>
      'أنجزت مهام اليوم، افتح الصندوق في الساحة واحصل على مساعدات.';

  @override
  String get sahabaAlmostRankTitle => 'اقتربت من رتبة جديدة';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'باقي $pts نقطة فقط لتصل إلى «$rank».';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'عندك $count سؤال فائت';
  }

  @override
  String get sahabaMissedCountBody =>
      'كل إجابة صحيحة، حتى القديمة، تفتح لك وسامًا جديدًا.';

  @override
  String get sahabaOutstandingTitle => 'أداء ممتاز';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'دقتك $pct٪ حتى الآن. أنت على الطريق الصحيح!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'أحسنت اليوم';

  @override
  String get sahabaWellDoneTodayBody =>
      'كل سؤال يقرّبك أكثر من سيرة الصحابة. نلقاك غدًا بإذن الله.';

  @override
  String get sahabaSeerahRanks => 'رتب السيرة';

  @override
  String get sahabaSeerahRanksSub => 'كل إجابة صحيحة تقرّبك من الرتبة التالية';

  @override
  String get sahabaYourRankUpper => 'رتبتك';

  @override
  String get sahabaPointsUnit => 'نقطة';

  @override
  String get sahabaPtsShort => 'نقطة';

  @override
  String get sahabaHighestRankReached => '👑 وصلت لأعلى رتبة، بارك الله فيك';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return 'باقي $pts نقطة إلى $rank';
  }

  @override
  String get sahabaStatAnswered => 'أجبت';

  @override
  String get sahabaStatAccuracy => 'الدقة';

  @override
  String get sahabaStatMedals => 'أوسمة';

  @override
  String get sahabaArenaTitle => 'ساحة التحدي';

  @override
  String get sahabaArenaDefaultSub =>
      'تحدي العشرة • تحدي البقاء • مهام ومكافآت';

  @override
  String get sahabaArenaChestSub => '🎁 صندوقك جاهز! افتحه الآن';

  @override
  String get sahabaArenaDailyWaiting => 'تحدي العشرة بانتظارك';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'أكمل تحدي العشرة • باقي $left';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'رقمك القياسي في البقاء: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 سؤال اليوم';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts نقطة';
  }

  @override
  String get sahabaWellDone => 'أحسنت!';

  @override
  String get sahabaNotThisTime => 'ليست هذه المرة';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'الإجابة: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'هل تعلم؟';

  @override
  String get sahabaNiceTry => 'محاولة جميلة! كل يوم فرصة جديدة 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'سؤال فاتك ($count متبقي)';
  }

  @override
  String get sahabaFinishedAll => '🎉 خلّصت كل الأسئلة المتاحة';

  @override
  String get sahabaNewQuestionIn => 'سؤال جديد بعد ';

  @override
  String get sahabaAcedToday => 'أنجزت تحدّي اليوم بنجاح!';

  @override
  String get sahabaAttemptDone => 'انتهت محاولة اليوم';

  @override
  String get sahabaKeepStreakTomorrow => 'عودتك غدًا تحافظ على سلسلتك 🔥';

  @override
  String get sahabaTomorrowNewChance => 'غدًا فرصة جديدة بإذن الله';

  @override
  String get sahabaTomorrowQuestionIn => 'سؤال الغد بعد ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'جاوب على سؤال فاتك ($count)';
  }

  @override
  String get sahabaYourJourney => 'رحلتك';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'آخر $days يومًا • $ok إجابة صحيحة';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 أسئلة فاتتك ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'جاوبها في أي وقت بنصف النقاط، وتفتح لك أوسمة';

  @override
  String get sahabaStartBtn => 'ابدأ';

  @override
  String get sahabaShowMoreBtn => 'عرض المزيد';

  @override
  String get sahabaMedalsTitle => '🏅 الأوسمة والجوائز';

  @override
  String get sahabaAllMedalsCollected => '👑 جمعت كل الأوسمة، ما شاء الله!';

  @override
  String get sahabaNextMedalHint => 'إجابة صحيحة واحدة تفتح وسامًا جديدًا';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 جاوب $count إجابة صحيحة لتفتح هذا الوسام';
  }

  @override
  String get sahabaCorrectExcl => 'إجابة صحيحة!';

  @override
  String get sahabaNewMedal => 'وسام جديد';

  @override
  String get sahabaNewRankUnlocked => 'ارتقيت لرتبة جديدة!';

  @override
  String get sahabaThanksBtn => 'مبارك، شكرًا!';

  @override
  String get sahabaMedalWord => 'وسام';

  @override
  String get sahabaYouBadge => 'رتبتك';

  @override
  String get sahabaStartingRank => 'البداية';

  @override
  String sahabaPointsToGo(String pts) {
    return 'باقي $pts نقطة';
  }

  @override
  String get sahabaGotItBadge => 'أجبت صح';

  @override
  String get sahabaMissedBadge => 'لم تُصب';

  @override
  String sahabaDiffUpToast(String level) {
    return 'ارتفعت الصعوبة: $level';
  }

  @override
  String get sahabaCombo5Toast => 'كومبو! ٥ إجابات متتالية';

  @override
  String get sahabaOnFire3Toast => 'أنت مشتعل! ٣ متتالية';

  @override
  String sahabaInARowToast(String count) {
    return '$count متتالية، رائع!';
  }

  @override
  String get sahabaLeaveTitle => 'الخروج من التحدي؟';

  @override
  String get sahabaLeaveDailyBody =>
      'سؤال الآن سيُحسب إجابة خاطئة، وتقدر تكمل بقية الأسئلة لاحقًا اليوم. الوقت لا يتوقف.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'ستنتهي محاولتك الحالية، ورقمك القياسي محفوظ. الوقت لا يتوقف.';

  @override
  String get sahabaKeepPlaying => 'أكمل اللعب';

  @override
  String get sahabaLeaveBtn => 'خروج';

  @override
  String get sahabaArenaSubtitle => 'اختبر معرفتك بالصحابة تحت الضغط';

  @override
  String sahabaBestLabel(String best) {
    return 'الأفضل $best';
  }

  @override
  String get sahabaSkipWord => 'تخطي';

  @override
  String get sahabaDaily10Title => 'تحدي العشرة';

  @override
  String get sahabaDaily10Sub => 'نفس الأسئلة للجميع • محاولة واحدة';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'أكمل التحدي • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'ابدأ التحدي';

  @override
  String get sahabaDaily10Rule =>
      '٢٠ ثانية لكل سؤال. لو خرجت أثناء سؤال يُحسب خاطئًا.';

  @override
  String get sahabaNextChallengeIn => 'التحدي القادم بعد ';

  @override
  String get sahabaCopyChallengeFriends => 'انسخ نتيجتك وتحدّى صحابك';

  @override
  String get sahabaSurvivalTitle => 'تحدي البقاء';

  @override
  String get sahabaSurvivalDesc =>
      '٣ أرواح وأسئلة تزداد صعوبة من السهل للمتوسط للصعب. إلى أين تصل؟';

  @override
  String get sahabaStartSurvivalBtn => 'ابدأ البقاء';

  @override
  String get sahabaDailyQuestsTitle => 'مهام اليوم';

  @override
  String get sahabaDailyQuestsSub => 'أنجزها كلها لتفتح الصندوق';

  @override
  String get sahabaQuestAnswerToday => 'جاوب سؤال اليوم';

  @override
  String get sahabaQuestFinishDaily10 => 'خلّص تحدي العشرة';

  @override
  String get sahabaQuest5InRow => '٥ إجابات صح ورا بعض';

  @override
  String get sahabaChestStreak => '🔥 سلسلة الصناديق';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/٧ • الصندوق الكبير في اليوم ٧';
  }

  @override
  String get sahabaChestOpenedToday => 'فتحت صندوق اليوم';

  @override
  String get sahabaOpenChestBtn => 'افتح الصندوق (مساعدات مجانية)';

  @override
  String get sahabaFinishQuestsChest => 'أنجز المهام لتفتح الصندوق';

  @override
  String get sahabaGetReady => 'استعد…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec ثانية';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'السؤال $num من $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'السؤال $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'انتهى الوقت!';

  @override
  String get sahabaWrongAnswer => 'إجابة خاطئة';

  @override
  String get sahabaResultsBtn => 'النتيجة';

  @override
  String get sahabaGradePerfect => 'مثالي!';

  @override
  String get sahabaGradeExcellent => 'ممتاز!';

  @override
  String get sahabaGradeGood => 'أداء جيد';

  @override
  String get sahabaGradeTomorrow => 'غدًا أفضل بإذن الله';

  @override
  String get sahabaGradeNewRecord => 'رقم قياسي جديد!';

  @override
  String get sahabaGradeChampion => 'بطل السيرة';

  @override
  String get sahabaGradeWarrior => 'محارب شجاع';

  @override
  String get sahabaGradeGoodStart => 'بداية جيدة';

  @override
  String get sahabaDaily10ResultTitle => 'نتيجة تحدي العشرة';

  @override
  String get sahabaSurvivalOverTitle => 'انتهت محاولة البقاء';

  @override
  String get sahabaPersonalBestBadge => 'رقم قياسي';

  @override
  String get sahabaCombo5TodayBadge => 'كومبو ٥ اليوم';

  @override
  String get sahabaStatCorrect => 'صحيحة';

  @override
  String get sahabaStatWrong => 'خاطئة';

  @override
  String get sahabaStatYourBest => 'رقمك القياسي';

  @override
  String get sahabaStatTopStage => 'أعلى مرحلة';

  @override
  String get sahabaPlayAgainBtn => 'العب مرة أخرى';

  @override
  String get sahabaBackToArena => 'العودة للساحة';

  @override
  String get sahabaGrandChest => 'الصندوق الكبير!';

  @override
  String get sahabaChestOpened => 'فتحت الصندوق!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 سلسلة الصناديق: $days يوم';
  }

  @override
  String get sahabaAwesomeBtn => 'رائع!';

  @override
  String get lifeUndoAction => 'تراجع';

  @override
  String get lifeRamadanTitle => 'نيّات رمضان';

  @override
  String get lifeRamadanCompletedToday => '🌙 ما شاء الله! أتممت نيّات اليوم';

  @override
  String get lifeIntentionRemoved => 'اتحذفت النيّة';

  @override
  String get lifeSealTitle => 'اختم نيّاتك 🔒';

  @override
  String get lifeSealBody =>
      'النيّات المختومة هتختفي لحد أول رمضان ومش هتقدر تعدّلها أو تحذفها، وبعدها تتفتح لك تتابعها يوم بيوم. تقدر تضيف نيّات جديدة بعد الختم.';

  @override
  String get lifeNotYetBtn => 'لسه';

  @override
  String get lifeSealBtn => 'اختم';

  @override
  String get lifeNextRamadanTitle => 'رمضان الجاي 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'هنحفظ نتيجتك ($pct٪) في سجلّك. تحب نرحّل النيّات اللي ما اكتملتش ($count) للسنة الجاية؟';
  }

  @override
  String get lifeStartFreshBtn => 'ابدأ من الصفر';

  @override
  String get lifeCarryOverBtn => 'رحّل غير المكتمل';

  @override
  String get lifeNewIntention => 'نيّة جديدة';

  @override
  String get lifeEditIntention => 'تعديل النيّة';

  @override
  String get lifeIntentionHint => 'مثلًا: أختم القرآن مرتين';

  @override
  String get lifeTrackDailyTitle => 'أتابعها كل يوم في رمضان';

  @override
  String get lifeTrackDailySub => '٣٠ خانة، تعلّم عليها كل يوم';

  @override
  String get lifeOneTimeGoalSub => 'مرة واحدة وتتحقق';

  @override
  String get lifeQuickIdeas => 'أفكار سريعة';

  @override
  String get lifeWriteFirstIntention =>
      'اكتب أول نيّة ليك.\nكل نيّة نقطة تقدر تتابعها وتعدّلها.';

  @override
  String get lifeAddOneTap => 'أفكار تضيفها بلمسة';

  @override
  String lifeUntilRamadan(String year) {
    return 'باقي على رمضان $year هـ';
  }

  @override
  String get lifeDaysWord => 'يوم';

  @override
  String get lifePrepareRamadanSub =>
      'جهّز نيّاتك من دلوقتي؛ اللي بيخطّط لرمضان بيستقبله بقلب فاضي ونيّة واضحة.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count نيّة مختومة مستنياك أول رمضان';
  }

  @override
  String get lifeSealWrittenBtn => 'اختم النيّات المكتوبة';

  @override
  String get lifeRamadanKareem => 'رمضان كريم 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'اليوم $day من ٣٠';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 العشر الأواخر: شدّ المئزر وتحرَّ ليلة القدر في الوتر من لياليها.';

  @override
  String get lifeSmallDeedToday => 'عمل صغير لليوم';

  @override
  String get lifeEidMubarakHeading => '🌙 عيدك مبارك. حققت إيه من دي؟';

  @override
  String get lifeAfterMsgGreat =>
      'ما شاء الله! رمضان مثمر. ثبّتك الله على الطاعة بعده.';

  @override
  String get lifeAfterMsgGood =>
      'خطوات طيبة. ما فاتك يتعوّض بالمداومة بعد رمضان.';

  @override
  String get lifeAfterMsgGentle =>
      'لا تحزن؛ الله يقبل القليل الدائم. ابدأ من جديد برمضان الجاي.';

  @override
  String get lifeWriteNextRamadan => 'اكتب لرمضان الجاي';

  @override
  String get lifeNoIntentionsThisYear =>
      'ما كانش فيه نيّات السنة دي. ابدأ من دلوقتي لرمضان الجاي.';

  @override
  String get lifePastRamadans => 'رمضاناتك السابقة';

  @override
  String lifeIntentionsCount(String count) {
    return '$count نيّات';
  }

  @override
  String get lifeSealedIntention => 'نيّة مختومة';

  @override
  String get lifeDailyFreq => 'كل يوم';

  @override
  String get lifeOnceFreq => 'مرة واحدة';

  @override
  String get lifeYourAgeTitle => 'في سنّك';

  @override
  String lifeGoalAtAge(String age) {
    return 'هدفي في سنّ $age';
  }

  @override
  String get lifeGoalYearHint => 'إيه اللي عايز تنجزه السنة دي؟';

  @override
  String get lifeChangeBirthDate => 'تغيير تاريخ الميلاد';

  @override
  String get lifeGridTitle => 'شبكة عمرك';

  @override
  String get lifeGridSub =>
      'كل دايرة سنة. المنوّرة بالذهب فيها محطات من السيرة. اضغط على أي سنة.';

  @override
  String get lifeDuaFortyTitle => 'دعاء بلوغ الأربعين';

  @override
  String get lifeHadithLifespan =>
      '«أعمار أمتي ما بين الستين إلى السبعين، وأقلّهم من يجوز ذلك» — الترمذي';

  @override
  String get lifeAgesApproxNote =>
      'الأعمار تقريبية، وفي بعضها خلاف بين أهل السير.';

  @override
  String get lifeAgeIntro => 'اكتشف مين من الصحابة والعلماء عمل إيه في سنّك';

  @override
  String get lifePickBirthDate => 'اختار تاريخ ميلادك';

  @override
  String get lifeChirp1 => 'كل يوم عدّى ليك فرصة. اسأل نفسك: عملت فيه إيه؟';

  @override
  String get lifeChirp2 => 'الصحابة كانوا بشر زيك، والفرق إنهم بدأوا بدري.';

  @override
  String get lifeChirp3 => 'اغتنم شبابك قبل هرمك.';

  @override
  String get lifeHappyBirthday => '🎂 كل سنة وانت طيب! عام جديد وهدف جديد';

  @override
  String get lifeYouAreLabel => 'سنّك';

  @override
  String get lifeYearsUnit => 'سنة';

  @override
  String get lifeDaysLived => 'يوم عشته';

  @override
  String get lifePrayersPassed => 'صلاة مرّت';

  @override
  String get lifeRamadansPassed => 'رمضان مرّ';

  @override
  String lifeDaysToBirthday(String days) {
    return 'باقي $days يوم على ميلادك';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'قدوة اليوم · في سنّ $age';
  }

  @override
  String get lifeSavedFilter => 'المفضلة';

  @override
  String get lifeSavedStoriesTitle => '⭐ محطاتك المفضلة';

  @override
  String lifeAtAgeHeading(String age) {
    return 'في سنّ $age';
  }

  @override
  String get lifeYourAgeTag => ' (سنّك)';

  @override
  String get lifeNothingSavedYet => 'لسه ما حفظتش حاجة. اضغط ⭐ على أي قصة.';

  @override
  String get lifeNoStoryAtAge =>
      'مفيش محطة مسجّلة في السنّ ده، بس هنا أقرب المحطات:';

  @override
  String lifeAgeTagShort(String age) {
    return 'سنّ $age';
  }

  @override
  String get lifeWhatLiesAhead => 'اللي مستنيك قدّام';

  @override
  String get lifeGoalThisYear => 'هدفي لهذه السنة';

  @override
  String get lifeWriteOneGoalHint =>
      'اكتب هدفًا واحدًا تعاهد نفسك عليه في سنّك ده';

  @override
  String get lifeGoalYearPassed => 'عدّت سنة. حققته؟ اضغط لكتابة هدف جديد';

  @override
  String get lifeDuaJarTitle => 'جرّة الدعاء';

  @override
  String get lifeJarFullSnack => '🫙 امتلأت جرّتك اليوم. تقبّل الله منك';

  @override
  String get lifeWhoPrayFor => 'مين تحب تدعيله؟';

  @override
  String get lifeNameOrDescHint => 'اسم أو وصف';

  @override
  String get lifeAddToJarBtn => 'أضف للجرّة';

  @override
  String get lifeRemovedFromJar => 'اتشال من الجرّة';

  @override
  String get lifeAddSomeoneBtn => 'أضف شخصًا';

  @override
  String get lifeJarEmptyTitle => 'جرّتك فاضية';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'دعوت لـ $done من $total';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'أفضل سلسلة: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'دعوت للكل 🤲';

  @override
  String get lifeTodayJarComplete => '✨ تمّت جرّة اليوم';

  @override
  String get lifeSuggestedDuaTap => 'دعاء مقترح · اضغط لغيره';

  @override
  String get lifeJarEmptyBody =>
      'أضف ناسًا تحبهم وارجع كل يوم تدعيلهم. دعوة المسلم لأخيه بظهر الغيب مستجابة، وعند رأسه ملك يقول: آمين ولك بمثله.';

  @override
  String lifePrayedTimes(String count) {
    return 'دعوتله $count مرة';
  }

  @override
  String get lifeBlessingsTitle => 'نِعَم اليوم';

  @override
  String get lifeBlessingsCompleteSnack => '🌴 الحمد لله، اكتملت ٣ نِعَم لليوم';

  @override
  String get lifeNoOldBlessings =>
      'لسه ما فيش نِعَم قديمة. ارجع بكرة وهتلاقي هنا ذكريات.';

  @override
  String get lifeStageSeed => 'بذرة شكر';

  @override
  String get lifeStageSprout => 'نبتة شكر';

  @override
  String get lifeStageTree => 'شجرة شكر';

  @override
  String get lifeStagePalm => 'نخلة شكر';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count نعمة عددتها';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'نِعَم اليوم ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '﴿وَإِن تَعُدُّوا نِعْمَةَ اللَّهِ لَا تُحْصُوهَا﴾\nنِعَمُ الله علينا لا تُعَدّ ولا تُحصى، وإنما نقتصر على ثلاثٍ كل يومٍ لنُذكّر أنفسنا بها ونستشعر فضلها.';

  @override
  String get lifeAlhamdulillahForHint => 'الحمد لله على…';

  @override
  String get lifeBlessingsDoneBanner =>
      'الحمد لله، دوّنتَ ٣ نِعَم اليوم — ونِعَمُ الله لا تنتهي. نلقاك غدًا بقلبٍ شاكر.';

  @override
  String get lifeRemindOldBlessing => '💌 ذكّرني بنعمة من زمان';

  @override
  String get lifePreviousDays => 'أيامك السابقة';

  @override
  String get ghazawatTitle => 'غزوات رسول الله ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'تجريبي';

  @override
  String get ghazawatSoonBadge => 'قريبًا';

  @override
  String get ghazawatIntroBanner =>
      'ميزة تجريبية: مشاهد متحركة تحاكي الغزوة على الخريطة. هي محاكاة تخيّلية؛ لا تُصوَّر فيها الذات الشريفة ولا الصحابة ولا الملائكة.';

  @override
  String get ghazwaBadrName => 'غزوة بدر الكبرى';

  @override
  String get ghazwaUhudName => 'غزوة أُحُد';

  @override
  String get ghazwaKhandaqName => 'غزوة الأحزاب (الخندق)';

  @override
  String get ghazwaFathName => 'فتح مكة';

  @override
  String get ghazwaHunaynName => 'غزوة حُنين';

  @override
  String get ghazwaMuslimsSide => 'المسلمون';

  @override
  String get ghazwaQurayshSide => 'قريش';

  @override
  String get ghazwaConfederatesSide => 'الأحزاب';

  @override
  String get ghazwaIdolsSide => 'الأصنام';

  @override
  String get ghazwaMartyrsLabel => 'شهداء';

  @override
  String get ghazwaSlainLabel => 'قتلى';

  @override
  String get ghazwaCaptivesLabel => 'أسرى';

  @override
  String get ghazwaSlainKhandama => 'قتلى الخندمة';

  @override
  String ghazwaSceneNum(String num) {
    return 'المشهد $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'محاكاة تخيّلية — لا تُصوَّر فيها الذات الشريفة ولا الصحابة ولا الملائكة؛ الجنود نقاط، والنور رمز.';

  @override
  String get ghazwaDisclaimer2 =>
      'محاكاة تخيّلية — لا تُصوَّر فيها الذات الشريفة ولا الصحابة ولا الملائكة؛ الجنود نقاط (كل نقطة = مقاتلان)، والنور رمز.';

  @override
  String get ghazwaBadrEndTitle => 'نصرٌ في ١٧ رمضان';

  @override
  String get ghazwaBadrEndNote =>
      'ويُعدّ عبيدة بن الحارث رضي الله عنه من الشهداء الأربعة عشر، إذ استُشهد متأثرًا بجراحه بعد المعركة.';

  @override
  String get ghazwaUhudEndTitle => 'درسٌ لا يُنسى';

  @override
  String get ghazwaUhudArchersStat => 'رامياً تركوا مواقعهم';

  @override
  String get ghazwaUhudEndNote =>
      'الثبات على الأوامر يصنع النصر، ومخالفتها — ولو من أجل الغنيمة — تقلب الموازين. وتبقى أُحُد درسًا في الصبر والفداء.';

  @override
  String get ghazwaKhandaqEndTitle => 'نصرٌ بالصبر والدهاء';

  @override
  String get ghazwaKhandaqSiegeStat => 'ليلة حصار';

  @override
  String get ghazwaKhandaqEndNote =>
      'خندقٌ حفره المسلمون، وصبرٌ ثبّتهم، وحيلةٌ فرّقت الأحزاب، وريحٌ أنهت الحصار.';

  @override
  String get ghazwaFathEndTitle => 'الفتح الأعظم';

  @override
  String get ghazwaFathIdolsStat => 'صنمًا هُدمت';

  @override
  String get ghazwaFathDaysStat => 'يومًا في مكة';

  @override
  String get ghazwaFathEndNote =>
      'دخلوا مكة بلا حرب تُذكر، وقالها النبي ﷺ لأهلها: «اذهبوا فأنتم الطلقاء».';

  @override
  String get weeklyShareTooltip => 'مشاركة كصورة';

  @override
  String get weeklyEmptyPrompt =>
      'لسه ما سجّلتش صلوات هذا الأسبوع. ابدأ من «حديقة صلواتك» في الرئيسية 🌱';

  @override
  String get weeklyShareTreeBtn => 'شارك شجرة أسبوعك';

  @override
  String get weeklyFridayNote =>
      'كل جمعة بعد العشاء بيجيلك إشعار بملخّص أسبوعك. تقدر تشاركه صدقة جارية لتشجيع غيرك.';

  @override
  String get ornamentScreenTitle => 'زخرفة الشهر';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'زخرفة شهر $month $year هـ';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'أضأت $prayed من $possible صلاة هذا الشهر';
  }

  @override
  String get ornamentDesc =>
      'كل حلقة صلاة، وكل بتلة يوم. كل ما تواظب تنوّر الزخرفة أكتر — وشكلها بيختلف كل شهر. شاركها أو خزّنها واستخدمها كخلفية للموبايل.';

  @override
  String get ornamentShareSaveBtn => 'شارك / احفظ كصورة';

  @override
  String get hijriEraSuffix => 'هـ';
}
