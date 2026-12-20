// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'بشری';

  @override
  String get onboarding1Title => 'بشری... همراه شما در مسیر خیر';

  @override
  String get onboarding1Desc =>
      'روز خود را به خدا نزدیک‌تر کنید، با قدم‌های ساده.';

  @override
  String get onboarding2Title => 'هر آنچه برای عبادت نیاز دارید، در یک مکان';

  @override
  String get onboarding2Desc => 'قرآن، اوقات شرعی، اذکار، قبله و ادعیه.';

  @override
  String get onboarding3Title => 'یک قدم کوچک هر روز... تاثیر بزرگی می‌گذارد';

  @override
  String get onboarding3Desc => 'عادات ایمانی خود را بسازید.';

  @override
  String get startJourney => 'سفر خود را شروع کنید';

  @override
  String get next => 'بعدی';

  @override
  String get skip => 'رد شدن';

  @override
  String get navHome => 'خانه';

  @override
  String get navQuran => 'قرآن';

  @override
  String get navAzkar => 'اذکار';

  @override
  String get navQibla => 'قبله';

  @override
  String get navRadio => 'رادیو';

  @override
  String get navMore => 'بیشتر';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'تا نماز $prayerName';
  }

  @override
  String get greeting => 'سلام عليكم👋';

  @override
  String get surahs => 'سوره‌ها';

  @override
  String get juzs => 'جزءها';

  @override
  String get prayerSettingsTitle => 'تنظیمات نماز و اذان';

  @override
  String get prePrayerAlertTitle => 'هشدار قبل از نماز';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes دقیقه قبل از اذان';
  }

  @override
  String get enablePrayerAlertsTitle => 'فعال سازی هشدارهای نماز';

  @override
  String get fajr => 'فجر';

  @override
  String get dhuhr => 'ظهر';

  @override
  String get asr => 'عصر';

  @override
  String get maghrib => 'مغرب';

  @override
  String get isha => 'عشاء';

  @override
  String get ayahOfTheDay => 'آیه روز';

  @override
  String get listen => 'گوش دادن';

  @override
  String get tafseer => 'تفسیر';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return 'سوره $surahName • آیه $verseNumber';
  }

  @override
  String get dailyWird => 'ورد روزانه خود را کامل کنید';

  @override
  String get morningAzkar => 'اذکار صبح';

  @override
  String get eveningAzkar => 'اذکار عصر';

  @override
  String get continueReading => 'ادامه';

  @override
  String get morningAzkarNotificationTitle => 'اذکار صبح 🌅';

  @override
  String get morningAzkarNotificationBody => 'روز خود را با یاد خدا آغاز کنید';

  @override
  String get eveningAzkarNotificationTitle => 'اذکار عصر 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'روز خود را با یاد خدا به پایان برسانید';

  @override
  String get quickAccess => 'دسترسی سریع';

  @override
  String get qibla => 'قبله';

  @override
  String get recitation => 'تلاوت';

  @override
  String get quran => 'قرآن';

  @override
  String get quranRadio => 'رادیو قرآن';

  @override
  String get azkar => 'اذکار';

  @override
  String get continueReadingCardTitle => 'ادامه خواندن';

  @override
  String surahName(String surahName) {
    return 'سوره $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'آیه $number';
  }

  @override
  String get selectedRecitationTitle => 'تلاوت منتخب';

  @override
  String get live => 'زنده';

  @override
  String get quranScreenTitle => 'قرآن کریم';

  @override
  String get startQuranJourney => 'سفر خود را با قرآن آغاز کنید';

  @override
  String get openSurahAndRead => 'یک سوره را باز کنید و بخوانید';

  @override
  String get browseSurahs => 'مرور سوره‌ها';

  @override
  String get searchSurah => 'جستجوی سوره...';

  @override
  String get tabSurahs => 'سوره‌ها';

  @override
  String get tabJuzs => 'جزءها';

  @override
  String get tabHizbs => 'حزب‌ها';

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
  String get downloadOption => 'دانلود';

  @override
  String get shareOption => 'اشتراک گذاری';

  @override
  String get infoOption => 'اطلاعات';

  @override
  String get copyOption => 'کپی';

  @override
  String get copiedSuccessfully => 'آیه در کلیپ‌بورد کپی شد';

  @override
  String get azkarScreenTitle => 'اذکار';

  @override
  String get azkarScreenSubtitle => 'نزدیک به خدا… در هر لحظه';

  @override
  String get azkarCategoryMorning => 'اذکار صبحگاه';

  @override
  String get azkarCategoryMorningSub => 'ذکرهای صبحگاهی';

  @override
  String get azkarCategoryEvening => 'اذکار شامگاه';

  @override
  String get azkarCategoryEveningSub => 'ذکرهای شامگاهی';

  @override
  String get azkarCategoryPrayer => 'پس از نماز';

  @override
  String get azkarCategoryPrayerSub => 'ذکرهای پس از نماز';

  @override
  String get azkarCategorySleep => 'اذکار خواب';

  @override
  String get azkarCategorySleepSub => 'ذکرهای پیش از خواب';

  @override
  String get azkarCategoryProtection => 'اذکار حفاظت';

  @override
  String get azkarCategoryProtectionSub => 'برای حفاظت و آرامش';

  @override
  String get azkarCategoryDaily => 'اذکار روزانه';

  @override
  String get azkarCategoryDailySub => 'ذکرهای گوناگون برای روز';

  @override
  String get azkarAllCategories => 'همه دسته‌ها';

  @override
  String get quranMessageNotificationTitle => 'پیامی از قرآن 🌿';

  @override
  String get saveBookmark => 'ذخیره نشانک';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'نشانک در سوره $surahName آیه $ayahNumber ذخیره شد';
  }

  @override
  String get qiblaDirection => 'جهت قبله';

  @override
  String get qiblaAccurate => 'قبله دقیق است';

  @override
  String get youAreFacingQibla => 'اکنون رو به قبله هستید';

  @override
  String get qiblaCalibration => 'کالیبراسیون قبله';

  @override
  String get qiblaCalibrationDesc =>
      'لطفاً تلفن خود را به آرامی به شکل 8 حرکت دهید تا قطب نما کالیبره شود.';

  @override
  String get findingLocation => 'در حال یافتن مکان...';

  @override
  String get locationPermissionError =>
      'امکان دسترسی به مکان وجود ندارد. لطفاً GPS را فعال کنید.';

  @override
  String get locationPermissionTitle => 'اجازه دسترسی به موقعیت';

  @override
  String get locationPermissionDesc =>
      'برای محاسبه دقیق جهت قبله از موقعیت فعلی شما به مکان‌یابی نیاز داریم.';

  @override
  String get preciseQibla => 'قبله دقیق';

  @override
  String get exactLocation => 'مکان دقیق شما';

  @override
  String get alwaysUpToDate => 'همیشه به‌روز';

  @override
  String get allowLocationBtn => 'اجازه دسترسی';

  @override
  String get notNow => 'الان نه';

  @override
  String get startupLocationTitle => 'دسترسی به موقعیت';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'برای دقیق بودن اوقات نماز و جهت قبله به موقعیت شما نیاز داریم.\n\nدر صورت عدم اجازه، از آخرین موقعیت ذخیره‌شده یعنی $locationName استفاده می‌کنیم.';
  }

  @override
  String get startupLocationDescDefault =>
      'برای دقیق بودن اوقات نماز و جهت قبله به موقعیت شما نیاز داریم.\n\nدر صورت عدم اجازه، از موقعیت پیش‌فرض یعنی مکه مکرمه، عربستان سعودی استفاده می‌کنیم.';

  @override
  String get moreScreenTitle => 'بیشتر';

  @override
  String get generalSettings => 'عمومی';

  @override
  String get appearance => 'ظاهر';

  @override
  String get systemDefault => 'پیش‌فرض سیستم';

  @override
  String get appLanguage => 'زبان برنامه';

  @override
  String get alertsSettings => 'هشدارها';

  @override
  String get notifications => 'اعلان‌ها';

  @override
  String get adhanAndReminders => 'اذان و یادآوری‌ها';

  @override
  String get dataAndStorage => 'داده‌ها و ذخیره‌سازی';

  @override
  String get storage => 'ذخیره‌سازی';

  @override
  String get storageDesc => 'مدیریت سوره‌های دانلود شده';

  @override
  String get infoAndSupport => 'اطلاعات و پشتیبانی';

  @override
  String get privacyAndPermissions => 'حریم خصوصی و مجوزها';

  @override
  String get aboutBoshra => 'درباره بشری';

  @override
  String get downloadedOption => 'دانلود شده';

  @override
  String get totalUsed => 'کل استفاده شده';

  @override
  String get systemApp => 'سیستم (برنامه)';

  @override
  String get downloadedSurahs => 'سوره‌های دانلود شده';

  @override
  String get cache => 'حافظه پنهان';

  @override
  String get manageDownloads => 'مدیریت دانلودها';

  @override
  String get clearCache => 'پاک کردن حافظه پنهان';

  @override
  String get clearAllDownloads => 'پاک کردن تمام دانلودها';

  @override
  String get clearWarning => 'این کار تمام محتوای دانلود شده را حذف می‌کند.';

  @override
  String get notEnoughSpace => 'فضای کافی وجود ندارد (محدودیت ۳ گیگابایت).';

  @override
  String get clearCacheWarning =>
      'آیا مطمئن هستید؟ داده‌های موقت پاک خواهند شد.';

  @override
  String get clearAllData => 'پاک کردن تمام داده‌ها';

  @override
  String get clearDataWarning =>
      'آیا مطمئن هستید؟ برنامه به حالت اولیه باز می‌گردد.';

  @override
  String get yesClear => 'بله، پاک کن';

  @override
  String get cancel => 'لغو';

  @override
  String get yourPrivacyMatters => 'حریم خصوصی شما برای ما مهم است.';

  @override
  String get privacyRequestsDesc =>
      'بشرى فقط مجوزهای موردنیاز برای ارائه قابلیت‌های خود را درخواست می‌کند.';

  @override
  String get permissions => 'مجوزها';

  @override
  String get locationPermDesc =>
      'برای محاسبه دقیق اوقات نماز و تعیین جهت قبله بر اساس موقعیت شما استفاده می‌شود.';

  @override
  String get statusAllowed => 'مجاز';

  @override
  String get statusDenied => 'رد شده';

  @override
  String get notificationsPermDesc =>
      'برای ارسال اوقات نماز، اعلان اذان و یادآوری اذکار استفاده می‌شوند.';

  @override
  String get yourData => 'داده‌های شما';

  @override
  String get yourDataDesc1 =>
      'بشرى به ایجاد حساب کاربری یا ورود به حساب نیاز ندارد.';

  @override
  String get yourDataDesc2 =>
      'تنظیمات، محتوای دانلودشده و ترجیحات شما ممکن است برای ارائه قابلیت‌های برنامه به‌صورت محلی روی دستگاه ذخیره شوند.';

  @override
  String get privacy => 'حریم خصوصی';

  @override
  String get privacyPolicyDesc =>
      'با نحوه جمع‌آوری، استفاده، ذخیره و حفاظت از اطلاعات در بشرى آشنا شوید.';

  @override
  String get termsAndConditions => 'شرایط و ضوابط';

  @override
  String get termsDesc => 'شرایط استفاده از بشرى را مطالعه کنید.';

  @override
  String get dataAndPrivacy => 'داده‌ها و حریم خصوصی';

  @override
  String get dataPrivacyDesc =>
      'درباره داده‌هایی که توسط بشرى پردازش می‌شوند و گزینه‌های حریم خصوصی خود بیشتر بدانید.';

  @override
  String get permissionManagement => 'مدیریت مجوزها';

  @override
  String get manageLocationPerm => 'مدیریت مجوز موقعیت مکانی';

  @override
  String get manageLocationDesc =>
      'برای تغییر دسترسی به موقعیت مکانی، تنظیمات دستگاه را باز کنید.';

  @override
  String get manageNotificationsPerm => 'مدیریت مجوز اعلان‌ها';

  @override
  String get manageNotificationsDesc =>
      'برای تغییر دسترسی به اعلان‌ها، تنظیمات دستگاه را باز کنید.';

  @override
  String get localData => 'داده‌های محلی';

  @override
  String get clearLocalDataDesc =>
      'داده‌های محلی بشرى را از این دستگاه حذف کنید.';

  @override
  String get clearDownloadsDesc =>
      'تلاوت‌های قرآن و سایر محتوای دانلودشده برای استفاده آفلاین را حذف کنید.';

  @override
  String get privacyNote => 'یادداشت حریم خصوصی';

  @override
  String get privacyNoteDesc =>
      'بشرى از موقعیت مکانی فقط برای قابلیت‌هایی که به آن نیاز دارند، مانند اوقات نماز و جهت قبله، استفاده می‌کند.';

  @override
  String get boshraTagline => 'همراه روزانه شما برای قرآن، نماز و ذکر.';

  @override
  String get boshraAboutDesc =>
      'بشرى یک برنامه اسلامی است که برای ساده‌تر، آرام‌تر و در دسترس‌تر کردن عبادت روزانه طراحی شده است.';

  @override
  String get whatYouCanDo => 'با بشرى چه کارهایی می‌توانید انجام دهید؟';

  @override
  String get quranDesc => 'قرآن را با تجربه‌ای ساده، خوانا و راحت مطالعه کنید.';

  @override
  String get quranRecitation => 'تلاوت قرآن';

  @override
  String get quranRecitationDesc => 'به تلاوت قاری مورد علاقه خود گوش دهید.';

  @override
  String get azkarDesc => 'اذکار روزانه خود را به‌صورت منظم و ساده دنبال کنید.';

  @override
  String get prayerTimesDesc =>
      'اوقات دقیق نماز را بر اساس موقعیت مکانی خود دریافت کنید.';

  @override
  String get qiblaDesc =>
      'با استفاده از موقعیت مکانی و قطب‌نمای دستگاه، جهت کعبه را پیدا کنید.';

  @override
  String get reminders => 'یادآوری‌ها';

  @override
  String get remindersDesc =>
      'برای حفظ ارتباط با عبادت روزانه، یادآوری‌های مناسب دریافت کنید.';

  @override
  String get appInfo => 'اطلاعات برنامه';

  @override
  String get version => 'نسخه';

  @override
  String get buildNumber => 'Build';

  @override
  String get moreOptions => 'بیشتر';

  @override
  String get rateBoshra => 'امتیاز دادن به بشرى';

  @override
  String get rateBoshraDesc => 'با ثبت نظر خود از بشرى حمایت کنید.';

  @override
  String get shareBoshra => 'اشتراک‌گذاری بشرى';

  @override
  String get shareBoshraDesc =>
      'بشرى را با خانواده و دوستان خود به اشتراک بگذارید.';

  @override
  String get contactUs => 'تماس با ما';

  @override
  String get contactUsDesc => 'با Mahmoud Ashraf در ارتباط باشید.';

  @override
  String get openSourceLicenses => 'مجوزهای متن‌باز';

  @override
  String get openSourceDesc =>
      'مجوزهای نرم‌افزارهای متن‌باز استفاده‌شده در بشرى را مشاهده کنید.';

  @override
  String get madeWithCare =>
      'با دقت برای کسانی ساخته شده است که به دنبال ارتباطی نزدیک‌تر با قرآن و ذکر هستند.';

  @override
  String get locationText => 'مکان';

  @override
  String get privacyPolicyText => 'سیاست حفظ حریم خصوصی';

  @override
  String get clearLocalDataText => 'پاک کردن داده‌های محلی';

  @override
  String get prayerTimesText => 'اوقات شرعی';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeLightDesc => 'رابط کاربری تمیز و روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeDarkDesc => 'رابط کاربری تاریک و عمیق';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get themeSystemDesc => 'پیروی از تنظیمات دستگاه';

  @override
  String get soundType => 'نوع اعلان';

  @override
  String get soundSilent => 'بی‌صدا';

  @override
  String get soundShort => 'صدای کوتاه';

  @override
  String get soundAdhan => 'اذان کامل';

  @override
  String get prePrayerAlertDesc => 'پیش از اذان به من هشدار بده';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'وقت نماز $prayerName فرا رسید';
  }

  @override
  String get prayerNotifBody => 'به سوی نماز بشتاب';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return 'نماز $prayerName نزدیک است';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return '$minutes دقیقه تا اذان باقی مانده است';
  }

  @override
  String get notifDisabledTitle => 'اعلان‌ها خاموش هستند';

  @override
  String get notifDisabledDesc =>
      'اعلان‌ها را روشن کنید تا اذان و یادآورها به‌موقع برسند.';

  @override
  String get exactAlarmTitle => 'هشدارهای دقیق خاموش است';

  @override
  String get exactAlarmDesc =>
      '«هشدارها و یادآورها» را مجاز کنید تا اذان دقیقاً سر وقت برسد.';

  @override
  String get openSettings => 'باز کردن تنظیمات';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get errorGeneric => 'مشکلی پیش آمد. دوباره تلاش کنید.';

  @override
  String get errorNoInternet =>
      'اتصال اینترنت وجود ندارد. اتصال خود را بررسی و دوباره تلاش کنید.';

  @override
  String get errorLoadFailed => 'بارگذاری محتوا ممکن نشد.';

  @override
  String get downloadingProgress => 'در حال دانلود…';

  @override
  String get downloadSuccess => 'دانلود با موفقیت انجام شد';

  @override
  String get downloadFailed => 'دانلود ناموفق بود. دوباره تلاش کنید.';

  @override
  String get shareFailed => 'ساخت تصویر ممکن نشد. دوباره تلاش کنید.';

  @override
  String get audioLoadFailed => 'پخش صدا ممکن نشد. اتصال را بررسی کنید.';

  @override
  String get radioLoadFailed => 'بارگذاری ایستگاه‌ها ممکن نشد';

  @override
  String get continueReadingBtn => 'ادامه مطالعه';

  @override
  String get permSetupTitle => 'هیچ نمازی را از دست نده';

  @override
  String get permSetupSubtitle =>
      'چند مجوز را یک بار بدهید تا اذان و یادآورها همیشه سر وقت برسند، حتی وقتی برنامه بسته است.';

  @override
  String get permNotifTitle => 'اعلان‌ها';

  @override
  String get permNotifDesc =>
      'برای نمایش اذان، یادآور نماز، اذکار و پیام‌های قرآنی.';

  @override
  String get permExactTitle => 'هشدارها و یادآورها';

  @override
  String get permExactDesc =>
      'به اندروید اجازه می‌دهد اذان را دقیقاً در دقیقهٔ مشخص پخش کند.';

  @override
  String get permBatteryTitle => 'باتری بدون محدودیت';

  @override
  String get permBatteryDesc =>
      'از خواباندن برنامه و حذف اعلان‌ها توسط سیستم جلوگیری می‌کند.';

  @override
  String get permAutostartTitle => 'اجرای خودکار و پس‌زمینه';

  @override
  String permAutostartDesc(String brand) {
    return 'گوشی شما ($brand) ممکن است برنامه‌های پس‌زمینه را مسدود کند. اجازه دهید بشرى خودکار اجرا شود و در پس‌زمینه کار کند.';
  }

  @override
  String get permChannelsTitle => 'دسته‌های اعلان و صدا';

  @override
  String get permChannelsDesc =>
      'برخی دسته‌های اعلان خاموش هستند. برای شنیدن اذان آن‌ها را روشن کنید.';

  @override
  String get permAllowAll => 'اجازه به همه';

  @override
  String get permAllow => 'اجازه';

  @override
  String get permGranted => 'مجاز';

  @override
  String get permContinue => 'ادامه';

  @override
  String get permLater => 'بعداً';

  @override
  String get permAllSet => 'همه چیز آماده است! اعلان‌ها به‌طور مطمئن می‌رسند.';

  @override
  String get permMissingNote =>
      'برخی مجوزها هنوز خاموش‌اند. ممکن است اعلان‌ها دیر برسند یا نرسند.';

  @override
  String get permFix => 'رفع مشکل';

  @override
  String get adhanStopAction => 'توقف اذان';

  @override
  String get adhanBannerTitle => 'نوار اذان';

  @override
  String get adhanBannerDesc =>
      'در زمان اذان، بالای صفحه و روی صفحه قفل نمایش داده می‌شود و دکمه‌ای برای توقف اذان دارد.';

  @override
  String get adhanBannerPreview => 'پیش‌نمایش نوار';

  @override
  String get adhanBannerVerse =>
      'همانا نماز بر مؤمنان در اوقات معیّن واجب شده است.';

  @override
  String get notifSettingsTitle => 'اعلان‌ها و اذان';

  @override
  String get modeSilent => 'بی‌صدا';

  @override
  String get modeShort => 'هشدار کوتاه';

  @override
  String get modeAdhan => 'اذان کامل';

  @override
  String get modeSilentDesc => 'اعلان بدون صدا';

  @override
  String get modeShortDesc => 'صدای معمولی اعلان';

  @override
  String get modeAdhanDesc => 'اذان کامل با دکمه توقف';

  @override
  String minutesShort(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String get remindersSection => 'یادآوری‌های روزانه';

  @override
  String afterFajrDesc(int minutes) {
    return '$minutes دقیقه پس از فجر';
  }

  @override
  String afterAsrDesc(int minutes) {
    return '$minutes دقیقه پس از عصر (پیش از غروب)';
  }

  @override
  String get ayahReminderTitle => 'آیه امروز';

  @override
  String get ayahReminderDesc =>
      'هر روز یک آیه جدید در زمانی که انتخاب می‌کنید';

  @override
  String get reminderTime => 'زمان';

  @override
  String get muadhinTitle => 'مؤذن';

  @override
  String get atAdhanTime => 'همزمان با اذان';

  @override
  String get advancedSection => 'دقت و محاسبه';

  @override
  String get calcMethodTitle => 'روش محاسبه اوقات';

  @override
  String get calcMethodAuto => 'خودکار (بر اساس موقعیت شما)';

  @override
  String get asrSchoolTitle => 'محاسبه عصر';

  @override
  String get asrStandard => 'استاندارد (شافعی، مالکی، حنبلی)';

  @override
  String get asrHanafi => 'حنفی';

  @override
  String get adjustTimesTitle => 'تنظیم دقیق اوقات (دقیقه)';

  @override
  String get testAdhanButton => 'آزمایش اذان اکنون';

  @override
  String get locationFallbackWarning =>
      'موقعیت شما در دسترس نیست و اوقات برای مکه محاسبه شده است. برای اوقات دقیق، موقعیت‌یابی را روشن کنید.';

  @override
  String get sadaqaJariyaTitle => 'صدقه جاریه';

  @override
  String get sadaqaHadith =>
      '«هر که به کار خیری راهنمایی کند، پاداشی همانند انجام‌دهنده آن دارد»';

  @override
  String get narratedByMuslim => 'روایت از مسلم';

  @override
  String get yourInviteCode => 'کد دعوت شما';

  @override
  String get codeCopied => 'کد کپی شد';

  @override
  String get shareAppButton => 'اشتراک‌گذاری برنامه';

  @override
  String get shareViaWhatsApp => 'اشتراک‌گذاری از طریق واتس‌اپ';

  @override
  String get startFirstShare => 'اولین اشتراک‌گذاری خود را آغاز کنید 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'شما $count بار برنامه را به اشتراک گذاشتید — خداوند قبول فرماید';
  }

  @override
  String get haveFriendCode => 'کد دعوتی از دوستان دارید؟';

  @override
  String recordedInviteFrom(Object code) {
    return 'دعوت $code ثبت شد — جزاه الله خیراً';
  }

  @override
  String get invalidInviteCode => 'کد نامعتبر است (مثال: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'این کد خود شماست 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'من از برنامه «بُشریٰ» برای اذان، قرآن و اذکار استفاده می‌کنم و آن را پیشنهاد می‌کنم 🌙\nآن را به عنوان صدقه جاریه به اشتراک بگذارید — «هر که به کار خیری راهنمایی کند، پاداشی همانند انجام‌دهنده آن دارد»\n\n$link\nکد دعوت: $code';
  }

  @override
  String get diagTitle => 'آیا اذان پخش خواهد شد؟';

  @override
  String get diagAllGood =>
      'همه‌چیز مرتب است — اذان به یاری خدا سر وقت پخش می‌شود';

  @override
  String diagCanImprove(Object count) {
    return 'اذان احتمالاً پخش می‌شود، اما $count مورد قابل بهبود است';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count مشکل ممکن است مانع اذان شود — با دکمه‌های زیر حل کنید';
  }

  @override
  String get diagFix => 'رفع مشکل';

  @override
  String get diagTestAdhanNow => 'آزمایش اذان هم‌اکنون';

  @override
  String get diagReschedule => 'زمان‌بندی مجدد';

  @override
  String get diagRecentEvents => 'رویدادهای اخیر';

  @override
  String get diagNoEvents => 'هنوز رویدادی ثبت نشده است';

  @override
  String get diagCopyReport => 'کپی گزارش برای پشتیبانی';

  @override
  String get diagReportCopied => 'گزارش پشتیبانی کپی شد';

  @override
  String get diagNotifications => 'اعلان‌ها';

  @override
  String get diagNotifEnabled => 'فعال';

  @override
  String get diagNotifBlocked => 'مسدود است — اذان پخش نمی‌شود';

  @override
  String get diagEnable => 'فعال‌سازی';

  @override
  String get diagChannels => 'کانال‌های اعلان';

  @override
  String get diagChannelsAllEnabled => 'همه فعال هستند';

  @override
  String get diagChannelMuted =>
      'یکی از کانال‌ها در تنظیمات گوشی بی‌صدا شده است';

  @override
  String get diagOpenSettings => 'باز کردن تنظیمات';

  @override
  String get diagExactAlarms => 'هشدارهای دقیق';

  @override
  String get diagExactAlarmsAllowed =>
      'مجاز است — اذان دقیقاً در ثانیه مقرر پخش می‌شود';

  @override
  String get diagExactAlarmsNotAllowed =>
      'غیرمجاز است — ممکن است اذان با تأخیر پخش شود';

  @override
  String get diagAllow => 'اجازه‌دادن';

  @override
  String get diagBattery => 'بهینه‌سازی باتری';

  @override
  String get diagBatteryExempt => 'برنامه مستثنی است';

  @override
  String get diagBatteryMayKill =>
      'سیستم ممکن است برنامه را در پس‌زمینه متوقف کند';

  @override
  String get diagExempt => 'مستثنی‌کردن';

  @override
  String get diagPrayerMode => 'حالت نماز';

  @override
  String get diagPrayerModeFullSilence =>
      'سکوت کامل آماده است (مجوز عدم مزاحمت دارد)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'بدون مجوز «عدم مزاحمت» فقط حالت لرزش فعال می‌شود';

  @override
  String get diagGrantPermission => 'اعطای مجوز';

  @override
  String get diagAutostart => 'شروع خودکار';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'تنظیم شده است ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return 'دستگاه $brand برنامه‌ها را می‌بندد — شروع خودکار را روشن کنید';
  }

  @override
  String get diagOpen => 'باز کردن';

  @override
  String get diagLocation => 'موقعیت مکانی';

  @override
  String diagLocationManual(Object city) {
    return 'شهر انتخابی دستی: $city';
  }

  @override
  String get diagLocationApprox => 'تقریبی';

  @override
  String get diagLocationUnknown => 'نامشخص — استفاده از شهر پیش‌فرض';

  @override
  String get diagLocationGpsOff => 'سرویس موقعیت مکانی (GPS) خاموش است';

  @override
  String get diagLocationDenied => 'مجوز موقعیت مکانی رد شد';

  @override
  String get diagLocationPermanentlyDenied =>
      'مجوز به طور دائم رد شده است — تنظیمات را باز کنید';

  @override
  String get diagLocationNoFix =>
      'دستگاه نتوانست موقعیت را تعیین کند (سیگنال ضعیف)';

  @override
  String get diagLocationMock => 'موقعیت مکانی جعلی فعال است — نادیده گرفته شد';

  @override
  String get diagLocationTzMismatch =>
      'موقعیت با منطقه زمانی دستگاه ناسازگار است';

  @override
  String get diagFixLocation => 'تنظیم دقیق موقعیت';

  @override
  String get diagSetLocation => 'تعیین';

  @override
  String get diagLastScheduling => 'آخرین زمان‌بندی';

  @override
  String get diagNeverScheduled => 'هنوز زمان‌بندی نشده است';

  @override
  String get diagScheduleNow => 'زمان‌بندی هم‌اکنون';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count هشدار';
  }

  @override
  String get diagScheduleIncomplete => 'ناقص (محاسبه آفلاین)';

  @override
  String get diagScheduleError => 'خطا رخ داد';

  @override
  String get diagNextAdhan => 'اذان بعدی';

  @override
  String get diagAllPrayersSilent =>
      'همه نمازها روی اعلان کوتاه/بی‌صدا تنظیم شده‌اند';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count اذان در سیستم برنامه‌ریزی شده است';
  }

  @override
  String get diagNoAdhanArmed =>
      'هیچ اذانی در سیستم هشدار تنظیم نشده! زمان‌بندی را بزنید';

  @override
  String get diagOfflineMode => 'حالت آفلاین';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count ماه ذخیره شده — بدون اینترنت کار می‌کند';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'فقط $count ماه ذخیره شده (آنلاین تکمیل می‌شود)';
  }

  @override
  String get diagInternet => 'اینترنت';

  @override
  String get diagInternetConnected => 'متصل به سرور اوقات شرعی';

  @override
  String get diagInternetUnavailable =>
      'هم‌اکنون در دسترس نیست — اوقات ذخیره شده کافی است';

  @override
  String get diagTestAdhanTitle => 'تست اذان';

  @override
  String get diagTestAdhanBody =>
      'اگر صدا را می‌شنوید، همه‌چیز درست کار می‌کند';

  @override
  String get diagStop => 'توقف';

  @override
  String get diagAgoJustNow => 'هم‌اکنون';

  @override
  String diagAgoMinutes(Object m) {
    return '$m دقیقه پیش';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h ساعت پیش';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d روز پیش';
  }

  @override
  String get zakatCalculatorTitle => 'محاسبه‌گر زکات';

  @override
  String get zakatCurrency => 'ارز';

  @override
  String get zakatTodayPricesGram => 'قیمت‌های امروز (هر گرم)';

  @override
  String get zakatRefresh => 'بروزرسانی';

  @override
  String get zakatEditManually => 'ویرایش دستی';

  @override
  String get zakatCouldNotLoadPrices =>
      'بارگذاری قیمت‌ها ممکن نشد (آفلاین). برای وارد کردن دستی قیمت روی ✏️ بزنید.';

  @override
  String get zakatGold24 => 'طلای ۲۴ عیار';

  @override
  String get zakatGold21 => 'طلای ۲۱ عیار';

  @override
  String get zakatGold18 => 'طلای ۱۸ عیار';

  @override
  String get zakatSilver => 'نقره';

  @override
  String get zakatGram => 'گرم';

  @override
  String get zakatUsingManualPrices => '✏️ استفاده از قیمت‌های دستی شما';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'قیمت جهانی × نرخ ارز — بروزرسانی: $date';
  }

  @override
  String get zakatPriceOld => ' (قدیمی)';

  @override
  String get zakatNisab => 'نصاب';

  @override
  String get zakatGoldNisab => 'طلا (۸۵ گرم)';

  @override
  String get zakatSilverNisab => 'نقره (۵۹۵ گرم)';

  @override
  String get zakatNisabExplanation =>
      'نصابی را که مرجع دینی مورد اعتمادتان فتوا داده برگزینید. نصاب نقره کمتر است و افراد بیشتری را شامل می‌شود.';

  @override
  String get zakatYourWealth => 'اموال شما';

  @override
  String get zakatCashSavings => 'پول نقد، پس‌انداز و حساب‌های بانکی';

  @override
  String get zakatSharesInvestments => 'سهام، سرمایه‌گذاری‌ها و صندوق‌ها';

  @override
  String get zakatTradeGoods => 'کالای تجاری (به ارزش بازار)';

  @override
  String get zakatMoneyOwedToYou => 'طلب‌های شما که بازپرداخت آن‌ها قطعی است';

  @override
  String get zakatDebtsDue => 'بدهی‌های فوری شما (کسر می‌شود)';

  @override
  String get zakatJewelleryNote =>
      'علما در مورد زکات زیورآلات مورد استفاده اختلاف دارند؛ در صورت عدم وجوب در مذهب شما، فیلدهای طلا را خالی بگذارید.';

  @override
  String get zakatTotalZakatableWealth => 'کل دارایی مشمول زکات';

  @override
  String get zakatEnterPriceForNisab =>
      'برای محاسبه نصاب، قیمت طلا یا نقره را وارد کنید';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'نصاب: $amount $cur';
  }

  @override
  String get zakatDue25 => 'زکات واجب (۲.۵٪)';

  @override
  String get zakatHawlCondition =>
      'به شرط آنکه یک سال قمری کامل (حول) بر آن گذشته باشد.';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'دارایی شما به نصاب نرسیده ($amount $cur کسری دارید) — در حال حاضر زکاتی واجب نیست.';
  }

  @override
  String get zakatCopyResult => 'کپی نتیجه';

  @override
  String get zakatResultCopied => 'نتیجه کپی شد';

  @override
  String get zakatYearlyReminder => 'یادآوری سالانه زکات';

  @override
  String get zakatReminderExplanation =>
      'تاریخ رسیدن دارایی به حد نصاب را انتخاب کنید تا یک هفته قبل و در روز اتمام سال قمری به شما یادآوری شود.';

  @override
  String get zakatSetDate => 'تعیین تاریخ';

  @override
  String zakatNextDue(Object date) {
    return 'سررسید بعدی: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'تذکر: این محاسبه‌گر صرفاً راهنمای کلی است. برای موارد خاص با علمای دینی مشورت فرمایید.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'قیمت‌های محلی دستی ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'قیمت طلافروشی محلی ممکن است با قیمت جهانی فرق کند. قیمت هر گرم را وارد کنید یا خالی بگذارید تا خودکار باشد.';

  @override
  String get zakatGold24PerGram => 'هر گرم طلای ۲۴ عیار';

  @override
  String get zakatSilverPerGram => 'هر گرم نقره';

  @override
  String get zakatPickHawlHelp => 'تاریخی که داراییتان به نصاب رسید';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'محاسبه زکات — برنامه بُشریٰ\nکل اموال مشمول زکات: $total $cur\nحد نصاب ($nisabType): $nisabVal $cur\nزکات واجب (۲.۵٪): $due $cur';
  }

  @override
  String get trackerTitle => 'پیگیری نمازها';

  @override
  String get trackerTimeNotStarted => 'هنوز وقت این نماز نرسیده است 🌙';

  @override
  String get trackerLearningHabits => '🧠 شناخت الگوهای شما';

  @override
  String get trackerLearningDesc =>
      'نمازهای خود را حداقل ۵ روز ثبت کنید تا پیشنهادهای متناسب با خودتان ارائه دهیم (تمام تحلیل فقط روی دستگاه شماست).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 فجر از دست می‌رود: $missed بار از $days روز گذشته';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'یادآوری خواب زودهنگام هر شب ساعت $time فعال است 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'علت اصلی فوت شدن فجر معمولاً دیر خوابیدن است. آیا مایلید هر شب یادآوری خواب زودهنگام دریافت کنید؟';

  @override
  String trackerTurnOnTime(Object time) {
    return 'فعال‌سازی ($time)';
  }

  @override
  String get trackerNotNow => 'الان نه';

  @override
  String get trackerChangeTime => 'تغییر زمان';

  @override
  String get trackerTurnOff => 'خاموش کردن';

  @override
  String get trackerPickAnotherTime => 'زمان دیگری انتخاب کنید';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer معمولاً در اواخر وقت خوانده می‌شود';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'یادآوری ملایم $prayer را زودتر تنظیم کردیم (میانه وقت به جای پایان).';
  }

  @override
  String get trackerGreatConsistency => '✨ پایداری شما عالی است';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 نیازمند توجه بیشتر: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'هیچ نمازی به طور مکرر قضا نمی‌شود. ادامه دهید!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return '$missed بار در $days روز اخیر از دست رفته. یادآوری ملایم به شما کمک می‌کند.';
  }

  @override
  String get trackerTurnOffNudge => 'خاموش کردن یادآوری ملایم';

  @override
  String get trackerTurnOnNudge => 'فعال کردن یادآوری ملایم';

  @override
  String get trackerStopLearning => 'توقف یادگیری الگوهای من';

  @override
  String get trackerStartLearning => 'یادگیری الگوهای من';

  @override
  String get trackerStartStreakToday => 'زنجیره خود را امروز آغاز کنید';

  @override
  String trackerStreakDays(Object count) {
    return '$count روز متوالی هر پنج نماز';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'بهترین زنجیره: $best — این هفته: $pct%';
  }

  @override
  String get trackerToday => 'امروز';

  @override
  String get trackerYesterday => 'دیروز';

  @override
  String get trackerYourGarden => 'باغ شما 🌳';

  @override
  String get trackerGardenDesc =>
      'هر نماز درختی دارد که با پایبندی روزانه شما رشد می‌کند';

  @override
  String get trackerDayUnit => 'روز';

  @override
  String get trackerTodayPrayers => 'نمازهای امروز';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'نمازهای $date';
  }

  @override
  String get trackerPrayedMark => 'خوانده شد ✓';

  @override
  String get trackerNotMarked => 'ثبت نشده';

  @override
  String get trackerThisWeek => 'آمار این هفته';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'مجموع ثبت شده: $count نماز';
  }

  @override
  String get gardenTitle => 'باغ من';

  @override
  String get gardenHomeCardTitle => 'باغ نمازهای شما 🌳';

  @override
  String get gardenEnterFull => 'ورود به باغ کامل 🌿';

  @override
  String get gardenTooEarlySeed => 'هنوز زود است… بذر منتظر شماست 🌱';

  @override
  String get gardenChooseMonth => 'انتخاب ماه';

  @override
  String get gardenOf => 'باغِ';

  @override
  String get gardenHijriSuffix => 'ق';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count روز کامل';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'بهترین زنجیره $count';
  }

  @override
  String get gardenBlessedForest => 'جنگلی با برکت';

  @override
  String gardenWeekNumber(Object num) {
    return 'هفته $num';
  }

  @override
  String get gardenMsgFlourishing => 'ماشاءالله! باغی سرسبز و پربار 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'باغ زیبایی است — ادامه دهید تا جنگلی انبوه شود 🌿';

  @override
  String get gardenMsgWaterToday =>
      'هر نماز به درختی آب می‌دهد. از امروز شروع کنید 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'باغ منتظر شماست… اولین نماز، کاشت اولین درخت است 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'خوانده شد ✓ ساعت $time';
  }

  @override
  String get plantStatusPrayed => 'خوانده شد ✓';

  @override
  String get plantStatusPending => 'وقتش رسیده و هنوز ثبت نشده 💧';

  @override
  String get plantStatusMissed => 'ثبت نشده — درخت تشنه آب است';

  @override
  String get plantStatusUpcoming => 'هنوز وقتش نرسیده است 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'درخت میوه‌دار! $streak روز متوالی در $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return 'یک هفته یا بیشتر — $streak روز متوالی در $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'روز شماره $streak از پایداری در $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'هر نماز درخت را رشد می‌دهد — پایبندی شما آب حیات آن است 💧';

  @override
  String get plantUndo => 'لغو ثبت';

  @override
  String get plantWaterAction => 'خواندم — آبیاری درخت 💧';

  @override
  String get plantStageSeed => 'بذر';

  @override
  String get plantStageSprout => 'جوانه';

  @override
  String get plantStageSapling => 'نهال';

  @override
  String get plantStageYoungTree => 'درختچه';

  @override
  String get plantStageTree => 'درخت';

  @override
  String get plantStageFruitTree => 'درخت میوه';

  @override
  String get treeCherryBlossom => 'درخت گیلاس';

  @override
  String get treeDatePalm => 'نخل خرما';

  @override
  String get treeOrangeTree => 'درخت پرتقال';

  @override
  String get treePomegranate => 'درخت انار';

  @override
  String get treeCypress => 'سرو';

  @override
  String get weeklySummaryTitle => 'خلاصه هفتگی تو';

  @override
  String get weeklyShareAsImage => 'اشتراک‌گذاری به عنوان تصویر';

  @override
  String get weeklyNoPrayersLogged =>
      'این هفته هنوز نمازی ثبت نشده. از باغچه صفحه اصلی شروع کنید 🌱';

  @override
  String get weeklyShareYourTree => 'درخت هفتگی خود را به اشتراک بگذارید';

  @override
  String get weeklyNotificationHint =>
      'هر جمعه بعد از عشاء اعلانی با خلاصه هفته دریافت می‌کنید.';

  @override
  String get weeklyImageError => 'ایجاد تصویر ممکن نشد، دوباره تلاش کنید';

  @override
  String get weeklyCardTitle => 'خلاصه هفتگی من';

  @override
  String get weeklyCardTreeSubtitle => 'درخت نمازهای من در این هفته 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct% از نمازهایم به یاری خدا سر وقت خوانده شد';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'بهترین نماز: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'کمترین پایداری: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 $count روز متوالی تمام نمازها';
  }

  @override
  String get weeklyCardAppBranding => 'برنامه بُشریٰ — اذان، اذکار و قرآن';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'شما $total نماز از $max نماز را خواندید';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'بهترین نماز شما: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'و کمترین: $prayer';
  }

  @override
  String get amLabel => 'ق.ظ';

  @override
  String get pmLabel => 'ب.ظ';

  @override
  String get exactAlarmPermissionTitle => 'هشدارهای دقیق';

  @override
  String get exactAlarmPermissionDesc =>
      'تضمین پخش اذان در ثانیه دقیق حتی هنگام قفل بودن صفحه یا حالت خواب گوشی';

  @override
  String get storagePermissionTitle => 'حافظه دستگاه';

  @override
  String get storagePermissionDesc =>
      'برای ذخیره تلاوت‌های دانلود شده قرآن جهت پخش و گوش دادن آفلاین';

  @override
  String get notificationsPermissionFullDesc =>
      'برای ارسال به موقع هشدارهای اذان، یادآوری‌های پیش از نماز و اذکار روزانه';

  @override
  String get noCommercialTrackingDesc =>
      'بشری کاملاً بدون تبلیغات و بدون هرگونه ردیاب تجاری یا درآمدزایی است؛ وقف به عنوان صدقه جاریه.';

  @override
  String get quranRecitationsFeatureDesc =>
      'تلاوت‌های دلنشین قاریان برجسته همراه با تفسیر و دانلود آفلاین';

  @override
  String get islamicRadiosFeatureTitle => 'رادیوهای اسلامی';

  @override
  String get islamicRadiosFeatureDesc =>
      'پخش زنده بیش از ۱۶۵ ایستگاه رادیویی قرآن و برنامه‌های اسلامی به صورت ۲۴ ساعته';

  @override
  String get prayerTimesFeatureDesc =>
      'اوقات دقیق شرعی با ۹ مؤذن، هشدارهای قبل از نماز و اعلان توقف اذان';

  @override
  String get smartTasbeehFeatureTitle => 'تسبیح هوشمند';

  @override
  String get smartTasbeehFeatureDesc =>
      'صلوات‌شمار دیجیتال تعاملی با ویبره و ثبت و ذخیره خودکار ذکرها';

  @override
  String get visitWebsite => 'از وب‌سایت ما دیدن کنید';

  @override
  String get visitWebsiteDesc =>
      'امکانات بیشتر، تلاوت‌ها و اطلاعات در سایت رسمی';

  @override
  String get viewMoreOnWebsite => 'برای مشاهده بیشتر در وب‌سایت';

  @override
  String get pressBackAgainToExit => 'برای خروج دوباره دکمه بازگشت را بزنید';

  @override
  String get quickZakat => 'محاسبه زکات';

  @override
  String get quickMemorise => 'حفظ قرآن';

  @override
  String get quickGratitude => 'شکرگزاری';

  @override
  String get quickTheMoon => 'هلال ماه';

  @override
  String get discoverTitle => 'کاوش';

  @override
  String get prophetsCampaignsTitle => 'غزوات پیامبر ﷺ';

  @override
  String get todaysFunTitle => 'چالش‌های امروز';

  @override
  String get guessCompanionTitle => 'صحابی را بشناس';

  @override
  String get todaysQuestionReady => 'پرسش امروز آماده است';

  @override
  String missedQuestionsCount(String count) {
    return '$count جا مانده';
  }

  @override
  String get doneCheck => 'انجام شد ✓';

  @override
  String get nameOfTheDayTitle => 'نام امروز';

  @override
  String get fridayChestTitle => 'صندوقچه جمعه';

  @override
  String get readyToOpen => 'آماده باز شدن!';

  @override
  String get closedStatus => 'فعلاً بسته است';

  @override
  String get myQuranMarksTitle => 'نشانک‌های قرآن من';

  @override
  String get viewAll => 'مشاهده همه';

  @override
  String get prayerModeIqamaTitle => 'حالت نماز و اقامه';

  @override
  String get prayerModeIqamaSub => 'بی‌صدا شدن خودکار پس از اذان + هشدار اقامه';

  @override
  String get vibrationLightAlertsTitle => 'هشدار لرزش و نور';

  @override
  String get vibrationLightAlertsSub =>
      'اختیاری — برای کسانی که ترجیح می‌دهند به صدا وابسته نباشند';

  @override
  String get willAdhanRingTitle => 'آیا اذان پخش خواهد شد؟';

  @override
  String get willAdhanRingSub =>
      'بررسی کامل همه مواردی که ممکن است مانع پخش اذان شوند با رفع فوری';

  @override
  String get smartTasbihTitle => 'تسبیح هوشمند';

  @override
  String get smartTasbihSub =>
      'دانه‌های لمسی با لرزش • تسبیحات بعد از نماز • هدف روزانه و آمار';

  @override
  String get zakatCalcTitle => 'محاسبه‌گر زکات';

  @override
  String get zakatCalcSub =>
      'با قیمت روز طلا و نقره به ارز شما + یادآور سالانه';

  @override
  String get prayerTrackerTitle => 'پیگیری نمازها';

  @override
  String get prayerTrackerSub =>
      'نمازهایتان را ثبت کنید و درختانتان را پرورش دهید';

  @override
  String get myGardenTitle => 'باغ من';

  @override
  String get myGardenSub => 'باغ ماهانه هجری — یک درخت برای هر نماز در هر روز';

  @override
  String get weeklySummarySub =>
      'نمازهای این هفته + درخت شما برای اشتراک‌گذاری';

  @override
  String get shukranLillahTitle => 'شکرگزاری روزانه';

  @override
  String get shukranLillahSub => 'پرسش هر شب: امروز چه نعمتی را حس کردید؟';

  @override
  String get letterToMyselfTitle => 'نامه‌ای به خودم';

  @override
  String get letterToMyselfSub => 'مهر و موم‌شده تا تاریخ هجری دلخواه شما';

  @override
  String get hijriDayStoryTitle => 'داستان روز هجری';

  @override
  String get hijriDayStorySub =>
      'رویدادی تاریخی یا نکته‌ای آموزنده برای هر روز';

  @override
  String get campaignsBetaTitle => 'غزوات پیامبر ﷺ';

  @override
  String get campaignsBetaSub => 'صحنه‌های متحرک روی نقشه — آغاز با غزوه بدر';

  @override
  String get hijrahRoadBetaTitle => 'در مسیر هجرت (آزمایشی)';

  @override
  String get hijrahRoadBetaSub => 'شبیه‌سازی تعاملی: حرکت به سوی غار ثور';

  @override
  String get theMoonTitle => 'هلال ماه';

  @override
  String get theMoonSub => 'فاز ماه و شب استهلال';

  @override
  String get qiblaShadowTitle => 'سایه قبله';

  @override
  String get qiblaShadowSub => 'روزی که خورشید دقیقاً بالای کعبه است';

  @override
  String get ongoingCharityTitle => 'صدقه جاریه';

  @override
  String get ongoingCharitySub => 'برنامه را با کد دعوت خود به اشتراک بگذارید';

  @override
  String get seasonThemeTitle => 'حال‌وهوای ماه';

  @override
  String get seasonThemeSub =>
      'در رجب: آسمان مهتابی، کارت مسیر رجب تا رمضان و رنگ‌های آرامش‌بخش.';

  @override
  String get openRajabJourney => 'باز کردن سفر رجب';

  @override
  String get replayRajabIntro => 'پخش دوباره صحنه هلال رجب';

  @override
  String get livingThemeTitle => 'پوسته زنده';

  @override
  String get livingThemeSub =>
      'فجر، طلوع، ظهر، غروب… خورشید و ماه در جایگاه واقعی شهر شما.';

  @override
  String get azkarSearchHint => 'جست‌وجوی اذکار (مثلاً: سفر، باران)...';

  @override
  String get azkarNoResults => 'نتیجه‌ای یافت نشد';

  @override
  String get azkarEmptyCategory => 'ذکری در این دسته یافت نشد.';

  @override
  String get storageAppData => 'داده‌های برنامه';

  @override
  String get storageBoshraLimit => 'سقف حافظه بُشری';

  @override
  String get radioLiveBadge => 'پخش زنده';

  @override
  String get tafsirUnavailableNow =>
      'متأسفانه تفسیر در حال حاضر در دسترس نیست.';

  @override
  String get privacyStatusActive => 'فعال';

  @override
  String get privacyStatusOff => 'غیرفعال';

  @override
  String get privacyHeroTitle => 'حریم خصوصی شما امانت ماست';

  @override
  String get privacyHeroBody =>
      'بُشری کاملاً رایگان، بدون تبلیغات و بدون ردیابی است. همه داده‌ها روی دستگاه شما می‌ماند، به جز پیام بُشری اختیاری در صورت فعال‌سازی.';

  @override
  String get privacyBadgeNoAccount => 'بدون حساب کاربری';

  @override
  String get privacyBadgeLocalDefault => 'محلی به‌طور پیش‌فرض';

  @override
  String get privacyBadgeZeroAds => 'بدون تبلیغات';

  @override
  String get termsOfficialDoc => 'سند رسمی شرایط استفاده';

  @override
  String get termsUpdatedDec2026 => 'بُشری • به‌روزرسانی: دسامبر ۲۰۲۶';

  @override
  String get termsKeyPrinciples => 'خلاصه اصول کلیدی:';

  @override
  String get termsPillFree => '۱۰۰٪ رایگان و وقف';

  @override
  String get termsPillNoAds => 'کاملاً بدون تبلیغات';

  @override
  String get termsPillPrivacy => 'حفظ کامل حریم خصوصی';

  @override
  String get termsPillVerified => 'محتوای معتبر';

  @override
  String get termsPillPost => 'پیام بُشری اختیاری';

  @override
  String get termsPillVoice => 'جست‌وجوی صوتی اختیاری';

  @override
  String get termsPostRulesSub => 'قوانین استفاده و محتوای امن';

  @override
  String get termsPostAutoModeration =>
      'نامه‌ها به‌صورت خودکار برای جلوگیری از الفاظ نامناسب، اطلاعات شخصی، لینک‌ها و نام‌ها بررسی می‌شوند. گیرنده می‌تواند هر نامه را برای حذف فوری گزارش کند.';

  @override
  String get tafsirCachedOffline => 'ذخیره‌شده آفلاین';

  @override
  String get tafsirTypeExegesis => 'تفسیر';

  @override
  String get tafsirTypeTranslation => 'ترجمه معانی';

  @override
  String tafsirSourceLabel(String source) {
    return 'منبع: $source';
  }

  @override
  String get tafsirLoadError =>
      'بارگذاری تفسیر ناموفق بود. اتصال اینترنت را بررسی کرده و دوباره تلاش کنید.';

  @override
  String get tafsirRetry => 'تلاش مجدد';

  @override
  String get qiblaUnsupportedTitle => 'حسگر قطب‌نما در دسترس نیست';

  @override
  String get qiblaUnsupportedDesc =>
      'دستگاه شما حسگر مغناطیس‌سنج ندارد. همچنان می‌توانید با استفاده از زاویه دقیق نسبت به شمال جغرافیایی زیر، قبله را بیابید.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° از شمال جغرافیایی';
  }

  @override
  String get qiblaUsingCachedLocation => 'با استفاده از آخرین مکان ذخیره‌شده';

  @override
  String get radioSleepTitle => 'تایمر خواب';

  @override
  String get radioSleepSubtitle =>
      'رادیو پس از مدت انتخابی شما به‌طور خودکار متوقف می‌شود';

  @override
  String get radioSleepFade => 'کاهش تدریجی صدا';

  @override
  String get radioSleepFadeSub => 'صدا پیش از توقف به‌آرامی کم می‌شود';

  @override
  String get radioSleepCancel => 'لغو تایمر';

  @override
  String get radioSleepAdd15 => '+۱۵ دقیقه';

  @override
  String radioSleepLeft(String time) {
    return 'توقف پس از $time';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count دقیقه';
  }

  @override
  String get radioSleepOneHour => '۱ ساعت';

  @override
  String get radioSleepTwoHours => '۲ ساعت';

  @override
  String radioSleepHours(String count) {
    return '$count ساعت';
  }

  @override
  String get radioAdhanPause => 'توقف رادیو هنگام اذان';

  @override
  String get radioAdhanPauseSub =>
      'به‌طور موقت متوقف شده و پس از اذان ادامه می‌یابد';

  @override
  String get radioAdhanPaused => 'توقف موقت برای اذان';

  @override
  String get radioLiveStream => 'پخش زنده';

  @override
  String get radioStationsTitle => 'ایستگاه‌ها';

  @override
  String get radioSearchHint => 'جستجوی قاری یا ایستگاه…';

  @override
  String get radioFilterAll => 'همه';

  @override
  String get radioFilterFavorites => 'علاقه‌مندی‌ها';

  @override
  String get radioFilterRecent => 'اخیر';

  @override
  String get radioNoResults => 'نتیجه‌ای یافت نشد';

  @override
  String get radioNoFavorites =>
      'برای افزودن ایستگاه به علاقه‌مندی‌ها روی ♥ بزنید';

  @override
  String get radioNoRecent => 'هنوز به ایستگاهی گوش نداده‌اید';

  @override
  String get radioAddFavorite => 'افزودن به علاقه‌مندی‌ها';

  @override
  String get radioRemoveFavorite => 'حذف از علاقه‌مندی‌ها';

  @override
  String get radioRiwayaLabel => 'روایت';

  @override
  String get radioReconnecting => 'در حال اتصال مجدد…';

  @override
  String get radioPlaybackFailed => 'پخش این ایستگاه در حال حاضر ممکن نیست';

  @override
  String get radioContinueListening => 'ادامه شنیدن';

  @override
  String get radioTapToPlay => 'برای پخش ضربه بزنید';

  @override
  String get radioKindQuran => 'قرآن';

  @override
  String get radioKindTafsir => 'تفسیر';

  @override
  String get radioKindLectures => 'سیره و سخنرانی';

  @override
  String get radioKindHadith => 'حدیث و فقه';

  @override
  String get radioKindDhikr => 'اذکار و رقیه';

  @override
  String get radioKindTranslation => 'ترجمه‌ها';

  @override
  String get radioKindNasheed => 'سرودهای اسلامی';

  @override
  String get radioRiwayaWarsh => 'ورش';

  @override
  String get radioRiwayaQalun => 'قالون';

  @override
  String get radioRiwayaDuri => 'دوری';

  @override
  String get radioRiwayaSusi => 'سوسی';

  @override
  String get radioRiwayaShuba => 'شعبه';

  @override
  String get radioRiwayaBazzi => 'بزی';

  @override
  String get radioRiwayaQunbul => 'قنبل';

  @override
  String get homeRamadanLetterChip => '✉️ نامه‌ای به رمضان';

  @override
  String get homeAtYourAgeChip => '🎂 در سن تو';

  @override
  String get homeDuaJarChip => '🫙 ظرف دعا';

  @override
  String get homeDailyBlessingsChip => '🌴 نعمت‌های امروز';

  @override
  String get khatmaAcceptedTitle => 'خداوند ختم قرآن شما را بپذیرد 🎉';

  @override
  String get khatmaStartTitle => 'ختم قرآن خود را آغاز کنید';

  @override
  String get khatmaStartSub =>
      'ورد روزانه متناسب با وقت شما، همراه با پیگیری پیشرفت.';

  @override
  String get khatmaTodayWirdTitle => 'ورد قرآن امروز';

  @override
  String khatmaStartsOn(String date) {
    return 'آغاز در $date';
  }

  @override
  String get khatmaTodayDone => 'ورد امروز انجام شد ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count صفحه باقی‌مانده';
  }

  @override
  String get khatmaContinueBtn => 'ادامه';

  @override
  String marksViewAllCount(String count) {
    return 'مشاهده همه نشانه‌ها ($count)';
  }

  @override
  String get marksEmptyTitle => 'آیات محبوب خود را ذخیره کنید';

  @override
  String get marksEmptyDesc =>
      'هنگام قرائت روی هر آیه بزنید تا نشانه، هایلایت یا یادداشت اضافه کرده و از اینجا سریع به آن برسید.';

  @override
  String get ayahLabel => 'آیه';

  @override
  String get unknownLabel => 'نامشخص';

  @override
  String get termsQuestionsPrompt => 'سوالی درباره این شرایط دارید؟';

  @override
  String get emailAction => 'ایمیل';

  @override
  String get sadaqaTitle => 'صدقه جاریه';

  @override
  String get sadaqaNarratedMuslim => 'روایت مسلم';

  @override
  String get sadaqaYourInviteCode => 'کد دعوت شما';

  @override
  String get sadaqaCodeCopied => 'کد کپی شد';

  @override
  String get sadaqaShareApp => 'اشتراک‌گذاری برنامه';

  @override
  String get sadaqaShareWhatsApp => 'اشتراک از طریق واتساپ';

  @override
  String get sadaqaFirstSharePrompt => 'اولین اشتراک‌گذاری خود را آغاز کنید 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return '$count بار برنامه را به اشتراک گذاشتید — خداوند بپذیرد';
  }

  @override
  String get sadaqaFriendCodePrompt => 'کد دعوت از دوستی دارید؟';

  @override
  String get sadaqaInvalidCode => 'کد نامعتبر است (مثال: BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'این کد خودتان است 🙂';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'دعوت $code ثبت شد — خداوند پاداشش دهد';
  }

  @override
  String get gratitudeTitle => 'شکر خدا';

  @override
  String get gratitudePrompt => 'امروز چه نعمتی را احساس کردید؟ 🤍';

  @override
  String get gratitudeHint => 'مثلاً: یک فنجان چای در آرامش، یا تماس مادرم…';

  @override
  String get gratitudeSavedLabel => 'ذخیره شد ✓ — الحمدلله';

  @override
  String get gratitudeNightlyTitle => 'یک پرسش هر شب';

  @override
  String get gratitudeNightlySub =>
      'اعلانی آرام یک ساعت پس از عشاء (اگر امروز نوشته باشید ارسال نمی‌شود)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'کارت سپاسگزاری $month $year ق';
  }

  @override
  String get gratitudeMonthEmpty =>
      'هنوز نعمتی در این ماه ننوشته‌اید. اولین خط امشب کارت را آغاز می‌کند 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count نعمت در این ماه — در پایان ماه کارت شما آماده اشتراک‌گذاری است.';
  }

  @override
  String get gratitudeShareCard => 'اشتراک‌گذاری کارت ماه';

  @override
  String get gratitudeHistoryTitle => 'فهرست نعمت‌های شما';

  @override
  String get gratitudeDeviceOnlyNote =>
      'هرچه می‌نویسید فقط در دستگاه شما ذخیره می‌شود.';

  @override
  String get gratitudeImageError => 'ایجاد تصویر ممکن نشد';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'نعمت‌های ماه $month $year ق';
  }

  @override
  String get gratitudeCardSubtitle => 'الحمدلله بر نعمت‌هایش 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'و $count نعمت دیگر…';
  }

  @override
  String get gratitudeCardFooter => 'اپلیکیشن بُشرى';

  @override
  String get treasureTitle => 'صندوق گنج';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ مجموعه من ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'صندوق جمعه شما آماده است!';

  @override
  String get treasureClosedTitle => 'صندوق بسته است';

  @override
  String get treasureReadySub =>
      'درونش شگفتانه‌ای است: دعایی نادر، نکته‌ای یا داستانی کوتاه';

  @override
  String treasureNextInDays(String days) {
    return 'صندوق بعدی تا $days روز دیگر';
  }

  @override
  String get treasureOpenBtn => 'باز کردن صندوق';

  @override
  String get treasureLocked => 'قفل است';

  @override
  String get treasureKindDua => '🤲 دعا';

  @override
  String get treasureKindFact => '💡 نکته';

  @override
  String get treasureKindStory => '📖 داستان';

  @override
  String get treasureRarityRare => 'نادر ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'ویژه ⭐⭐';

  @override
  String get treasureRarityCommon => 'معمولی ⭐';

  @override
  String get treasureNewBanner => '🎉 گنج جدید!';

  @override
  String get namesOfAllahTitle => 'اسماء حسنای الهی';

  @override
  String get namesTestYourself => 'خودت را بسنج';

  @override
  String namesMemorizedProgress(String done, String total) {
    return '$done از $total حفظ شده';
  }

  @override
  String get namesFilterMemorized => 'حفظ‌شده';

  @override
  String get namesFilterRemaining => 'باقی‌مانده';

  @override
  String get namesMemorizedCheck => 'حفظ کردم ✓';

  @override
  String get namesMarkMemorized => 'حفظش کردم';

  @override
  String get namesLearnMore => 'بیشتر بدانید';

  @override
  String namesPracticeScore(String score, String total) {
    return 'امتیاز شما: $score از $total';
  }

  @override
  String get namesPracticeQuestion =>
      'کدام‌یک از نام‌های خداوند به معنای زیر است:';

  @override
  String get copiedToClipboard => 'کپی شد';

  @override
  String get copy => 'کپی';

  @override
  String get save => 'ذخیره';

  @override
  String get back => 'بازگشت';

  @override
  String get adhanChooseMuadhin => 'انتخاب مؤذن';

  @override
  String get adhanMuadhinDesc =>
      'هنگام فرا رسیدن وقت نماز، اذان با صدای مؤذن انتخابی پخش می‌شود.';

  @override
  String get defaultLabel => 'پیش‌فرض';

  @override
  String get placeSearchHint => 'جستجوی شهر، محله یا نشانی…';

  @override
  String get placeLocateFailed =>
      'تعیین این مکان ممکن نشد، مکان دیگری را امتحان کنید';

  @override
  String placeNoResults(String query) {
    return 'نتیجه‌ای برای «$query» یافت نشد';
  }

  @override
  String get mapCurrentLocFailed => 'تعیین موقعیت فعلی شما ممکن نشد';

  @override
  String get mapPrayerLocationLabel => 'موقعیت اوقات شرعی';

  @override
  String get mapFindingName => 'در حال یافتن نام مکان…';

  @override
  String get mapPointOnMap => 'نقطه‌ای روی نقشه';

  @override
  String get mapConfirmLocation => 'تأیید این موقعیت';

  @override
  String get locHelpServiceOff => 'سرویس مکان‌یابی (GPS) خاموش است';

  @override
  String get locHelpPermissionDenied => 'مجوز دسترسی به موقعیت داده نشده است';

  @override
  String get locHelpMockLocation => 'دستگاه از موقعیت جعلی استفاده می‌کند';

  @override
  String get locHelpTzMismatch => 'موقعیت با منطقه زمانی دستگاه همخوانی ندارد';

  @override
  String get locHelpInaccurate => 'دستگاه نتوانست موقعیت دقیق شما را بیابد';

  @override
  String get locHelpIntro =>
      'این مراحل را به ترتیب امتحان کنید (۹۵٪ موارد را حل می‌کند):';

  @override
  String get locHelpStepCommon =>
      'مطمئن شوید «مکان‌یابی» در تنظیمات سریع روشن است.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'تنظیمات ← مکان ← «دقت مکان Google» را روشن کنید.';

  @override
  String get locHelpStepAppPerm =>
      'تنظیمات ← برنامه‌ها ← بُشرى ← مجوزها ← مکان: هنگام استفاده + مکان دقیق.';

  @override
  String get locHelpStepBattery =>
      'تنظیمات ← باتری ← بُشرى ← اجازه فعالیت در پس‌زمینه بدون محدودیت.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'تنظیمات ← مکان ← خدمات مکان ← بهبود دقت: اسکن Wi-Fi و بلوتوث را روشن کنید.';

  @override
  String get locHelpStepPowerSaving =>
      'حالت صرفه‌جویی باتری را موقتاً خاموش کنید، سپس تلاش مجدد را بزنید و ۲۰ ثانیه کنار پنجره صبر کنید.';

  @override
  String get locHelpStepMockOff =>
      'اگر در گزینه‌های توسعه‌دهنده «موقعیت جعلی» فعال است، آن را خاموش کنید.';

  @override
  String get locHelpStepHuawei =>
      'فعال کنید: تنظیمات ← مکان ← پیشرفته ← بهبود دقت مکان.';

  @override
  String get locHelpOpenAccuracy => 'باز کردن تنظیمات دقت مکان';

  @override
  String get locHelpOpenAppSettings => 'تنظیمات برنامه (مجوزها)';

  @override
  String get locHelpChooseCity => 'انتخاب دستی شهر (۱۰۰٪ مطمئن)';

  @override
  String get ayahSajdaNote => 'این آیه محل سجده تلاوت است.';

  @override
  String get ayahPlayFromHere => 'پخش از اینجا (همراهی با تلاوت)';

  @override
  String get ayahMarkHighlightNote => 'نشانه · هایلایت · یادداشت';

  @override
  String get surahInfoFetchFailed =>
      'متأسفانه دریافت اطلاعات این سوره ممکن نشد.';

  @override
  String get surahInfoServerError => 'خطایی در اتصال به سرور رخ داد.';

  @override
  String get storageOf3Gb => 'از ۳ گیگابایت';

  @override
  String get prayerLocUpdatedPrecisely => 'موقعیت شما با دقت به‌روزرسانی شد ✓';

  @override
  String get prayerLocManual => 'انتخاب دستی شهر';

  @override
  String get prayerLocDefault => 'موقعیت پیش‌فرض (غیردقیق)';

  @override
  String get prayerLocNetwork =>
      'تقریبی از طریق اینترنت — لطفاً شهر خود را تأیید کنید';

  @override
  String get prayerLocCached => 'آخرین موقعیت ذخیره‌شده';

  @override
  String get prayerLocAutoGps => 'خودکار (GPS)';

  @override
  String get prayerAlertTypeTitle => 'نوع اعلان هر نماز';

  @override
  String get prayerAlertTypeSub =>
      'اذان کامل / هشدار کوتاه / بی‌صدا — با پیش‌نمایش صوتی';

  @override
  String get openAction => 'باز کردن';

  @override
  String get checkNowAction => 'بررسی اکنون';

  @override
  String get willAdhanWorkSub =>
      'بررسی مجوزها، باتری، موقعیت و آخرین زمان‌بندی';

  @override
  String get chooseYourCityAction => 'شهر خود را انتخاب کنید';

  @override
  String get updateMyLocationAction => 'به‌روزرسانی موقعیت من';

  @override
  String get showOnMapAction => 'نمایش روی نقشه';

  @override
  String get changeCityAction => 'تغییر شهر';

  @override
  String get wrongLocationAction => 'موقعیت اشتباه است؟';

  @override
  String get fridayRemindersTitle => 'یادآورهای روز جمعه';

  @override
  String get fridayRemindersSub =>
      '۵ یادآور: صلوات بر پیامبر ﷺ و سوره کهف (از شب جمعه تا عصر)';

  @override
  String get fridayRemindersTimes =>
      'پنج‌شنبه پس از عشاء · پیش از فجر · طلوع · پس از ظهر · پس از عصر';

  @override
  String get aboutTitle => 'درباره بُشرى';

  @override
  String get aboutTagline =>
      'همراه اسلامی روزانه شما • کاملاً رایگان و بدون تبلیغات';

  @override
  String get aboutMissionTitle => 'رسالت بُشرى';

  @override
  String get aboutMissionBody =>
      'بُشرى به‌عنوان پناهگاه معنوی آرام شما طراحی شده است؛ ترکیبی از اوقات دقیق نماز و اذان، تلاوت و تدبر قرآن کریم، پیگیری عادت نماز از طریق باغ نماز و پرنده بُشرى، همراه با مسابقه صحابه و ۹۹ نام خداوند — در محیطی کاملاً بدون تبلیغات.';

  @override
  String get aboutCoreFeatures => 'ویژگی‌های اصلی بُشرى';

  @override
  String get aboutFeatQuranTitle => 'قرآن کریم و تفاسیر';

  @override
  String get aboutFeatQuranSub =>
      'خط عثمانی معتبر، تفسیر روان، فهرست سوره‌ها و پیگیری ختم قرآن.';

  @override
  String get aboutFeatAudioTitle => 'تلاوت قاریان برجسته و دانلود آفلاین';

  @override
  String get aboutFeatAudioSub =>
      'شنیدن تلاوت‌های دلنشین قاریان مشهور با امکان دانلود کامل سوره‌ها برای پخش آفلاین.';

  @override
  String get aboutFeatPrayerTitle => 'اوقات دقیق نماز و اذان با صدای ۹ مؤذن';

  @override
  String get aboutFeatPrayerSub =>
      'محاسبه دقیق برای شهر شما، ۹ صدای اذان دلنشین، بنر هوشمند و هشدار پیش از نماز.';

  @override
  String get aboutFeatBirdTitle => 'پرنده همراه بُشرى';

  @override
  String get aboutFeatBirdSub =>
      'همراهی تعاملی که در نمازها همراه شماست، به مسجد می‌رود و با هدایای نبوی بازمی‌گردد.';

  @override
  String get aboutFeatGardenTitle => 'باغ نماز و استمرار عبادت';

  @override
  String get aboutFeatGardenSub =>
      'درختی ویژه برای هر نماز که با پایبندی روزانه شما رشد کرده و شکوفا می‌شود.';

  @override
  String get aboutFeatQuizTitle => 'مسابقه «صحابی را بشناس» (۳۶۵ پرسش)';

  @override
  String get aboutFeatQuizSub =>
      'پرسش روزانه از سیره نبوی همراه با امتیاز، سطوح دشواری و نشان‌های افتخار.';

  @override
  String get aboutFeatNamesTitle => '۹۹ نام نیکوی خداوند';

  @override
  String get aboutFeatNamesSub =>
      'شناخت معانی، شرح و تدبر در ۹۹ نام نیکوی الهی.';

  @override
  String get aboutFeatChestTitle => 'صندوق جمعه و گنج‌های هفتگی';

  @override
  String get aboutFeatChestSub =>
      'هدیه‌های هفتگی جمعه، سنت‌های نبوی و یادآوری برکات روز جمعه.';

  @override
  String get aboutFeatTasbihTitle => 'تسبیح هوشمند و حصن المسلم';

  @override
  String get aboutFeatTasbihSub =>
      'اذکار صبح و شام، خواب و نماز، همراه با تسبیح دیجیتال تعاملی با لرزش لمسی.';

  @override
  String get aboutFeatQiblaTitle => 'قطب‌نمای دقیق قبله';

  @override
  String get aboutFeatQiblaSub =>
      'تعیین دقیق جهت کعبه مشرفه با استفاده از حسگرهای دستگاه شما.';

  @override
  String get aboutFeatRadioTitle => 'بیش از ۱۶۵ رادیو اسلامی و قرآنی';

  @override
  String get aboutFeatRadioSub =>
      'پخش زنده ۲۴ ساعته ایستگاه‌های قرآن کریم، تفسیر و رقیه شرعی.';

  @override
  String get aboutFeatBattlesTitle => 'شبیه‌سازی تعاملی غزوات نبوی';

  @override
  String get aboutFeatBattlesSub =>
      'شبیه‌سازی بصری و جزئیات تاریخی جذاب از نبردهای بزرگ صدر اسلام.';

  @override
  String get aboutFeatThemeTitle => 'پوسته زنده همگام با آسمان';

  @override
  String get aboutFeatThemeSub =>
      'طیف‌های رنگی پویا که با طلوع، غروب و آسمان شهر شما هماهنگ می‌شوند.';

  @override
  String get aboutConnectSection => 'ارتباط و حمایت';

  @override
  String get aboutRateTitle => 'امتیاز به بُشرى در گوگل پلی';

  @override
  String get aboutRateSub =>
      'امتیاز ۵ ستاره شما به بیشتر دیده شدن بُشرى کمک می‌کند';

  @override
  String get aboutShareTitle => 'اشتراک‌گذاری بُشرى با عزیزان';

  @override
  String get aboutShareSub =>
      'با معرفی برنامه به خانواده و دوستان در ثواب آن شریک شوید';

  @override
  String get aboutShareMessage =>
      'بُشرى: همراه اسلامی روزانه شما با قرآن، اذان و اذکار — کاملاً رایگان و بدون تبلیغات:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'پشتیبانی واتساپ';

  @override
  String get aboutWhatsappSub => 'برای پیشنهاد ویژگی‌های جدید یا ارسال بازخورد';

  @override
  String get aboutEmailTitle => 'ایمیل به توسعه‌دهنده';

  @override
  String get aboutLicensesTitle => 'مجوزهای متن‌باز';

  @override
  String get aboutLicensesSub => 'کتابخانه‌های متن‌باز استفاده‌شده در برنامه';

  @override
  String get aboutLegalese =>
      'بُشرى وقفی رایگان برای رضای خداست • تقدیم به امت اسلامی';

  @override
  String get aboutDevelopedBy => 'توسعه و برنامه‌نویسی';

  @override
  String get aboutDeveloperName => 'مهندس محمود اشرف';

  @override
  String get aboutDedicationBadge => 'صدقه جاریه • تقدیم و دعا';

  @override
  String get aboutDedicationPerson =>
      'لطفاً برای رحمت و آمرزش مرحومه دعا کنید:\nبُشرى محمد';

  @override
  String get aboutDedicationDua =>
      '«خدایا او را بیامرز و مورد رحمتت قرار ده، قبرش را باغی از باغ‌های بهشت گردان و او را بدون حساب در فردوس برین جای ده.»';

  @override
  String get aboutClosingDua =>
      '«خدایا این کار را خالص برای رضای خودت و صدقه‌ای جاریه برای من، والدینم و همه کسانی که در نشر آن سهیم بودند قرار ده.»';

  @override
  String aboutVersionLine(String build, String version) {
    return 'نسخه $version (ساخت $build)';
  }

  @override
  String get aboutFooterLove => 'ساخته‌شده با عشق و اخلاص برای امت اسلامی 🤍';

  @override
  String get privacyPermsSectionTitle =>
      'مجوزهای مورد نیاز و علت استفاده از آن‌ها';

  @override
  String get privacyPermsSectionSub =>
      'تنها مجوزهای ضروری برای اجرای دقیق امکانات دینی درخواست می‌شود:';

  @override
  String get privacyPermLocationTitle => 'دسترسی به موقعیت (اختیاری)';

  @override
  String get privacyPermLocationReason =>
      'اختیاری — برای محاسبه دقیق اوقات نماز، قبله (محلی) و نزدیک‌ترین مسجد. در هر زمان می‌توانید این مجوز را رد کرده و شهر خود را دستی انتخاب کنید.';

  @override
  String get privacyPermLocationStatus => 'اختیاری • انتخاب دستی شهر';

  @override
  String get privacyPermNotifTitle => 'مجوز اعلان‌ها';

  @override
  String get privacyPermNotifReason =>
      'برای پخش صدای اذان، یادآور پیش از نماز، اذکار صبح و شام و اطلاع‌رسانی نامه بُشرى (در صورت فعال‌سازی).';

  @override
  String get privacyPermNotifStatus => 'هشدارهای اذان';

  @override
  String get privacyPermAlarmTitle => 'مجوز هشدار دقیق';

  @override
  String get privacyPermAlarmReason =>
      'در اندروید برای پخش اذان در ثانیه دقیق حتی هنگام خواب بودن گوشی ضروری است.';

  @override
  String get privacyPermAlarmStatus => 'زمان‌بندی دقیق';

  @override
  String get privacyPermStorageTitle => 'دسترسی به حافظه';

  @override
  String get privacyPermStorageReason =>
      'برای ذخیره تلاوت‌های دانلودشده قرآن کریم جهت گوش دادن بدون اینترنت.';

  @override
  String get privacyPermStorageStatus => 'صوت آفلاین';

  @override
  String get privacyPermMicTitle => 'میکروفون و جستجوی صوتی';

  @override
  String get privacyPermMicReason =>
      'اختیاری، تنها هنگام لمس جستجوی صوتی در آیات قرآن. صدای شما هرگز ضبط یا ذخیره نمی‌شود.';

  @override
  String get privacyPermMicStatus => 'اختیاری • فقط جستجو';

  @override
  String get privacyPermBatteryTitle => 'استثنای بهینه‌سازی باتری';

  @override
  String get privacyPermBatteryReason =>
      'از متوقف یا با تأخیر شدن هشدارهای اذان توسط مدیریت باتری اندروید جلوگیری می‌کند.';

  @override
  String get privacyPermBatteryStatus => 'فعالیت پس‌زمینه';

  @override
  String get privacyGuaranteesTitle => 'تضمین‌های داده و حریم خصوصی';

  @override
  String get privacyGuaranteesSub =>
      'اصول ثابتی که هرگز از آن‌ها عدول نمی‌کنیم:';

  @override
  String get privacyGuarLocalTitle =>
      'داده‌های شما فقط در گوشی شما ذخیره می‌شود';

  @override
  String get privacyGuarLocalDesc =>
      'نمازها، باغ نماز، امتیاز مسابقه، ختم قرآن و اذکار شما فقط در حافظه دستگاه ذخیره می‌شود. تنها استثنا «پست بُشرى» اختیاری است.';

  @override
  String get privacyGuarNoAdsTitle => '۱۰۰٪ غیرتجاری و بدون تبلیغات';

  @override
  String get privacyGuarNoAdsDesc =>
      'بدون هیچ‌گونه تبلیغات، شبکه‌های ردیابی یا کسب درآمد. وقفی خالص برای رضای خدا.';

  @override
  String get privacyGuarRadioTitle => 'رادیوها و تلاوت‌های عمومی و معتبر';

  @override
  String get privacyGuarRadioDesc =>
      'رادیوها و تلاوت‌ها از منابع معتبر و عمومی اسلامی بدون هیچ‌گونه تبلیغ پخش می‌شوند.';

  @override
  String get privacyGuarExternalTitle => 'سرویس‌های خارجی و تفاوت GPS با IP';

  @override
  String get privacyGuarExternalDesc =>
      'بُشرى سروری برای ذخیره موقعیت شما ندارد. مختصات فقط در صورت نیاز مستقیماً به AlAdhan، Open-Meteo یا Google Maps/OpenStreetMap ارسال می‌شود. در صورت رد GPS، ممکن است شهر تقریبی فقط از طریق IP بررسی شود.';

  @override
  String get privacyZeroServerTitle =>
      'بدون هیچ ارتباطی با سرور پیش از موافقت شما';

  @override
  String get privacyZeroServerDesc =>
      'Firebase و شناسه اعلان‌ها هرگز فعال یا ارسال نمی‌شوند مگر آنکه صراحتاً در پست بُشرى موافقت کنید.';

  @override
  String get privacyManageTitle => 'کنترل و مدیریت مجوزها';

  @override
  String get privacyOpenAppPermsTitle => 'باز کردن تنظیمات مجوزهای برنامه';

  @override
  String get privacyOpenAppPermsSub =>
      'تغییر مجوز مکان، میکروفون، حافظه و اعلان‌ها در تنظیمات سیستم';

  @override
  String get privacySystemNotifTitle => 'تنظیمات اعلان‌های سیستم';

  @override
  String get privacySystemNotifSub =>
      'تنظیم کانال‌های اعلان، صدای اذان و نمایش در صفحه قفل';

  @override
  String get privacyReadTermsTitle => 'مطالعه کامل شرایط و ضوابط';

  @override
  String get privacyReadTermsSub =>
      'راهنمای رسمی استفاده و شرایط محتوای دینی برنامه';

  @override
  String get privacyFooterNote =>
      'ما به حریم خصوصی و امنیت داده‌های شما همچون حریم خصوصی خودمان اهمیت می‌دهیم. خداوند اعمال نیک همه را بپذیرد.';

  @override
  String get tasbihTitle => 'تسبیح هوشمند';

  @override
  String tasbihGoalReached(String goal) {
    return 'ماشاءالله! به هدف روزانه $goal رسیدید 🎯';
  }

  @override
  String get tasbihNewBadge => 'نشان جدید';

  @override
  String get tasbihYourGift => 'هدیه شما';

  @override
  String get tasbihMayAllahAccept => 'خداوند از شما بپذیرد 🤍';

  @override
  String get tasbihSeqComplete =>
      'ورد کامل شد — خداوند بپذیرد.\nو تمام صد: «لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير»';

  @override
  String get tasbihNextLabel => 'بعدی';

  @override
  String get tasbihRestartTitle => 'شمارش از صفر آغاز شود؟';

  @override
  String get tasbihRestartBody => 'مجموع کل تسبیح‌های شما در آمار حفظ می‌شود.';

  @override
  String get tasbihRestartAction => 'شروع مجدد';

  @override
  String get tasbihSeqFixedToast => 'تعداد دور در ورد پس از نماز ثابت است';

  @override
  String get tasbihEyesFreeToast => 'حالت شمارش بدون نگاه — هرجا ضربه بزنید';

  @override
  String get tasbihEyesFreeTip => 'شمارش بدون نگاه';

  @override
  String get tasbihStatsTip => 'آمار';

  @override
  String get tasbihSugFriday =>
      'روز جمعه است — بر پیامبر ﷺ بسیار صلوات بفرستید';

  @override
  String get tasbihSugMorning => 'ورد صبح: سبحان الله وبحمده ۱۰۰ مرتبه';

  @override
  String get tasbihSugEvening => 'ورد عصر: سبحان الله وبحمده ۱۰۰ مرتبه';

  @override
  String get tasbihSugNight => 'روز خود را با استغفار به پایان برسانید';

  @override
  String get tasbihSugTahlil => 'بهترین ذکر: لا إله إلا الله';

  @override
  String get tasbihEndSetTip => 'پایان ورد';

  @override
  String tasbihGoalRaised(String goal) {
    return 'هدف روزانه شما به $goal افزایش یافت 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count دور کامل شده';
  }

  @override
  String get tasbihUndoTip => 'برگشت یک دانه';

  @override
  String tasbihRoundPill(String count) {
    return 'دور: $count';
  }

  @override
  String get tasbihOpenCount => 'شمارش آزاد';

  @override
  String get tasbihResetTip => 'صفر کردن';

  @override
  String get tasbihGestureHint =>
      'هرجا ضربه بزنید · یا مانند کشیدن دانه به بالا بکشید';

  @override
  String get tasbihExitTip => 'خروج';

  @override
  String get tasbihTodayWord => 'امروز';

  @override
  String get tasbihMyOwnDhikr => 'ذکر شخصی من';

  @override
  String get tasbihTypeDhikrHint => 'ذکر یا دعای خود را بنویسید';

  @override
  String get addAction => 'افزودن';

  @override
  String get tasbihCustomCountTitle => 'تعداد دلخواه';

  @override
  String get tasbihCustomCountHint => 'مثلاً ۷۰۰';

  @override
  String get doneAction => 'تأیید';

  @override
  String get tasbihChooseDhikr => 'انتخاب ذکر';

  @override
  String get tasbihAfterPrayerSet => 'ورد پس از نماز';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'امروز $today · مجموع $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'این ذکر حذف شود؟';

  @override
  String get tasbihRoundSizeTitle => 'تعداد در هر دور';

  @override
  String get tasbihOpenInfinity => 'آزاد ∞';

  @override
  String get tasbihCustomLabel => 'دلخواه';

  @override
  String get tasbihSettingsTitle => 'تنظیمات تسبیح';

  @override
  String get tasbihHapticsLabel => 'لرزش با هر دانه';

  @override
  String get tasbihHapticOff => 'خاموش';

  @override
  String get tasbihHapticSoft => 'ملایم';

  @override
  String get tasbihHapticStrong => 'قوی';

  @override
  String get tasbihClickSound => 'صدای کلیک ملایم';

  @override
  String get tasbihDailyGoalLabel => 'هدف روزانه';

  @override
  String get tasbihBeadMaterialLabel =>
      'جنس دانه‌ها — با اهداف و نشان‌ها باز می‌شود';

  @override
  String get tasbihNewTag => 'جدید';

  @override
  String get tasbihBadgeEarned => 'تبریک — نشان کسب شد ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'هدایای این نشان';

  @override
  String get tasbihUseItAction => 'استفاده';

  @override
  String get tasbihStatsTitle => 'آمار تسبیح';

  @override
  String get tasbihLast7Days => '۷ روز گذشته';

  @override
  String get tasbihLast12Weeks => '۱۲ هفته گذشته';

  @override
  String get tasbihByDhikr => 'بر اساس ذکر';

  @override
  String get tasbihYourBadges => 'نشان‌های شما';

  @override
  String get tasbihAllTimeTitle => 'مجموع کل تسبیح شما';

  @override
  String get tasbihTitlePrefix => 'لقب شما';

  @override
  String get tasbihAllMilestonesPassed =>
      'از همه مراحل عبور کردید — خداوند برکتتان دهد 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$left مانده تا $target';
  }

  @override
  String get tasbihThisWeek => 'این هفته';

  @override
  String get tasbihDayStreak => 'روزهای متوالی';

  @override
  String get tasbihBestStreak => 'طولانی‌ترین رکورد';

  @override
  String get tasbihRoundsLabel => 'دور کامل';

  @override
  String get tasbihBestDay => 'بهترین روز';

  @override
  String get tasbihGoalsReached => 'اهداف محقق‌شده';

  @override
  String get tasbihSalawatLabel => 'صلوات';

  @override
  String get tasbihBadgesLabel => 'نشان‌ها';

  @override
  String get tasbihLessLabel => 'کمتر';

  @override
  String get tasbihMoreLabel => 'بیشتر';

  @override
  String get tasbihEmptyStats =>
      'اولین تسبیح را شروع کنید تا سهم هر ذکر اینجا نمایش داده شود 🌱';

  @override
  String get tasbihOtherAdhkar => 'سایر اذکار';

  @override
  String get tasbihNextReward => 'جایزه بعدی شما';

  @override
  String get tasbihLeftWord => 'باقی‌مانده';

  @override
  String get tasbihShareCardTitle => 'تسبیح من در بُشرى';

  @override
  String get tasbihShareTodaySub => 'تسبیح امروز';

  @override
  String get deleteAction => 'حذف';

  @override
  String get settingsLabel => 'تنظیمات';

  @override
  String get todayLabel => 'امروز';

  @override
  String get shareAchievementTip => 'اشتراک‌گذاری';

  @override
  String get loadingEllipsis => 'در حال بارگذاری…';

  @override
  String get stopAction => 'توقف';

  @override
  String get readerFollowAlongTip => 'همراهی با تلاوت';

  @override
  String get readerRepeatTip => 'تکرار';

  @override
  String get readerRepeatEachAyah => 'تکرار هر آیه';

  @override
  String get readerRepeatEachSub => 'بسیار مفید برای حفظ و مرور.';

  @override
  String get readerRepeatOff => 'خاموش';

  @override
  String get readerRepeatEndless => 'پیوسته ∞';

  @override
  String get readerLoopSurah => 'تکرار سوره';

  @override
  String get readerAutoNextSurah => 'انتقال خودکار به سوره بعدی';

  @override
  String get readerSleepChip => 'خواب';

  @override
  String get readerEndOfSurah => 'پایان سوره';

  @override
  String get readerAtEndOfSurah => 'در پایان سوره';

  @override
  String get readerBgLabel => 'پس‌زمینه';

  @override
  String get readerThemeAuto => 'خودکار';

  @override
  String get readerThemePaper => 'کاغذ گرم';

  @override
  String get readerThemeWarmNight => 'شب گرم';

  @override
  String get readerThemeBlack => 'مشکی';

  @override
  String get readerThemeSky => 'همراه آسمان';

  @override
  String get readerThemeSkyHint =>
      'از مغرب تا فجر بر اساس موقعیت شما به‌طور خودکار به پس‌زمینه شبانه گرم تغییر می‌کند.';

  @override
  String get readerFontLabel => 'قلم';

  @override
  String get readerFontSizeLabel => 'اندازه قلم';

  @override
  String get readerLineSpacingLabel => 'فاصله خطوط';

  @override
  String get readerTajweedTitle => 'رنگ‌بندی احکام تجوید';

  @override
  String get readerTajweedSub => 'رنگ‌ها برگرفته از متن معتبر تجوید هستند.';

  @override
  String get readerTajweedMissingTitle => 'داده‌های تجوید نصب نشده است';

  @override
  String get readerTajweedMissingBody =>
      'داده‌های رنگ‌بندی تجوید هنوز افزوده نشده‌اند تا دقت احکام حفظ شود.';

  @override
  String get readerAutoScrollTitle => 'پیمایش خودکار';

  @override
  String get readerFocusModeTitle => 'حالت تمرکز';

  @override
  String get readerFocusModeSub =>
      'نوار بالا و پایین را مخفی می‌کند. برای بازگشت روی آیکون چشم بزنید.';

  @override
  String get okAction => 'باشه';

  @override
  String get marksScreenTitle => 'نشانه‌های من';

  @override
  String get marksNewCollection => 'مجموعه جدید';

  @override
  String get marksCollectionNameHint => 'نام مجموعه';

  @override
  String get marksCollectionLabel => 'مجموعه';

  @override
  String get marksHighlightColorLabel => 'رنگ هایلایت';

  @override
  String get marksNoteOptionalLabel => 'یادداشت (اختیاری)';

  @override
  String get marksDeleteCollectionTitle => 'حذف مجموعه؟';

  @override
  String get marksDeleteCollectionBody =>
      'نشانه‌های آن به «نشانک‌ها» منتقل می‌شوند.';

  @override
  String get marksEmptyScreenHint =>
      'هنوز نشانه‌ای ثبت نشده است.\nهنگام قرائت روی هر آیه بزنید و «نشانه · هایلایت · یادداشت» را انتخاب کنید.';

  @override
  String get editAction => 'ویرایش';

  @override
  String get marksListenAndFollow => 'شنیدن و همراهی';

  @override
  String get moodAyahTitle => 'آیه‌ای برای حال تو';

  @override
  String get moodHowDoYouFeel => 'اکنون چه احساسی دارید؟';

  @override
  String get moodChooseSub =>
      'انتخاب کنید تا آیات متناسب با حال شما نمایش داده شود.';

  @override
  String get moodWriteGratitude => 'سپاسگزاری امروز را بنویسید';

  @override
  String get moodShuffle => 'چینش دیگر';

  @override
  String get moodAudioError => 'پخش صدا ممکن نشد';

  @override
  String get readingStatsTitle => 'آمار من';

  @override
  String get readingStatsTodayTime => 'وقت امروز';

  @override
  String get readingStatsAyahsRead => 'آیات خوانده/شنیده‌شده';

  @override
  String get readingStatsCalendar => 'تقویم تلاوت';

  @override
  String readingStatsYourYear(String year) {
    return 'سال $year شما با قرآن';
  }

  @override
  String get readingStatsShareSummary => 'اشتراک‌گذاری خلاصه';

  @override
  String get readingStatsShareFailed => 'اشتراک‌گذاری ناموفق بود';

  @override
  String readingStatsMyYear(String year) {
    return 'سال $year من با قرآن';
  }

  @override
  String get readingStatsWithQuran => 'با قرآن';

  @override
  String get readingStatsAyahsWord => 'آیه';

  @override
  String get readingStatsActiveDays => 'روز فعال';

  @override
  String get readingStatsMostVisited => 'پربازدیدترین سوره';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'ختم‌های کامل‌شده: $count';
  }

  @override
  String get khatmaPlanTitle => 'برنامه ختم قرآن';

  @override
  String get khatmaSetupHeadline =>
      'ختم قرآن خود را با برنامه‌ای مناسب آغاز کنید';

  @override
  String get khatmaSetupSub =>
      'مصحف (۶۰۴ صفحه) را بین روزها تقسیم کرده و پیشرفت شما را خودکار دنبال می‌کنیم.';

  @override
  String get khatmaPreset30Days => 'ختم ۳۰ روزه';

  @override
  String get khatmaPresetRamadan => 'ختم رمضان';

  @override
  String get khatmaPreset3Months => 'ختم ۳ ماهه';

  @override
  String get khatmaPresetCustom => 'مدت دلخواه';

  @override
  String khatmaDaysCount(String days) {
    return '$days روز';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'ورد روزانه شما ≈ $pages صفحه';
  }

  @override
  String get khatmaStartDate => 'تاریخ شروع';

  @override
  String get khatmaStartFromLast => 'شروع از جایی که متوقف شدم';

  @override
  String get khatmaStartFromLastSub =>
      'در غیر این صورت از ابتدای مصحف شروع می‌شود.';

  @override
  String get khatmaRemindAfterFajr => 'یادآوری ورد پس از فجر';

  @override
  String get khatmaAfterFajrBy => 'پس از فجر به مدت';

  @override
  String get khatmaStartBtn => 'شروع ختم';

  @override
  String khatmaAheadBy(String pages) {
    return 'ماشاءالله! $pages صفحه جلوتر از برنامه هستید';
  }

  @override
  String khatmaBehindBy(String pages) {
    return '$pages صفحه عقب‌تر از برنامه';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'روز $day از $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target صفحه';
  }

  @override
  String get khatmaTodayWirdShort => 'ورد امروز';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return '$behind صفحه عقب مانده‌اید. امروز $remaining صفحه بخوانید یا بین روزهای باقی‌مانده تقسیم کنید (روزی $perDay صفحه).';
  }

  @override
  String get khatmaRespawnPlan => 'توزیع مجدد برنامه';

  @override
  String get khatmaOverdueNotice =>
      'مدت برنامه پایان یافت ولی صفحاتی باقی مانده. با برنامه ۷ روزه جدید ادامه دهیم؟';

  @override
  String get yesAction => 'بله';

  @override
  String get khatmasWord => 'ختم‌ها';

  @override
  String get khatmaLast10NightsTitle => 'یادآور ده شب پایانی رمضان';

  @override
  String get khatmaLast10NightsSub =>
      'اعلان هر شب پس از عشاء با مشخص کردن شب‌های فرد.';

  @override
  String get khatmaFinishedBtn => 'ختم را کامل کردم';

  @override
  String get khatmaDeletePlan => 'حذف برنامه';

  @override
  String get khatmaDeletePlanBody => 'پیشرفت شما در این برنامه حذف خواهد شد.';

  @override
  String get khatmaDuaText =>
      'خدایا به برکت قرآن بر من رحم کن و آن را پیشوا، نور، هدایت و رحمت من قرار ده.';

  @override
  String get khatmaStartNewBtn => 'شروع ختم جدید';

  @override
  String get quranSajdaToast =>
      '۩ محل سجده تلاوت — سجده کردن هنگام شنیدن آن مستحب است.';

  @override
  String get quranCloseSurahTip => 'بستن سوره';

  @override
  String get quranSearchTip => 'جستجو در قرآن';

  @override
  String get quranSurahsListTip => 'فهرست سوره‌ها';

  @override
  String get quranShowBarsTip => 'نمایش نوارها';

  @override
  String get quranSearchBarPlaceholder => 'جستجو با واژه، آیه، موضوع یا صدا…';

  @override
  String get quranCardKhatmaSub => 'ورد روزانه متناسب با شما';

  @override
  String get quranCardMarksSub => 'نشانه‌ها، هایلایت و یادداشت';

  @override
  String get quranCardMoodSub => 'آیات متناسب با احساس شما';

  @override
  String get quranCardStatsSub => 'سال شما با قرآن';

  @override
  String get recitationBgEnabled =>
      'پخش در پس‌زمینه فعال شد، اکنون می‌توانید صفحه را قفل کنید';

  @override
  String get recitationCurrentAyah => 'آیه فعلی';

  @override
  String get recitationSelectReciter => 'انتخاب قاری';

  @override
  String get searchRecitationFailed => 'پخش تلاوت ممکن نشد';

  @override
  String get searchPickSecondCompare =>
      'آیه دومی انتخاب کنید و «مقایسه» را بزنید';

  @override
  String get searchFilterResults => 'فیلتر نتایج';

  @override
  String get searchSurahLabel => 'سوره';

  @override
  String get searchAllSurahs => 'همه سوره‌ها';

  @override
  String get searchJuzLabel => 'جزء';

  @override
  String get searchAllJuz => 'همه اجزاء';

  @override
  String get searchMakki => 'مکی';

  @override
  String get searchMadani => 'مدنی';

  @override
  String get clearAction => 'پاک کردن';

  @override
  String get applyAction => 'اعمال';

  @override
  String get searchBoxHint => 'جستجو: واژه، آیه، سوره، موضوع…';

  @override
  String get searchVoiceTip => 'جستجوی صوتی';

  @override
  String get searchFilterTip => 'فیلتر';

  @override
  String get searchPreparingIndex => 'در حال آماده‌سازی نمایه قرآن…';

  @override
  String get searchModeAnywhere => 'همه‌جا';

  @override
  String get searchModeStartsWith => 'ابتدای آیه';

  @override
  String get searchModeEndsWith => 'پایان آیه';

  @override
  String get searchScopeWholeQuran => 'کل قرآن';

  @override
  String get searchScopeSharedByMe => 'اشتراک‌گذاری‌های من';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'مقایسه با $surah $ayah — آیه دیگری انتخاب کنید';
  }

  @override
  String get searchNoMarksYet => 'هنوز نشانه‌ای نیست';

  @override
  String get searchNoSharedYet => 'هنوز آیه‌ای به اشتراک نگذاشته‌اید';

  @override
  String get searchScopeEmptySub =>
      'آیات شما اینجا نمایش داده می‌شوند و می‌توانید در آن‌ها جستجو کنید.';

  @override
  String searchVoiceClosest(String query) {
    return 'نزدیک‌ترین آیات به گفته شما: «$query»';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'آیا منظورتان «$suggestion» بود؟';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'آیاتی برای حالت شما: $mood';
  }

  @override
  String get searchDirectResult => 'نتیجه مستقیم';

  @override
  String get searchFromMarksNotes => 'از نشانه‌ها و یادداشت‌های شما';

  @override
  String searchPartialResults(String count) {
    return 'آیه‌ای با همه واژه‌ها یافت نشد — $count نتیجه نزدیک‌تر';
  }

  @override
  String searchResultsCount(String count) {
    return '$count نتیجه';
  }

  @override
  String get searchNoResultsSub =>
      'واژه کوتاه‌تری امتحان کنید، بدون اعراب بنویسید یا فیلترها را تغییر دهید.';

  @override
  String searchShowMore(String count) {
    return 'نمایش بیشتر ($count)';
  }

  @override
  String get searchSurahWordsTip => 'واژگان سوره';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count آیه برگزیده';
  }

  @override
  String get searchRecentTitle => 'جستجوهای اخیر';

  @override
  String get searchTryTyping => 'امتحان کنید بنویسید…';

  @override
  String get searchByMoodTitle => 'بر اساس حال شما';

  @override
  String get searchTopicsTitle => 'موضوعات';

  @override
  String get searchVoiceTileTitle => 'بخشی از آیه‌ای را به یاد دارید؟ بخوانیدش';

  @override
  String get searchVoiceTileSub => 'نزدیک‌ترین آیات را پیشنهاد می‌دهیم';

  @override
  String get micConsentTitle => 'جستجوی صوتی در قرآن';

  @override
  String get micConsentSub =>
      'بخشی از آیه‌ای را که به یاد دارید بخوانید تا فوری پیدایش کنیم';

  @override
  String get micPillNoRecord => 'بدون ضبط';

  @override
  String get micPillInstant => 'جستجوی فوری';

  @override
  String get micPillOptional => '۱۰۰٪ اختیاری';

  @override
  String get micRow1Title => 'تبدیل صدا به متن فقط برای جستجو';

  @override
  String get micRow1Sub =>
      'میکروفون فقط هنگام لمس دکمه جستجوی صوتی فعال می‌شود.';

  @override
  String get micRow2Title => 'حریم خصوصی شما کاملاً محفوظ است';

  @override
  String get micRow2Sub =>
      'صدای شما هرگز ضبط، ذخیره یا به سرورهای بُشرى ارسال نمی‌شود.';

  @override
  String get micRow3Title => 'کنترل کامل در دست شماست';

  @override
  String get micRow3Sub =>
      'هر زمان می‌توانید این مجوز را از تنظیمات گوشی لغو کنید.';

  @override
  String get micPermDeniedBanner =>
      'مجوز میکروفون قبلاً رد شده است. از تنظیمات برنامه آن را فعال کنید.';

  @override
  String get micDeniedOnceNote =>
      'مجوز داده نشد. می‌توانید دوباره تلاش کنید یا با نوشتن جستجو نمایید.';

  @override
  String get micAllowBtn => 'موافقم، فعال‌سازی جستجوی صوتی';

  @override
  String get micOpenSettingsBtn => 'باز کردن تنظیمات برنامه';

  @override
  String get notNowAction => 'فعلاً نه';

  @override
  String get voiceUnavailableErr =>
      'تشخیص گفتار در این دستگاه در دسترس نیست یا مجوز میکروفون رد شده است.';

  @override
  String get voiceRecitePrompt => 'آیه‌ای را که به یاد دارید بخوانید';

  @override
  String get voiceListening => 'در حال شنیدن…';

  @override
  String get searchContextTip => 'سیاق آیه';

  @override
  String get searchSimilarAyahsTip => 'آیات مشابه';

  @override
  String get searchCompareAction => 'مقایسه';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'با شکل‌های مختلف $occurrences بار در $ayahs آیه از $surahs سوره آمده است';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'مکی: $makki · مدنی: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return 'و $count سوره دیگر';
  }

  @override
  String get searchCompareTwoTitle => 'مقایسه دو آیه';

  @override
  String get searchCompareDiffHint => 'واژگان متفاوت با رنگ قرمز مشخص شده‌اند';

  @override
  String get searchSimilarSheetTitle => 'آیات مشابه این آیه';

  @override
  String get searchNoSimilarFound => 'آیه مشابه کافی یافت نشد.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'پرتکرارترین واژگان در $surah';
  }

  @override
  String get searchTopWordsSub =>
      'شکل‌های هم‌ریشه با هم گروه‌بندی شده‌اند · برای جستجو در سوره روی واژه بزنید';

  @override
  String get hifzSystemBtn => 'سامانه حفظ قرآن';

  @override
  String get hifzSettingsTitle => 'تنظیمات حفظ';

  @override
  String get hifzDailyTargets => 'اهداف روزانه';

  @override
  String get hifzTimeLabel => 'زمان';

  @override
  String hifzDailyNewLabel(String count) {
    return 'حفظ جدید (بدون هدف): $count آیه در روز';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'بخش‌ها در هر جلسه مرور: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'بیشترین فاصله بین دو مرور: $days روز';
  }

  @override
  String get hifzWhileLearning => 'هنگام حفظ و مرور';

  @override
  String hifzRepeatListen(String count) {
    return 'تکرار شنیدن هر آیه: $count بار';
  }

  @override
  String get hifzHintInReviews => 'راهنما در مرور';

  @override
  String get hifzHintInReviewsSub => 'نمایش اولین واژگان بخش پیش از خواندن.';

  @override
  String get hifzRemindersSection => 'یادآورها و تشویق';

  @override
  String get hifzDailyNewReminder => 'یادآور ورد جدید هر صبح';

  @override
  String get hifzReviewReminder => 'یادآور مرور';

  @override
  String get hifzStreakProtection =>
      'محافظت از زنجیره روزها (در صورت مرور نکردن)';

  @override
  String get hifzComebackTitle => 'پیام‌های «دلتنگت هستیم» پس از وقفه';

  @override
  String get hifzComebackSub =>
      'یادآوری ملایم پس از ۲، ۴، ۷ و ۱۴ روز بدون مرور.';

  @override
  String get hifzReminderFootnote =>
      'هر یادآور شامل حدیث یا آیه‌ای انگیزشی است و در صورت انجام آن خودکار لغو می‌شود.';

  @override
  String get hifzStatsTitle => 'آمار و دستاوردها';

  @override
  String get hifzAyahsMemorised => 'آیه حفظ‌شده';

  @override
  String get hifzStrengthLabel => 'استحکام حفظ';

  @override
  String get hifzReviewsDone => 'مرورها';

  @override
  String get hifzNewThisWeek => 'آیات این هفته';

  @override
  String get hifzTotalTime => 'مجموع زمان';

  @override
  String get hifzExamAverage => 'میانگین آزمون‌ها';

  @override
  String get hifzLast30Days => '۳۰ روز گذشته';

  @override
  String get hifzLegendNew => 'حفظ جدید';

  @override
  String get hifzLegendReview => 'مرور';

  @override
  String get hifzExamsSection => 'آزمون‌ها';

  @override
  String get hifzExamOral => 'شفاهی';

  @override
  String get hifzExamQuiz => 'آزمون';

  @override
  String get hifzAchievementsSection => 'دستاوردها';

  @override
  String get hifzSearchSurahHint => 'جستجوی سوره…';

  @override
  String get hifzNewAchievementTitle => 'دستاورد جدید!';

  @override
  String get alhamdulillahAction => 'الحمدلله';

  @override
  String get hifzToReviewLabel => 'برای مرور';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'امروز: $newAyahs جدید · $reviews مرور';
  }

  @override
  String get hifzBeginJourney => 'سفرت را با اولین بخش آغاز کن 🌱';

  @override
  String get hifzReviewNowPrompt => 'همین حالا مرور کن پیش از آنکه فراموش شود';

  @override
  String get hifzReviewsDoneMsg => 'مرورهایت کامل شد — بارک الله فیک 🌟';

  @override
  String get hifzStartReview => 'شروع مرور';

  @override
  String get hifzLearnNewBtn => 'حفظ جدید';

  @override
  String get hifzYourGoalSection => 'هدف تو';

  @override
  String get hifzSetGoalTitle => 'هدف حفظ خود را تعیین کن';

  @override
  String get hifzSetGoalSub =>
      'انتخاب کن چه و تا چه زمانی؛ سهم روزانه‌ات را حساب و یادآوری می‌کنیم.';

  @override
  String get hifzToolsSection => 'ابزارها';

  @override
  String get hifzQuizTitle => 'آزمون پرسش';

  @override
  String get hifzQuizSub => 'حفظت را بسنج';

  @override
  String get hifzOralSub => 'برای استاد یا والدین';

  @override
  String get hifzMyMapTitle => 'نقشه حفظ من';

  @override
  String get hifzMyMapSub => 'سوره‌ها و جزءها';

  @override
  String get hifzLast14Days => '۱۴ روز گذشته';

  @override
  String get hifzWeakestPortions => 'ضعیف‌ترین بخش‌های تو';

  @override
  String get hifzReviewThem => 'مرور کن';

  @override
  String get hifzGoalComplete => 'هدفت کامل شد — الحمدلله 🎉';

  @override
  String get hifzGoalOverdue => 'موعد گذشته — هدف را اصلاح یا تمدید کن';

  @override
  String hifzGoalAhead(String amount) {
    return 'در مسیر هستی — جلوتر به اندازه $amount';
  }

  @override
  String hifzGoalBehind(String amount) {
    return 'عقب به اندازه $amount — سهمت را کمی بیشتر کن';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days روز مطالعه باقی مانده';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'با این روند پایان در $date';
  }

  @override
  String get hifzRestDayToday => 'امروز روز استراحت است 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'سهم امروز: $perDay · انجام شده $done';
  }

  @override
  String get hifzEditGoal => 'ویرایش هدف';

  @override
  String get hifzGoalScreenTitle => 'هدف حفظ';

  @override
  String get hifzWhatToMemorise => 'چه چیزی می‌خواهی حفظ کنی؟';

  @override
  String get hifzRangeAmma => 'جزء عمّ';

  @override
  String get hifzRangeJuz2930 => 'جزء ۲۹ و ۳۰';

  @override
  String get hifzRangeWholeQuran => 'کل قرآن';

  @override
  String get hifzRangeJuzRange => 'از جزء تا جزء';

  @override
  String get hifzRangeSurahRange => 'از سوره تا سوره';

  @override
  String get hifzFromJuz => 'از جزء';

  @override
  String get hifzToJuz => 'تا جزء';

  @override
  String get hifzStartFromEnd => 'شروع از انتهای محدوده';

  @override
  String get hifzStartFromEndSub =>
      'روش معمول مبتدی‌ها: از ناس تا نبأ (سوره‌های کوتاه‌تر اول).';

  @override
  String get hifzTimeframeSection => 'زمان‌بندی تو';

  @override
  String get hifzPickDateMode => 'تاریخ را انتخاب می‌کنم';

  @override
  String get hifzPickPaceMode => 'سهم روزانه را انتخاب می‌کنم';

  @override
  String get hifzFinishByLabel => 'می‌خواهم تمام کنم تا';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'سهم من: $amount در روز';
  }

  @override
  String get hifzRestDaysLabel => 'روزهای استراحت (بدون حفظ جدید)';

  @override
  String get hifzDaySat => 'شنبه';

  @override
  String get hifzDaySun => 'یک‌شنبه';

  @override
  String get hifzDayMon => 'دوشنبه';

  @override
  String get hifzDayTue => 'سه‌شنبه';

  @override
  String get hifzDayWed => 'چهارشنبه';

  @override
  String get hifzDayThu => 'پنج‌شنبه';

  @override
  String get hifzDayFri => 'جمعه';

  @override
  String get hifzYourPlanSection => 'برنامه تو';

  @override
  String get hifzAlreadyMemorisedRange =>
      'کل این محدوده را قبلاً حفظ کرده‌ای 🎉 محدوده دیگری انتخاب کن.';

  @override
  String get hifzPlanTotalLabel => 'مجموع';

  @override
  String get hifzPlanDoneLabel => 'حفظ‌شده';

  @override
  String get hifzPlanRemainingLabel => 'باقی‌مانده';

  @override
  String get hifzPlanNewEachDay => 'سهم جدید روزانه';

  @override
  String get hifzPageUnit => 'صفحه';

  @override
  String get hifzPlanFinishLabel => 'پایان در';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days روز مطالعه';
  }

  @override
  String get hifzDailyTimeLabel => 'زمان روزانه';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes دقیقه (تقریبی)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ سهم سنگینی است — برای تثبیت کمتر از ۱۲ آیه در روز پیشنهاد می‌شود. مدت را کمی بیشتر کن.';

  @override
  String get hifzSetGoalBtn => 'تثبیت هدف';

  @override
  String get hifzUpdateGoalBtn => 'به‌روزرسانی هدف';

  @override
  String get hifzGoalSavedSnack =>
      'هدفت ثبت شد — هر روز به تو یادآوری می‌کنیم 💚';

  @override
  String get hifzRemoveGoalBtn => 'حذف هدف';

  @override
  String get hifzAlsoSection => 'همچنین';

  @override
  String get hifzCurrentGoalLabel => 'هدف فعلی تو';

  @override
  String get hifzCompleteTag => 'تکمیل شد 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return 'جلوتر به اندازه $amount';
  }

  @override
  String hifzBehindByShort(String amount) {
    return 'عقب به اندازه $amount';
  }

  @override
  String get hifzAddWhatIKnow => 'افزودن محفوظات قبلی';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz جزء کامل  ·  $surahs سوره کامل';
  }

  @override
  String get hifzJuzPlural => 'جزءها';

  @override
  String get hifzSurahsPlural => 'سوره‌ها';

  @override
  String get hifzTapSurahHint => 'برای جزئیات سوره را لمس کن';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total آیه حفظ‌شده';
  }

  @override
  String get hifzNothingInSurahYet => 'هنوز چیزی از این سوره حفظ نشده است.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'آیات $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'مرور بعدی';

  @override
  String get hifzNowLabel => 'اکنون';

  @override
  String get hifzReviewAction => 'مرور';

  @override
  String get hifzRemovePortionTitle => 'حذف از محفوظات؟';

  @override
  String get hifzRemovePortionBody => 'این بخش از سامانه مرور حذف خواهد شد.';

  @override
  String get hifzImportTitle => 'محفوظات قبلی خود را اضافه کن';

  @override
  String get hifzImportSub =>
      'آن را به بخش‌هایی تقسیم و مرورهای اول را در روزهای آینده پخش می‌کنیم تا انباشته نشوند.';

  @override
  String hifzJuzNum(String num) {
    return 'جزء $num';
  }

  @override
  String get hifzFromPrefix => 'از';

  @override
  String get hifzToPrefix => 'تا';

  @override
  String get hifzHowWellKnow => 'میزان تسلطت چقدر است؟';

  @override
  String get hifzLevelWeak => 'ضعیف';

  @override
  String get hifzLevelMedium => 'متوسط';

  @override
  String get hifzLevelStrong => 'قوی';

  @override
  String get hifzAlreadyAddedRange => 'تمام این محدوده قبلاً اضافه شده است.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count بخش به مرورهایت اضافه شد 💚';
  }

  @override
  String get hifzReviewTitle => 'مرور';

  @override
  String get hifzAudioPlayError => 'پخش صدا ممکن نشد';

  @override
  String get hifzAudioConnError =>
      'پخش صدا ممکن نشد — اتصال اینترنت را بررسی کن';

  @override
  String get hifzNothingToReview => 'امروز مروری نداری 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'محفوظاتت در امان است. بخش جدیدی حفظ کن یا آزمون بده.';

  @override
  String get hifzPracticeAgain => 'تمرین دوباره';

  @override
  String get hifzReciteThenShow =>
      'کل بخش را از حفظ بخوان و سپس «نمایش» را بزن';

  @override
  String get hifzHintLabel => 'راهنما';

  @override
  String get hifzShowBtn => 'نمایش';

  @override
  String get hifzRepeatedNext => 'تکرار کردم — بعدی';

  @override
  String get hifzHowWellRecalled => 'چقدر خوب به یاد آوردی؟';

  @override
  String get hifzGradeForgot => 'فراموش';

  @override
  String get hifzGradeHard => 'سخت';

  @override
  String get hifzGradeGood => 'خوب';

  @override
  String get hifzGradeEasy => 'عالی';

  @override
  String get hifzSolidLabel => 'مسلط';

  @override
  String get hifzSessionTime => 'زمان جلسه';

  @override
  String hifzLeftKeepGoing(String count) {
    return '$count باقی مانده — ادامه بده';
  }

  @override
  String get hifzLearnTitle => 'حفظ جدید';

  @override
  String get hifzLearnIntro =>
      'قدم به قدم همراهت هستیم: شنیدن، خواندن و سپس ازحفظ‌خوانی با راهنمای کمتر.';

  @override
  String get hifzSuggestedToday => 'پیشنهاد امروز';

  @override
  String get hifzGoalShortLabel => 'هدف';

  @override
  String get hifzDayUnit => 'روز';

  @override
  String get hifzFromAyah => 'از آیه';

  @override
  String get hifzToAyah => 'تا آیه';

  @override
  String get hifzLongPortionWarn =>
      'بخش طولانی است — ۱۵ آیه یا کمتر برای تسلط بهتر است.';

  @override
  String get hifzOverlapWarn =>
      'بخشی از این محدوده قبلاً حفظ شده است. محدوده دیگری انتخاب کن.';

  @override
  String get hifzStartMemorising => 'شروع حفظ';

  @override
  String get hifzStep1Listen => '۱) گوش کن';

  @override
  String hifzStep1Hint(String times) {
    return 'با دقت گوش کن و به متن نگاه کن. $times بار تکرار می‌شود.';
  }

  @override
  String get hifzStep2Read => '۲) با صدای بلند بخوان';

  @override
  String get hifzStep2Hint =>
      'آیه را ۳ بار با صدای بلند بخوان و هر بار «خواندم» را بزن.';

  @override
  String hifzStep3Recall(String level) {
    return '۳) ازحفظ‌خوانی — سطح $level از ۴';
  }

  @override
  String get hifzStep3FullHidden =>
      'آیه کاملاً پنهان است. از حفظ بخوان و سپس بررسی کن.';

  @override
  String get hifzStep3PartialHidden =>
      'برخی کلمات پنهان هستند. آیه را از حفظ کامل کن و بررسی کن.';

  @override
  String get hifzStep4Chain => '۴) پیوند آیات';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'از آیه $from تا $to را پیوسته از حفظ بخوان و بررسی کن.';
  }

  @override
  String get hifzKnowItTestMe => 'بلدم — امتحانم کن';

  @override
  String get hifzPlayBtn => 'پخش';

  @override
  String get hifzIListenedNext => 'شنیدم — بعدی';

  @override
  String get hifzSkipAudio => 'رد کردن صدا';

  @override
  String hifzIReadItCount(String count) {
    return 'خواندم ($count/۳)';
  }

  @override
  String get hifzGreatNext => 'عالی — بعدی';

  @override
  String get hifzCheckBtn => 'بررسی';

  @override
  String get hifzTryAgainBtn => 'تلاش مجدد';

  @override
  String get hifzGotItBtn => 'درست بود';

  @override
  String get hifzOverlapSaveErr =>
      'ذخیره ممکن نشد: با محفوظات قبلی هم‌پوشانی دارد.';

  @override
  String get hifzMemorisedDoneTitle => 'ماشاءالله! حفظ را کامل کردی';

  @override
  String get hifzSrsReminderInfo =>
      'فردا، سپس ۳ روز بعد و یک هفته بعد یادآوری می‌کنیم تا به اذن الله تثبیت شود.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'امروز: $todayNew · پیشرفت هدف $pct';
  }

  @override
  String get hifzLearnNextPortion => 'حفظ بخش بعدی';

  @override
  String get hifzExamTitle => 'آزمون';

  @override
  String get hifzScopeMine => 'محفوظات من';

  @override
  String get hifzScopeWeakest => 'ضعیف‌ترین‌ها';

  @override
  String get hifzExamTooLittle =>
      'محدوده برای آزمون خیلی کوچک است. بیشتر حفظ کن یا سوره/جزء انتخاب کن.';

  @override
  String get hifzExamPrepError =>
      'آماده‌سازی پرسش‌ها برای این محدوده ممکن نشد.';

  @override
  String get hifzExamTestHeading => 'حفظت را آزمایش کن';

  @override
  String get hifzOralExaminerTab => 'شفاهی (استاد)';

  @override
  String get hifzOralDesc =>
      'برای استاد یا والدین: قرآن‌آموز می‌خواند و ممتحن از ۱۰۰ نمره می‌دهد.';

  @override
  String get hifzQuizDesc =>
      'پرسش‌های متنوع با گزینه‌های مشابه برای سنجش حفظ واقعی.';

  @override
  String get hifzScopeSection => 'محدوده';

  @override
  String get hifzNumPrompts => 'تعداد بخش‌ها';

  @override
  String get hifzNumQuestions => 'تعداد پرسش‌ها';

  @override
  String get hifzOralAyahsPrompt => 'تعداد آیاتی که پس از هر بخش خوانده می‌شود';

  @override
  String get hifzQuestionTypes => 'انواع پرسش‌ها';

  @override
  String get hifzTimedLabel => 'زمان‌دار (۳۰ ثانیه برای هر پرسش)';

  @override
  String get hifzStartExamBtn => 'شروع آزمون';

  @override
  String get hifzRecentExams => 'آزمون‌های اخیر';

  @override
  String get hifzPlayAgain => 'پخش دوباره';

  @override
  String get hifzCorrectFeedback => 'آفرین! پاسخ درست ✓';

  @override
  String get hifzTimeUpFeedback => 'زمان تمام شد ⏱';

  @override
  String get hifzRightAnswerLabel => 'پاسخ درست:';

  @override
  String get hifzSeeResultBtn => 'مشاهده نتیجه';

  @override
  String get hifzNextBtn => 'بعدی';

  @override
  String get hifzReadToStudent => 'این آیه را برای قرآن‌آموز بخوان:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'از قرآن‌آموز بخواه از آیه $from تا $to را از حفظ ادامه دهد.';
  }

  @override
  String get hifzShowAnswerExaminer => 'نمایش پاسخ برای ممتحن';

  @override
  String get hifzScoreStudent => 'تلاوت قرآن‌آموز را ارزیابی کن:';

  @override
  String get hifzOralFlawless => 'مسلط';

  @override
  String get hifzOralHesitant => 'با مکث';

  @override
  String get hifzOralMistakes => 'اشتباه';

  @override
  String get hifzOralFailed => 'ندانست';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score از $total امتیاز';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score درست از $total';
  }

  @override
  String get hifzResultExcellent => 'ماشاءالله، حفظی بسیار محکم 🌟';

  @override
  String get hifzResultGood => 'عملکرد خوب — نقاط خطا را برای تثبیت مرور کن.';

  @override
  String get hifzResultNeedsWork =>
      'اشکالی ندارد — این آزمون نقاط نیازمند مرور را نشان داد و به‌زودی برمی‌گردد.';

  @override
  String get hifzYourAverage => 'میانگین تو';

  @override
  String hifzYourMistakesCount(String count) {
    return 'اشتباهات تو ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'بخش‌هایی که اشتباه داشتی به‌طور خودکار به مرور امروز اضافه شدند.';

  @override
  String get hifzSpotsToRevise => 'نقاط نیازمند مرور';

  @override
  String get hifzNewExamBtn => 'آزمون جدید';

  @override
  String hifzReviewNowCount(String count) {
    return 'همین حالا مرور کن ($count)';
  }

  @override
  String get sahabaTitle => 'صحابی را بشناس';

  @override
  String get sahabaDiffEasy => 'آسان';

  @override
  String get sahabaDiffMedium => 'متوسط';

  @override
  String get sahabaDiffHard => 'سخت';

  @override
  String sahabaTodayDate(String date) {
    return 'امروز • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'دیروز • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return 'پریروز • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days روز پیش • $date';
  }

  @override
  String get sahabaGreetMorning => 'صبح بخیر';

  @override
  String get sahabaGreetAfternoon => 'روز بخیر';

  @override
  String get sahabaGreetEvening => 'عصر بخیر';

  @override
  String get sahabaJourneyBeginsTitle => 'سفر تو همین حالا آغاز می‌شود';

  @override
  String get sahabaJourneyBeginsBody =>
      'به پرسش امروز پاسخ بده و اولین نشان خود را بگیر.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'زنجیره $days روزه منتظر توست';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'پیش از نیمه‌شب پاسخ بده تا حفظ شود و ۵ امتیاز اضافی بگیری.';

  @override
  String get sahabaTodayReadyBody =>
      'پرسش امروز آماده است؛ چند دقیقه تفاوت بزرگی می‌سازد.';

  @override
  String get sahabaChestReadyTitle => 'صندوق تو آماده است!';

  @override
  String get sahabaChestReadyBody =>
      'مأموریت‌های امروز کامل شد؛ صندوق را در میدان باز کن و کمک رایگان بگیر.';

  @override
  String get sahabaAlmostRankTitle => 'نزدیک به رتبه جدید';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'فقط $pts امتیاز تا رسیدن به «$rank» باقی است.';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return '$count پرسش جاافتاده داری';
  }

  @override
  String get sahabaMissedCountBody =>
      'هر پاسخ درست، حتی قدیمی‌ها، نشان تازه‌ای باز می‌کند.';

  @override
  String get sahabaOutstandingTitle => 'عملکرد عالی';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'دقت تو تا اینجا $pct٪ است. ادامه بده!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'امروز عالی بودی';

  @override
  String get sahabaWellDoneTodayBody =>
      'هر پرسش تو را به سیره صحابه نزدیک‌تر می‌کند. فردا می‌بینیمت ان‌شاءالله.';

  @override
  String get sahabaSeerahRanks => 'رتبه‌های سیره';

  @override
  String get sahabaSeerahRanksSub =>
      'هر پاسخ درست تو را به رتبه بعدی نزدیک‌تر می‌کند';

  @override
  String get sahabaYourRankUpper => 'رتبه تو';

  @override
  String get sahabaPointsUnit => 'امتیاز';

  @override
  String get sahabaPtsShort => 'امتیاز';

  @override
  String get sahabaHighestRankReached =>
      '👑 به بالاترین رتبه رسیدی، بارک الله فیک';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$pts امتیاز تا $rank';
  }

  @override
  String get sahabaStatAnswered => 'پاسخ‌داده';

  @override
  String get sahabaStatAccuracy => 'دقت';

  @override
  String get sahabaStatMedals => 'نشان‌ها';

  @override
  String get sahabaArenaTitle => 'میدان چالش';

  @override
  String get sahabaArenaDefaultSub => 'چالش ده‌تایی • بقا • مأموریت و جوایز';

  @override
  String get sahabaArenaChestSub => '🎁 صندوقت آماده است! همین حالا باز کن';

  @override
  String get sahabaArenaDailyWaiting => 'چالش ده‌تایی منتظر توست';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'چالش ده‌تایی را کامل کن • $left باقی';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'رکورد بقای تو: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 پرسش امروز';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts امتیاز';
  }

  @override
  String get sahabaWellDone => 'آفرین!';

  @override
  String get sahabaNotThisTime => 'این بار نشد';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'پاسخ: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'آیا می‌دانستی؟';

  @override
  String get sahabaNiceTry => 'تلاش خوبی بود! هر روز فرصتی تازه است 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'پرسش جاافتاده ($count باقی)';
  }

  @override
  String get sahabaFinishedAll => '🎉 همه پرسش‌های موجود را تمام کردی';

  @override
  String get sahabaNewQuestionIn => 'پرسش جدید تا ';

  @override
  String get sahabaAcedToday => 'چالش امروز را با موفقیت گذراندی!';

  @override
  String get sahabaAttemptDone => 'تلاش امروز به پایان رسید';

  @override
  String get sahabaKeepStreakTomorrow => 'فردا برگرد تا زنجیره‌ات حفظ شود 🔥';

  @override
  String get sahabaTomorrowNewChance => 'فردا فرصت تازه‌ای است ان‌شاءالله';

  @override
  String get sahabaTomorrowQuestionIn => 'پرسش فردا تا ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'پاسخ به پرسش جاافتاده ($count)';
  }

  @override
  String get sahabaYourJourney => 'سفر تو';

  @override
  String sahabaJourneySub(String days, String ok) {
    return '$days روز گذشته • $ok پاسخ درست';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 پرسش‌های جاافتاده ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'هر زمان با نصف امتیاز پاسخ بده و نشان‌ها را باز کن';

  @override
  String get sahabaStartBtn => 'شروع';

  @override
  String get sahabaShowMoreBtn => 'نمایش بیشتر';

  @override
  String get sahabaMedalsTitle => '🏅 نشان‌ها و جوایز';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 همه نشان‌ها را جمع کردی، ماشاءالله!';

  @override
  String get sahabaNextMedalHint => 'یک پاسخ درست نشان بعدی را باز می‌کند';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 $count پاسخ درست دیگر برای باز کردن این نشان';
  }

  @override
  String get sahabaCorrectExcl => 'پاسخ درست!';

  @override
  String get sahabaNewMedal => 'نشان جدید';

  @override
  String get sahabaNewRankUnlocked => 'به رتبه جدید ارتقا یافتی!';

  @override
  String get sahabaThanksBtn => 'سپاس!';

  @override
  String get sahabaMedalWord => 'نشان';

  @override
  String get sahabaYouBadge => 'تو';

  @override
  String get sahabaStartingRank => 'رتبه آغازین';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts امتیاز باقی مانده';
  }

  @override
  String get sahabaGotItBadge => 'درست گفتی';

  @override
  String get sahabaMissedBadge => 'نادرست';

  @override
  String sahabaDiffUpToast(String level) {
    return 'سختی بیشتر شد: $level';
  }

  @override
  String get sahabaCombo5Toast => 'کمبو! ۵ پاسخ پیاپی';

  @override
  String get sahabaOnFire3Toast => 'عالی! ۳ پاسخ پیاپی';

  @override
  String sahabaInARowToast(String count) {
    return '$count پاسخ پیاپی، فوق‌العاده!';
  }

  @override
  String get sahabaLeaveTitle => 'خروج از چالش؟';

  @override
  String get sahabaLeaveDailyBody =>
      'پرسش فعلی اشتباه ثبت می‌شود و بقیه را می‌توانی بعداً امروز ادامه دهی. زمان متوقف نمی‌شود.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'تلاش فعلی پایان می‌یابد و رکوردت ذخیره شده است. زمان متوقف نمی‌شود.';

  @override
  String get sahabaKeepPlaying => 'ادامه بازی';

  @override
  String get sahabaLeaveBtn => 'خروج';

  @override
  String get sahabaArenaSubtitle => 'دانش خود از صحابه را زیر فشار زمان بسنج';

  @override
  String sahabaBestLabel(String best) {
    return 'بهترین $best';
  }

  @override
  String get sahabaSkipWord => 'رد کردن';

  @override
  String get sahabaDaily10Title => 'چالش ده‌تایی';

  @override
  String get sahabaDaily10Sub => 'پرسش‌های یکسان برای همه • یک تلاش';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'ادامه چالش • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'شروع چالش';

  @override
  String get sahabaDaily10Rule =>
      '۲۰ ثانیه برای هر پرسش. خروج وسط پرسش اشتباه حساب می‌شود.';

  @override
  String get sahabaNextChallengeIn => 'چالش بعدی تا ';

  @override
  String get sahabaCopyChallengeFriends =>
      'نتیجه را کپی کن و دوستانت را به چالش بکش';

  @override
  String get sahabaSurvivalTitle => 'چالش بقا';

  @override
  String get sahabaSurvivalDesc =>
      '۳ جان و پرسش‌هایی که از آسان به متوسط و سخت می‌رسند. تا کجا پیش می‌روی؟';

  @override
  String get sahabaStartSurvivalBtn => 'شروع بقا';

  @override
  String get sahabaDailyQuestsTitle => 'مأموریت‌های امروز';

  @override
  String get sahabaDailyQuestsSub => 'همه را کامل کن تا صندوق باز شود';

  @override
  String get sahabaQuestAnswerToday => 'پاسخ به پرسش امروز';

  @override
  String get sahabaQuestFinishDaily10 => 'تکمیل چالش ده‌تایی';

  @override
  String get sahabaQuest5InRow => '۵ پاسخ درست پیاپی';

  @override
  String get sahabaChestStreak => '🔥 زنجیره صندوق‌ها';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/۷ • صندوق بزرگ در روز ۷';
  }

  @override
  String get sahabaChestOpenedToday => 'صندوق امروز باز شد';

  @override
  String get sahabaOpenChestBtn => 'باز کردن صندوق (کمک رایگان)';

  @override
  String get sahabaFinishQuestsChest =>
      'مأموریت‌ها را کامل کن تا صندوق باز شود';

  @override
  String get sahabaGetReady => 'آماده باش…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec ثانیه';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'پرسش $num از $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'پرسش $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'زمان تمام شد!';

  @override
  String get sahabaWrongAnswer => 'پاسخ اشتباه';

  @override
  String get sahabaResultsBtn => 'نتیجه';

  @override
  String get sahabaGradePerfect => 'عالی و بی‌نقص!';

  @override
  String get sahabaGradeExcellent => 'فوق‌العاده!';

  @override
  String get sahabaGradeGood => 'عملکرد خوب';

  @override
  String get sahabaGradeTomorrow => 'فردا بهتر خواهد شد ان‌شاءالله';

  @override
  String get sahabaGradeNewRecord => 'رکورد جدید!';

  @override
  String get sahabaGradeChampion => 'قهرمان سیره';

  @override
  String get sahabaGradeWarrior => 'جنگجوی دلیر';

  @override
  String get sahabaGradeGoodStart => 'شروع خوبی است';

  @override
  String get sahabaDaily10ResultTitle => 'نتیجه چالش ده‌تایی';

  @override
  String get sahabaSurvivalOverTitle => 'پایان تلاش بقا';

  @override
  String get sahabaPersonalBestBadge => 'رکورد شخصی';

  @override
  String get sahabaCombo5TodayBadge => 'کمبو ۵ امروز';

  @override
  String get sahabaStatCorrect => 'درست';

  @override
  String get sahabaStatWrong => 'اشتباه';

  @override
  String get sahabaStatYourBest => 'رکورد تو';

  @override
  String get sahabaStatTopStage => 'بالاترین سطح';

  @override
  String get sahabaPlayAgainBtn => 'بازی دوباره';

  @override
  String get sahabaBackToArena => 'بازگشت به میدان';

  @override
  String get sahabaGrandChest => 'صندوق بزرگ!';

  @override
  String get sahabaChestOpened => 'صندوق باز شد!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 زنجیره صندوق: $days روز';
  }

  @override
  String get sahabaAwesomeBtn => 'عالی!';

  @override
  String get lifeUndoAction => 'بازگردانی';

  @override
  String get lifeRamadanTitle => 'نیّت‌های رمضان';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 ماشاءالله! نیّت‌های امروزت کامل شد';

  @override
  String get lifeIntentionRemoved => 'نیّت حذف شد';

  @override
  String get lifeSealTitle => 'نیّت‌هایت را مهر کن 🔒';

  @override
  String get lifeSealBody =>
      'نیّت‌های مهرشده تا اول رمضان پنهان و قفل می‌مانند و سپس برای پیگیری روزانه باز می‌شوند. پس از مهر کردن هم می‌توانی نیّت جدید اضافه کنی.';

  @override
  String get lifeNotYetBtn => 'هنوز نه';

  @override
  String get lifeSealBtn => 'مهر کن';

  @override
  String get lifeNextRamadanTitle => 'رمضان آینده 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'نتیجه تو ($pct٪) در تاریخچه ذخیره می‌شود. $count نیّت ناتمام به سال بعد منتقل شود؟';
  }

  @override
  String get lifeStartFreshBtn => 'شروع از نو';

  @override
  String get lifeCarryOverBtn => 'انتقال ناتمام‌ها';

  @override
  String get lifeNewIntention => 'نیّت جدید';

  @override
  String get lifeEditIntention => 'ویرایش نیّت';

  @override
  String get lifeIntentionHint => 'مثلاً: دو بار ختم قرآن';

  @override
  String get lifeTrackDailyTitle => 'پیگیری هر روز در رمضان';

  @override
  String get lifeTrackDailySub => '۳۰ خانه، هر روز یکی را تیک بزن';

  @override
  String get lifeOneTimeGoalSub => 'هدف یک‌باره';

  @override
  String get lifeQuickIdeas => 'ایده‌های سریع';

  @override
  String get lifeWriteFirstIntention =>
      'اولین نیّتت را بنویس.\nهر نیّت نکته‌ای است که می‌توانی پیگیری و ویرایش کنی.';

  @override
  String get lifeAddOneTap => 'افزودن با یک لمس';

  @override
  String lifeUntilRamadan(String year) {
    return 'باقی‌مانده تا رمضان $year ق';
  }

  @override
  String get lifeDaysWord => 'روز';

  @override
  String get lifePrepareRamadanSub =>
      'از همین حالا آماده شو؛ کسی که برای رمضان برنامه دارد با دل آرام و نیّت روشن به استقبالش می‌رود.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count نیّت مهرشده در انتظار اول رمضان است';
  }

  @override
  String get lifeSealWrittenBtn => 'مهر کردن نیّت‌های نوشته‌شده';

  @override
  String get lifeRamadanKareem => 'رمضان کریم 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'روز $day از ۳۰';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 دهه آخر: همت کن و شب قدر را در شب‌های فرد بجوی.';

  @override
  String get lifeSmallDeedToday => 'کار نیک کوچک امروز';

  @override
  String get lifeEidMubarakHeading => '🌙 عیدت مبارک. چطور پیش رفت؟';

  @override
  String get lifeAfterMsgGreat =>
      'ماشاءالله! رمضانی پربرکت. خداوند تو را بر طاعت ثابت‌قدم بدارد.';

  @override
  String get lifeAfterMsgGood =>
      'گام‌های نیکویی برداشتی. کمبودها با مداومت پس از رمضان جبران می‌شود.';

  @override
  String get lifeAfterMsgGentle =>
      'غمگین مباش؛ خداوند عمل اندک و پیوسته را دوست دارد. برای رمضان آینده دوباره آغاز کن.';

  @override
  String get lifeWriteNextRamadan => 'نوشتن برای رمضان آینده';

  @override
  String get lifeNoIntentionsThisYear =>
      'امسال نیّتی ثبت نشده بود. از الان برای رمضان آینده شروع کن.';

  @override
  String get lifePastRamadans => 'رمضان‌های گذشته تو';

  @override
  String lifeIntentionsCount(String count) {
    return '$count نیّت';
  }

  @override
  String get lifeSealedIntention => 'نیّت مهرشده';

  @override
  String get lifeDailyFreq => 'روزانه';

  @override
  String get lifeOnceFreq => 'یک‌بار';

  @override
  String get lifeYourAgeTitle => 'در سنّ تو';

  @override
  String lifeGoalAtAge(String age) {
    return 'هدف من در سن $age';
  }

  @override
  String get lifeGoalYearHint => 'امسال چه چیزی می‌خواهی به دست آوری؟';

  @override
  String get lifeChangeBirthDate => 'تغییر تاریخ تولد';

  @override
  String get lifeGridTitle => 'نقشه عمر تو';

  @override
  String get lifeGridSub =>
      'هر دایره یک سال است. سال‌های طلایی داستان دارند. هر سالی را لمس کن.';

  @override
  String get lifeDuaFortyTitle => 'دعای رسیدن به چهل سالگی';

  @override
  String get lifeHadithLifespan =>
      '«عمر امت من بین شصت تا هفتاد سال است و اندکی از آن فراتر می‌روند» — ترمذی';

  @override
  String get lifeAgesApproxNote =>
      'سن‌ها تقریبی است و در برخی میان تاریخ‌نگاران اختلاف نظر وجود دارد.';

  @override
  String get lifeAgeIntro => 'ببین صحابه و علما در سنّ تو چه کارهایی کردند';

  @override
  String get lifePickBirthDate => 'تاریخ تولدت را انتخاب کن';

  @override
  String get lifeChirp1 => 'هر روز یک فرصت است. بپرس: با آن چه کردم؟';

  @override
  String get lifeChirp2 =>
      'صحابه انسان‌هایی مثل تو بودند؛ فقط زودتر شروع کردند.';

  @override
  String get lifeChirp3 => 'جوانی‌ات را پیش از پیری غنیمت بدان.';

  @override
  String get lifeHappyBirthday => '🎂 تولدت مبارک! سالی نو و هدفی نو';

  @override
  String get lifeYouAreLabel => 'سنّ تو';

  @override
  String get lifeYearsUnit => 'سال';

  @override
  String get lifeDaysLived => 'روز زیسته';

  @override
  String get lifePrayersPassed => 'نماز گذشته';

  @override
  String get lifeRamadansPassed => 'رمضان گذشته';

  @override
  String lifeDaysToBirthday(String days) {
    return '$days روز تا تولدت باقی مانده';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'الگوی امروز · در سن $age';
  }

  @override
  String get lifeSavedFilter => 'ذخیره‌شده';

  @override
  String get lifeSavedStoriesTitle => '⭐ داستان‌های ذخیره‌شده تو';

  @override
  String lifeAtAgeHeading(String age) {
    return 'در سن $age';
  }

  @override
  String get lifeYourAgeTag => ' (سن تو)';

  @override
  String get lifeNothingSavedYet =>
      'هنوز چیزی ذخیره نکرده‌ای. روی ⭐ هر داستان بزن.';

  @override
  String get lifeNoStoryAtAge =>
      'داستانی برای این سن ثبت نشده، اما نزدیک‌ترین‌ها اینجا هستند:';

  @override
  String lifeAgeTagShort(String age) {
    return 'سن $age';
  }

  @override
  String get lifeWhatLiesAhead => 'آنچه پیش رو داری';

  @override
  String get lifeGoalThisYear => 'هدف امسال من';

  @override
  String get lifeWriteOneGoalHint =>
      'یک هدف بنویس که در این سن به آن پایبند باشی';

  @override
  String get lifeGoalYearPassed =>
      'یک سال گذشت. به آن رسیدی؟ برای هدف جدید لمس کن';

  @override
  String get lifeDuaJarTitle => 'کوزه دعا';

  @override
  String get lifeJarFullSnack => '🫙 کوزه‌ات امروز پر شد. قبول حق باشد';

  @override
  String get lifeWhoPrayFor => 'برای چه کسی می‌خواهی دعا کنی؟';

  @override
  String get lifeNameOrDescHint => 'نام یا توضیح';

  @override
  String get lifeAddToJarBtn => 'افزودن به کوزه';

  @override
  String get lifeRemovedFromJar => 'از کوزه حذف شد';

  @override
  String get lifeAddSomeoneBtn => 'افزودن شخص';

  @override
  String get lifeJarEmptyTitle => 'کوزه‌ات خالی است';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'دعا برای $done از $total';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'بهترین زنجیره: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'برای همه دعا کردم 🤲';

  @override
  String get lifeTodayJarComplete => '✨ کوزه امروز کامل شد';

  @override
  String get lifeSuggestedDuaTap => 'دعای پیشنهادی · برای بعدی لمس کن';

  @override
  String get lifeJarEmptyBody =>
      'عزیزانت را اضافه کن و هر روز برایشان دعا کن. دعای مسلمان در غیاب برادرش مستجاب است و فرشته‌ای می‌گوید: آمین و برای تو نیز همانند آن.';

  @override
  String lifePrayedTimes(String count) {
    return '$count بار دعا شده';
  }

  @override
  String get lifeBlessingsTitle => 'نعمت‌های روزانه';

  @override
  String get lifeBlessingsCompleteSnack => '🌴 الحمدلله، ۳ نعمت امروز کامل شد';

  @override
  String get lifeNoOldBlessings =>
      'هنوز نعمت قدیمی ثبت نشده. فردا برگرد تا خاطرات را ببینی.';

  @override
  String get lifeStageSeed => 'بذر شکرگزاری';

  @override
  String get lifeStageSprout => 'جوانه شکرگزاری';

  @override
  String get lifeStageTree => 'درخت شکرگزاری';

  @override
  String get lifeStagePalm => 'نخل شکرگزاری';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count نعمت ثبت‌شده';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'نعمت‌های امروز ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '«و اگر نعمت‌های خدا را بشمارید نمی‌توانید آن‌ها را احصا کنید.» (نحل: ۱۸)\nنعمت‌های الهی بی‌شمارند؛ هر روز به سه مورد بسنده می‌کنیم تا دل را به یاد فضل او زنده نگه داریم.';

  @override
  String get lifeAlhamdulillahForHint => 'الحمدلله برای…';

  @override
  String get lifeBlessingsDoneBanner =>
      'الحمدلله، امروز ۳ نعمت ثبت کردی — و نعمت‌های خدا پایانی ندارد. فردا با دلی شاکر می‌بینیمت.';

  @override
  String get lifeRemindOldBlessing => '💌 نعمتی از گذشته یادآوری کن';

  @override
  String get lifePreviousDays => 'روزهای گذشته';

  @override
  String get ghazawatTitle => 'غزوات پیامبر ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'آزمایشی';

  @override
  String get ghazawatSoonBadge => 'به‌زودی';

  @override
  String get ghazawatIntroBanner =>
      'آزمایشی: صحنه‌های متحرک روی نقشه. شبیه‌سازی تخیلی است و پیامبر ﷺ، صحابه و فرشتگان هرگز به تصویر کشیده نمی‌شوند.';

  @override
  String get ghazwaBadrName => 'غزوه بدر کبری';

  @override
  String get ghazwaUhudName => 'غزوه احد';

  @override
  String get ghazwaKhandaqName => 'غزوه احزاب (خندق)';

  @override
  String get ghazwaFathName => 'فتح مکه';

  @override
  String get ghazwaHunaynName => 'غزوه حنین';

  @override
  String get ghazwaMuslimsSide => 'مسلمانان';

  @override
  String get ghazwaQurayshSide => 'قریش';

  @override
  String get ghazwaConfederatesSide => 'احزاب';

  @override
  String get ghazwaIdolsSide => 'بت‌ها';

  @override
  String get ghazwaMartyrsLabel => 'شهدا';

  @override
  String get ghazwaSlainLabel => 'کشتگان';

  @override
  String get ghazwaCaptivesLabel => 'اسرا';

  @override
  String get ghazwaSlainKhandama => 'کشتگان خندمه';

  @override
  String ghazwaSceneNum(String num) {
    return 'صحنه $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'شبیه‌سازی تخیلی — پیامبر ﷺ، صحابه و فرشتگان به تصویر کشیده نمی‌شوند؛ سربازان نقطه‌اند و نور نماد است.';

  @override
  String get ghazwaDisclaimer2 =>
      'شبیه‌سازی تخیلی — سربازان نقطه‌اند (هر نقطه = دو رزمنده) و نور نماد است.';

  @override
  String get ghazwaBadrEndTitle => 'پیروزی در ۱۷ رمضان';

  @override
  String get ghazwaBadrEndNote =>
      'عبیدة بن حارث از شهدای چهارده‌گانه است که پس از نبرد بر اثر جراحات به شهادت رسید.';

  @override
  String get ghazwaUhudEndTitle => 'درسی فراموش‌نشدنی';

  @override
  String get ghazwaUhudArchersStat => 'تیرانداز که جایگاه را ترک کردند';

  @override
  String get ghazwaUhudEndNote =>
      'پایبندی به فرمان پیروزی می‌آورد و سرپیچی — حتی برای غنیمت — نتیجه را دگرگون می‌کند. احد درس صبر و فداکاری است.';

  @override
  String get ghazwaKhandaqEndTitle => 'پیروزی با صبر و تدبیر';

  @override
  String get ghazwaKhandaqSiegeStat => 'شب محاصره';

  @override
  String get ghazwaKhandaqEndNote =>
      'خندقی که کندند، صبری که استوارشان داشت، تدبیری که احزاب را پراکنده کرد و بادی که محاصره را پایان داد.';

  @override
  String get ghazwaFathEndTitle => 'فتح بزرگ';

  @override
  String get ghazwaFathIdolsStat => 'بت سرنگون شد';

  @override
  String get ghazwaFathDaysStat => 'روز در مکه';

  @override
  String get ghazwaFathEndNote =>
      'تقریباً بدون جنگ وارد مکه شدند و پیامبر ﷺ به اهل آن فرمود: «بروید که آزادشدگانید.»';

  @override
  String get weeklyShareTooltip => 'اشتراک به‌صورت تصویر';

  @override
  String get weeklyEmptyPrompt =>
      'هنوز نمازی این هفته ثبت نکرده‌ای. از باغ نمازهایت در صفحه اصلی شروع کن 🌱';

  @override
  String get weeklyShareTreeBtn => 'درخت هفته‌ات را به اشتراک بگذار';

  @override
  String get weeklyFridayNote =>
      'هر جمعه شب اعلانی با خلاصه هفتگی تو ارسال می‌شود.';

  @override
  String get ornamentScreenTitle => 'نقش‌مایه ماه';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'نقش‌مایه ماه $month $year ق';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return '$prayed از $possible نماز این ماه را روشن کردی';
  }

  @override
  String get ornamentDesc =>
      'هر حلقه یک نماز و هر گلبرگ یک روز است. هرچه بیشتر پایبند باشی درخشان‌تر می‌شود و هر ماه شکلی تازه دارد. آن را به اشتراک بگذار یا تصویر زمینه کن.';

  @override
  String get ornamentShareSaveBtn => 'اشتراک / ذخیره تصویر';

  @override
  String get hijriEraSuffix => 'ق';
}
