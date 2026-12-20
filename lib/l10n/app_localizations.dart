import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('tr'),
    Locale('ur'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Boshra'**
  String get appTitle;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Bushra... Your companion on the path of goodness'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Desc.
  ///
  /// In en, this message translates to:
  /// **'Make your day closer to Allah, with simple steps and acts of worship always present with you.'**
  String get onboarding1Desc;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Everything you need for your worship, in one place'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Desc.
  ///
  /// In en, this message translates to:
  /// **'Quran, prayer times, Adhkar, Qibla, and supplications... in a simple experience.'**
  String get onboarding2Desc;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'A small step every day... makes a big impact'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Desc.
  ///
  /// In en, this message translates to:
  /// **'Build your faith habits, and seize the moments of your day.'**
  String get onboarding3Desc;

  /// No description provided for @startJourney.
  ///
  /// In en, this message translates to:
  /// **'Start your journey'**
  String get startJourney;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get navQuran;

  /// No description provided for @navAzkar.
  ///
  /// In en, this message translates to:
  /// **'Azkar'**
  String get navAzkar;

  /// No description provided for @navQibla.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get navQibla;

  /// No description provided for @navRadio.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get navRadio;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @nextPrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'{prayerName}'**
  String nextPrayerTitle(String prayerName);

  /// No description provided for @untilNextPrayer.
  ///
  /// In en, this message translates to:
  /// **'Until {prayerName}'**
  String untilNextPrayer(String prayerName);

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum👋'**
  String get greeting;

  /// No description provided for @surahs.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get surahs;

  /// No description provided for @juzs.
  ///
  /// In en, this message translates to:
  /// **'Juzs'**
  String get juzs;

  /// No description provided for @prayerSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer and Adhan Settings'**
  String get prayerSettingsTitle;

  /// No description provided for @prePrayerAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-Prayer Alert (Before Adhan)'**
  String get prePrayerAlertTitle;

  /// No description provided for @minutesBeforeAdhan.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes before Adhan'**
  String minutesBeforeAdhan(int minutes);

  /// No description provided for @enablePrayerAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Prayer Alerts'**
  String get enablePrayerAlertsTitle;

  /// No description provided for @fajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get fajr;

  /// No description provided for @dhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get dhuhr;

  /// No description provided for @asr.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get asr;

  /// No description provided for @maghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get maghrib;

  /// No description provided for @isha.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get isha;

  /// No description provided for @ayahOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Ayah of the Day'**
  String get ayahOfTheDay;

  /// No description provided for @listen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// No description provided for @tafseer.
  ///
  /// In en, this message translates to:
  /// **'Tafseer'**
  String get tafseer;

  /// No description provided for @surahAndVerse.
  ///
  /// In en, this message translates to:
  /// **'{surahName} • Verse {verseNumber}'**
  String surahAndVerse(String surahName, String verseNumber);

  /// No description provided for @dailyWird.
  ///
  /// In en, this message translates to:
  /// **'Complete Your Daily Wird'**
  String get dailyWird;

  /// No description provided for @morningAzkar.
  ///
  /// In en, this message translates to:
  /// **'Morning Azkar'**
  String get morningAzkar;

  /// No description provided for @eveningAzkar.
  ///
  /// In en, this message translates to:
  /// **'Evening Azkar'**
  String get eveningAzkar;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueReading;

  /// No description provided for @morningAzkarNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Morning Azkar 🌅'**
  String get morningAzkarNotificationTitle;

  /// No description provided for @morningAzkarNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Start your day with the remembrance of Allah'**
  String get morningAzkarNotificationBody;

  /// No description provided for @eveningAzkarNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Evening Azkar 🌙'**
  String get eveningAzkarNotificationTitle;

  /// No description provided for @eveningAzkarNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'End your day with the remembrance of Allah'**
  String get eveningAzkarNotificationBody;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get quickAccess;

  /// No description provided for @qibla.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qibla;

  /// No description provided for @recitation.
  ///
  /// In en, this message translates to:
  /// **'Recitation'**
  String get recitation;

  /// No description provided for @quran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quran;

  /// No description provided for @quranRadio.
  ///
  /// In en, this message translates to:
  /// **'Quran Radio'**
  String get quranRadio;

  /// No description provided for @azkar.
  ///
  /// In en, this message translates to:
  /// **'Azkar'**
  String get azkar;

  /// No description provided for @continueReadingCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReadingCardTitle;

  /// No description provided for @surahName.
  ///
  /// In en, this message translates to:
  /// **'Surah {surahName}'**
  String surahName(String surahName);

  /// No description provided for @ayahNumber.
  ///
  /// In en, this message translates to:
  /// **'Ayah {number}'**
  String ayahNumber(String number);

  /// No description provided for @selectedRecitationTitle.
  ///
  /// In en, this message translates to:
  /// **'Selected Recitation'**
  String get selectedRecitationTitle;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @quranScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'The Holy Quran'**
  String get quranScreenTitle;

  /// No description provided for @startQuranJourney.
  ///
  /// In en, this message translates to:
  /// **'Start your journey with the Quran'**
  String get startQuranJourney;

  /// No description provided for @openSurahAndRead.
  ///
  /// In en, this message translates to:
  /// **'Open a Surah and start reading'**
  String get openSurahAndRead;

  /// No description provided for @browseSurahs.
  ///
  /// In en, this message translates to:
  /// **'Browse Surahs'**
  String get browseSurahs;

  /// No description provided for @searchSurah.
  ///
  /// In en, this message translates to:
  /// **'Search for a Surah...'**
  String get searchSurah;

  /// No description provided for @tabSurahs.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get tabSurahs;

  /// No description provided for @tabJuzs.
  ///
  /// In en, this message translates to:
  /// **'Juzs'**
  String get tabJuzs;

  /// No description provided for @tabHizbs.
  ///
  /// In en, this message translates to:
  /// **'Hizbs'**
  String get tabHizbs;

  /// No description provided for @meccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get meccan;

  /// No description provided for @medinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get medinan;

  /// No description provided for @ayahsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Verses'**
  String ayahsCount(Object count);

  /// No description provided for @tafsirOption.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get tafsirOption;

  /// No description provided for @recitationOption.
  ///
  /// In en, this message translates to:
  /// **'Recitation'**
  String get recitationOption;

  /// No description provided for @downloadOption.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadOption;

  /// No description provided for @shareOption.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareOption;

  /// No description provided for @infoOption.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get infoOption;

  /// No description provided for @copyOption.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyOption;

  /// No description provided for @copiedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ayah copied to clipboard'**
  String get copiedSuccessfully;

  /// No description provided for @azkarScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Azkar'**
  String get azkarScreenTitle;

  /// No description provided for @azkarScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Close to Allah... in every moment'**
  String get azkarScreenSubtitle;

  /// No description provided for @azkarCategoryMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning Azkar'**
  String get azkarCategoryMorning;

  /// No description provided for @azkarCategoryMorningSub.
  ///
  /// In en, this message translates to:
  /// **'Remembrances for the morning'**
  String get azkarCategoryMorningSub;

  /// No description provided for @azkarCategoryEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening Azkar'**
  String get azkarCategoryEvening;

  /// No description provided for @azkarCategoryEveningSub.
  ///
  /// In en, this message translates to:
  /// **'Remembrances for the evening'**
  String get azkarCategoryEveningSub;

  /// No description provided for @azkarCategoryPrayer.
  ///
  /// In en, this message translates to:
  /// **'After Prayer'**
  String get azkarCategoryPrayer;

  /// No description provided for @azkarCategoryPrayerSub.
  ///
  /// In en, this message translates to:
  /// **'Remembrances after prayer'**
  String get azkarCategoryPrayerSub;

  /// No description provided for @azkarCategorySleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep Azkar'**
  String get azkarCategorySleep;

  /// No description provided for @azkarCategorySleepSub.
  ///
  /// In en, this message translates to:
  /// **'Remembrances before sleep'**
  String get azkarCategorySleepSub;

  /// No description provided for @azkarCategoryProtection.
  ///
  /// In en, this message translates to:
  /// **'Protection Azkar'**
  String get azkarCategoryProtection;

  /// No description provided for @azkarCategoryProtectionSub.
  ///
  /// In en, this message translates to:
  /// **'For protection and tranquility'**
  String get azkarCategoryProtectionSub;

  /// No description provided for @azkarCategoryDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Azkar'**
  String get azkarCategoryDaily;

  /// No description provided for @azkarCategoryDailySub.
  ///
  /// In en, this message translates to:
  /// **'Various remembrances for the day'**
  String get azkarCategoryDailySub;

  /// No description provided for @azkarAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get azkarAllCategories;

  /// No description provided for @quranMessageNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Message from the Quran 🌿'**
  String get quranMessageNotificationTitle;

  /// No description provided for @saveBookmark.
  ///
  /// In en, this message translates to:
  /// **'Save Bookmark'**
  String get saveBookmark;

  /// No description provided for @bookmarkSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Bookmark saved at Surah {surahName} Ayah {ayahNumber}'**
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber);

  /// No description provided for @qiblaDirection.
  ///
  /// In en, this message translates to:
  /// **'Qibla Direction'**
  String get qiblaDirection;

  /// No description provided for @qiblaAccurate.
  ///
  /// In en, this message translates to:
  /// **'Qibla is Accurate'**
  String get qiblaAccurate;

  /// No description provided for @youAreFacingQibla.
  ///
  /// In en, this message translates to:
  /// **'You are now facing the Qibla'**
  String get youAreFacingQibla;

  /// No description provided for @qiblaCalibration.
  ///
  /// In en, this message translates to:
  /// **'Qibla Calibration'**
  String get qiblaCalibration;

  /// No description provided for @qiblaCalibrationDesc.
  ///
  /// In en, this message translates to:
  /// **'Please move your phone slowly in a figure-8 motion until the compass is calibrated.'**
  String get qiblaCalibrationDesc;

  /// No description provided for @findingLocation.
  ///
  /// In en, this message translates to:
  /// **'Finding location...'**
  String get findingLocation;

  /// No description provided for @locationPermissionError.
  ///
  /// In en, this message translates to:
  /// **'Unable to access location. Please enable GPS.'**
  String get locationPermissionError;

  /// No description provided for @locationPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow Location Access'**
  String get locationPermissionTitle;

  /// No description provided for @locationPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'We need your location to accurately calculate the Qibla direction based on your current position.'**
  String get locationPermissionDesc;

  /// No description provided for @preciseQibla.
  ///
  /// In en, this message translates to:
  /// **'Precise Qibla'**
  String get preciseQibla;

  /// No description provided for @exactLocation.
  ///
  /// In en, this message translates to:
  /// **'Your Exact Location'**
  String get exactLocation;

  /// No description provided for @alwaysUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Always Up to Date'**
  String get alwaysUpToDate;

  /// No description provided for @allowLocationBtn.
  ///
  /// In en, this message translates to:
  /// **'Allow Location Access'**
  String get allowLocationBtn;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNow;

  /// No description provided for @startupLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Access'**
  String get startupLocationTitle;

  /// No description provided for @startupLocationDescSaved.
  ///
  /// In en, this message translates to:
  /// **'We need your location for accurate Prayer Times and Qibla direction.\n\nIf you choose not to allow, we will use your last saved location: {locationName}.'**
  String startupLocationDescSaved(String locationName);

  /// No description provided for @startupLocationDescDefault.
  ///
  /// In en, this message translates to:
  /// **'We need your location for accurate Prayer Times and Qibla direction.\n\nIf you choose not to allow, we will use the default location: Mecca, Saudi Arabia.'**
  String get startupLocationDescDefault;

  /// No description provided for @moreScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreScreenTitle;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalSettings;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @alertsSettings.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alertsSettings;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @adhanAndReminders.
  ///
  /// In en, this message translates to:
  /// **'Adhan & prayer reminders'**
  String get adhanAndReminders;

  /// No description provided for @dataAndStorage.
  ///
  /// In en, this message translates to:
  /// **'Data & Storage'**
  String get dataAndStorage;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @storageDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage downloaded Surahs'**
  String get storageDesc;

  /// No description provided for @infoAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Info & Support'**
  String get infoAndSupport;

  /// No description provided for @privacyAndPermissions.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Permissions'**
  String get privacyAndPermissions;

  /// No description provided for @aboutBoshra.
  ///
  /// In en, this message translates to:
  /// **'About Boshra'**
  String get aboutBoshra;

  /// No description provided for @downloadedOption.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloadedOption;

  /// No description provided for @totalUsed.
  ///
  /// In en, this message translates to:
  /// **'Total Used'**
  String get totalUsed;

  /// No description provided for @systemApp.
  ///
  /// In en, this message translates to:
  /// **'System (App Size)'**
  String get systemApp;

  /// No description provided for @downloadedSurahs.
  ///
  /// In en, this message translates to:
  /// **'Downloaded Surahs'**
  String get downloadedSurahs;

  /// No description provided for @cache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get cache;

  /// No description provided for @manageDownloads.
  ///
  /// In en, this message translates to:
  /// **'Manage Downloads'**
  String get manageDownloads;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get clearCache;

  /// No description provided for @clearAllDownloads.
  ///
  /// In en, this message translates to:
  /// **'Clear All Downloads'**
  String get clearAllDownloads;

  /// No description provided for @clearWarning.
  ///
  /// In en, this message translates to:
  /// **'This will remove all downloaded content and cannot be undone.'**
  String get clearWarning;

  /// No description provided for @notEnoughSpace.
  ///
  /// In en, this message translates to:
  /// **'Not enough storage space (Limit 3GB reached).'**
  String get notEnoughSpace;

  /// No description provided for @clearCacheWarning.
  ///
  /// In en, this message translates to:
  /// **'Are you sure? This will delete some temporary data like your saved location.'**
  String get clearCacheWarning;

  /// No description provided for @clearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get clearAllData;

  /// No description provided for @clearDataWarning.
  ///
  /// In en, this message translates to:
  /// **'Are you sure? This will delete all your data, settings, and downloads. The app will return to its initial state.'**
  String get clearDataWarning;

  /// No description provided for @yesClear.
  ///
  /// In en, this message translates to:
  /// **'Yes, Clear'**
  String get yesClear;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @yourPrivacyMatters.
  ///
  /// In en, this message translates to:
  /// **'Your privacy matters to us.'**
  String get yourPrivacyMatters;

  /// No description provided for @privacyRequestsDesc.
  ///
  /// In en, this message translates to:
  /// **'Boshra requests only the permissions needed to provide its features.'**
  String get privacyRequestsDesc;

  /// No description provided for @permissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissions;

  /// No description provided for @locationPermDesc.
  ///
  /// In en, this message translates to:
  /// **'Used to calculate accurate prayer times and determine the Qibla direction based on your location.'**
  String get locationPermDesc;

  /// No description provided for @statusAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get statusAllowed;

  /// No description provided for @statusDenied.
  ///
  /// In en, this message translates to:
  /// **'Denied'**
  String get statusDenied;

  /// No description provided for @notificationsPermDesc.
  ///
  /// In en, this message translates to:
  /// **'Used to send prayer times, Adhan alerts, and Azkar reminders.'**
  String get notificationsPermDesc;

  /// No description provided for @yourData.
  ///
  /// In en, this message translates to:
  /// **'Your Data'**
  String get yourData;

  /// No description provided for @yourDataDesc1.
  ///
  /// In en, this message translates to:
  /// **'Boshra does not require an account or sign-in.'**
  String get yourDataDesc1;

  /// No description provided for @yourDataDesc2.
  ///
  /// In en, this message translates to:
  /// **'Your preferences, downloaded content, and local app settings may be stored on your device to provide the app\'s features.'**
  String get yourDataDesc2;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @privacyPolicyDesc.
  ///
  /// In en, this message translates to:
  /// **'Learn how Boshra collects, uses, stores, and protects information.'**
  String get privacyPolicyDesc;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// No description provided for @termsDesc.
  ///
  /// In en, this message translates to:
  /// **'Read the terms governing your use of Boshra.'**
  String get termsDesc;

  /// No description provided for @dataAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Data & Privacy'**
  String get dataAndPrivacy;

  /// No description provided for @dataPrivacyDesc.
  ///
  /// In en, this message translates to:
  /// **'Learn about the information processed by Boshra and your privacy choices.'**
  String get dataPrivacyDesc;

  /// No description provided for @permissionManagement.
  ///
  /// In en, this message translates to:
  /// **'Permission Management'**
  String get permissionManagement;

  /// No description provided for @manageLocationPerm.
  ///
  /// In en, this message translates to:
  /// **'Manage Location Permission'**
  String get manageLocationPerm;

  /// No description provided for @manageLocationDesc.
  ///
  /// In en, this message translates to:
  /// **'Open your device settings to change location access.'**
  String get manageLocationDesc;

  /// No description provided for @manageNotificationsPerm.
  ///
  /// In en, this message translates to:
  /// **'Manage Notification Permission'**
  String get manageNotificationsPerm;

  /// No description provided for @manageNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Open your device settings to change notification access.'**
  String get manageNotificationsDesc;

  /// No description provided for @localData.
  ///
  /// In en, this message translates to:
  /// **'Local Data'**
  String get localData;

  /// No description provided for @clearLocalDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Remove locally stored Boshra data from this device.'**
  String get clearLocalDataDesc;

  /// No description provided for @clearDownloadsDesc.
  ///
  /// In en, this message translates to:
  /// **'Remove downloaded Quran audio and other offline content.'**
  String get clearDownloadsDesc;

  /// No description provided for @privacyNote.
  ///
  /// In en, this message translates to:
  /// **'Privacy Note'**
  String get privacyNote;

  /// No description provided for @privacyNoteDesc.
  ///
  /// In en, this message translates to:
  /// **'Boshra uses location only for features that require it, such as Prayer Times and Qibla direction.'**
  String get privacyNoteDesc;

  /// No description provided for @boshraTagline.
  ///
  /// In en, this message translates to:
  /// **'Your daily companion for Quran, prayer and remembrance.'**
  String get boshraTagline;

  /// No description provided for @boshraAboutDesc.
  ///
  /// In en, this message translates to:
  /// **'Boshra is an Islamic companion designed to make everyday worship easier, calmer, and more accessible.'**
  String get boshraAboutDesc;

  /// No description provided for @whatYouCanDo.
  ///
  /// In en, this message translates to:
  /// **'What you can do with Boshra'**
  String get whatYouCanDo;

  /// No description provided for @quranDesc.
  ///
  /// In en, this message translates to:
  /// **'Read the Quran with a clean and comfortable reading experience.'**
  String get quranDesc;

  /// No description provided for @quranRecitation.
  ///
  /// In en, this message translates to:
  /// **'Quran Recitation'**
  String get quranRecitation;

  /// No description provided for @quranRecitationDesc.
  ///
  /// In en, this message translates to:
  /// **'Listen to Quran recitations from your preferred reciter.'**
  String get quranRecitationDesc;

  /// No description provided for @azkarDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep your daily remembrance close with organized and easy-to-use Azkar.'**
  String get azkarDesc;

  /// No description provided for @prayerTimesDesc.
  ///
  /// In en, this message translates to:
  /// **'Get accurate prayer times based on your location.'**
  String get prayerTimesDesc;

  /// No description provided for @qiblaDesc.
  ///
  /// In en, this message translates to:
  /// **'Find the direction of the Kaaba using your device\'s location and compass.'**
  String get qiblaDesc;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @remindersDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive timely reminders to help you stay connected throughout the day.'**
  String get remindersDesc;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'App Information'**
  String get appInfo;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @buildNumber.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get buildNumber;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreOptions;

  /// No description provided for @rateBoshra.
  ///
  /// In en, this message translates to:
  /// **'Rate Boshra'**
  String get rateBoshra;

  /// No description provided for @rateBoshraDesc.
  ///
  /// In en, this message translates to:
  /// **'Support Boshra by leaving a review.'**
  String get rateBoshraDesc;

  /// No description provided for @shareBoshra.
  ///
  /// In en, this message translates to:
  /// **'Share Boshra'**
  String get shareBoshra;

  /// No description provided for @shareBoshraDesc.
  ///
  /// In en, this message translates to:
  /// **'Share Boshra with family and friends.'**
  String get shareBoshraDesc;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @contactUsDesc.
  ///
  /// In en, this message translates to:
  /// **'Get in touch with Mahmoud Ashraf.'**
  String get contactUsDesc;

  /// No description provided for @openSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get openSourceLicenses;

  /// No description provided for @openSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'View the licenses for third-party open-source software used by Boshra.'**
  String get openSourceDesc;

  /// No description provided for @madeWithCare.
  ///
  /// In en, this message translates to:
  /// **'Made with care for everyone seeking a closer connection with the Quran and remembrance.'**
  String get madeWithCare;

  /// No description provided for @locationText.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationText;

  /// No description provided for @privacyPolicyText.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyText;

  /// No description provided for @clearLocalDataText.
  ///
  /// In en, this message translates to:
  /// **'Clear Local Data'**
  String get clearLocalDataText;

  /// No description provided for @prayerTimesText.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayerTimesText;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeLightDesc.
  ///
  /// In en, this message translates to:
  /// **'Clean warm cream interface'**
  String get themeLightDesc;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeDarkDesc.
  ///
  /// In en, this message translates to:
  /// **'Deep olive dark interface'**
  String get themeDarkDesc;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeSystemDesc.
  ///
  /// In en, this message translates to:
  /// **'Follow device settings'**
  String get themeSystemDesc;

  /// No description provided for @soundType.
  ///
  /// In en, this message translates to:
  /// **'Notification Type'**
  String get soundType;

  /// No description provided for @soundSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent (No sound)'**
  String get soundSilent;

  /// No description provided for @soundShort.
  ///
  /// In en, this message translates to:
  /// **'Short Beep'**
  String get soundShort;

  /// No description provided for @soundAdhan.
  ///
  /// In en, this message translates to:
  /// **'Full Adhan'**
  String get soundAdhan;

  /// No description provided for @prePrayerAlertDesc.
  ///
  /// In en, this message translates to:
  /// **'Alert me before Adhan by'**
  String get prePrayerAlertDesc;

  /// No description provided for @prayerNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'It’s time for {prayerName} prayer'**
  String prayerNotifTitle(String prayerName);

  /// No description provided for @prayerNotifBody.
  ///
  /// In en, this message translates to:
  /// **'Hasten to the prayer'**
  String get prayerNotifBody;

  /// No description provided for @prePrayerNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'{prayerName} prayer is near'**
  String prePrayerNotifTitle(String prayerName);

  /// No description provided for @prePrayerNotifBody.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes left until the Adhan'**
  String prePrayerNotifBody(int minutes);

  /// No description provided for @notifDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off'**
  String get notifDisabledTitle;

  /// No description provided for @notifDisabledDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn notifications on so the Adhan and reminders reach you on time.'**
  String get notifDisabledDesc;

  /// No description provided for @exactAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms are off'**
  String get exactAlarmTitle;

  /// No description provided for @exactAlarmDesc.
  ///
  /// In en, this message translates to:
  /// **'Allow “Alarms & reminders” so the Adhan arrives at the exact time.'**
  String get exactAlarmDesc;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your connection and try again.'**
  String get errorNoInternet;

  /// No description provided for @errorLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load the content.'**
  String get errorLoadFailed;

  /// No description provided for @downloadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get downloadingProgress;

  /// No description provided for @downloadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Downloaded successfully'**
  String get downloadSuccess;

  /// No description provided for @downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Please try again.'**
  String get downloadFailed;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t create the image. Please try again.'**
  String get shareFailed;

  /// No description provided for @audioLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t play the audio. Check your connection.'**
  String get audioLoadFailed;

  /// No description provided for @radioLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load radio stations'**
  String get radioLoadFailed;

  /// No description provided for @continueReadingBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReadingBtn;

  /// No description provided for @permSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Never miss a prayer'**
  String get permSetupTitle;

  /// No description provided for @permSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow a few permissions once so the Adhan and reminders always arrive on time — even when the app is closed.'**
  String get permSetupSubtitle;

  /// No description provided for @permNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get permNotifTitle;

  /// No description provided for @permNotifDesc.
  ///
  /// In en, this message translates to:
  /// **'To show the Adhan, prayer reminders, Azkar and Quran messages.'**
  String get permNotifDesc;

  /// No description provided for @permExactTitle.
  ///
  /// In en, this message translates to:
  /// **'Alarms & reminders'**
  String get permExactTitle;

  /// No description provided for @permExactDesc.
  ///
  /// In en, this message translates to:
  /// **'Lets Android deliver the Adhan at the exact minute.'**
  String get permExactDesc;

  /// No description provided for @permBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Unrestricted battery'**
  String get permBatteryTitle;

  /// No description provided for @permBatteryDesc.
  ///
  /// In en, this message translates to:
  /// **'Stops the system from putting the app to sleep and dropping notifications.'**
  String get permBatteryDesc;

  /// No description provided for @permAutostartTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-start & background'**
  String get permAutostartTitle;

  /// No description provided for @permAutostartDesc.
  ///
  /// In en, this message translates to:
  /// **'Your phone brand ({brand}) may block background apps. Allow Boshra to auto-start and run in the background.'**
  String permAutostartDesc(String brand);

  /// No description provided for @permChannelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification categories & sound'**
  String get permChannelsTitle;

  /// No description provided for @permChannelsDesc.
  ///
  /// In en, this message translates to:
  /// **'Some notification categories are turned off. Turn them on to hear the Adhan.'**
  String get permChannelsDesc;

  /// No description provided for @permAllowAll.
  ///
  /// In en, this message translates to:
  /// **'Allow all'**
  String get permAllowAll;

  /// No description provided for @permAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get permAllow;

  /// No description provided for @permGranted.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get permGranted;

  /// No description provided for @permContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get permContinue;

  /// No description provided for @permLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get permLater;

  /// No description provided for @permAllSet.
  ///
  /// In en, this message translates to:
  /// **'All set! Notifications will arrive reliably.'**
  String get permAllSet;

  /// No description provided for @permMissingNote.
  ///
  /// In en, this message translates to:
  /// **'Some permissions are still off. Notifications may be late or missing.'**
  String get permMissingNote;

  /// No description provided for @permFix.
  ///
  /// In en, this message translates to:
  /// **'Fix now'**
  String get permFix;

  /// No description provided for @adhanStopAction.
  ///
  /// In en, this message translates to:
  /// **'Stop Adhan'**
  String get adhanStopAction;

  /// No description provided for @adhanBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Adhan banner'**
  String get adhanBannerTitle;

  /// No description provided for @adhanBannerDesc.
  ///
  /// In en, this message translates to:
  /// **'Appears at the top of the screen and on the lock screen at Adhan time, with a button to stop it.'**
  String get adhanBannerDesc;

  /// No description provided for @adhanBannerPreview.
  ///
  /// In en, this message translates to:
  /// **'Banner preview'**
  String get adhanBannerPreview;

  /// No description provided for @adhanBannerVerse.
  ///
  /// In en, this message translates to:
  /// **'Indeed, prayer has been decreed upon the believers at specified times.'**
  String get adhanBannerVerse;

  /// No description provided for @notifSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications & Adhan'**
  String get notifSettingsTitle;

  /// No description provided for @modeSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get modeSilent;

  /// No description provided for @modeShort.
  ///
  /// In en, this message translates to:
  /// **'Short alert'**
  String get modeShort;

  /// No description provided for @modeAdhan.
  ///
  /// In en, this message translates to:
  /// **'Full Adhan'**
  String get modeAdhan;

  /// No description provided for @modeSilentDesc.
  ///
  /// In en, this message translates to:
  /// **'Notification without sound'**
  String get modeSilentDesc;

  /// No description provided for @modeShortDesc.
  ///
  /// In en, this message translates to:
  /// **'Regular notification sound'**
  String get modeShortDesc;

  /// No description provided for @modeAdhanDesc.
  ///
  /// In en, this message translates to:
  /// **'Full Adhan with a Stop button'**
  String get modeAdhanDesc;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @remindersSection.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders'**
  String get remindersSection;

  /// No description provided for @afterFajrDesc.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min after Fajr'**
  String afterFajrDesc(int minutes);

  /// No description provided for @afterAsrDesc.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min after Asr (before sunset)'**
  String afterAsrDesc(int minutes);

  /// No description provided for @ayahReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah of the day'**
  String get ayahReminderTitle;

  /// No description provided for @ayahReminderDesc.
  ///
  /// In en, this message translates to:
  /// **'A new verse every day at the time you choose'**
  String get ayahReminderDesc;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get reminderTime;

  /// No description provided for @muadhinTitle.
  ///
  /// In en, this message translates to:
  /// **'Muadhin'**
  String get muadhinTitle;

  /// No description provided for @atAdhanTime.
  ///
  /// In en, this message translates to:
  /// **'At Adhan time'**
  String get atAdhanTime;

  /// No description provided for @advancedSection.
  ///
  /// In en, this message translates to:
  /// **'Accuracy & calculation'**
  String get advancedSection;

  /// No description provided for @calcMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculation method'**
  String get calcMethodTitle;

  /// No description provided for @calcMethodAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic (by your location)'**
  String get calcMethodAuto;

  /// No description provided for @asrSchoolTitle.
  ///
  /// In en, this message translates to:
  /// **'Asr calculation'**
  String get asrSchoolTitle;

  /// No description provided for @asrStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard (Shafi’i, Maliki, Hanbali)'**
  String get asrStandard;

  /// No description provided for @asrHanafi.
  ///
  /// In en, this message translates to:
  /// **'Hanafi'**
  String get asrHanafi;

  /// No description provided for @adjustTimesTitle.
  ///
  /// In en, this message translates to:
  /// **'Fine-tune times (minutes)'**
  String get adjustTimesTitle;

  /// No description provided for @testAdhanButton.
  ///
  /// In en, this message translates to:
  /// **'Test the Adhan now'**
  String get testAdhanButton;

  /// No description provided for @locationFallbackWarning.
  ///
  /// In en, this message translates to:
  /// **'Your location is unavailable, so times are calculated for Makkah. Turn on location for accurate times.'**
  String get locationFallbackWarning;

  /// No description provided for @sadaqaJariyaTitle.
  ///
  /// In en, this message translates to:
  /// **'Ongoing Charity'**
  String get sadaqaJariyaTitle;

  /// No description provided for @sadaqaHadith.
  ///
  /// In en, this message translates to:
  /// **'“Whoever guides someone to goodness will have a reward like one who did it.”'**
  String get sadaqaHadith;

  /// No description provided for @narratedByMuslim.
  ///
  /// In en, this message translates to:
  /// **'Narrated by Muslim'**
  String get narratedByMuslim;

  /// No description provided for @yourInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Your invite code'**
  String get yourInviteCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get codeCopied;

  /// No description provided for @shareAppButton.
  ///
  /// In en, this message translates to:
  /// **'Share the app'**
  String get shareAppButton;

  /// No description provided for @shareViaWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share via WhatsApp'**
  String get shareViaWhatsApp;

  /// No description provided for @startFirstShare.
  ///
  /// In en, this message translates to:
  /// **'Make your first share 🌱'**
  String get startFirstShare;

  /// No description provided for @sharedTimesCount.
  ///
  /// In en, this message translates to:
  /// **'You shared the app {count} time(s) — may Allah accept it'**
  String sharedTimesCount(Object count);

  /// No description provided for @haveFriendCode.
  ///
  /// In en, this message translates to:
  /// **'Have a friend\'s invite code?'**
  String get haveFriendCode;

  /// No description provided for @recordedInviteFrom.
  ///
  /// In en, this message translates to:
  /// **'Recorded invite {code} — may Allah reward them'**
  String recordedInviteFrom(Object code);

  /// No description provided for @invalidInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid code (e.g. BSH-AB3K9)'**
  String get invalidInviteCode;

  /// No description provided for @ownInviteCodeError.
  ///
  /// In en, this message translates to:
  /// **'That is your own code 🙂'**
  String get ownInviteCodeError;

  /// No description provided for @inviteShareMessage.
  ///
  /// In en, this message translates to:
  /// **'I use \"Boshra\" for Adhan, Quran and Azkar — I recommend it 🌙\nShare it as an ongoing charity — “Whoever guides someone to goodness will have a reward like one who did it.”\n\n{link}\nInvite code: {code}'**
  String inviteShareMessage(Object code, Object link);

  /// No description provided for @diagTitle.
  ///
  /// In en, this message translates to:
  /// **'Will the Adhan ring?'**
  String get diagTitle;

  /// No description provided for @diagAllGood.
  ///
  /// In en, this message translates to:
  /// **'All good — the Adhan will ring on time insha\'Allah'**
  String get diagAllGood;

  /// No description provided for @diagCanImprove.
  ///
  /// In en, this message translates to:
  /// **'The Adhan should ring, but {count} item(s) can be improved'**
  String diagCanImprove(Object count);

  /// No description provided for @diagProblemsFound.
  ///
  /// In en, this message translates to:
  /// **'{count} problem(s) may stop the Adhan — fix with the buttons below'**
  String diagProblemsFound(Object count);

  /// No description provided for @diagFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get diagFix;

  /// No description provided for @diagTestAdhanNow.
  ///
  /// In en, this message translates to:
  /// **'Test Adhan now'**
  String get diagTestAdhanNow;

  /// No description provided for @diagReschedule.
  ///
  /// In en, this message translates to:
  /// **'Re-schedule'**
  String get diagReschedule;

  /// No description provided for @diagRecentEvents.
  ///
  /// In en, this message translates to:
  /// **'Recent events'**
  String get diagRecentEvents;

  /// No description provided for @diagNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get diagNoEvents;

  /// No description provided for @diagCopyReport.
  ///
  /// In en, this message translates to:
  /// **'Copy report for support'**
  String get diagCopyReport;

  /// No description provided for @diagReportCopied.
  ///
  /// In en, this message translates to:
  /// **'Support report copied'**
  String get diagReportCopied;

  /// No description provided for @diagNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get diagNotifications;

  /// No description provided for @diagNotifEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get diagNotifEnabled;

  /// No description provided for @diagNotifBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked — the Adhan cannot show'**
  String get diagNotifBlocked;

  /// No description provided for @diagEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get diagEnable;

  /// No description provided for @diagChannels.
  ///
  /// In en, this message translates to:
  /// **'Notification channels'**
  String get diagChannels;

  /// No description provided for @diagChannelsAllEnabled.
  ///
  /// In en, this message translates to:
  /// **'All enabled'**
  String get diagChannelsAllEnabled;

  /// No description provided for @diagChannelMuted.
  ///
  /// In en, this message translates to:
  /// **'A channel is muted in system settings'**
  String get diagChannelMuted;

  /// No description provided for @diagOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get diagOpenSettings;

  /// No description provided for @diagExactAlarms.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms'**
  String get diagExactAlarms;

  /// No description provided for @diagExactAlarmsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed — Adhan fires on the second'**
  String get diagExactAlarmsAllowed;

  /// No description provided for @diagExactAlarmsNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Not allowed — the Adhan may be late'**
  String get diagExactAlarmsNotAllowed;

  /// No description provided for @diagAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get diagAllow;

  /// No description provided for @diagBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation'**
  String get diagBattery;

  /// No description provided for @diagBatteryExempt.
  ///
  /// In en, this message translates to:
  /// **'App is exempt'**
  String get diagBatteryExempt;

  /// No description provided for @diagBatteryMayKill.
  ///
  /// In en, this message translates to:
  /// **'The system may stop the app in background'**
  String get diagBatteryMayKill;

  /// No description provided for @diagExempt.
  ///
  /// In en, this message translates to:
  /// **'Exempt'**
  String get diagExempt;

  /// No description provided for @diagPrayerMode.
  ///
  /// In en, this message translates to:
  /// **'Prayer mode'**
  String get diagPrayerMode;

  /// No description provided for @diagPrayerModeFullSilence.
  ///
  /// In en, this message translates to:
  /// **'Full silence ready (DND access granted)'**
  String get diagPrayerModeFullSilence;

  /// No description provided for @diagPrayerModeVibrateOnly.
  ///
  /// In en, this message translates to:
  /// **'Without \"Do Not Disturb access\" we can only switch to vibrate'**
  String get diagPrayerModeVibrateOnly;

  /// No description provided for @diagGrantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant access'**
  String get diagGrantPermission;

  /// No description provided for @diagAutostart.
  ///
  /// In en, this message translates to:
  /// **'Auto-start'**
  String get diagAutostart;

  /// No description provided for @diagAutostartConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured ({brand})'**
  String diagAutostartConfigured(Object brand);

  /// No description provided for @diagAutostartNeeds.
  ///
  /// In en, this message translates to:
  /// **'{brand} kills background apps — enable auto-start'**
  String diagAutostartNeeds(Object brand);

  /// No description provided for @diagOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get diagOpen;

  /// No description provided for @diagLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get diagLocation;

  /// No description provided for @diagLocationManual.
  ///
  /// In en, this message translates to:
  /// **'Manual city: {city}'**
  String diagLocationManual(Object city);

  /// No description provided for @diagLocationApprox.
  ///
  /// In en, this message translates to:
  /// **'Approximate'**
  String get diagLocationApprox;

  /// No description provided for @diagLocationUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown — using a default city'**
  String get diagLocationUnknown;

  /// No description provided for @diagLocationGpsOff.
  ///
  /// In en, this message translates to:
  /// **'Location service (GPS) is off'**
  String get diagLocationGpsOff;

  /// No description provided for @diagLocationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get diagLocationDenied;

  /// No description provided for @diagLocationPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission permanently denied — open settings'**
  String get diagLocationPermanentlyDenied;

  /// No description provided for @diagLocationNoFix.
  ///
  /// In en, this message translates to:
  /// **'Device could not get a fix (weak signal / Location accuracy off)'**
  String get diagLocationNoFix;

  /// No description provided for @diagLocationMock.
  ///
  /// In en, this message translates to:
  /// **'A mock location is active on the device — ignored'**
  String get diagLocationMock;

  /// No description provided for @diagLocationTzMismatch.
  ///
  /// In en, this message translates to:
  /// **'Fix contradicts the device time zone (mock location?)'**
  String get diagLocationTzMismatch;

  /// No description provided for @diagFixLocation.
  ///
  /// In en, this message translates to:
  /// **'Fix location'**
  String get diagFixLocation;

  /// No description provided for @diagSetLocation.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get diagSetLocation;

  /// No description provided for @diagLastScheduling.
  ///
  /// In en, this message translates to:
  /// **'Last scheduling'**
  String get diagLastScheduling;

  /// No description provided for @diagNeverScheduled.
  ///
  /// In en, this message translates to:
  /// **'Never scheduled yet'**
  String get diagNeverScheduled;

  /// No description provided for @diagScheduleNow.
  ///
  /// In en, this message translates to:
  /// **'Schedule now'**
  String get diagScheduleNow;

  /// No description provided for @diagScheduleAlertsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} alerts'**
  String diagScheduleAlertsCount(Object count);

  /// No description provided for @diagScheduleIncomplete.
  ///
  /// In en, this message translates to:
  /// **'incomplete (offline calc)'**
  String get diagScheduleIncomplete;

  /// No description provided for @diagScheduleError.
  ///
  /// In en, this message translates to:
  /// **'error'**
  String get diagScheduleError;

  /// No description provided for @diagNextAdhan.
  ///
  /// In en, this message translates to:
  /// **'Next Adhan'**
  String get diagNextAdhan;

  /// No description provided for @diagAllPrayersSilent.
  ///
  /// In en, this message translates to:
  /// **'All prayers are set to short/silent (no full Adhan)'**
  String get diagAllPrayersSilent;

  /// No description provided for @diagArmedAdhansCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Adhans armed in the system'**
  String diagArmedAdhansCount(Object count);

  /// No description provided for @diagNoAdhanArmed.
  ///
  /// In en, this message translates to:
  /// **'No Adhan is armed in the alarm system! Tap schedule'**
  String get diagNoAdhanArmed;

  /// No description provided for @diagOfflineMode.
  ///
  /// In en, this message translates to:
  /// **'Offline mode'**
  String get diagOfflineMode;

  /// No description provided for @diagOfflineMonthsCached.
  ///
  /// In en, this message translates to:
  /// **'{count} months cached — works without internet'**
  String diagOfflineMonthsCached(Object count);

  /// No description provided for @diagOfflineMonthsOnly.
  ///
  /// In en, this message translates to:
  /// **'Only {count} month cached (auto-completes online)'**
  String diagOfflineMonthsOnly(Object count);

  /// No description provided for @diagInternet.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get diagInternet;

  /// No description provided for @diagInternetConnected.
  ///
  /// In en, this message translates to:
  /// **'Reaching the prayer-times server'**
  String get diagInternetConnected;

  /// No description provided for @diagInternetUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable now — cached times are enough'**
  String get diagInternetUnavailable;

  /// No description provided for @diagTestAdhanTitle.
  ///
  /// In en, this message translates to:
  /// **'Adhan test'**
  String get diagTestAdhanTitle;

  /// No description provided for @diagTestAdhanBody.
  ///
  /// In en, this message translates to:
  /// **'If you hear this, everything works'**
  String get diagTestAdhanBody;

  /// No description provided for @diagStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get diagStop;

  /// No description provided for @diagAgoJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get diagAgoJustNow;

  /// No description provided for @diagAgoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m} min ago'**
  String diagAgoMinutes(Object m);

  /// No description provided for @diagAgoHours.
  ///
  /// In en, this message translates to:
  /// **'{h} h ago'**
  String diagAgoHours(Object h);

  /// No description provided for @diagAgoDays.
  ///
  /// In en, this message translates to:
  /// **'{d} d ago'**
  String diagAgoDays(Object d);

  /// No description provided for @zakatCalculatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakat Calculator'**
  String get zakatCalculatorTitle;

  /// No description provided for @zakatCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get zakatCurrency;

  /// No description provided for @zakatTodayPricesGram.
  ///
  /// In en, this message translates to:
  /// **'Today\'s prices (per gram)'**
  String get zakatTodayPricesGram;

  /// No description provided for @zakatRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get zakatRefresh;

  /// No description provided for @zakatEditManually.
  ///
  /// In en, this message translates to:
  /// **'Edit manually'**
  String get zakatEditManually;

  /// No description provided for @zakatCouldNotLoadPrices.
  ///
  /// In en, this message translates to:
  /// **'Could not load prices (offline). Tap ✏️ to enter the per-gram price.'**
  String get zakatCouldNotLoadPrices;

  /// No description provided for @zakatGold24.
  ///
  /// In en, this message translates to:
  /// **'Gold 24k'**
  String get zakatGold24;

  /// No description provided for @zakatGold21.
  ///
  /// In en, this message translates to:
  /// **'Gold 21k'**
  String get zakatGold21;

  /// No description provided for @zakatGold18.
  ///
  /// In en, this message translates to:
  /// **'Gold 18k'**
  String get zakatGold18;

  /// No description provided for @zakatSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get zakatSilver;

  /// No description provided for @zakatGram.
  ///
  /// In en, this message translates to:
  /// **'g'**
  String get zakatGram;

  /// No description provided for @zakatUsingManualPrices.
  ///
  /// In en, this message translates to:
  /// **'✏️ Using your manual prices'**
  String get zakatUsingManualPrices;

  /// No description provided for @zakatWorldPriceStamp.
  ///
  /// In en, this message translates to:
  /// **'World price × exchange rate — updated {date}'**
  String zakatWorldPriceStamp(Object date);

  /// No description provided for @zakatPriceOld.
  ///
  /// In en, this message translates to:
  /// **' (old)'**
  String get zakatPriceOld;

  /// No description provided for @zakatNisab.
  ///
  /// In en, this message translates to:
  /// **'Nisab'**
  String get zakatNisab;

  /// No description provided for @zakatGoldNisab.
  ///
  /// In en, this message translates to:
  /// **'Gold (85 g)'**
  String get zakatGoldNisab;

  /// No description provided for @zakatSilverNisab.
  ///
  /// In en, this message translates to:
  /// **'Silver (595 g)'**
  String get zakatSilverNisab;

  /// No description provided for @zakatNisabExplanation.
  ///
  /// In en, this message translates to:
  /// **'Use the nisab your trusted scholarly authority uses. The silver nisab is lower in value, so it covers more people.'**
  String get zakatNisabExplanation;

  /// No description provided for @zakatYourWealth.
  ///
  /// In en, this message translates to:
  /// **'Your wealth'**
  String get zakatYourWealth;

  /// No description provided for @zakatCashSavings.
  ///
  /// In en, this message translates to:
  /// **'Cash, savings & bank accounts'**
  String get zakatCashSavings;

  /// No description provided for @zakatSharesInvestments.
  ///
  /// In en, this message translates to:
  /// **'Shares & investments'**
  String get zakatSharesInvestments;

  /// No description provided for @zakatTradeGoods.
  ///
  /// In en, this message translates to:
  /// **'Trade goods (market value)'**
  String get zakatTradeGoods;

  /// No description provided for @zakatMoneyOwedToYou.
  ///
  /// In en, this message translates to:
  /// **'Money owed to you (reliable)'**
  String get zakatMoneyOwedToYou;

  /// No description provided for @zakatDebtsDue.
  ///
  /// In en, this message translates to:
  /// **'Debts you owe now (deducted)'**
  String get zakatDebtsDue;

  /// No description provided for @zakatJewelleryNote.
  ///
  /// In en, this message translates to:
  /// **'Scholars differ on zakat for worn jewellery; it is counted here — leave the gold fields empty if you follow the other view.'**
  String get zakatJewelleryNote;

  /// No description provided for @zakatTotalZakatableWealth.
  ///
  /// In en, this message translates to:
  /// **'Total zakatable wealth'**
  String get zakatTotalZakatableWealth;

  /// No description provided for @zakatEnterPriceForNisab.
  ///
  /// In en, this message translates to:
  /// **'Enter the gold/silver price to compute the nisab'**
  String get zakatEnterPriceForNisab;

  /// No description provided for @zakatNisabValue.
  ///
  /// In en, this message translates to:
  /// **'Nisab: {amount} {cur}'**
  String zakatNisabValue(Object amount, Object cur);

  /// No description provided for @zakatDue25.
  ///
  /// In en, this message translates to:
  /// **'Zakat due (2.5%)'**
  String get zakatDue25;

  /// No description provided for @zakatHawlCondition.
  ///
  /// In en, this message translates to:
  /// **'Provided a full lunar year has passed over it.'**
  String get zakatHawlCondition;

  /// No description provided for @zakatNotEligibleShort.
  ///
  /// In en, this message translates to:
  /// **'Below the nisab ({amount} {cur} short) — no zakat is due now.'**
  String zakatNotEligibleShort(Object amount, Object cur);

  /// No description provided for @zakatCopyResult.
  ///
  /// In en, this message translates to:
  /// **'Copy result'**
  String get zakatCopyResult;

  /// No description provided for @zakatResultCopied.
  ///
  /// In en, this message translates to:
  /// **'Result copied'**
  String get zakatResultCopied;

  /// No description provided for @zakatYearlyReminder.
  ///
  /// In en, this message translates to:
  /// **'Yearly zakat reminder'**
  String get zakatYearlyReminder;

  /// No description provided for @zakatReminderExplanation.
  ///
  /// In en, this message translates to:
  /// **'Pick the date your wealth reached the nisab. We remind you a week before the lunar year completes and on the day, every year (≈354 days).'**
  String get zakatReminderExplanation;

  /// No description provided for @zakatSetDate.
  ///
  /// In en, this message translates to:
  /// **'Set date'**
  String get zakatSetDate;

  /// No description provided for @zakatNextDue.
  ///
  /// In en, this message translates to:
  /// **'Next due: {date}'**
  String zakatNextDue(Object date);

  /// No description provided for @zakatScholarsDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Note: general guidance only. For special cases (stocks, companies, debts, trade property…) ask a scholar.'**
  String get zakatScholarsDisclaimer;

  /// No description provided for @zakatManualPricesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manual local prices ({cur})'**
  String zakatManualPricesTitle(Object cur);

  /// No description provided for @zakatManualPricesDesc.
  ///
  /// In en, this message translates to:
  /// **'Your local jeweller price may differ from the world price. Enter your own per-gram price, or leave empty to use the automatic one.'**
  String get zakatManualPricesDesc;

  /// No description provided for @zakatGold24PerGram.
  ///
  /// In en, this message translates to:
  /// **'Gold 24k per gram'**
  String get zakatGold24PerGram;

  /// No description provided for @zakatSilverPerGram.
  ///
  /// In en, this message translates to:
  /// **'Silver per gram'**
  String get zakatSilverPerGram;

  /// No description provided for @zakatPickHawlHelp.
  ///
  /// In en, this message translates to:
  /// **'Date your wealth reached the nisab'**
  String get zakatPickHawlHelp;

  /// No description provided for @zakatSummaryShare.
  ///
  /// In en, this message translates to:
  /// **'Zakat — Boshra\nZakatable wealth: {total} {cur}\nNisab ({nisabType}): {nisabVal} {cur}\nZakat due (2.5%): {due} {cur}'**
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  );

  /// No description provided for @trackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer tracker'**
  String get trackerTitle;

  /// No description provided for @trackerTimeNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Its time has not started yet 🌙'**
  String get trackerTimeNotStarted;

  /// No description provided for @trackerLearningHabits.
  ///
  /// In en, this message translates to:
  /// **'🧠 Learning your habits'**
  String get trackerLearningHabits;

  /// No description provided for @trackerLearningDesc.
  ///
  /// In en, this message translates to:
  /// **'Log your prayers for at least 5 days, and we will suggest personalized improvements (analyzed only on your device).'**
  String get trackerLearningDesc;

  /// No description provided for @trackerFajrSlips.
  ///
  /// In en, this message translates to:
  /// **'🌅 Fajr slips away: {missed} of the last {days} days'**
  String trackerFajrSlips(Object days, Object missed);

  /// No description provided for @trackerSleepReminderActive.
  ///
  /// In en, this message translates to:
  /// **'Your early-sleep reminder is on at {time} every night 🌿'**
  String trackerSleepReminderActive(Object time);

  /// No description provided for @trackerSleepReminderSuggest.
  ///
  /// In en, this message translates to:
  /// **'Missing Fajr is usually about sleeping late. Want a nightly reminder to sleep early?'**
  String get trackerSleepReminderSuggest;

  /// No description provided for @trackerTurnOnTime.
  ///
  /// In en, this message translates to:
  /// **'Turn on ({time})'**
  String trackerTurnOnTime(Object time);

  /// No description provided for @trackerNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get trackerNotNow;

  /// No description provided for @trackerChangeTime.
  ///
  /// In en, this message translates to:
  /// **'Change time'**
  String get trackerChangeTime;

  /// No description provided for @trackerTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get trackerTurnOff;

  /// No description provided for @trackerPickAnotherTime.
  ///
  /// In en, this message translates to:
  /// **'Pick another time'**
  String get trackerPickAnotherTime;

  /// No description provided for @trackerPrayerNearEnd.
  ///
  /// In en, this message translates to:
  /// **'⏰ {prayer} is usually near the end of its time'**
  String trackerPrayerNearEnd(Object prayer);

  /// No description provided for @trackerPrayerNearEndDesc.
  ///
  /// In en, this message translates to:
  /// **'Your gentle reminder for {prayer} now arrives earlier (mid-window instead of near the end).'**
  String trackerPrayerNearEndDesc(Object prayer);

  /// No description provided for @trackerGreatConsistency.
  ///
  /// In en, this message translates to:
  /// **'✨ Great consistency'**
  String get trackerGreatConsistency;

  /// No description provided for @trackerWeakestPrayer.
  ///
  /// In en, this message translates to:
  /// **'🌿 Your weakest prayer: {prayer}'**
  String trackerWeakestPrayer(Object prayer);

  /// No description provided for @trackerNoPrayerSlipping.
  ///
  /// In en, this message translates to:
  /// **'No prayer is slipping repeatedly. Keep going!'**
  String get trackerNoPrayerSlipping;

  /// No description provided for @trackerPrayerMissedCount.
  ///
  /// In en, this message translates to:
  /// **'Missed {missed} times in the last {days} days. The gentle reminder helps.'**
  String trackerPrayerMissedCount(Object days, Object missed);

  /// No description provided for @trackerTurnOffNudge.
  ///
  /// In en, this message translates to:
  /// **'Turn off gentle reminder'**
  String get trackerTurnOffNudge;

  /// No description provided for @trackerTurnOnNudge.
  ///
  /// In en, this message translates to:
  /// **'Turn on gentle reminder'**
  String get trackerTurnOnNudge;

  /// No description provided for @trackerStopLearning.
  ///
  /// In en, this message translates to:
  /// **'Stop learning my habits'**
  String get trackerStopLearning;

  /// No description provided for @trackerStartLearning.
  ///
  /// In en, this message translates to:
  /// **'Learn my habits'**
  String get trackerStartLearning;

  /// No description provided for @trackerStartStreakToday.
  ///
  /// In en, this message translates to:
  /// **'Start your streak today'**
  String get trackerStartStreakToday;

  /// No description provided for @trackerStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{count}-day streak, all five prayers'**
  String trackerStreakDays(Object count);

  /// No description provided for @trackerBestStreakStats.
  ///
  /// In en, this message translates to:
  /// **'Best streak: {best} — this week: {pct}%'**
  String trackerBestStreakStats(Object best, Object pct);

  /// No description provided for @trackerToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get trackerToday;

  /// No description provided for @trackerYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get trackerYesterday;

  /// No description provided for @trackerYourGarden.
  ///
  /// In en, this message translates to:
  /// **'Your garden 🌳'**
  String get trackerYourGarden;

  /// No description provided for @trackerGardenDesc.
  ///
  /// In en, this message translates to:
  /// **'Every prayer has a tree that grows with each day you keep it'**
  String get trackerGardenDesc;

  /// No description provided for @trackerDayUnit.
  ///
  /// In en, this message translates to:
  /// **'d'**
  String get trackerDayUnit;

  /// No description provided for @trackerTodayPrayers.
  ///
  /// In en, this message translates to:
  /// **'Today\'s prayers'**
  String get trackerTodayPrayers;

  /// No description provided for @trackerPrayersOnDate.
  ///
  /// In en, this message translates to:
  /// **'Prayers {date}'**
  String trackerPrayersOnDate(Object date);

  /// No description provided for @trackerPrayedMark.
  ///
  /// In en, this message translates to:
  /// **'Prayed ✓'**
  String get trackerPrayedMark;

  /// No description provided for @trackerNotMarked.
  ///
  /// In en, this message translates to:
  /// **'Not marked'**
  String get trackerNotMarked;

  /// No description provided for @trackerThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get trackerThisWeek;

  /// No description provided for @trackerTotalPrayedCount.
  ///
  /// In en, this message translates to:
  /// **'Total logged: {count} prayers'**
  String trackerTotalPrayedCount(Object count);

  /// No description provided for @gardenTitle.
  ///
  /// In en, this message translates to:
  /// **'My garden'**
  String get gardenTitle;

  /// No description provided for @gardenHomeCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your prayer garden 🌳'**
  String get gardenHomeCardTitle;

  /// No description provided for @gardenEnterFull.
  ///
  /// In en, this message translates to:
  /// **'Enter your full garden 🌿'**
  String get gardenEnterFull;

  /// No description provided for @gardenTooEarlySeed.
  ///
  /// In en, this message translates to:
  /// **'Too early… the seed is waiting 🌱'**
  String get gardenTooEarlySeed;

  /// No description provided for @gardenChooseMonth.
  ///
  /// In en, this message translates to:
  /// **'Choose the month'**
  String get gardenChooseMonth;

  /// No description provided for @gardenOf.
  ///
  /// In en, this message translates to:
  /// **'Garden of'**
  String get gardenOf;

  /// No description provided for @gardenHijriSuffix.
  ///
  /// In en, this message translates to:
  /// **'AH'**
  String get gardenHijriSuffix;

  /// No description provided for @gardenPerfectDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count} perfect days'**
  String gardenPerfectDaysCount(Object count);

  /// No description provided for @gardenBestStreakCount.
  ///
  /// In en, this message translates to:
  /// **'Best streak {count}'**
  String gardenBestStreakCount(Object count);

  /// No description provided for @gardenBlessedForest.
  ///
  /// In en, this message translates to:
  /// **'A blessed forest'**
  String get gardenBlessedForest;

  /// No description provided for @gardenWeekNumber.
  ///
  /// In en, this message translates to:
  /// **'Week {num}'**
  String gardenWeekNumber(Object num);

  /// No description provided for @gardenMsgFlourishing.
  ///
  /// In en, this message translates to:
  /// **'Masha Allah! A flourishing garden 🌳🌳🌳'**
  String get gardenMsgFlourishing;

  /// No description provided for @gardenMsgKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'A lovely garden — keep going and it becomes a forest 🌿'**
  String get gardenMsgKeepGoing;

  /// No description provided for @gardenMsgWaterToday.
  ///
  /// In en, this message translates to:
  /// **'Every prayer waters a tree. Start today 💧'**
  String get gardenMsgWaterToday;

  /// No description provided for @gardenMsgWaitingFirst.
  ///
  /// In en, this message translates to:
  /// **'The garden is waiting… your first prayer plants the first tree 🌱'**
  String get gardenMsgWaitingFirst;

  /// No description provided for @plantStatusPrayedAt.
  ///
  /// In en, this message translates to:
  /// **'Prayed ✓ at {time}'**
  String plantStatusPrayedAt(Object time);

  /// No description provided for @plantStatusPrayed.
  ///
  /// In en, this message translates to:
  /// **'Prayed ✓'**
  String get plantStatusPrayed;

  /// No description provided for @plantStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Its time has come — not logged yet 💧'**
  String get plantStatusPending;

  /// No description provided for @plantStatusMissed.
  ///
  /// In en, this message translates to:
  /// **'Not logged — the tree needs water'**
  String get plantStatusMissed;

  /// No description provided for @plantStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Its time has not come yet 🌱'**
  String get plantStatusUpcoming;

  /// No description provided for @plantStreakFruit.
  ///
  /// In en, this message translates to:
  /// **'A fruit-bearing tree! {streak} days in a row on {prayer} 🍎'**
  String plantStreakFruit(Object prayer, Object streak);

  /// No description provided for @plantStreakWeekPlus.
  ///
  /// In en, this message translates to:
  /// **'{streak} days in a row on {prayer} 🔥'**
  String plantStreakWeekPlus(Object prayer, Object streak);

  /// No description provided for @plantStreakDayNum.
  ///
  /// In en, this message translates to:
  /// **'Day {streak} of your streak on {prayer}'**
  String plantStreakDayNum(Object prayer, Object streak);

  /// No description provided for @plantWaterConsistency.
  ///
  /// In en, this message translates to:
  /// **'Every prayer grows the tree — consistency is its water 💧'**
  String get plantWaterConsistency;

  /// No description provided for @plantUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get plantUndo;

  /// No description provided for @plantWaterAction.
  ///
  /// In en, this message translates to:
  /// **'I prayed it — water the tree 💧'**
  String get plantWaterAction;

  /// No description provided for @plantStageSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get plantStageSeed;

  /// No description provided for @plantStageSprout.
  ///
  /// In en, this message translates to:
  /// **'Sprout'**
  String get plantStageSprout;

  /// No description provided for @plantStageSapling.
  ///
  /// In en, this message translates to:
  /// **'Sapling'**
  String get plantStageSapling;

  /// No description provided for @plantStageYoungTree.
  ///
  /// In en, this message translates to:
  /// **'Young tree'**
  String get plantStageYoungTree;

  /// No description provided for @plantStageTree.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get plantStageTree;

  /// No description provided for @plantStageFruitTree.
  ///
  /// In en, this message translates to:
  /// **'Fruit tree'**
  String get plantStageFruitTree;

  /// No description provided for @treeCherryBlossom.
  ///
  /// In en, this message translates to:
  /// **'Cherry blossom'**
  String get treeCherryBlossom;

  /// No description provided for @treeDatePalm.
  ///
  /// In en, this message translates to:
  /// **'Date palm'**
  String get treeDatePalm;

  /// No description provided for @treeOrangeTree.
  ///
  /// In en, this message translates to:
  /// **'Orange tree'**
  String get treeOrangeTree;

  /// No description provided for @treePomegranate.
  ///
  /// In en, this message translates to:
  /// **'Pomegranate'**
  String get treePomegranate;

  /// No description provided for @treeCypress.
  ///
  /// In en, this message translates to:
  /// **'Cypress'**
  String get treeCypress;

  /// No description provided for @weeklySummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly summary'**
  String get weeklySummaryTitle;

  /// No description provided for @weeklyShareAsImage.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get weeklyShareAsImage;

  /// No description provided for @weeklyNoPrayersLogged.
  ///
  /// In en, this message translates to:
  /// **'No prayers logged this week yet. Start from your garden on Home 🌱'**
  String get weeklyNoPrayersLogged;

  /// No description provided for @weeklyShareYourTree.
  ///
  /// In en, this message translates to:
  /// **'Share your weekly tree'**
  String get weeklyShareYourTree;

  /// No description provided for @weeklyNotificationHint.
  ///
  /// In en, this message translates to:
  /// **'Every Friday evening you get a notification with your weekly summary.'**
  String get weeklyNotificationHint;

  /// No description provided for @weeklyImageError.
  ///
  /// In en, this message translates to:
  /// **'Could not create the image, try again'**
  String get weeklyImageError;

  /// No description provided for @weeklyCardTitle.
  ///
  /// In en, this message translates to:
  /// **'My weekly summary'**
  String get weeklyCardTitle;

  /// No description provided for @weeklyCardTreeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'My prayer tree this week 🌳'**
  String get weeklyCardTreeSubtitle;

  /// No description provided for @weeklyCardPercentLogged.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of my prayers logged'**
  String weeklyCardPercentLogged(Object pct);

  /// No description provided for @weeklyCardStrongest.
  ///
  /// In en, this message translates to:
  /// **'Strongest: {prayer}'**
  String weeklyCardStrongest(Object prayer);

  /// No description provided for @weeklyCardWeakest.
  ///
  /// In en, this message translates to:
  /// **'Weakest: {prayer}'**
  String weeklyCardWeakest(Object prayer);

  /// No description provided for @weeklyCardStreak.
  ///
  /// In en, this message translates to:
  /// **'🔥 {count}-day streak, all five prayers'**
  String weeklyCardStreak(Object count);

  /// No description provided for @weeklyCardAppBranding.
  ///
  /// In en, this message translates to:
  /// **'Boshra — Adhan, Azkar & Quran'**
  String get weeklyCardAppBranding;

  /// No description provided for @weeklySentencePrayed.
  ///
  /// In en, this message translates to:
  /// **'You prayed {total} of {max}'**
  String weeklySentencePrayed(Object max, Object total);

  /// No description provided for @weeklySentenceStrongest.
  ///
  /// In en, this message translates to:
  /// **'strongest: {prayer}'**
  String weeklySentenceStrongest(Object prayer);

  /// No description provided for @weeklySentenceWeakest.
  ///
  /// In en, this message translates to:
  /// **'weakest: {prayer}'**
  String weeklySentenceWeakest(Object prayer);

  /// No description provided for @amLabel.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get amLabel;

  /// No description provided for @pmLabel.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get pmLabel;

  /// No description provided for @exactAlarmPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Exact Alarms'**
  String get exactAlarmPermissionTitle;

  /// No description provided for @exactAlarmPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Ensures Adhan triggers at the exact second even when the device is idle or screen is locked'**
  String get exactAlarmPermissionDesc;

  /// No description provided for @storagePermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Device Storage'**
  String get storagePermissionTitle;

  /// No description provided for @storagePermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'To store downloaded Quran recitations locally for offline playback'**
  String get storagePermissionDesc;

  /// No description provided for @notificationsPermissionFullDesc.
  ///
  /// In en, this message translates to:
  /// **'To deliver timely Adhan prayer alerts, pre-prayer alerts, and daily Azkar reminders'**
  String get notificationsPermissionFullDesc;

  /// No description provided for @noCommercialTrackingDesc.
  ///
  /// In en, this message translates to:
  /// **'Boshra is 100% ad-free with zero commercial trackers, profit analytics, or data monetization; provided purely as a continuous charity (Sadaqah Jariyah).'**
  String get noCommercialTrackingDesc;

  /// No description provided for @quranRecitationsFeatureDesc.
  ///
  /// In en, this message translates to:
  /// **'Soulful recitations by renowned reciters with Tafsir, verse repetitions, and offline downloads'**
  String get quranRecitationsFeatureDesc;

  /// No description provided for @islamicRadiosFeatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Radios'**
  String get islamicRadiosFeatureTitle;

  /// No description provided for @islamicRadiosFeatureDesc.
  ///
  /// In en, this message translates to:
  /// **'Live streaming of 165+ Quran and Islamic radio stations available 24/7'**
  String get islamicRadiosFeatureDesc;

  /// No description provided for @prayerTimesFeatureDesc.
  ///
  /// In en, this message translates to:
  /// **'Accurate prayer times with 9 renowned Muadhin voices, pre-prayer alerts, and dismissible banners'**
  String get prayerTimesFeatureDesc;

  /// No description provided for @smartTasbeehFeatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Tasbeeh'**
  String get smartTasbeehFeatureTitle;

  /// No description provided for @smartTasbeehFeatureDesc.
  ///
  /// In en, this message translates to:
  /// **'Interactive digital Tasbeeh counter with haptic feedback, presets, and history tracking'**
  String get smartTasbeehFeatureDesc;

  /// No description provided for @visitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit Our Website'**
  String get visitWebsite;

  /// No description provided for @visitWebsiteDesc.
  ///
  /// In en, this message translates to:
  /// **'Explore features, download recitations, and more'**
  String get visitWebsiteDesc;

  /// No description provided for @viewMoreOnWebsite.
  ///
  /// In en, this message translates to:
  /// **'View more on our website'**
  String get viewMoreOnWebsite;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;

  /// No description provided for @quickZakat.
  ///
  /// In en, this message translates to:
  /// **'Zakat'**
  String get quickZakat;

  /// No description provided for @quickMemorise.
  ///
  /// In en, this message translates to:
  /// **'Memorise'**
  String get quickMemorise;

  /// No description provided for @quickGratitude.
  ///
  /// In en, this message translates to:
  /// **'Gratitude'**
  String get quickGratitude;

  /// No description provided for @quickTheMoon.
  ///
  /// In en, this message translates to:
  /// **'The Moon'**
  String get quickTheMoon;

  /// No description provided for @discoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discoverTitle;

  /// No description provided for @prophetsCampaignsTitle.
  ///
  /// In en, this message translates to:
  /// **'Prophet’s Campaigns ﷺ'**
  String get prophetsCampaignsTitle;

  /// No description provided for @todaysFunTitle.
  ///
  /// In en, this message translates to:
  /// **'Today’s Challenges'**
  String get todaysFunTitle;

  /// No description provided for @guessCompanionTitle.
  ///
  /// In en, this message translates to:
  /// **'Guess the Companion'**
  String get guessCompanionTitle;

  /// No description provided for @todaysQuestionReady.
  ///
  /// In en, this message translates to:
  /// **'Today’s question'**
  String get todaysQuestionReady;

  /// No description provided for @missedQuestionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} missed'**
  String missedQuestionsCount(String count);

  /// No description provided for @doneCheck.
  ///
  /// In en, this message translates to:
  /// **'Done ✓'**
  String get doneCheck;

  /// No description provided for @nameOfTheDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Name of the Day'**
  String get nameOfTheDayTitle;

  /// No description provided for @fridayChestTitle.
  ///
  /// In en, this message translates to:
  /// **'Friday Chest'**
  String get fridayChestTitle;

  /// No description provided for @readyToOpen.
  ///
  /// In en, this message translates to:
  /// **'Ready to open!'**
  String get readyToOpen;

  /// No description provided for @closedStatus.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closedStatus;

  /// No description provided for @myQuranMarksTitle.
  ///
  /// In en, this message translates to:
  /// **'My Quran Marks'**
  String get myQuranMarksTitle;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @prayerModeIqamaTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer mode & Iqama'**
  String get prayerModeIqamaTitle;

  /// No description provided for @prayerModeIqamaSub.
  ///
  /// In en, this message translates to:
  /// **'Auto-silence after the Adhan + alert X minutes after the Adhan'**
  String get prayerModeIqamaSub;

  /// No description provided for @vibrationLightAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Vibration & Light Alerts'**
  String get vibrationLightAlertsTitle;

  /// No description provided for @vibrationLightAlertsSub.
  ///
  /// In en, this message translates to:
  /// **'Optional — for those who prefer not to rely on sound'**
  String get vibrationLightAlertsSub;

  /// No description provided for @willAdhanRingTitle.
  ///
  /// In en, this message translates to:
  /// **'Will the Adhan ring?'**
  String get willAdhanRingTitle;

  /// No description provided for @willAdhanRingSub.
  ///
  /// In en, this message translates to:
  /// **'Green/red check of everything that can silence the Adhan, with one-tap fixes'**
  String get willAdhanRingSub;

  /// No description provided for @smartTasbihTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Tasbih'**
  String get smartTasbihTitle;

  /// No description provided for @smartTasbihSub.
  ///
  /// In en, this message translates to:
  /// **'Real beads with haptics • after-prayer set • daily goal & stats'**
  String get smartTasbihSub;

  /// No description provided for @zakatCalcTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakat Calculator'**
  String get zakatCalcTitle;

  /// No description provided for @zakatCalcSub.
  ///
  /// In en, this message translates to:
  /// **'With live gold & silver prices in your currency + yearly reminder'**
  String get zakatCalcSub;

  /// No description provided for @prayerTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Tracker'**
  String get prayerTrackerTitle;

  /// No description provided for @prayerTrackerSub.
  ///
  /// In en, this message translates to:
  /// **'Log your prayers and grow your trees'**
  String get prayerTrackerSub;

  /// No description provided for @myGardenTitle.
  ///
  /// In en, this message translates to:
  /// **'My Garden'**
  String get myGardenTitle;

  /// No description provided for @myGardenSub.
  ///
  /// In en, this message translates to:
  /// **'A monthly Hijri garden — a tree for every prayer, every day'**
  String get myGardenSub;

  /// No description provided for @weeklySummarySub.
  ///
  /// In en, this message translates to:
  /// **'Your prayers this week + your tree to share'**
  String get weeklySummarySub;

  /// No description provided for @shukranLillahTitle.
  ///
  /// In en, this message translates to:
  /// **'Shukran Lillah'**
  String get shukranLillahTitle;

  /// No description provided for @shukranLillahSub.
  ///
  /// In en, this message translates to:
  /// **'A nightly question: what blessing did you notice today?'**
  String get shukranLillahSub;

  /// No description provided for @letterToMyselfTitle.
  ///
  /// In en, this message translates to:
  /// **'A Letter to Myself'**
  String get letterToMyselfTitle;

  /// No description provided for @letterToMyselfSub.
  ///
  /// In en, this message translates to:
  /// **'Sealed until a Hijri date you choose'**
  String get letterToMyselfSub;

  /// No description provided for @hijriDayStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Story of the Hijri Day'**
  String get hijriDayStoryTitle;

  /// No description provided for @hijriDayStorySub.
  ///
  /// In en, this message translates to:
  /// **'A historical event or benefit for every day'**
  String get hijriDayStorySub;

  /// No description provided for @campaignsBetaTitle.
  ///
  /// In en, this message translates to:
  /// **'Campaigns of the Prophet ﷺ'**
  String get campaignsBetaTitle;

  /// No description provided for @campaignsBetaSub.
  ///
  /// In en, this message translates to:
  /// **'Animated map scenes — starting with Badr'**
  String get campaignsBetaSub;

  /// No description provided for @hijrahRoadBetaTitle.
  ///
  /// In en, this message translates to:
  /// **'On the Road of the Hijrah (beta)'**
  String get hijrahRoadBetaTitle;

  /// No description provided for @hijrahRoadBetaSub.
  ///
  /// In en, this message translates to:
  /// **'Imaginary simulation: walk to the cave of Thawr'**
  String get hijrahRoadBetaSub;

  /// No description provided for @theMoonTitle.
  ///
  /// In en, this message translates to:
  /// **'The Moon'**
  String get theMoonTitle;

  /// No description provided for @theMoonSub.
  ///
  /// In en, this message translates to:
  /// **'Moon phase and the crescent-watching night'**
  String get theMoonSub;

  /// No description provided for @qiblaShadowTitle.
  ///
  /// In en, this message translates to:
  /// **'Qibla Shadow'**
  String get qiblaShadowTitle;

  /// No description provided for @qiblaShadowSub.
  ///
  /// In en, this message translates to:
  /// **'The day the Sun is directly above the Kaaba'**
  String get qiblaShadowSub;

  /// No description provided for @ongoingCharityTitle.
  ///
  /// In en, this message translates to:
  /// **'Ongoing Charity'**
  String get ongoingCharityTitle;

  /// No description provided for @ongoingCharitySub.
  ///
  /// In en, this message translates to:
  /// **'Share the app with your invite code'**
  String get ongoingCharitySub;

  /// No description provided for @seasonThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Month of the Moment'**
  String get seasonThemeTitle;

  /// No description provided for @seasonThemeSub.
  ///
  /// In en, this message translates to:
  /// **'During Rajab: a moonlit home sky, the Rajab → Ramadan card and calmer colours.'**
  String get seasonThemeSub;

  /// No description provided for @openRajabJourney.
  ///
  /// In en, this message translates to:
  /// **'Open the Rajab journey'**
  String get openRajabJourney;

  /// No description provided for @replayRajabIntro.
  ///
  /// In en, this message translates to:
  /// **'Replay the “crescent of Rajab” scene'**
  String get replayRajabIntro;

  /// No description provided for @livingThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Living Theme'**
  String get livingThemeTitle;

  /// No description provided for @livingThemeSub.
  ///
  /// In en, this message translates to:
  /// **'Dawn, sunrise, noon, sunset… the sun and moon at their real place in your city.'**
  String get livingThemeSub;

  /// No description provided for @azkarSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search Azkar (e.g., Travel, Rain)...'**
  String get azkarSearchHint;

  /// No description provided for @azkarNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get azkarNoResults;

  /// No description provided for @azkarEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'No Azkar found for this category.'**
  String get azkarEmptyCategory;

  /// No description provided for @storageAppData.
  ///
  /// In en, this message translates to:
  /// **'App Data'**
  String get storageAppData;

  /// No description provided for @storageBoshraLimit.
  ///
  /// In en, this message translates to:
  /// **'Boshra Storage Limit'**
  String get storageBoshraLimit;

  /// No description provided for @radioLiveBadge.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get radioLiveBadge;

  /// No description provided for @tafsirUnavailableNow.
  ///
  /// In en, this message translates to:
  /// **'Sorry, Tafsir is currently unavailable.'**
  String get tafsirUnavailableNow;

  /// No description provided for @privacyStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get privacyStatusActive;

  /// No description provided for @privacyStatusOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get privacyStatusOff;

  /// No description provided for @privacyHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Privacy Is Our Sacred Trust'**
  String get privacyHeroTitle;

  /// No description provided for @privacyHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Boshra is 100% free for the sake of Allah, designed with zero ads, zero tracking, and no collection of personal data. Everything stays on your device, except the optional Boshra’s Post if you turn it on.'**
  String get privacyHeroBody;

  /// No description provided for @privacyBadgeNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No Account'**
  String get privacyBadgeNoAccount;

  /// No description provided for @privacyBadgeLocalDefault.
  ///
  /// In en, this message translates to:
  /// **'Local by Default'**
  String get privacyBadgeLocalDefault;

  /// No description provided for @privacyBadgeZeroAds.
  ///
  /// In en, this message translates to:
  /// **'Zero Ads'**
  String get privacyBadgeZeroAds;

  /// No description provided for @termsOfficialDoc.
  ///
  /// In en, this message translates to:
  /// **'Official Terms of Use'**
  String get termsOfficialDoc;

  /// No description provided for @termsUpdatedDec2026.
  ///
  /// In en, this message translates to:
  /// **'Boshra • Updated: December 2026'**
  String get termsUpdatedDec2026;

  /// No description provided for @termsKeyPrinciples.
  ///
  /// In en, this message translates to:
  /// **'Key Principles Summary:'**
  String get termsKeyPrinciples;

  /// No description provided for @termsPillFree.
  ///
  /// In en, this message translates to:
  /// **'100% Free Waqf'**
  String get termsPillFree;

  /// No description provided for @termsPillNoAds.
  ///
  /// In en, this message translates to:
  /// **'Zero Ads Ever'**
  String get termsPillNoAds;

  /// No description provided for @termsPillPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Complete Privacy'**
  String get termsPillPrivacy;

  /// No description provided for @termsPillVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified Content'**
  String get termsPillVerified;

  /// No description provided for @termsPillPost.
  ///
  /// In en, this message translates to:
  /// **'Optional Boshra’s Post'**
  String get termsPillPost;

  /// No description provided for @termsPillVoice.
  ///
  /// In en, this message translates to:
  /// **'Optional Voice Search'**
  String get termsPillVoice;

  /// No description provided for @termsPostRulesSub.
  ///
  /// In en, this message translates to:
  /// **'Usage & Safe Content Guidelines'**
  String get termsPostRulesSub;

  /// No description provided for @termsPostAutoModeration.
  ///
  /// In en, this message translates to:
  /// **'Letters are screened automatically to block offensive language, personal info, links, and names. Recipients can report any letter for immediate removal; repeat offenders are blocked.'**
  String get termsPostAutoModeration;

  /// No description provided for @tafsirCachedOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved offline'**
  String get tafsirCachedOffline;

  /// No description provided for @tafsirTypeExegesis.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get tafsirTypeExegesis;

  /// No description provided for @tafsirTypeTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation of Meaning'**
  String get tafsirTypeTranslation;

  /// No description provided for @tafsirSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String tafsirSourceLabel(String source);

  /// No description provided for @tafsirLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load Tafsir. Check your internet connection and try again.'**
  String get tafsirLoadError;

  /// No description provided for @tafsirRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get tafsirRetry;

  /// No description provided for @qiblaUnsupportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Compass Sensor Unavailable'**
  String get qiblaUnsupportedTitle;

  /// No description provided for @qiblaUnsupportedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your device does not provide magnetometer readings. You can still face the Qibla using the exact bearing from True North below.'**
  String get qiblaUnsupportedDesc;

  /// No description provided for @qiblaBearingFromNorth.
  ///
  /// In en, this message translates to:
  /// **'{degrees}° from True North'**
  String qiblaBearingFromNorth(String degrees);

  /// No description provided for @qiblaUsingCachedLocation.
  ///
  /// In en, this message translates to:
  /// **'Using last saved location'**
  String get qiblaUsingCachedLocation;

  /// No description provided for @radioSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get radioSleepTitle;

  /// No description provided for @radioSleepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The radio stops automatically after the time you choose'**
  String get radioSleepSubtitle;

  /// No description provided for @radioSleepFade.
  ///
  /// In en, this message translates to:
  /// **'Gradual fade-out'**
  String get radioSleepFade;

  /// No description provided for @radioSleepFadeSub.
  ///
  /// In en, this message translates to:
  /// **'The volume lowers gently before stopping'**
  String get radioSleepFadeSub;

  /// No description provided for @radioSleepCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel timer'**
  String get radioSleepCancel;

  /// No description provided for @radioSleepAdd15.
  ///
  /// In en, this message translates to:
  /// **'+15 min'**
  String get radioSleepAdd15;

  /// No description provided for @radioSleepLeft.
  ///
  /// In en, this message translates to:
  /// **'Stops in {time}'**
  String radioSleepLeft(String time);

  /// No description provided for @radioSleepMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String radioSleepMinutes(String count);

  /// No description provided for @radioSleepOneHour.
  ///
  /// In en, this message translates to:
  /// **'1 h'**
  String get radioSleepOneHour;

  /// No description provided for @radioSleepTwoHours.
  ///
  /// In en, this message translates to:
  /// **'2 h'**
  String get radioSleepTwoHours;

  /// No description provided for @radioSleepHours.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String radioSleepHours(String count);

  /// No description provided for @radioAdhanPause.
  ///
  /// In en, this message translates to:
  /// **'Pause the radio at Adhan'**
  String get radioAdhanPause;

  /// No description provided for @radioAdhanPauseSub.
  ///
  /// In en, this message translates to:
  /// **'Pauses temporarily and resumes after the Adhan'**
  String get radioAdhanPauseSub;

  /// No description provided for @radioAdhanPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused for the Adhan'**
  String get radioAdhanPaused;

  /// No description provided for @radioLiveStream.
  ///
  /// In en, this message translates to:
  /// **'Live stream'**
  String get radioLiveStream;

  /// No description provided for @radioStationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stations'**
  String get radioStationsTitle;

  /// No description provided for @radioSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a reciter or station…'**
  String get radioSearchHint;

  /// No description provided for @radioFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get radioFilterAll;

  /// No description provided for @radioFilterFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get radioFilterFavorites;

  /// No description provided for @radioFilterRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get radioFilterRecent;

  /// No description provided for @radioNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get radioNoResults;

  /// No description provided for @radioNoFavorites.
  ///
  /// In en, this message translates to:
  /// **'Tap ♥ to add a station to your favorites'**
  String get radioNoFavorites;

  /// No description provided for @radioNoRecent.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t listened to a station yet'**
  String get radioNoRecent;

  /// No description provided for @radioAddFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get radioAddFavorite;

  /// No description provided for @radioRemoveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get radioRemoveFavorite;

  /// No description provided for @radioRiwayaLabel.
  ///
  /// In en, this message translates to:
  /// **'Recitation'**
  String get radioRiwayaLabel;

  /// No description provided for @radioReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get radioReconnecting;

  /// No description provided for @radioPlaybackFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t play this station right now'**
  String get radioPlaybackFailed;

  /// No description provided for @radioContinueListening.
  ///
  /// In en, this message translates to:
  /// **'Continue listening'**
  String get radioContinueListening;

  /// No description provided for @radioTapToPlay.
  ///
  /// In en, this message translates to:
  /// **'Tap to play'**
  String get radioTapToPlay;

  /// No description provided for @radioKindQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get radioKindQuran;

  /// No description provided for @radioKindTafsir.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get radioKindTafsir;

  /// No description provided for @radioKindLectures.
  ///
  /// In en, this message translates to:
  /// **'Seerah & lectures'**
  String get radioKindLectures;

  /// No description provided for @radioKindHadith.
  ///
  /// In en, this message translates to:
  /// **'Hadith & fiqh'**
  String get radioKindHadith;

  /// No description provided for @radioKindDhikr.
  ///
  /// In en, this message translates to:
  /// **'Dhikr & ruqyah'**
  String get radioKindDhikr;

  /// No description provided for @radioKindTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translations'**
  String get radioKindTranslation;

  /// No description provided for @radioKindNasheed.
  ///
  /// In en, this message translates to:
  /// **'Nasheeds'**
  String get radioKindNasheed;

  /// No description provided for @radioRiwayaWarsh.
  ///
  /// In en, this message translates to:
  /// **'Warsh'**
  String get radioRiwayaWarsh;

  /// No description provided for @radioRiwayaQalun.
  ///
  /// In en, this message translates to:
  /// **'Qalun'**
  String get radioRiwayaQalun;

  /// No description provided for @radioRiwayaDuri.
  ///
  /// In en, this message translates to:
  /// **'Al-Duri'**
  String get radioRiwayaDuri;

  /// No description provided for @radioRiwayaSusi.
  ///
  /// In en, this message translates to:
  /// **'Al-Susi'**
  String get radioRiwayaSusi;

  /// No description provided for @radioRiwayaShuba.
  ///
  /// In en, this message translates to:
  /// **'Shu\'ba'**
  String get radioRiwayaShuba;

  /// No description provided for @radioRiwayaBazzi.
  ///
  /// In en, this message translates to:
  /// **'Al-Bazzi'**
  String get radioRiwayaBazzi;

  /// No description provided for @radioRiwayaQunbul.
  ///
  /// In en, this message translates to:
  /// **'Qunbul'**
  String get radioRiwayaQunbul;

  /// No description provided for @homeRamadanLetterChip.
  ///
  /// In en, this message translates to:
  /// **'✉️ Ramadan letter'**
  String get homeRamadanLetterChip;

  /// No description provided for @homeAtYourAgeChip.
  ///
  /// In en, this message translates to:
  /// **'🎂 At your age'**
  String get homeAtYourAgeChip;

  /// No description provided for @homeDuaJarChip.
  ///
  /// In en, this message translates to:
  /// **'🫙 Dua jar'**
  String get homeDuaJarChip;

  /// No description provided for @homeDailyBlessingsChip.
  ///
  /// In en, this message translates to:
  /// **'🌴 Daily blessings'**
  String get homeDailyBlessingsChip;

  /// No description provided for @khatmaAcceptedTitle.
  ///
  /// In en, this message translates to:
  /// **'May Allah accept your khatma 🎉'**
  String get khatmaAcceptedTitle;

  /// No description provided for @khatmaStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Start your khatma'**
  String get khatmaStartTitle;

  /// No description provided for @khatmaStartSub.
  ///
  /// In en, this message translates to:
  /// **'A daily wird that fits your time — we track your progress.'**
  String get khatmaStartSub;

  /// No description provided for @khatmaTodayWirdTitle.
  ///
  /// In en, this message translates to:
  /// **'Today’s Quran wird'**
  String get khatmaTodayWirdTitle;

  /// No description provided for @khatmaStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String khatmaStartsOn(String date);

  /// No description provided for @khatmaTodayDone.
  ///
  /// In en, this message translates to:
  /// **'Today’s wird done ✓'**
  String get khatmaTodayDone;

  /// No description provided for @khatmaPagesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} pages left'**
  String khatmaPagesLeft(String count);

  /// No description provided for @khatmaContinueBtn.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get khatmaContinueBtn;

  /// No description provided for @marksViewAllCount.
  ///
  /// In en, this message translates to:
  /// **'View all marks ({count})'**
  String marksViewAllCount(String count);

  /// No description provided for @marksEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your favourite ayahs'**
  String get marksEmptyTitle;

  /// No description provided for @marksEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap any ayah while reading to add a bookmark, highlight, or note and reach it quickly here.'**
  String get marksEmptyDesc;

  /// No description provided for @ayahLabel.
  ///
  /// In en, this message translates to:
  /// **'Ayah'**
  String get ayahLabel;

  /// No description provided for @unknownLabel.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownLabel;

  /// No description provided for @termsQuestionsPrompt.
  ///
  /// In en, this message translates to:
  /// **'Have questions about these terms?'**
  String get termsQuestionsPrompt;

  /// No description provided for @emailAction.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailAction;

  /// No description provided for @sadaqaTitle.
  ///
  /// In en, this message translates to:
  /// **'Ongoing charity'**
  String get sadaqaTitle;

  /// No description provided for @sadaqaNarratedMuslim.
  ///
  /// In en, this message translates to:
  /// **'Narrated by Muslim'**
  String get sadaqaNarratedMuslim;

  /// No description provided for @sadaqaYourInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Your invite code'**
  String get sadaqaYourInviteCode;

  /// No description provided for @sadaqaCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get sadaqaCodeCopied;

  /// No description provided for @sadaqaShareApp.
  ///
  /// In en, this message translates to:
  /// **'Share the app'**
  String get sadaqaShareApp;

  /// No description provided for @sadaqaShareWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share via WhatsApp'**
  String get sadaqaShareWhatsApp;

  /// No description provided for @sadaqaFirstSharePrompt.
  ///
  /// In en, this message translates to:
  /// **'Make your first share 🌱'**
  String get sadaqaFirstSharePrompt;

  /// No description provided for @sadaqaSharedCount.
  ///
  /// In en, this message translates to:
  /// **'You shared {count} time(s) — may Allah accept it'**
  String sadaqaSharedCount(String count);

  /// No description provided for @sadaqaFriendCodePrompt.
  ///
  /// In en, this message translates to:
  /// **'Have a friend\'s invite code?'**
  String get sadaqaFriendCodePrompt;

  /// No description provided for @sadaqaInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid code (e.g. BSH-AB3K9)'**
  String get sadaqaInvalidCode;

  /// No description provided for @sadaqaOwnCodeError.
  ///
  /// In en, this message translates to:
  /// **'That is your own code'**
  String get sadaqaOwnCodeError;

  /// No description provided for @sadaqaRecordedInvite.
  ///
  /// In en, this message translates to:
  /// **'Recorded invite {code} — may Allah reward them'**
  String sadaqaRecordedInvite(String code);

  /// No description provided for @gratitudeTitle.
  ///
  /// In en, this message translates to:
  /// **'Shukran lillah'**
  String get gratitudeTitle;

  /// No description provided for @gratitudePrompt.
  ///
  /// In en, this message translates to:
  /// **'What blessing did you notice today? 🤍'**
  String get gratitudePrompt;

  /// No description provided for @gratitudeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. a quiet cup of tea, a call from my mother…'**
  String get gratitudeHint;

  /// No description provided for @gratitudeSavedLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved ✓ — Alhamdulillah'**
  String get gratitudeSavedLabel;

  /// No description provided for @gratitudeNightlyTitle.
  ///
  /// In en, this message translates to:
  /// **'A question every night'**
  String get gratitudeNightlyTitle;

  /// No description provided for @gratitudeNightlySub.
  ///
  /// In en, this message translates to:
  /// **'A calm notification an hour after Isha (skipped if you already wrote today)'**
  String get gratitudeNightlySub;

  /// No description provided for @gratitudeMonthCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Gratitude card — {month} {year} AH'**
  String gratitudeMonthCardTitle(String month, String year);

  /// No description provided for @gratitudeMonthEmpty.
  ///
  /// In en, this message translates to:
  /// **'No blessings written this month yet. Tonight’s first line starts the card 🌱'**
  String get gratitudeMonthEmpty;

  /// No description provided for @gratitudeMonthCount.
  ///
  /// In en, this message translates to:
  /// **'{count} blessings this month — at the end of the month your card is ready to share.'**
  String gratitudeMonthCount(String count);

  /// No description provided for @gratitudeShareCard.
  ///
  /// In en, this message translates to:
  /// **'Share the month card'**
  String get gratitudeShareCard;

  /// No description provided for @gratitudeHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your blessings'**
  String get gratitudeHistoryTitle;

  /// No description provided for @gratitudeDeviceOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Everything you write stays on your device only.'**
  String get gratitudeDeviceOnlyNote;

  /// No description provided for @gratitudeImageError.
  ///
  /// In en, this message translates to:
  /// **'Could not create the image'**
  String get gratitudeImageError;

  /// No description provided for @gratitudeCardHeader.
  ///
  /// In en, this message translates to:
  /// **'Blessings of {month} {year} AH'**
  String gratitudeCardHeader(String month, String year);

  /// No description provided for @gratitudeCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah for what He blessed 🤍'**
  String get gratitudeCardSubtitle;

  /// No description provided for @gratitudeCardMore.
  ///
  /// In en, this message translates to:
  /// **'and {count} more…'**
  String gratitudeCardMore(String count);

  /// No description provided for @gratitudeCardFooter.
  ///
  /// In en, this message translates to:
  /// **'Boshra app'**
  String get gratitudeCardFooter;

  /// No description provided for @treasureTitle.
  ///
  /// In en, this message translates to:
  /// **'Treasure Chest'**
  String get treasureTitle;

  /// No description provided for @treasureMyCollection.
  ///
  /// In en, this message translates to:
  /// **'🗂️ My collection ({opened}/{total})'**
  String treasureMyCollection(String opened, String total);

  /// No description provided for @treasureReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Friday chest is ready!'**
  String get treasureReadyTitle;

  /// No description provided for @treasureClosedTitle.
  ///
  /// In en, this message translates to:
  /// **'The chest is closed'**
  String get treasureClosedTitle;

  /// No description provided for @treasureReadySub.
  ///
  /// In en, this message translates to:
  /// **'A surprise inside: a rare dua, a fact or a short story'**
  String get treasureReadySub;

  /// No description provided for @treasureNextInDays.
  ///
  /// In en, this message translates to:
  /// **'Next chest in {days} day(s)'**
  String treasureNextInDays(String days);

  /// No description provided for @treasureOpenBtn.
  ///
  /// In en, this message translates to:
  /// **'Open the chest'**
  String get treasureOpenBtn;

  /// No description provided for @treasureLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get treasureLocked;

  /// No description provided for @treasureKindDua.
  ///
  /// In en, this message translates to:
  /// **'🤲 Dua'**
  String get treasureKindDua;

  /// No description provided for @treasureKindFact.
  ///
  /// In en, this message translates to:
  /// **'💡 Fact'**
  String get treasureKindFact;

  /// No description provided for @treasureKindStory.
  ///
  /// In en, this message translates to:
  /// **'📖 Story'**
  String get treasureKindStory;

  /// No description provided for @treasureRarityRare.
  ///
  /// In en, this message translates to:
  /// **'Rare ⭐⭐⭐'**
  String get treasureRarityRare;

  /// No description provided for @treasureRaritySpecial.
  ///
  /// In en, this message translates to:
  /// **'Special ⭐⭐'**
  String get treasureRaritySpecial;

  /// No description provided for @treasureRarityCommon.
  ///
  /// In en, this message translates to:
  /// **'Common ⭐'**
  String get treasureRarityCommon;

  /// No description provided for @treasureNewBanner.
  ///
  /// In en, this message translates to:
  /// **'🎉 New treasure!'**
  String get treasureNewBanner;

  /// No description provided for @namesOfAllahTitle.
  ///
  /// In en, this message translates to:
  /// **'Names of Allah'**
  String get namesOfAllahTitle;

  /// No description provided for @namesTestYourself.
  ///
  /// In en, this message translates to:
  /// **'Test yourself'**
  String get namesTestYourself;

  /// No description provided for @namesMemorizedProgress.
  ///
  /// In en, this message translates to:
  /// **'Memorized {done} of {total}'**
  String namesMemorizedProgress(String done, String total);

  /// No description provided for @namesFilterMemorized.
  ///
  /// In en, this message translates to:
  /// **'Memorized'**
  String get namesFilterMemorized;

  /// No description provided for @namesFilterRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get namesFilterRemaining;

  /// No description provided for @namesMemorizedCheck.
  ///
  /// In en, this message translates to:
  /// **'Memorized ✓'**
  String get namesMemorizedCheck;

  /// No description provided for @namesMarkMemorized.
  ///
  /// In en, this message translates to:
  /// **'I memorized it'**
  String get namesMarkMemorized;

  /// No description provided for @namesLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get namesLearnMore;

  /// No description provided for @namesPracticeScore.
  ///
  /// In en, this message translates to:
  /// **'Your score: {score} / {total}'**
  String namesPracticeScore(String score, String total);

  /// No description provided for @namesPracticeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which Name of Allah means:'**
  String get namesPracticeQuestion;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copiedToClipboard;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @adhanChooseMuadhin.
  ///
  /// In en, this message translates to:
  /// **'Choose Muadhin'**
  String get adhanChooseMuadhin;

  /// No description provided for @adhanMuadhinDesc.
  ///
  /// In en, this message translates to:
  /// **'The selected Muadhin plays when the prayer time arrives.'**
  String get adhanMuadhinDesc;

  /// No description provided for @defaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultLabel;

  /// No description provided for @placeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a city, neighbourhood or address…'**
  String get placeSearchHint;

  /// No description provided for @placeLocateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not locate that place, try another'**
  String get placeLocateFailed;

  /// No description provided for @placeNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String placeNoResults(String query);

  /// No description provided for @mapCurrentLocFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not get your current location'**
  String get mapCurrentLocFailed;

  /// No description provided for @mapPrayerLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Prayer-times location'**
  String get mapPrayerLocationLabel;

  /// No description provided for @mapFindingName.
  ///
  /// In en, this message translates to:
  /// **'Finding the name…'**
  String get mapFindingName;

  /// No description provided for @mapPointOnMap.
  ///
  /// In en, this message translates to:
  /// **'Point on the map'**
  String get mapPointOnMap;

  /// No description provided for @mapConfirmLocation.
  ///
  /// In en, this message translates to:
  /// **'Confirm this location'**
  String get mapConfirmLocation;

  /// No description provided for @locHelpServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location service (GPS) is off'**
  String get locHelpServiceOff;

  /// No description provided for @locHelpPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission is not granted'**
  String get locHelpPermissionDenied;

  /// No description provided for @locHelpMockLocation.
  ///
  /// In en, this message translates to:
  /// **'The phone is using a mock location'**
  String get locHelpMockLocation;

  /// No description provided for @locHelpTzMismatch.
  ///
  /// In en, this message translates to:
  /// **'Location contradicts the device time zone'**
  String get locHelpTzMismatch;

  /// No description provided for @locHelpInaccurate.
  ///
  /// In en, this message translates to:
  /// **'The phone could not get an accurate fix'**
  String get locHelpInaccurate;

  /// No description provided for @locHelpIntro.
  ///
  /// In en, this message translates to:
  /// **'Try these steps in order (fixes ~95% of cases):'**
  String get locHelpIntro;

  /// No description provided for @locHelpStepCommon.
  ///
  /// In en, this message translates to:
  /// **'Make sure Location is ON from quick settings.'**
  String get locHelpStepCommon;

  /// No description provided for @locHelpStepGoogleAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Settings → Location → turn on Google Location Accuracy.'**
  String get locHelpStepGoogleAccuracy;

  /// No description provided for @locHelpStepAppPerm.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Boshra → Permissions → Location: While using + Precise location.'**
  String get locHelpStepAppPerm;

  /// No description provided for @locHelpStepBattery.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Boshra → allow unrestricted background activity.'**
  String get locHelpStepBattery;

  /// No description provided for @locHelpStepSamsungAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Settings → Location → Location services → Improve accuracy: enable Wi-Fi and Bluetooth scanning.'**
  String get locHelpStepSamsungAccuracy;

  /// No description provided for @locHelpStepPowerSaving.
  ///
  /// In en, this message translates to:
  /// **'Turn off Power saving temporarily, then tap Retry and wait ~20 s near a window.'**
  String get locHelpStepPowerSaving;

  /// No description provided for @locHelpStepMockOff.
  ///
  /// In en, this message translates to:
  /// **'If a Mock location app is enabled in Developer options, turn it off.'**
  String get locHelpStepMockOff;

  /// No description provided for @locHelpStepHuawei.
  ///
  /// In en, this message translates to:
  /// **'Enable: Settings → Location → Advanced → Improve location accuracy.'**
  String get locHelpStepHuawei;

  /// No description provided for @locHelpOpenAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Open location accuracy settings'**
  String get locHelpOpenAccuracy;

  /// No description provided for @locHelpOpenAppSettings.
  ///
  /// In en, this message translates to:
  /// **'App settings (permissions)'**
  String get locHelpOpenAppSettings;

  /// No description provided for @locHelpChooseCity.
  ///
  /// In en, this message translates to:
  /// **'Choose city manually (100% reliable)'**
  String get locHelpChooseCity;

  /// No description provided for @ayahSajdaNote.
  ///
  /// In en, this message translates to:
  /// **'This ayah is a place of prostration (sajdat al-tilawah).'**
  String get ayahSajdaNote;

  /// No description provided for @ayahPlayFromHere.
  ///
  /// In en, this message translates to:
  /// **'Play from here (follow along)'**
  String get ayahPlayFromHere;

  /// No description provided for @ayahMarkHighlightNote.
  ///
  /// In en, this message translates to:
  /// **'Bookmark · highlight · note'**
  String get ayahMarkHighlightNote;

  /// No description provided for @surahInfoFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Sorry, could not fetch information for this Surah.'**
  String get surahInfoFetchFailed;

  /// No description provided for @surahInfoServerError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while connecting to the server.'**
  String get surahInfoServerError;

  /// No description provided for @storageOf3Gb.
  ///
  /// In en, this message translates to:
  /// **'of 3 GB'**
  String get storageOf3Gb;

  /// No description provided for @prayerLocUpdatedPrecisely.
  ///
  /// In en, this message translates to:
  /// **'Location updated precisely ✓'**
  String get prayerLocUpdatedPrecisely;

  /// No description provided for @prayerLocManual.
  ///
  /// In en, this message translates to:
  /// **'Chosen manually'**
  String get prayerLocManual;

  /// No description provided for @prayerLocDefault.
  ///
  /// In en, this message translates to:
  /// **'Default location (not accurate)'**
  String get prayerLocDefault;

  /// No description provided for @prayerLocNetwork.
  ///
  /// In en, this message translates to:
  /// **'Approximate (network) — please confirm your city'**
  String get prayerLocNetwork;

  /// No description provided for @prayerLocCached.
  ///
  /// In en, this message translates to:
  /// **'Last saved location'**
  String get prayerLocCached;

  /// No description provided for @prayerLocAutoGps.
  ///
  /// In en, this message translates to:
  /// **'Automatic (GPS)'**
  String get prayerLocAutoGps;

  /// No description provided for @prayerAlertTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Alert type per prayer'**
  String get prayerAlertTypeTitle;

  /// No description provided for @prayerAlertTypeSub.
  ///
  /// In en, this message translates to:
  /// **'Full Adhan / short alert / silent — with live preview'**
  String get prayerAlertTypeSub;

  /// No description provided for @openAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openAction;

  /// No description provided for @checkNowAction.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get checkNowAction;

  /// No description provided for @willAdhanWorkSub.
  ///
  /// In en, this message translates to:
  /// **'Check permissions, battery, location and the last schedule'**
  String get willAdhanWorkSub;

  /// No description provided for @chooseYourCityAction.
  ///
  /// In en, this message translates to:
  /// **'Choose your city'**
  String get chooseYourCityAction;

  /// No description provided for @updateMyLocationAction.
  ///
  /// In en, this message translates to:
  /// **'Update my location'**
  String get updateMyLocationAction;

  /// No description provided for @showOnMapAction.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get showOnMapAction;

  /// No description provided for @changeCityAction.
  ///
  /// In en, this message translates to:
  /// **'Change city'**
  String get changeCityAction;

  /// No description provided for @wrongLocationAction.
  ///
  /// In en, this message translates to:
  /// **'Wrong location?'**
  String get wrongLocationAction;

  /// No description provided for @fridayRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Friday reminders'**
  String get fridayRemindersTitle;

  /// No description provided for @fridayRemindersSub.
  ///
  /// In en, this message translates to:
  /// **'5 alerts: blessings upon the Prophet ﷺ and Surat Al-Kahf (Thursday night → Asr)'**
  String get fridayRemindersSub;

  /// No description provided for @fridayRemindersTimes.
  ///
  /// In en, this message translates to:
  /// **'Thu after Isha · before Fajr · sunrise · after Dhuhr · after Asr'**
  String get fridayRemindersTimes;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About Boshra'**
  String get aboutTitle;

  /// No description provided for @aboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Your Daily Islamic Companion • 100% Free & Ad-Free'**
  String get aboutTagline;

  /// No description provided for @aboutMissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Mission'**
  String get aboutMissionTitle;

  /// No description provided for @aboutMissionBody.
  ///
  /// In en, this message translates to:
  /// **'Boshra was crafted to be your peaceful spiritual sanctuary; combining accurate prayer times and Adhan, Quran reading and contemplation, prayer habit tracking through your prayer garden and Bushra bird, alongside Islamic knowledge with the Sahaba quiz and the 99 Names of Allah — all in an ad-free, distraction-free environment.'**
  String get aboutMissionBody;

  /// No description provided for @aboutCoreFeatures.
  ///
  /// In en, this message translates to:
  /// **'Core Features'**
  String get aboutCoreFeatures;

  /// No description provided for @aboutFeatQuranTitle.
  ///
  /// In en, this message translates to:
  /// **'The Holy Quran & Tafsir'**
  String get aboutFeatQuranTitle;

  /// No description provided for @aboutFeatQuranSub.
  ///
  /// In en, this message translates to:
  /// **'Uthmanic script, easy Tafsir, Surah index, and personalized Khatma plans.'**
  String get aboutFeatQuranSub;

  /// No description provided for @aboutFeatAudioTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran Audio & Offline Downloads'**
  String get aboutFeatAudioTitle;

  /// No description provided for @aboutFeatAudioSub.
  ///
  /// In en, this message translates to:
  /// **'Soulful recitations by renowned reciters with complete offline Surah downloads.'**
  String get aboutFeatAudioSub;

  /// No description provided for @aboutFeatPrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Accurate Prayer Times & Adhan'**
  String get aboutFeatPrayerTitle;

  /// No description provided for @aboutFeatPrayerSub.
  ///
  /// In en, this message translates to:
  /// **'Precise calculation, 9 iconic Muadhin voices, dismissible Adhan banner, and pre-prayer alerts.'**
  String get aboutFeatPrayerSub;

  /// No description provided for @aboutFeatBirdTitle.
  ///
  /// In en, this message translates to:
  /// **'Bushra Companion Bird'**
  String get aboutFeatBirdTitle;

  /// No description provided for @aboutFeatBirdSub.
  ///
  /// In en, this message translates to:
  /// **'An interactive companion that shares your prayers, visits the mosque, and brings prophetic gifts.'**
  String get aboutFeatBirdSub;

  /// No description provided for @aboutFeatGardenTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Garden & Streaks'**
  String get aboutFeatGardenTitle;

  /// No description provided for @aboutFeatGardenSub.
  ///
  /// In en, this message translates to:
  /// **'A growing spiritual garden with species per prayer, flourishing with your daily streak.'**
  String get aboutFeatGardenSub;

  /// No description provided for @aboutFeatQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Sahaba Quiz (365 Days)'**
  String get aboutFeatQuizTitle;

  /// No description provided for @aboutFeatQuizSub.
  ///
  /// In en, this message translates to:
  /// **'A daily question from the Seerah with difficulty levels, points, and honorary medals.'**
  String get aboutFeatQuizSub;

  /// No description provided for @aboutFeatNamesTitle.
  ///
  /// In en, this message translates to:
  /// **'99 Names of Allah'**
  String get aboutFeatNamesTitle;

  /// No description provided for @aboutFeatNamesSub.
  ///
  /// In en, this message translates to:
  /// **'Explore meanings, explanations, and spiritual reflections of the 99 Divine Names.'**
  String get aboutFeatNamesSub;

  /// No description provided for @aboutFeatChestTitle.
  ///
  /// In en, this message translates to:
  /// **'Friday Chest & Weekly Treasures'**
  String get aboutFeatChestTitle;

  /// No description provided for @aboutFeatChestSub.
  ///
  /// In en, this message translates to:
  /// **'Weekly Friday gifts, prophetic Sunnahs, and spiritual reminders for Jumu‘ah.'**
  String get aboutFeatChestSub;

  /// No description provided for @aboutFeatTasbihTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Tasbih & Azkar'**
  String get aboutFeatTasbihTitle;

  /// No description provided for @aboutFeatTasbihSub.
  ///
  /// In en, this message translates to:
  /// **'Morning/evening Azkar, Fortress of the Muslim, with haptic-enabled digital tasbih.'**
  String get aboutFeatTasbihSub;

  /// No description provided for @aboutFeatQiblaTitle.
  ///
  /// In en, this message translates to:
  /// **'Precise Qibla Compass'**
  String get aboutFeatQiblaTitle;

  /// No description provided for @aboutFeatQiblaSub.
  ///
  /// In en, this message translates to:
  /// **'Real-time compass pointing accurately towards the Holy Kaaba.'**
  String get aboutFeatQiblaSub;

  /// No description provided for @aboutFeatRadioTitle.
  ///
  /// In en, this message translates to:
  /// **'165+ Live Islamic Radios'**
  String get aboutFeatRadioTitle;

  /// No description provided for @aboutFeatRadioSub.
  ///
  /// In en, this message translates to:
  /// **'24/7 streaming for international Quran stations, Tafsir, and Islamic relays.'**
  String get aboutFeatRadioSub;

  /// No description provided for @aboutFeatBattlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Interactive Battle Simulators'**
  String get aboutFeatBattlesTitle;

  /// No description provided for @aboutFeatBattlesSub.
  ///
  /// In en, this message translates to:
  /// **'Interactive animated canvas and strategic historical recap of early Islamic battles.'**
  String get aboutFeatBattlesSub;

  /// No description provided for @aboutFeatThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Living Sky Theme'**
  String get aboutFeatThemeTitle;

  /// No description provided for @aboutFeatThemeSub.
  ///
  /// In en, this message translates to:
  /// **'Dynamic aesthetic that breathes with real-time solar phases and sky ambiance.'**
  String get aboutFeatThemeSub;

  /// No description provided for @aboutConnectSection.
  ///
  /// In en, this message translates to:
  /// **'Connect & Support'**
  String get aboutConnectSection;

  /// No description provided for @aboutRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate Boshra on Google Play'**
  String get aboutRateTitle;

  /// No description provided for @aboutRateSub.
  ///
  /// In en, this message translates to:
  /// **'Your 5-star review helps more Muslims discover Boshra'**
  String get aboutRateSub;

  /// No description provided for @aboutShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share Boshra with Loved Ones'**
  String get aboutShareTitle;

  /// No description provided for @aboutShareSub.
  ///
  /// In en, this message translates to:
  /// **'Share the reward by spreading the app to family and friends'**
  String get aboutShareSub;

  /// No description provided for @aboutShareMessage.
  ///
  /// In en, this message translates to:
  /// **'Boshra: Your daily Islamic companion with Quran, Adhan, Azkar, and habit tracking — 100% free and ad-free:\nhttps://play.google.com/store/apps/details?id=com.app.boshra'**
  String get aboutShareMessage;

  /// No description provided for @aboutWhatsappTitle.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp Support'**
  String get aboutWhatsappTitle;

  /// No description provided for @aboutWhatsappSub.
  ///
  /// In en, this message translates to:
  /// **'Suggest new features or report any feedback directly'**
  String get aboutWhatsappSub;

  /// No description provided for @aboutEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Email the Developer'**
  String get aboutEmailTitle;

  /// No description provided for @aboutLicensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get aboutLicensesTitle;

  /// No description provided for @aboutLicensesSub.
  ///
  /// In en, this message translates to:
  /// **'Third-party open-source libraries that make Boshra possible'**
  String get aboutLicensesSub;

  /// No description provided for @aboutLegalese.
  ///
  /// In en, this message translates to:
  /// **'Boshra is a free waqf for the sake of Allah • Dedicated to the Ummah'**
  String get aboutLegalese;

  /// No description provided for @aboutDevelopedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed By'**
  String get aboutDevelopedBy;

  /// No description provided for @aboutDeveloperName.
  ///
  /// In en, this message translates to:
  /// **'Eng. Mahmoud Ashraf'**
  String get aboutDeveloperName;

  /// No description provided for @aboutDedicationBadge.
  ///
  /// In en, this message translates to:
  /// **'Sadaqah Jariyah • In Loving Memory'**
  String get aboutDedicationBadge;

  /// No description provided for @aboutDedicationPerson.
  ///
  /// In en, this message translates to:
  /// **'Please pray for the mercy and forgiveness of the late:\nBoshra Mohamed'**
  String get aboutDedicationPerson;

  /// No description provided for @aboutDedicationDua.
  ///
  /// In en, this message translates to:
  /// **'“May Allah grant her His vast mercy and forgiveness, illuminate her resting place, and admit her into the Highest Paradise (Al-Firdaws) without reckoning.”'**
  String get aboutDedicationDua;

  /// No description provided for @aboutClosingDua.
  ///
  /// In en, this message translates to:
  /// **'“O Allah, make this work purely for Your Noble Face, and an ongoing charity on behalf of myself, my parents, and everyone who contributed to its development and spread.”'**
  String get aboutClosingDua;

  /// No description provided for @aboutVersionLine.
  ///
  /// In en, this message translates to:
  /// **'Version {version} (Build {build})'**
  String aboutVersionLine(String build, String version);

  /// No description provided for @aboutFooterLove.
  ///
  /// In en, this message translates to:
  /// **'Crafted with devotion for the Ummah 🤍'**
  String get aboutFooterLove;

  /// No description provided for @privacyPermsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions & Why They Are Needed'**
  String get privacyPermsSectionTitle;

  /// No description provided for @privacyPermsSectionSub.
  ///
  /// In en, this message translates to:
  /// **'We only request permissions essential for accurate religious features:'**
  String get privacyPermsSectionSub;

  /// No description provided for @privacyPermLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Access (Optional)'**
  String get privacyPermLocationTitle;

  /// No description provided for @privacyPermLocationReason.
  ///
  /// In en, this message translates to:
  /// **'Optional — used to compute accurate prayer times, Qibla direction (locally), and nearby mosques. When online, coordinates are sent only to the specific external service needed (AlAdhan, Open-Meteo, and Google Maps/Places or OpenStreetMap only when opening the map or nearest mosque). You can deny permission and pick any city manually.'**
  String get privacyPermLocationReason;

  /// No description provided for @privacyPermLocationStatus.
  ///
  /// In en, this message translates to:
  /// **'Optional • Manual City Supported'**
  String get privacyPermLocationStatus;

  /// No description provided for @privacyPermNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Permission'**
  String get privacyPermNotifTitle;

  /// No description provided for @privacyPermNotifReason.
  ///
  /// In en, this message translates to:
  /// **'To sound the Adhan at prayer times, pre-prayer alerts, daily morning/evening Azkar, and a notice when a letter from Boshra\'s Post arrives (if enabled).'**
  String get privacyPermNotifReason;

  /// No description provided for @privacyPermNotifStatus.
  ///
  /// In en, this message translates to:
  /// **'Adhan Alerts'**
  String get privacyPermNotifStatus;

  /// No description provided for @privacyPermAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Exact Alarm Permission'**
  String get privacyPermAlarmTitle;

  /// No description provided for @privacyPermAlarmReason.
  ///
  /// In en, this message translates to:
  /// **'Required on Android to trigger the Adhan on the exact second, even when the device is asleep.'**
  String get privacyPermAlarmReason;

  /// No description provided for @privacyPermAlarmStatus.
  ///
  /// In en, this message translates to:
  /// **'Exact Timing'**
  String get privacyPermAlarmStatus;

  /// No description provided for @privacyPermStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage Access'**
  String get privacyPermStorageTitle;

  /// No description provided for @privacyPermStorageReason.
  ///
  /// In en, this message translates to:
  /// **'To save downloaded Quran recitations for offline spiritual listening without internet.'**
  String get privacyPermStorageReason;

  /// No description provided for @privacyPermStorageStatus.
  ///
  /// In en, this message translates to:
  /// **'Offline Audio'**
  String get privacyPermStorageStatus;

  /// No description provided for @privacyPermMicTitle.
  ///
  /// In en, this message translates to:
  /// **'Microphone & Voice Search'**
  String get privacyPermMicTitle;

  /// No description provided for @privacyPermMicReason.
  ///
  /// In en, this message translates to:
  /// **'Used optionally only when you tap voice search to search within Quran verses. Your voice is never recorded, stored, or sent to our servers.'**
  String get privacyPermMicReason;

  /// No description provided for @privacyPermMicStatus.
  ///
  /// In en, this message translates to:
  /// **'Optional • Search Only'**
  String get privacyPermMicStatus;

  /// No description provided for @privacyPermBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery Saver Exclusion'**
  String get privacyPermBatteryTitle;

  /// No description provided for @privacyPermBatteryReason.
  ///
  /// In en, this message translates to:
  /// **'Prevents Android power management from killing or delaying background Adhan alarms.'**
  String get privacyPermBatteryReason;

  /// No description provided for @privacyPermBatteryStatus.
  ///
  /// In en, this message translates to:
  /// **'Background Keep-alive'**
  String get privacyPermBatteryStatus;

  /// No description provided for @privacyGuaranteesTitle.
  ///
  /// In en, this message translates to:
  /// **'Data & Privacy Guarantees'**
  String get privacyGuaranteesTitle;

  /// No description provided for @privacyGuaranteesSub.
  ///
  /// In en, this message translates to:
  /// **'Principles we never compromise on:'**
  String get privacyGuaranteesSub;

  /// No description provided for @privacyGuarLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Data Stays on Your Device'**
  String get privacyGuarLocalTitle;

  /// No description provided for @privacyGuarLocalDesc.
  ///
  /// In en, this message translates to:
  /// **'Your prayers, garden progress, sahaba quiz points, khatma plans, and tasbih counts are stored strictly on your local device. The only exception is the optional Boshra\'s Post, explained below.'**
  String get privacyGuarLocalDesc;

  /// No description provided for @privacyGuarNoAdsTitle.
  ///
  /// In en, this message translates to:
  /// **'100% Non-Commercial & Ad-Free'**
  String get privacyGuarNoAdsTitle;

  /// No description provided for @privacyGuarNoAdsDesc.
  ///
  /// In en, this message translates to:
  /// **'No advertising networks, no commercial tracking SDKs, and zero monetization. A pure waqf for the sake of Allah.'**
  String get privacyGuarNoAdsDesc;

  /// No description provided for @privacyGuarRadioTitle.
  ///
  /// In en, this message translates to:
  /// **'Public & Authorized Relays'**
  String get privacyGuarRadioTitle;

  /// No description provided for @privacyGuarRadioDesc.
  ///
  /// In en, this message translates to:
  /// **'Live Islamic radios and Quran audio are streamed directly from trusted, publicly available Islamic relays.'**
  String get privacyGuarRadioDesc;

  /// No description provided for @privacyGuarExternalTitle.
  ///
  /// In en, this message translates to:
  /// **'External Services & GPS vs. IP'**
  String get privacyGuarExternalTitle;

  /// No description provided for @privacyGuarExternalDesc.
  ///
  /// In en, this message translates to:
  /// **'Boshra does not run a server that stores your location. When needed, coordinates are sent directly to AlAdhan (prayer times), Open-Meteo (weather & timezone), and Google Maps/Places or OpenStreetMap (only when opening the map or nearest mosque). If GPS is denied, an approximate city lookup may use IP only. Zakat metal & currency rates are fetched from public APIs only when opened.'**
  String get privacyGuarExternalDesc;

  /// No description provided for @privacyZeroServerTitle.
  ///
  /// In en, this message translates to:
  /// **'Zero Server Contact Before Consent'**
  String get privacyZeroServerTitle;

  /// No description provided for @privacyZeroServerDesc.
  ///
  /// In en, this message translates to:
  /// **'Firebase, anonymous sign-in, and push notification tokens are never initialized or sent unless you explicitly opt in to Boshra\'s Post.'**
  String get privacyZeroServerDesc;

  /// No description provided for @privacyManageTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Permissions'**
  String get privacyManageTitle;

  /// No description provided for @privacyOpenAppPermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Open App Permission Settings'**
  String get privacyOpenAppPermsTitle;

  /// No description provided for @privacyOpenAppPermsSub.
  ///
  /// In en, this message translates to:
  /// **'Modify location, microphone, storage, and notification permissions in system settings'**
  String get privacyOpenAppPermsSub;

  /// No description provided for @privacySystemNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'System Notification Settings'**
  String get privacySystemNotifTitle;

  /// No description provided for @privacySystemNotifSub.
  ///
  /// In en, this message translates to:
  /// **'Configure notification channels, Adhan sounds, and lock-screen banners'**
  String get privacySystemNotifSub;

  /// No description provided for @privacyReadTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Read Full Terms & Conditions'**
  String get privacyReadTermsTitle;

  /// No description provided for @privacyReadTermsSub.
  ///
  /// In en, this message translates to:
  /// **'Official usage guidelines and religious content terms'**
  String get privacyReadTermsSub;

  /// No description provided for @privacyFooterNote.
  ///
  /// In en, this message translates to:
  /// **'We value your privacy and security as we value our own. May Allah accept our collective good deeds.'**
  String get privacyFooterNote;

  /// No description provided for @tasbihTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart tasbih'**
  String get tasbihTitle;

  /// No description provided for @tasbihGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Mashaa Allah! Daily goal of {goal} reached 🎯'**
  String tasbihGoalReached(String goal);

  /// No description provided for @tasbihNewBadge.
  ///
  /// In en, this message translates to:
  /// **'New badge'**
  String get tasbihNewBadge;

  /// No description provided for @tasbihYourGift.
  ///
  /// In en, this message translates to:
  /// **'Your gift'**
  String get tasbihYourGift;

  /// No description provided for @tasbihMayAllahAccept.
  ///
  /// In en, this message translates to:
  /// **'May Allah accept it 🤍'**
  String get tasbihMayAllahAccept;

  /// No description provided for @tasbihSeqComplete.
  ///
  /// In en, this message translates to:
  /// **'Set complete — may Allah accept it.\nTo make it 100: “La ilaha illallah wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay’in qadir”'**
  String get tasbihSeqComplete;

  /// No description provided for @tasbihNextLabel.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tasbihNextLabel;

  /// No description provided for @tasbihRestartTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart the count from zero?'**
  String get tasbihRestartTitle;

  /// No description provided for @tasbihRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Your all-time total stays in the statistics.'**
  String get tasbihRestartBody;

  /// No description provided for @tasbihRestartAction.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get tasbihRestartAction;

  /// No description provided for @tasbihSeqFixedToast.
  ///
  /// In en, this message translates to:
  /// **'The round size is fixed during the after-prayer set'**
  String get tasbihSeqFixedToast;

  /// No description provided for @tasbihEyesFreeToast.
  ///
  /// In en, this message translates to:
  /// **'Eyes-free mode — tap anywhere'**
  String get tasbihEyesFreeToast;

  /// No description provided for @tasbihEyesFreeTip.
  ///
  /// In en, this message translates to:
  /// **'Eyes-free mode'**
  String get tasbihEyesFreeTip;

  /// No description provided for @tasbihStatsTip.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get tasbihStatsTip;

  /// No description provided for @tasbihSugFriday.
  ///
  /// In en, this message translates to:
  /// **'It’s Friday — send many blessings upon the Prophet ﷺ'**
  String get tasbihSugFriday;

  /// No description provided for @tasbihSugMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning set: Subhan Allah wa bihamdih ×100'**
  String get tasbihSugMorning;

  /// No description provided for @tasbihSugEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening set: Subhan Allah wa bihamdih ×100'**
  String get tasbihSugEvening;

  /// No description provided for @tasbihSugNight.
  ///
  /// In en, this message translates to:
  /// **'Close your day with istighfar'**
  String get tasbihSugNight;

  /// No description provided for @tasbihSugTahlil.
  ///
  /// In en, this message translates to:
  /// **'The best dhikr: La ilaha illallah'**
  String get tasbihSugTahlil;

  /// No description provided for @tasbihEndSetTip.
  ///
  /// In en, this message translates to:
  /// **'End the set'**
  String get tasbihEndSetTip;

  /// No description provided for @tasbihGoalRaised.
  ///
  /// In en, this message translates to:
  /// **'Daily goal raised to {goal} 💪'**
  String tasbihGoalRaised(String goal);

  /// No description provided for @tasbihRoundsDoneCount.
  ///
  /// In en, this message translates to:
  /// **'{count} rounds done'**
  String tasbihRoundsDoneCount(String count);

  /// No description provided for @tasbihUndoTip.
  ///
  /// In en, this message translates to:
  /// **'Undo one bead'**
  String get tasbihUndoTip;

  /// No description provided for @tasbihRoundPill.
  ///
  /// In en, this message translates to:
  /// **'Round: {count}'**
  String tasbihRoundPill(String count);

  /// No description provided for @tasbihOpenCount.
  ///
  /// In en, this message translates to:
  /// **'Open count'**
  String get tasbihOpenCount;

  /// No description provided for @tasbihResetTip.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get tasbihResetTip;

  /// No description provided for @tasbihGestureHint.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere · or swipe up like pulling a bead'**
  String get tasbihGestureHint;

  /// No description provided for @tasbihExitTip.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get tasbihExitTip;

  /// No description provided for @tasbihTodayWord.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get tasbihTodayWord;

  /// No description provided for @tasbihMyOwnDhikr.
  ///
  /// In en, this message translates to:
  /// **'My own dhikr'**
  String get tasbihMyOwnDhikr;

  /// No description provided for @tasbihTypeDhikrHint.
  ///
  /// In en, this message translates to:
  /// **'Type your dhikr or dua'**
  String get tasbihTypeDhikrHint;

  /// No description provided for @addAction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addAction;

  /// No description provided for @tasbihCustomCountTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom count'**
  String get tasbihCustomCountTitle;

  /// No description provided for @tasbihCustomCountHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 700'**
  String get tasbihCustomCountHint;

  /// No description provided for @doneAction.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneAction;

  /// No description provided for @tasbihChooseDhikr.
  ///
  /// In en, this message translates to:
  /// **'Choose your dhikr'**
  String get tasbihChooseDhikr;

  /// No description provided for @tasbihAfterPrayerSet.
  ///
  /// In en, this message translates to:
  /// **'After-prayer set'**
  String get tasbihAfterPrayerSet;

  /// No description provided for @tasbihTodayAndAllTime.
  ///
  /// In en, this message translates to:
  /// **'Today {today} · All-time {total}'**
  String tasbihTodayAndAllTime(String today, String total);

  /// No description provided for @tasbihDeleteDhikrTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this dhikr?'**
  String get tasbihDeleteDhikrTitle;

  /// No description provided for @tasbihRoundSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Round size'**
  String get tasbihRoundSizeTitle;

  /// No description provided for @tasbihOpenInfinity.
  ///
  /// In en, this message translates to:
  /// **'Open ∞'**
  String get tasbihOpenInfinity;

  /// No description provided for @tasbihCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get tasbihCustomLabel;

  /// No description provided for @tasbihSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasbih settings'**
  String get tasbihSettingsTitle;

  /// No description provided for @tasbihHapticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Haptics on every bead'**
  String get tasbihHapticsLabel;

  /// No description provided for @tasbihHapticOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get tasbihHapticOff;

  /// No description provided for @tasbihHapticSoft.
  ///
  /// In en, this message translates to:
  /// **'Soft'**
  String get tasbihHapticSoft;

  /// No description provided for @tasbihHapticStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get tasbihHapticStrong;

  /// No description provided for @tasbihClickSound.
  ///
  /// In en, this message translates to:
  /// **'Soft click sound'**
  String get tasbihClickSound;

  /// No description provided for @tasbihDailyGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get tasbihDailyGoalLabel;

  /// No description provided for @tasbihBeadMaterialLabel.
  ///
  /// In en, this message translates to:
  /// **'Bead material — unlocked by goals & badges'**
  String get tasbihBeadMaterialLabel;

  /// No description provided for @tasbihNewTag.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get tasbihNewTag;

  /// No description provided for @tasbihBadgeEarned.
  ///
  /// In en, this message translates to:
  /// **'Congratulations — badge earned ✓'**
  String get tasbihBadgeEarned;

  /// No description provided for @tasbihBadgeGiftsTitle.
  ///
  /// In en, this message translates to:
  /// **'Gifts of this badge'**
  String get tasbihBadgeGiftsTitle;

  /// No description provided for @tasbihUseItAction.
  ///
  /// In en, this message translates to:
  /// **'Use it'**
  String get tasbihUseItAction;

  /// No description provided for @tasbihStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasbih statistics'**
  String get tasbihStatsTitle;

  /// No description provided for @tasbihLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get tasbihLast7Days;

  /// No description provided for @tasbihLast12Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 12 weeks'**
  String get tasbihLast12Weeks;

  /// No description provided for @tasbihByDhikr.
  ///
  /// In en, this message translates to:
  /// **'By dhikr'**
  String get tasbihByDhikr;

  /// No description provided for @tasbihYourBadges.
  ///
  /// In en, this message translates to:
  /// **'Your badges'**
  String get tasbihYourBadges;

  /// No description provided for @tasbihAllTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your all-time tasbih'**
  String get tasbihAllTimeTitle;

  /// No description provided for @tasbihTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get tasbihTitlePrefix;

  /// No description provided for @tasbihAllMilestonesPassed.
  ///
  /// In en, this message translates to:
  /// **'You passed every milestone — may Allah bless you 🤍'**
  String get tasbihAllMilestonesPassed;

  /// No description provided for @tasbihToReachNext.
  ///
  /// In en, this message translates to:
  /// **'{left} to reach {target}'**
  String tasbihToReachNext(String left, String target);

  /// No description provided for @tasbihThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get tasbihThisWeek;

  /// No description provided for @tasbihDayStreak.
  ///
  /// In en, this message translates to:
  /// **'Day streak'**
  String get tasbihDayStreak;

  /// No description provided for @tasbihBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get tasbihBestStreak;

  /// No description provided for @tasbihRoundsLabel.
  ///
  /// In en, this message translates to:
  /// **'Rounds done'**
  String get tasbihRoundsLabel;

  /// No description provided for @tasbihBestDay.
  ///
  /// In en, this message translates to:
  /// **'Best day'**
  String get tasbihBestDay;

  /// No description provided for @tasbihGoalsReached.
  ///
  /// In en, this message translates to:
  /// **'Goals reached'**
  String get tasbihGoalsReached;

  /// No description provided for @tasbihSalawatLabel.
  ///
  /// In en, this message translates to:
  /// **'Salawat'**
  String get tasbihSalawatLabel;

  /// No description provided for @tasbihBadgesLabel.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get tasbihBadgesLabel;

  /// No description provided for @tasbihLessLabel.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get tasbihLessLabel;

  /// No description provided for @tasbihMoreLabel.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tasbihMoreLabel;

  /// No description provided for @tasbihEmptyStats.
  ///
  /// In en, this message translates to:
  /// **'Count your first tasbih and every dhikr will show up here 🌱'**
  String get tasbihEmptyStats;

  /// No description provided for @tasbihOtherAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Other adhkar'**
  String get tasbihOtherAdhkar;

  /// No description provided for @tasbihNextReward.
  ///
  /// In en, this message translates to:
  /// **'Your next reward'**
  String get tasbihNextReward;

  /// No description provided for @tasbihLeftWord.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get tasbihLeftWord;

  /// No description provided for @tasbihShareCardTitle.
  ///
  /// In en, this message translates to:
  /// **'My tasbih on Boshra'**
  String get tasbihShareCardTitle;

  /// No description provided for @tasbihShareTodaySub.
  ///
  /// In en, this message translates to:
  /// **'tasbih today'**
  String get tasbihShareTodaySub;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @settingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsLabel;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @shareAchievementTip.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareAchievementTip;

  /// No description provided for @loadingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loadingEllipsis;

  /// No description provided for @stopAction.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopAction;

  /// No description provided for @readerFollowAlongTip.
  ///
  /// In en, this message translates to:
  /// **'Follow along'**
  String get readerFollowAlongTip;

  /// No description provided for @readerRepeatTip.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get readerRepeatTip;

  /// No description provided for @readerRepeatEachAyah.
  ///
  /// In en, this message translates to:
  /// **'Repeat each ayah'**
  String get readerRepeatEachAyah;

  /// No description provided for @readerRepeatEachSub.
  ///
  /// In en, this message translates to:
  /// **'Great for memorising and reviewing.'**
  String get readerRepeatEachSub;

  /// No description provided for @readerRepeatOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get readerRepeatOff;

  /// No description provided for @readerRepeatEndless.
  ///
  /// In en, this message translates to:
  /// **'Endless ∞'**
  String get readerRepeatEndless;

  /// No description provided for @readerLoopSurah.
  ///
  /// In en, this message translates to:
  /// **'Loop the surah'**
  String get readerLoopSurah;

  /// No description provided for @readerAutoNextSurah.
  ///
  /// In en, this message translates to:
  /// **'Continue to the next surah'**
  String get readerAutoNextSurah;

  /// No description provided for @readerSleepChip.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get readerSleepChip;

  /// No description provided for @readerEndOfSurah.
  ///
  /// In en, this message translates to:
  /// **'End of surah'**
  String get readerEndOfSurah;

  /// No description provided for @readerAtEndOfSurah.
  ///
  /// In en, this message translates to:
  /// **'At the end of the surah'**
  String get readerAtEndOfSurah;

  /// No description provided for @readerBgLabel.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get readerBgLabel;

  /// No description provided for @readerThemeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get readerThemeAuto;

  /// No description provided for @readerThemePaper.
  ///
  /// In en, this message translates to:
  /// **'Warm paper'**
  String get readerThemePaper;

  /// No description provided for @readerThemeWarmNight.
  ///
  /// In en, this message translates to:
  /// **'Warm night'**
  String get readerThemeWarmNight;

  /// No description provided for @readerThemeBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get readerThemeBlack;

  /// No description provided for @readerThemeSky.
  ///
  /// In en, this message translates to:
  /// **'Follow the sky'**
  String get readerThemeSky;

  /// No description provided for @readerThemeSkyHint.
  ///
  /// In en, this message translates to:
  /// **'Switches to a warm night page after Maghrib until Fajr, based on your location.'**
  String get readerThemeSkyHint;

  /// No description provided for @readerFontLabel.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get readerFontLabel;

  /// No description provided for @readerFontSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get readerFontSizeLabel;

  /// No description provided for @readerLineSpacingLabel.
  ///
  /// In en, this message translates to:
  /// **'Line spacing'**
  String get readerLineSpacingLabel;

  /// No description provided for @readerTajweedTitle.
  ///
  /// In en, this message translates to:
  /// **'Tajweed colours'**
  String get readerTajweedTitle;

  /// No description provided for @readerTajweedSub.
  ///
  /// In en, this message translates to:
  /// **'Colours come from a vetted tajweed text.'**
  String get readerTajweedSub;

  /// No description provided for @readerTajweedMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Tajweed data not installed'**
  String get readerTajweedMissingTitle;

  /// No description provided for @readerTajweedMissingBody.
  ///
  /// In en, this message translates to:
  /// **'Tajweed colour data is not bundled yet; rules are never guessed automatically to preserve accuracy.'**
  String get readerTajweedMissingBody;

  /// No description provided for @readerAutoScrollTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-scroll'**
  String get readerAutoScrollTitle;

  /// No description provided for @readerFocusModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus mode'**
  String get readerFocusModeTitle;

  /// No description provided for @readerFocusModeSub.
  ///
  /// In en, this message translates to:
  /// **'Hides the top and bottom bars. Tap the eye button to return.'**
  String get readerFocusModeSub;

  /// No description provided for @okAction.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okAction;

  /// No description provided for @marksScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'My marks'**
  String get marksScreenTitle;

  /// No description provided for @marksNewCollection.
  ///
  /// In en, this message translates to:
  /// **'New collection'**
  String get marksNewCollection;

  /// No description provided for @marksCollectionNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get marksCollectionNameHint;

  /// No description provided for @marksCollectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get marksCollectionLabel;

  /// No description provided for @marksHighlightColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Highlight colour'**
  String get marksHighlightColorLabel;

  /// No description provided for @marksNoteOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get marksNoteOptionalLabel;

  /// No description provided for @marksDeleteCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete collection?'**
  String get marksDeleteCollectionTitle;

  /// No description provided for @marksDeleteCollectionBody.
  ///
  /// In en, this message translates to:
  /// **'Its marks will move to “Bookmarks”.'**
  String get marksDeleteCollectionBody;

  /// No description provided for @marksEmptyScreenHint.
  ///
  /// In en, this message translates to:
  /// **'No marks yet.\nTap any ayah while reading, then “Bookmark · highlight · note”.'**
  String get marksEmptyScreenHint;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @marksListenAndFollow.
  ///
  /// In en, this message translates to:
  /// **'Listen & follow'**
  String get marksListenAndFollow;

  /// No description provided for @moodAyahTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah for your mood'**
  String get moodAyahTitle;

  /// No description provided for @moodHowDoYouFeel.
  ///
  /// In en, this message translates to:
  /// **'How do you feel right now?'**
  String get moodHowDoYouFeel;

  /// No description provided for @moodChooseSub.
  ///
  /// In en, this message translates to:
  /// **'Choose, and we’ll show ayahs that meet you there.'**
  String get moodChooseSub;

  /// No description provided for @moodWriteGratitude.
  ///
  /// In en, this message translates to:
  /// **'Write today’s gratitude'**
  String get moodWriteGratitude;

  /// No description provided for @moodShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get moodShuffle;

  /// No description provided for @moodAudioError.
  ///
  /// In en, this message translates to:
  /// **'Could not play audio'**
  String get moodAudioError;

  /// No description provided for @readingStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'My statistics'**
  String get readingStatsTitle;

  /// No description provided for @readingStatsTodayTime.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get readingStatsTodayTime;

  /// No description provided for @readingStatsAyahsRead.
  ///
  /// In en, this message translates to:
  /// **'Ayahs read/heard'**
  String get readingStatsAyahsRead;

  /// No description provided for @readingStatsCalendar.
  ///
  /// In en, this message translates to:
  /// **'Reading calendar'**
  String get readingStatsCalendar;

  /// No description provided for @readingStatsYourYear.
  ///
  /// In en, this message translates to:
  /// **'Your {year} with the Quran'**
  String readingStatsYourYear(String year);

  /// No description provided for @readingStatsShareSummary.
  ///
  /// In en, this message translates to:
  /// **'Share your summary'**
  String get readingStatsShareSummary;

  /// No description provided for @readingStatsShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Sharing failed'**
  String get readingStatsShareFailed;

  /// No description provided for @readingStatsMyYear.
  ///
  /// In en, this message translates to:
  /// **'My {year} with the Quran'**
  String readingStatsMyYear(String year);

  /// No description provided for @readingStatsWithQuran.
  ///
  /// In en, this message translates to:
  /// **'with the Quran'**
  String get readingStatsWithQuran;

  /// No description provided for @readingStatsAyahsWord.
  ///
  /// In en, this message translates to:
  /// **'ayahs'**
  String get readingStatsAyahsWord;

  /// No description provided for @readingStatsActiveDays.
  ///
  /// In en, this message translates to:
  /// **'active days'**
  String get readingStatsActiveDays;

  /// No description provided for @readingStatsMostVisited.
  ///
  /// In en, this message translates to:
  /// **'Most visited surah'**
  String get readingStatsMostVisited;

  /// No description provided for @readingStatsCompletedKhatmas.
  ///
  /// In en, this message translates to:
  /// **'Completed khatmas: {count}'**
  String readingStatsCompletedKhatmas(String count);

  /// No description provided for @khatmaPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Khatma plan'**
  String get khatmaPlanTitle;

  /// No description provided for @khatmaSetupHeadline.
  ///
  /// In en, this message translates to:
  /// **'Start a khatma that fits you'**
  String get khatmaSetupHeadline;

  /// No description provided for @khatmaSetupSub.
  ///
  /// In en, this message translates to:
  /// **'We spread the Mushaf (604 pages) over the days and track your progress as you read.'**
  String get khatmaSetupSub;

  /// No description provided for @khatmaPreset30Days.
  ///
  /// In en, this message translates to:
  /// **'30-day khatma'**
  String get khatmaPreset30Days;

  /// No description provided for @khatmaPresetRamadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan khatma'**
  String get khatmaPresetRamadan;

  /// No description provided for @khatmaPreset3Months.
  ///
  /// In en, this message translates to:
  /// **'3-month khatma'**
  String get khatmaPreset3Months;

  /// No description provided for @khatmaPresetCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom length'**
  String get khatmaPresetCustom;

  /// No description provided for @khatmaDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String khatmaDaysCount(String days);

  /// No description provided for @khatmaDailyWirdApprox.
  ///
  /// In en, this message translates to:
  /// **'Your daily wird ≈ {pages} pages'**
  String khatmaDailyWirdApprox(String pages);

  /// No description provided for @khatmaStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get khatmaStartDate;

  /// No description provided for @khatmaStartFromLast.
  ///
  /// In en, this message translates to:
  /// **'Start from where I stopped'**
  String get khatmaStartFromLast;

  /// No description provided for @khatmaStartFromLastSub.
  ///
  /// In en, this message translates to:
  /// **'Otherwise we start from the beginning.'**
  String get khatmaStartFromLastSub;

  /// No description provided for @khatmaRemindAfterFajr.
  ///
  /// In en, this message translates to:
  /// **'Remind me after Fajr'**
  String get khatmaRemindAfterFajr;

  /// No description provided for @khatmaAfterFajrBy.
  ///
  /// In en, this message translates to:
  /// **'After Fajr by'**
  String get khatmaAfterFajrBy;

  /// No description provided for @khatmaStartBtn.
  ///
  /// In en, this message translates to:
  /// **'Start khatma'**
  String get khatmaStartBtn;

  /// No description provided for @khatmaAheadBy.
  ///
  /// In en, this message translates to:
  /// **'Ahead of plan by {pages} pages'**
  String khatmaAheadBy(String pages);

  /// No description provided for @khatmaBehindBy.
  ///
  /// In en, this message translates to:
  /// **'Behind by {pages} pages'**
  String khatmaBehindBy(String pages);

  /// No description provided for @khatmaDayOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String khatmaDayOfTotal(String day, String total);

  /// No description provided for @khatmaPagesProgress.
  ///
  /// In en, this message translates to:
  /// **'{read} / {target} pages'**
  String khatmaPagesProgress(String read, String target);

  /// No description provided for @khatmaTodayWirdShort.
  ///
  /// In en, this message translates to:
  /// **'Today’s wird'**
  String get khatmaTodayWirdShort;

  /// No description provided for @khatmaCatchUpNotice.
  ///
  /// In en, this message translates to:
  /// **'You missed {behind} pages. Read {remaining} today to catch up, or spread them over the remaining days ({perDay} pages a day).'**
  String khatmaCatchUpNotice(String behind, String perDay, String remaining);

  /// No description provided for @khatmaRespawnPlan.
  ///
  /// In en, this message translates to:
  /// **'Re-spread the plan'**
  String get khatmaRespawnPlan;

  /// No description provided for @khatmaOverdueNotice.
  ///
  /// In en, this message translates to:
  /// **'The plan period ended with pages left. Continue with a new 7-day plan?'**
  String get khatmaOverdueNotice;

  /// No description provided for @yesAction.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesAction;

  /// No description provided for @khatmasWord.
  ///
  /// In en, this message translates to:
  /// **'Khatmas'**
  String get khatmasWord;

  /// No description provided for @khatmaLast10NightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Last ten nights of Ramadan reminder'**
  String get khatmaLast10NightsTitle;

  /// No description provided for @khatmaLast10NightsSub.
  ///
  /// In en, this message translates to:
  /// **'A notification each night after Isha, highlighting the odd nights.'**
  String get khatmaLast10NightsSub;

  /// No description provided for @khatmaFinishedBtn.
  ///
  /// In en, this message translates to:
  /// **'I finished it'**
  String get khatmaFinishedBtn;

  /// No description provided for @khatmaDeletePlan.
  ///
  /// In en, this message translates to:
  /// **'Delete plan'**
  String get khatmaDeletePlan;

  /// No description provided for @khatmaDeletePlanBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress in this plan will be removed.'**
  String get khatmaDeletePlanBody;

  /// No description provided for @khatmaDuaText.
  ///
  /// In en, this message translates to:
  /// **'O Allah, have mercy on me through the Quran, and make it a guide, a light, and a mercy for me.'**
  String get khatmaDuaText;

  /// No description provided for @khatmaStartNewBtn.
  ///
  /// In en, this message translates to:
  /// **'Start a new khatma'**
  String get khatmaStartNewBtn;

  /// No description provided for @quranSajdaToast.
  ///
  /// In en, this message translates to:
  /// **'۩ A place of prostration — it is recommended to prostrate when hearing it.'**
  String get quranSajdaToast;

  /// No description provided for @quranCloseSurahTip.
  ///
  /// In en, this message translates to:
  /// **'Close Surah'**
  String get quranCloseSurahTip;

  /// No description provided for @quranSearchTip.
  ///
  /// In en, this message translates to:
  /// **'Search the Quran'**
  String get quranSearchTip;

  /// No description provided for @quranSurahsListTip.
  ///
  /// In en, this message translates to:
  /// **'Surahs list'**
  String get quranSurahsListTip;

  /// No description provided for @quranShowBarsTip.
  ///
  /// In en, this message translates to:
  /// **'Show bars'**
  String get quranShowBarsTip;

  /// No description provided for @quranSearchBarPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search by word, ayah, topic, or voice…'**
  String get quranSearchBarPlaceholder;

  /// No description provided for @quranCardKhatmaSub.
  ///
  /// In en, this message translates to:
  /// **'A daily wird that fits you'**
  String get quranCardKhatmaSub;

  /// No description provided for @quranCardMarksSub.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks, highlights, notes'**
  String get quranCardMarksSub;

  /// No description provided for @quranCardMoodSub.
  ///
  /// In en, this message translates to:
  /// **'Ayahs that meet how you feel'**
  String get quranCardMoodSub;

  /// No description provided for @quranCardStatsSub.
  ///
  /// In en, this message translates to:
  /// **'Your year with the Quran'**
  String get quranCardStatsSub;

  /// No description provided for @recitationBgEnabled.
  ///
  /// In en, this message translates to:
  /// **'Background playback enabled, you can lock your screen now'**
  String get recitationBgEnabled;

  /// No description provided for @recitationCurrentAyah.
  ///
  /// In en, this message translates to:
  /// **'Current Ayah'**
  String get recitationCurrentAyah;

  /// No description provided for @recitationSelectReciter.
  ///
  /// In en, this message translates to:
  /// **'Select Reciter'**
  String get recitationSelectReciter;

  /// No description provided for @searchRecitationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not play the recitation'**
  String get searchRecitationFailed;

  /// No description provided for @searchPickSecondCompare.
  ///
  /// In en, this message translates to:
  /// **'Pick a second ayah and tap “Compare”'**
  String get searchPickSecondCompare;

  /// No description provided for @searchFilterResults.
  ///
  /// In en, this message translates to:
  /// **'Filter results'**
  String get searchFilterResults;

  /// No description provided for @searchSurahLabel.
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get searchSurahLabel;

  /// No description provided for @searchAllSurahs.
  ///
  /// In en, this message translates to:
  /// **'All surahs'**
  String get searchAllSurahs;

  /// No description provided for @searchJuzLabel.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get searchJuzLabel;

  /// No description provided for @searchAllJuz.
  ///
  /// In en, this message translates to:
  /// **'All juz'**
  String get searchAllJuz;

  /// No description provided for @searchMakki.
  ///
  /// In en, this message translates to:
  /// **'Makki'**
  String get searchMakki;

  /// No description provided for @searchMadani.
  ///
  /// In en, this message translates to:
  /// **'Madani'**
  String get searchMadani;

  /// No description provided for @clearAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearAction;

  /// No description provided for @applyAction.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyAction;

  /// No description provided for @searchBoxHint.
  ///
  /// In en, this message translates to:
  /// **'Search: a word, ayah, surah, topic…'**
  String get searchBoxHint;

  /// No description provided for @searchVoiceTip.
  ///
  /// In en, this message translates to:
  /// **'Voice search'**
  String get searchVoiceTip;

  /// No description provided for @searchFilterTip.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get searchFilterTip;

  /// No description provided for @searchPreparingIndex.
  ///
  /// In en, this message translates to:
  /// **'Preparing the Quran index…'**
  String get searchPreparingIndex;

  /// No description provided for @searchModeAnywhere.
  ///
  /// In en, this message translates to:
  /// **'Anywhere'**
  String get searchModeAnywhere;

  /// No description provided for @searchModeStartsWith.
  ///
  /// In en, this message translates to:
  /// **'Starts with'**
  String get searchModeStartsWith;

  /// No description provided for @searchModeEndsWith.
  ///
  /// In en, this message translates to:
  /// **'Ends with'**
  String get searchModeEndsWith;

  /// No description provided for @searchScopeWholeQuran.
  ///
  /// In en, this message translates to:
  /// **'Whole Quran'**
  String get searchScopeWholeQuran;

  /// No description provided for @searchScopeSharedByMe.
  ///
  /// In en, this message translates to:
  /// **'Shared by me'**
  String get searchScopeSharedByMe;

  /// No description provided for @searchCompareBanner.
  ///
  /// In en, this message translates to:
  /// **'Comparing with {surah} {ayah} — pick another ayah'**
  String searchCompareBanner(String ayah, String surah);

  /// No description provided for @searchNoMarksYet.
  ///
  /// In en, this message translates to:
  /// **'No marks yet'**
  String get searchNoMarksYet;

  /// No description provided for @searchNoSharedYet.
  ///
  /// In en, this message translates to:
  /// **'You have not shared any ayah yet'**
  String get searchNoSharedYet;

  /// No description provided for @searchScopeEmptySub.
  ///
  /// In en, this message translates to:
  /// **'They will show up here and you can search inside them.'**
  String get searchScopeEmptySub;

  /// No description provided for @searchVoiceClosest.
  ///
  /// In en, this message translates to:
  /// **'Closest ayahs to what you said: “{query}”'**
  String searchVoiceClosest(String query);

  /// No description provided for @searchDidYouMean.
  ///
  /// In en, this message translates to:
  /// **'Did you mean: {suggestion}?'**
  String searchDidYouMean(String suggestion);

  /// No description provided for @searchForMoodPrefix.
  ///
  /// In en, this message translates to:
  /// **'For when you feel: {mood}'**
  String searchForMoodPrefix(String mood);

  /// No description provided for @searchDirectResult.
  ///
  /// In en, this message translates to:
  /// **'Direct result'**
  String get searchDirectResult;

  /// No description provided for @searchFromMarksNotes.
  ///
  /// In en, this message translates to:
  /// **'From your marks & notes'**
  String get searchFromMarksNotes;

  /// No description provided for @searchPartialResults.
  ///
  /// In en, this message translates to:
  /// **'No ayah has all the words — closest {count}'**
  String searchPartialResults(String count);

  /// No description provided for @searchResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String searchResultsCount(String count);

  /// No description provided for @searchNoResultsSub.
  ///
  /// In en, this message translates to:
  /// **'Try a shorter word, without diacritics, or relax the mode / filters.'**
  String get searchNoResultsSub;

  /// No description provided for @searchShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more ({count})'**
  String searchShowMore(String count);

  /// No description provided for @searchSurahWordsTip.
  ///
  /// In en, this message translates to:
  /// **'Surah words'**
  String get searchSurahWordsTip;

  /// No description provided for @searchCuratedAyahsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} curated ayahs'**
  String searchCuratedAyahsCount(String count);

  /// No description provided for @searchRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecentTitle;

  /// No description provided for @searchTryTyping.
  ///
  /// In en, this message translates to:
  /// **'Try typing…'**
  String get searchTryTyping;

  /// No description provided for @searchByMoodTitle.
  ///
  /// In en, this message translates to:
  /// **'By how you feel'**
  String get searchByMoodTitle;

  /// No description provided for @searchTopicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get searchTopicsTitle;

  /// No description provided for @searchVoiceTileTitle.
  ///
  /// In en, this message translates to:
  /// **'Remember part of an ayah? Recite it'**
  String get searchVoiceTileTitle;

  /// No description provided for @searchVoiceTileSub.
  ///
  /// In en, this message translates to:
  /// **'We suggest the closest ayahs'**
  String get searchVoiceTileSub;

  /// No description provided for @micConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice Search in the Quran'**
  String get micConsentTitle;

  /// No description provided for @micConsentSub.
  ///
  /// In en, this message translates to:
  /// **'Recite part of an ayah you remember and find it instantly'**
  String get micConsentSub;

  /// No description provided for @micPillNoRecord.
  ///
  /// In en, this message translates to:
  /// **'No Recording'**
  String get micPillNoRecord;

  /// No description provided for @micPillInstant.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get micPillInstant;

  /// No description provided for @micPillOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get micPillOptional;

  /// No description provided for @micRow1Title.
  ///
  /// In en, this message translates to:
  /// **'Speech-to-Text for Search Only'**
  String get micRow1Title;

  /// No description provided for @micRow1Sub.
  ///
  /// In en, this message translates to:
  /// **'The microphone activates only when you tap voice search.'**
  String get micRow1Sub;

  /// No description provided for @micRow2Title.
  ///
  /// In en, this message translates to:
  /// **'Your Privacy Stays Protected'**
  String get micRow2Title;

  /// No description provided for @micRow2Sub.
  ///
  /// In en, this message translates to:
  /// **'Your voice is never recorded, stored, or sent to Boshra servers.'**
  String get micRow2Sub;

  /// No description provided for @micRow3Title.
  ///
  /// In en, this message translates to:
  /// **'Always Under Your Control'**
  String get micRow3Title;

  /// No description provided for @micRow3Sub.
  ///
  /// In en, this message translates to:
  /// **'You can revoke microphone access anytime from device settings.'**
  String get micRow3Sub;

  /// No description provided for @micPermDeniedBanner.
  ///
  /// In en, this message translates to:
  /// **'Microphone access was previously denied. Enable it from app settings.'**
  String get micPermDeniedBanner;

  /// No description provided for @micDeniedOnceNote.
  ///
  /// In en, this message translates to:
  /// **'Permission was not granted. You can try again or use text search.'**
  String get micDeniedOnceNote;

  /// No description provided for @micAllowBtn.
  ///
  /// In en, this message translates to:
  /// **'Allow Voice Search'**
  String get micAllowBtn;

  /// No description provided for @micOpenSettingsBtn.
  ///
  /// In en, this message translates to:
  /// **'Open App Settings'**
  String get micOpenSettingsBtn;

  /// No description provided for @notNowAction.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNowAction;

  /// No description provided for @voiceUnavailableErr.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is unavailable or the microphone permission was denied.'**
  String get voiceUnavailableErr;

  /// No description provided for @voiceRecitePrompt.
  ///
  /// In en, this message translates to:
  /// **'Recite the ayah you remember'**
  String get voiceRecitePrompt;

  /// No description provided for @voiceListening.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get voiceListening;

  /// No description provided for @searchContextTip.
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get searchContextTip;

  /// No description provided for @searchSimilarAyahsTip.
  ///
  /// In en, this message translates to:
  /// **'Similar ayahs'**
  String get searchSimilarAyahsTip;

  /// No description provided for @searchCompareAction.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get searchCompareAction;

  /// No description provided for @searchWordStatsSummary.
  ///
  /// In en, this message translates to:
  /// **'Appears {occurrences}× in {ayahs} ayahs across {surahs} surahs (all forms)'**
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  );

  /// No description provided for @searchMakkiMadaniStats.
  ///
  /// In en, this message translates to:
  /// **'Makki: {makki} · Madani: {madani}'**
  String searchMakkiMadaniStats(String madani, String makki);

  /// No description provided for @searchMoreSurahsCount.
  ///
  /// In en, this message translates to:
  /// **'+{count} more surahs'**
  String searchMoreSurahsCount(String count);

  /// No description provided for @searchCompareTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Compare two ayahs'**
  String get searchCompareTwoTitle;

  /// No description provided for @searchCompareDiffHint.
  ///
  /// In en, this message translates to:
  /// **'Different words are highlighted in red'**
  String get searchCompareDiffHint;

  /// No description provided for @searchSimilarSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayahs that resemble this one'**
  String get searchSimilarSheetTitle;

  /// No description provided for @searchNoSimilarFound.
  ///
  /// In en, this message translates to:
  /// **'No close matches found.'**
  String get searchNoSimilarFound;

  /// No description provided for @searchTopWordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Most repeated words in {surah}'**
  String searchTopWordsTitle(String surah);

  /// No description provided for @searchTopWordsSub.
  ///
  /// In en, this message translates to:
  /// **'Derived forms are grouped · tap a word to search inside the surah'**
  String get searchTopWordsSub;

  /// No description provided for @hifzSystemBtn.
  ///
  /// In en, this message translates to:
  /// **'Memorisation system'**
  String get hifzSystemBtn;

  /// No description provided for @hifzSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Memorisation settings'**
  String get hifzSettingsTitle;

  /// No description provided for @hifzDailyTargets.
  ///
  /// In en, this message translates to:
  /// **'Daily targets'**
  String get hifzDailyTargets;

  /// No description provided for @hifzTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get hifzTimeLabel;

  /// No description provided for @hifzDailyNewLabel.
  ///
  /// In en, this message translates to:
  /// **'New memorisation (no goal): {count} ayahs / day'**
  String hifzDailyNewLabel(String count);

  /// No description provided for @hifzReviewPerSession.
  ///
  /// In en, this message translates to:
  /// **'Portions per review session: {count}'**
  String hifzReviewPerSession(String count);

  /// No description provided for @hifzMaxInterval.
  ///
  /// In en, this message translates to:
  /// **'Longest gap between reviews: {days} days'**
  String hifzMaxInterval(String days);

  /// No description provided for @hifzWhileLearning.
  ///
  /// In en, this message translates to:
  /// **'While learning'**
  String get hifzWhileLearning;

  /// No description provided for @hifzRepeatListen.
  ///
  /// In en, this message translates to:
  /// **'Times each ayah repeats: {count}'**
  String hifzRepeatListen(String count);

  /// No description provided for @hifzHintInReviews.
  ///
  /// In en, this message translates to:
  /// **'Hint in reviews'**
  String get hifzHintInReviews;

  /// No description provided for @hifzHintInReviewsSub.
  ///
  /// In en, this message translates to:
  /// **'Show the first words of the portion before reciting.'**
  String get hifzHintInReviewsSub;

  /// No description provided for @hifzRemindersSection.
  ///
  /// In en, this message translates to:
  /// **'Reminders & encouragement'**
  String get hifzRemindersSection;

  /// No description provided for @hifzDailyNewReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily new-portion reminder'**
  String get hifzDailyNewReminder;

  /// No description provided for @hifzReviewReminder.
  ///
  /// In en, this message translates to:
  /// **'Review reminder'**
  String get hifzReviewReminder;

  /// No description provided for @hifzStreakProtection.
  ///
  /// In en, this message translates to:
  /// **'Streak protection (if you have not practised)'**
  String get hifzStreakProtection;

  /// No description provided for @hifzComebackTitle.
  ///
  /// In en, this message translates to:
  /// **'“We miss you” after a break'**
  String get hifzComebackTitle;

  /// No description provided for @hifzComebackSub.
  ///
  /// In en, this message translates to:
  /// **'A gentle nudge after 2, 4, 7, 14 days without review.'**
  String get hifzComebackSub;

  /// No description provided for @hifzReminderFootnote.
  ///
  /// In en, this message translates to:
  /// **'Each reminder carries an encouraging hadith or verse, and is cancelled automatically once you have done what it asks.'**
  String get hifzReminderFootnote;

  /// No description provided for @hifzStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats & achievements'**
  String get hifzStatsTitle;

  /// No description provided for @hifzAyahsMemorised.
  ///
  /// In en, this message translates to:
  /// **'Ayahs memorised'**
  String get hifzAyahsMemorised;

  /// No description provided for @hifzStrengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get hifzStrengthLabel;

  /// No description provided for @hifzReviewsDone.
  ///
  /// In en, this message translates to:
  /// **'Reviews done'**
  String get hifzReviewsDone;

  /// No description provided for @hifzNewThisWeek.
  ///
  /// In en, this message translates to:
  /// **'New ayahs this week'**
  String get hifzNewThisWeek;

  /// No description provided for @hifzTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get hifzTotalTime;

  /// No description provided for @hifzExamAverage.
  ///
  /// In en, this message translates to:
  /// **'Exam average'**
  String get hifzExamAverage;

  /// No description provided for @hifzLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get hifzLast30Days;

  /// No description provided for @hifzLegendNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get hifzLegendNew;

  /// No description provided for @hifzLegendReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get hifzLegendReview;

  /// No description provided for @hifzExamsSection.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get hifzExamsSection;

  /// No description provided for @hifzExamOral.
  ///
  /// In en, this message translates to:
  /// **'Oral'**
  String get hifzExamOral;

  /// No description provided for @hifzExamQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get hifzExamQuiz;

  /// No description provided for @hifzAchievementsSection.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get hifzAchievementsSection;

  /// No description provided for @hifzSearchSurahHint.
  ///
  /// In en, this message translates to:
  /// **'Search a surah…'**
  String get hifzSearchSurahHint;

  /// No description provided for @hifzNewAchievementTitle.
  ///
  /// In en, this message translates to:
  /// **'New achievement!'**
  String get hifzNewAchievementTitle;

  /// No description provided for @alhamdulillahAction.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah'**
  String get alhamdulillahAction;

  /// No description provided for @hifzToReviewLabel.
  ///
  /// In en, this message translates to:
  /// **'to review'**
  String get hifzToReviewLabel;

  /// No description provided for @hifzTodaySummary.
  ///
  /// In en, this message translates to:
  /// **'Today: {newAyahs} new · {reviews} reviews'**
  String hifzTodaySummary(String newAyahs, String reviews);

  /// No description provided for @hifzBeginJourney.
  ///
  /// In en, this message translates to:
  /// **'Begin your journey with a first portion 🌱'**
  String get hifzBeginJourney;

  /// No description provided for @hifzReviewNowPrompt.
  ///
  /// In en, this message translates to:
  /// **'Review now before it slips away'**
  String get hifzReviewNowPrompt;

  /// No description provided for @hifzReviewsDoneMsg.
  ///
  /// In en, this message translates to:
  /// **'Reviews done — barakallahu feek 🌟'**
  String get hifzReviewsDoneMsg;

  /// No description provided for @hifzStartReview.
  ///
  /// In en, this message translates to:
  /// **'Start review'**
  String get hifzStartReview;

  /// No description provided for @hifzLearnNewBtn.
  ///
  /// In en, this message translates to:
  /// **'Learn new'**
  String get hifzLearnNewBtn;

  /// No description provided for @hifzYourGoalSection.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get hifzYourGoalSection;

  /// No description provided for @hifzSetGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a memorisation goal'**
  String get hifzSetGoalTitle;

  /// No description provided for @hifzSetGoalSub.
  ///
  /// In en, this message translates to:
  /// **'Pick what and by when — we work out your daily amount and remind you.'**
  String get hifzSetGoalSub;

  /// No description provided for @hifzToolsSection.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get hifzToolsSection;

  /// No description provided for @hifzQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get hifzQuizTitle;

  /// No description provided for @hifzQuizSub.
  ///
  /// In en, this message translates to:
  /// **'Test yourself'**
  String get hifzQuizSub;

  /// No description provided for @hifzOralSub.
  ///
  /// In en, this message translates to:
  /// **'For a teacher / parent'**
  String get hifzOralSub;

  /// No description provided for @hifzMyMapTitle.
  ///
  /// In en, this message translates to:
  /// **'My memorisation'**
  String get hifzMyMapTitle;

  /// No description provided for @hifzMyMapSub.
  ///
  /// In en, this message translates to:
  /// **'Surahs & juz'**
  String get hifzMyMapSub;

  /// No description provided for @hifzLast14Days.
  ///
  /// In en, this message translates to:
  /// **'Last 14 days'**
  String get hifzLast14Days;

  /// No description provided for @hifzWeakestPortions.
  ///
  /// In en, this message translates to:
  /// **'Your weakest portions'**
  String get hifzWeakestPortions;

  /// No description provided for @hifzReviewThem.
  ///
  /// In en, this message translates to:
  /// **'Review them'**
  String get hifzReviewThem;

  /// No description provided for @hifzGoalComplete.
  ///
  /// In en, this message translates to:
  /// **'Goal complete — alhamdulillah 🎉'**
  String get hifzGoalComplete;

  /// No description provided for @hifzGoalOverdue.
  ///
  /// In en, this message translates to:
  /// **'Past the deadline — adjust or extend the goal'**
  String get hifzGoalOverdue;

  /// No description provided for @hifzGoalAhead.
  ///
  /// In en, this message translates to:
  /// **'On track — ahead by {amount}'**
  String hifzGoalAhead(String amount);

  /// No description provided for @hifzGoalBehind.
  ///
  /// In en, this message translates to:
  /// **'Behind by {amount} — pick up the pace a little'**
  String hifzGoalBehind(String amount);

  /// No description provided for @hifzStudyDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days} study days left'**
  String hifzStudyDaysLeft(String days);

  /// No description provided for @hifzAtYourPace.
  ///
  /// In en, this message translates to:
  /// **'at your pace {date}'**
  String hifzAtYourPace(String date);

  /// No description provided for @hifzRestDayToday.
  ///
  /// In en, this message translates to:
  /// **'Rest day today 🌿'**
  String get hifzRestDayToday;

  /// No description provided for @hifzTodayGoalProgress.
  ///
  /// In en, this message translates to:
  /// **'Today: {perDay} · done {done}'**
  String hifzTodayGoalProgress(String perDay, String done);

  /// No description provided for @hifzEditGoal.
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get hifzEditGoal;

  /// No description provided for @hifzGoalScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Memorisation goal'**
  String get hifzGoalScreenTitle;

  /// No description provided for @hifzWhatToMemorise.
  ///
  /// In en, this message translates to:
  /// **'What do you want to memorise?'**
  String get hifzWhatToMemorise;

  /// No description provided for @hifzRangeAmma.
  ///
  /// In en, this message translates to:
  /// **'Juz Amma'**
  String get hifzRangeAmma;

  /// No description provided for @hifzRangeJuz2930.
  ///
  /// In en, this message translates to:
  /// **'Juz 29 & 30'**
  String get hifzRangeJuz2930;

  /// No description provided for @hifzRangeWholeQuran.
  ///
  /// In en, this message translates to:
  /// **'The whole Quran'**
  String get hifzRangeWholeQuran;

  /// No description provided for @hifzRangeJuzRange.
  ///
  /// In en, this message translates to:
  /// **'Juz range'**
  String get hifzRangeJuzRange;

  /// No description provided for @hifzRangeSurahRange.
  ///
  /// In en, this message translates to:
  /// **'Surah range'**
  String get hifzRangeSurahRange;

  /// No description provided for @hifzFromJuz.
  ///
  /// In en, this message translates to:
  /// **'From juz'**
  String get hifzFromJuz;

  /// No description provided for @hifzToJuz.
  ///
  /// In en, this message translates to:
  /// **'To juz'**
  String get hifzToJuz;

  /// No description provided for @hifzStartFromEnd.
  ///
  /// In en, this message translates to:
  /// **'Start from the end of the range'**
  String get hifzStartFromEnd;

  /// No description provided for @hifzStartFromEndSub.
  ///
  /// In en, this message translates to:
  /// **'The common path for beginners: from An-Nas back to An-Naba (short surahs first).'**
  String get hifzStartFromEndSub;

  /// No description provided for @hifzTimeframeSection.
  ///
  /// In en, this message translates to:
  /// **'Your timeframe'**
  String get hifzTimeframeSection;

  /// No description provided for @hifzPickDateMode.
  ///
  /// In en, this message translates to:
  /// **'I pick a date'**
  String get hifzPickDateMode;

  /// No description provided for @hifzPickPaceMode.
  ///
  /// In en, this message translates to:
  /// **'I pick my daily pace'**
  String get hifzPickPaceMode;

  /// No description provided for @hifzFinishByLabel.
  ///
  /// In en, this message translates to:
  /// **'I want to finish by'**
  String get hifzFinishByLabel;

  /// No description provided for @hifzMyPacePerDay.
  ///
  /// In en, this message translates to:
  /// **'My pace: {amount} per day'**
  String hifzMyPacePerDay(String amount);

  /// No description provided for @hifzRestDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Rest days (no new memorisation)'**
  String get hifzRestDaysLabel;

  /// No description provided for @hifzDaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get hifzDaySat;

  /// No description provided for @hifzDaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get hifzDaySun;

  /// No description provided for @hifzDayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get hifzDayMon;

  /// No description provided for @hifzDayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get hifzDayTue;

  /// No description provided for @hifzDayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get hifzDayWed;

  /// No description provided for @hifzDayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get hifzDayThu;

  /// No description provided for @hifzDayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get hifzDayFri;

  /// No description provided for @hifzYourPlanSection.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get hifzYourPlanSection;

  /// No description provided for @hifzAlreadyMemorisedRange.
  ///
  /// In en, this message translates to:
  /// **'You already memorised this whole range 🎉 Pick another one.'**
  String get hifzAlreadyMemorisedRange;

  /// No description provided for @hifzPlanTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get hifzPlanTotalLabel;

  /// No description provided for @hifzPlanDoneLabel.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get hifzPlanDoneLabel;

  /// No description provided for @hifzPlanRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get hifzPlanRemainingLabel;

  /// No description provided for @hifzPlanNewEachDay.
  ///
  /// In en, this message translates to:
  /// **'New each day'**
  String get hifzPlanNewEachDay;

  /// No description provided for @hifzPageUnit.
  ///
  /// In en, this message translates to:
  /// **'page'**
  String get hifzPageUnit;

  /// No description provided for @hifzPlanFinishLabel.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get hifzPlanFinishLabel;

  /// No description provided for @hifzStudyDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{days} study days'**
  String hifzStudyDaysCount(String days);

  /// No description provided for @hifzDailyTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily time'**
  String get hifzDailyTimeLabel;

  /// No description provided for @hifzMinEstimate.
  ///
  /// In en, this message translates to:
  /// **'≈ {minutes} min (estimate)'**
  String hifzMinEstimate(String minutes);

  /// No description provided for @hifzHeavyPaceWarn.
  ///
  /// In en, this message translates to:
  /// **'⚠ That is a heavy pace — we recommend under 12 ayahs a day. Consider a longer timeframe.'**
  String get hifzHeavyPaceWarn;

  /// No description provided for @hifzSetGoalBtn.
  ///
  /// In en, this message translates to:
  /// **'Set the goal'**
  String get hifzSetGoalBtn;

  /// No description provided for @hifzUpdateGoalBtn.
  ///
  /// In en, this message translates to:
  /// **'Update the goal'**
  String get hifzUpdateGoalBtn;

  /// No description provided for @hifzGoalSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Goal set — we will remind you every day 💚'**
  String get hifzGoalSavedSnack;

  /// No description provided for @hifzRemoveGoalBtn.
  ///
  /// In en, this message translates to:
  /// **'Remove goal'**
  String get hifzRemoveGoalBtn;

  /// No description provided for @hifzAlsoSection.
  ///
  /// In en, this message translates to:
  /// **'Also'**
  String get hifzAlsoSection;

  /// No description provided for @hifzCurrentGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Your current goal'**
  String get hifzCurrentGoalLabel;

  /// No description provided for @hifzCompleteTag.
  ///
  /// In en, this message translates to:
  /// **'Complete 🎉'**
  String get hifzCompleteTag;

  /// No description provided for @hifzAheadByShort.
  ///
  /// In en, this message translates to:
  /// **'Ahead by {amount}'**
  String hifzAheadByShort(String amount);

  /// No description provided for @hifzBehindByShort.
  ///
  /// In en, this message translates to:
  /// **'Behind by {amount}'**
  String hifzBehindByShort(String amount);

  /// No description provided for @hifzAddWhatIKnow.
  ///
  /// In en, this message translates to:
  /// **'Add what I know'**
  String get hifzAddWhatIKnow;

  /// No description provided for @hifzFullJuzSurahs.
  ///
  /// In en, this message translates to:
  /// **'{juz} full juz  ·  {surahs} full surahs'**
  String hifzFullJuzSurahs(String juz, String surahs);

  /// No description provided for @hifzJuzPlural.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get hifzJuzPlural;

  /// No description provided for @hifzSurahsPlural.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get hifzSurahsPlural;

  /// No description provided for @hifzTapSurahHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a surah'**
  String get hifzTapSurahHint;

  /// No description provided for @hifzAyahsMemorisedRatio.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} ayahs memorised'**
  String hifzAyahsMemorisedRatio(String done, String total);

  /// No description provided for @hifzNothingInSurahYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing memorised in this surah yet.'**
  String get hifzNothingInSurahYet;

  /// No description provided for @hifzAyahsRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Ayahs {from}–{to}'**
  String hifzAyahsRangeLabel(String from, String to);

  /// No description provided for @hifzNextReviewLabel.
  ///
  /// In en, this message translates to:
  /// **'next'**
  String get hifzNextReviewLabel;

  /// No description provided for @hifzNowLabel.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get hifzNowLabel;

  /// No description provided for @hifzReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get hifzReviewAction;

  /// No description provided for @hifzRemovePortionTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from memorised?'**
  String get hifzRemovePortionTitle;

  /// No description provided for @hifzRemovePortionBody.
  ///
  /// In en, this message translates to:
  /// **'This portion will leave the review system.'**
  String get hifzRemovePortionBody;

  /// No description provided for @hifzImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Add what you already know'**
  String get hifzImportTitle;

  /// No description provided for @hifzImportSub.
  ///
  /// In en, this message translates to:
  /// **'We split it into portions and spread the first reviews over the coming days so they do not pile up.'**
  String get hifzImportSub;

  /// No description provided for @hifzJuzNum.
  ///
  /// In en, this message translates to:
  /// **'Juz {num}'**
  String hifzJuzNum(String num);

  /// No description provided for @hifzFromPrefix.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get hifzFromPrefix;

  /// No description provided for @hifzToPrefix.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get hifzToPrefix;

  /// No description provided for @hifzHowWellKnow.
  ///
  /// In en, this message translates to:
  /// **'How well do you know it?'**
  String get hifzHowWellKnow;

  /// No description provided for @hifzLevelWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get hifzLevelWeak;

  /// No description provided for @hifzLevelMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get hifzLevelMedium;

  /// No description provided for @hifzLevelStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get hifzLevelStrong;

  /// No description provided for @hifzAlreadyAddedRange.
  ///
  /// In en, this message translates to:
  /// **'This range was already added.'**
  String get hifzAlreadyAddedRange;

  /// No description provided for @hifzPortionsAddedSnack.
  ///
  /// In en, this message translates to:
  /// **'{count} portions added to your reviews 💚'**
  String hifzPortionsAddedSnack(String count);

  /// No description provided for @hifzReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get hifzReviewTitle;

  /// No description provided for @hifzAudioPlayError.
  ///
  /// In en, this message translates to:
  /// **'Could not play audio'**
  String get hifzAudioPlayError;

  /// No description provided for @hifzAudioConnError.
  ///
  /// In en, this message translates to:
  /// **'Could not play audio — check your connection'**
  String get hifzAudioConnError;

  /// No description provided for @hifzNothingToReview.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review today 🎉'**
  String get hifzNothingToReview;

  /// No description provided for @hifzNothingToReviewSub.
  ///
  /// In en, this message translates to:
  /// **'Your memorisation is safe. Learn something new or take an exam.'**
  String get hifzNothingToReviewSub;

  /// No description provided for @hifzPracticeAgain.
  ///
  /// In en, this message translates to:
  /// **'Practice again'**
  String get hifzPracticeAgain;

  /// No description provided for @hifzReciteThenShow.
  ///
  /// In en, this message translates to:
  /// **'Recite the whole portion from memory, then tap “Show”'**
  String get hifzReciteThenShow;

  /// No description provided for @hifzHintLabel.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hifzHintLabel;

  /// No description provided for @hifzShowBtn.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get hifzShowBtn;

  /// No description provided for @hifzRepeatedNext.
  ///
  /// In en, this message translates to:
  /// **'Repeated it — next'**
  String get hifzRepeatedNext;

  /// No description provided for @hifzHowWellRecalled.
  ///
  /// In en, this message translates to:
  /// **'How well did you recall it?'**
  String get hifzHowWellRecalled;

  /// No description provided for @hifzGradeForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot'**
  String get hifzGradeForgot;

  /// No description provided for @hifzGradeHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get hifzGradeHard;

  /// No description provided for @hifzGradeGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get hifzGradeGood;

  /// No description provided for @hifzGradeEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get hifzGradeEasy;

  /// No description provided for @hifzSolidLabel.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get hifzSolidLabel;

  /// No description provided for @hifzSessionTime.
  ///
  /// In en, this message translates to:
  /// **'Session time'**
  String get hifzSessionTime;

  /// No description provided for @hifzLeftKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'{count} left — keep going'**
  String hifzLeftKeepGoing(String count);

  /// No description provided for @hifzLearnTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn new'**
  String get hifzLearnTitle;

  /// No description provided for @hifzLearnIntro.
  ///
  /// In en, this message translates to:
  /// **'We guide you step by step: listen, read, then recall with fewer and fewer hints.'**
  String get hifzLearnIntro;

  /// No description provided for @hifzSuggestedToday.
  ///
  /// In en, this message translates to:
  /// **'Suggested for today'**
  String get hifzSuggestedToday;

  /// No description provided for @hifzGoalShortLabel.
  ///
  /// In en, this message translates to:
  /// **'goal'**
  String get hifzGoalShortLabel;

  /// No description provided for @hifzDayUnit.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get hifzDayUnit;

  /// No description provided for @hifzFromAyah.
  ///
  /// In en, this message translates to:
  /// **'From ayah'**
  String get hifzFromAyah;

  /// No description provided for @hifzToAyah.
  ///
  /// In en, this message translates to:
  /// **'To ayah'**
  String get hifzToAyah;

  /// No description provided for @hifzLongPortionWarn.
  ///
  /// In en, this message translates to:
  /// **'That is long — up to 15 ayahs is easier to master.'**
  String get hifzLongPortionWarn;

  /// No description provided for @hifzOverlapWarn.
  ///
  /// In en, this message translates to:
  /// **'Part of this range is already memorised. Choose another range.'**
  String get hifzOverlapWarn;

  /// No description provided for @hifzStartMemorising.
  ///
  /// In en, this message translates to:
  /// **'Start memorising'**
  String get hifzStartMemorising;

  /// No description provided for @hifzStep1Listen.
  ///
  /// In en, this message translates to:
  /// **'1) Listen'**
  String get hifzStep1Listen;

  /// No description provided for @hifzStep1Hint.
  ///
  /// In en, this message translates to:
  /// **'Listen closely while following the text. It repeats {times} times.'**
  String hifzStep1Hint(String times);

  /// No description provided for @hifzStep2Read.
  ///
  /// In en, this message translates to:
  /// **'2) Read aloud'**
  String get hifzStep2Read;

  /// No description provided for @hifzStep2Hint.
  ///
  /// In en, this message translates to:
  /// **'Read the ayah aloud 3 times, tapping “I read it” each time.'**
  String get hifzStep2Hint;

  /// No description provided for @hifzStep3Recall.
  ///
  /// In en, this message translates to:
  /// **'3) Recall — level {level} of 4'**
  String hifzStep3Recall(String level);

  /// No description provided for @hifzStep3FullHidden.
  ///
  /// In en, this message translates to:
  /// **'Fully hidden. Recite it from memory, then check.'**
  String get hifzStep3FullHidden;

  /// No description provided for @hifzStep3PartialHidden.
  ///
  /// In en, this message translates to:
  /// **'Some words are hidden. Complete the ayah from memory, then check.'**
  String get hifzStep3PartialHidden;

  /// No description provided for @hifzStep4Chain.
  ///
  /// In en, this message translates to:
  /// **'4) Link the ayahs'**
  String get hifzStep4Chain;

  /// No description provided for @hifzStep4Hint.
  ///
  /// In en, this message translates to:
  /// **'Recite ayah {from} to {to} in one go from memory, then check.'**
  String hifzStep4Hint(String from, String to);

  /// No description provided for @hifzKnowItTestMe.
  ///
  /// In en, this message translates to:
  /// **'I know it — test me'**
  String get hifzKnowItTestMe;

  /// No description provided for @hifzPlayBtn.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get hifzPlayBtn;

  /// No description provided for @hifzIListenedNext.
  ///
  /// In en, this message translates to:
  /// **'I listened — next'**
  String get hifzIListenedNext;

  /// No description provided for @hifzSkipAudio.
  ///
  /// In en, this message translates to:
  /// **'Skip audio'**
  String get hifzSkipAudio;

  /// No description provided for @hifzIReadItCount.
  ///
  /// In en, this message translates to:
  /// **'I read it ({count}/3)'**
  String hifzIReadItCount(String count);

  /// No description provided for @hifzGreatNext.
  ///
  /// In en, this message translates to:
  /// **'Great — next'**
  String get hifzGreatNext;

  /// No description provided for @hifzCheckBtn.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get hifzCheckBtn;

  /// No description provided for @hifzTryAgainBtn.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get hifzTryAgainBtn;

  /// No description provided for @hifzGotItBtn.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get hifzGotItBtn;

  /// No description provided for @hifzOverlapSaveErr.
  ///
  /// In en, this message translates to:
  /// **'Could not save: it overlaps something already memorised.'**
  String get hifzOverlapSaveErr;

  /// No description provided for @hifzMemorisedDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Masha’Allah! You memorised it'**
  String get hifzMemorisedDoneTitle;

  /// No description provided for @hifzSrsReminderInfo.
  ///
  /// In en, this message translates to:
  /// **'We will remind you to review it tomorrow, then after 3 days, a week… until it is firm, in sha Allah.'**
  String get hifzSrsReminderInfo;

  /// No description provided for @hifzTodayGoalDoneLine.
  ///
  /// In en, this message translates to:
  /// **'Today: {todayNew} · goal progress {pct}'**
  String hifzTodayGoalDoneLine(String todayNew, String pct);

  /// No description provided for @hifzLearnNextPortion.
  ///
  /// In en, this message translates to:
  /// **'Learn the next portion'**
  String get hifzLearnNextPortion;

  /// No description provided for @hifzExamTitle.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get hifzExamTitle;

  /// No description provided for @hifzScopeMine.
  ///
  /// In en, this message translates to:
  /// **'My memorisation'**
  String get hifzScopeMine;

  /// No description provided for @hifzScopeWeakest.
  ///
  /// In en, this message translates to:
  /// **'My weakest'**
  String get hifzScopeWeakest;

  /// No description provided for @hifzExamTooLittle.
  ///
  /// In en, this message translates to:
  /// **'Too little material. Memorise more or pick a surah/juz.'**
  String get hifzExamTooLittle;

  /// No description provided for @hifzExamPrepError.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare questions for this range.'**
  String get hifzExamPrepError;

  /// No description provided for @hifzExamTestHeading.
  ///
  /// In en, this message translates to:
  /// **'Test your memorisation'**
  String get hifzExamTestHeading;

  /// No description provided for @hifzOralExaminerTab.
  ///
  /// In en, this message translates to:
  /// **'Oral (examiner)'**
  String get hifzOralExaminerTab;

  /// No description provided for @hifzOralDesc.
  ///
  /// In en, this message translates to:
  /// **'For a teacher or parent: the student recites, the examiner follows and scores out of 100.'**
  String get hifzOralDesc;

  /// No description provided for @hifzQuizDesc.
  ///
  /// In en, this message translates to:
  /// **'Varied questions with deliberately similar options, to reveal real memorisation.'**
  String get hifzQuizDesc;

  /// No description provided for @hifzScopeSection.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get hifzScopeSection;

  /// No description provided for @hifzNumPrompts.
  ///
  /// In en, this message translates to:
  /// **'Number of prompts'**
  String get hifzNumPrompts;

  /// No description provided for @hifzNumQuestions.
  ///
  /// In en, this message translates to:
  /// **'Number of questions'**
  String get hifzNumQuestions;

  /// No description provided for @hifzOralAyahsPrompt.
  ///
  /// In en, this message translates to:
  /// **'Ayahs to recite after each prompt'**
  String get hifzOralAyahsPrompt;

  /// No description provided for @hifzQuestionTypes.
  ///
  /// In en, this message translates to:
  /// **'Question types'**
  String get hifzQuestionTypes;

  /// No description provided for @hifzTimedLabel.
  ///
  /// In en, this message translates to:
  /// **'Timed (30 s per question)'**
  String get hifzTimedLabel;

  /// No description provided for @hifzStartExamBtn.
  ///
  /// In en, this message translates to:
  /// **'Start exam'**
  String get hifzStartExamBtn;

  /// No description provided for @hifzRecentExams.
  ///
  /// In en, this message translates to:
  /// **'Recent exams'**
  String get hifzRecentExams;

  /// No description provided for @hifzPlayAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get hifzPlayAgain;

  /// No description provided for @hifzCorrectFeedback.
  ///
  /// In en, this message translates to:
  /// **'Correct! ✓'**
  String get hifzCorrectFeedback;

  /// No description provided for @hifzTimeUpFeedback.
  ///
  /// In en, this message translates to:
  /// **'Time is up ⏱'**
  String get hifzTimeUpFeedback;

  /// No description provided for @hifzRightAnswerLabel.
  ///
  /// In en, this message translates to:
  /// **'The right answer:'**
  String get hifzRightAnswerLabel;

  /// No description provided for @hifzSeeResultBtn.
  ///
  /// In en, this message translates to:
  /// **'See result'**
  String get hifzSeeResultBtn;

  /// No description provided for @hifzNextBtn.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get hifzNextBtn;

  /// No description provided for @hifzReadToStudent.
  ///
  /// In en, this message translates to:
  /// **'Read this ayah to the student:'**
  String get hifzReadToStudent;

  /// No description provided for @hifzAskStudentContinue.
  ///
  /// In en, this message translates to:
  /// **'Ask the student to continue from ayah {from} to {to} from memory.'**
  String hifzAskStudentContinue(String from, String to);

  /// No description provided for @hifzShowAnswerExaminer.
  ///
  /// In en, this message translates to:
  /// **'Show the answer to the examiner'**
  String get hifzShowAnswerExaminer;

  /// No description provided for @hifzScoreStudent.
  ///
  /// In en, this message translates to:
  /// **'Score the student’s recitation:'**
  String get hifzScoreStudent;

  /// No description provided for @hifzOralFlawless.
  ///
  /// In en, this message translates to:
  /// **'Flawless'**
  String get hifzOralFlawless;

  /// No description provided for @hifzOralHesitant.
  ///
  /// In en, this message translates to:
  /// **'Hesitant'**
  String get hifzOralHesitant;

  /// No description provided for @hifzOralMistakes.
  ///
  /// In en, this message translates to:
  /// **'Mistakes'**
  String get hifzOralMistakes;

  /// No description provided for @hifzOralFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get hifzOralFailed;

  /// No description provided for @hifzOralScoreOf.
  ///
  /// In en, this message translates to:
  /// **'{score} of {total} points'**
  String hifzOralScoreOf(String score, String total);

  /// No description provided for @hifzQuizScoreOf.
  ///
  /// In en, this message translates to:
  /// **'{score} correct of {total}'**
  String hifzQuizScoreOf(String score, String total);

  /// No description provided for @hifzResultExcellent.
  ///
  /// In en, this message translates to:
  /// **'Masha’Allah, a solid memorisation 🌟'**
  String get hifzResultExcellent;

  /// No description provided for @hifzResultGood.
  ///
  /// In en, this message translates to:
  /// **'Good — review the weak spots to lock them in.'**
  String get hifzResultGood;

  /// No description provided for @hifzResultNeedsWork.
  ///
  /// In en, this message translates to:
  /// **'That is fine — this exam shows what needs work. It will come back soon.'**
  String get hifzResultNeedsWork;

  /// No description provided for @hifzYourAverage.
  ///
  /// In en, this message translates to:
  /// **'Your average'**
  String get hifzYourAverage;

  /// No description provided for @hifzYourMistakesCount.
  ///
  /// In en, this message translates to:
  /// **'Your mistakes ({count})'**
  String hifzYourMistakesCount(String count);

  /// No description provided for @hifzMissedAddedNote.
  ///
  /// In en, this message translates to:
  /// **'The portions you missed were added back to today’s review automatically.'**
  String get hifzMissedAddedNote;

  /// No description provided for @hifzSpotsToRevise.
  ///
  /// In en, this message translates to:
  /// **'Spots to revise'**
  String get hifzSpotsToRevise;

  /// No description provided for @hifzNewExamBtn.
  ///
  /// In en, this message translates to:
  /// **'New exam'**
  String get hifzNewExamBtn;

  /// No description provided for @hifzReviewNowCount.
  ///
  /// In en, this message translates to:
  /// **'Review now ({count})'**
  String hifzReviewNowCount(String count);

  /// No description provided for @sahabaTitle.
  ///
  /// In en, this message translates to:
  /// **'Guess the Companion'**
  String get sahabaTitle;

  /// No description provided for @sahabaDiffEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get sahabaDiffEasy;

  /// No description provided for @sahabaDiffMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sahabaDiffMedium;

  /// No description provided for @sahabaDiffHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get sahabaDiffHard;

  /// No description provided for @sahabaTodayDate.
  ///
  /// In en, this message translates to:
  /// **'Today • {date}'**
  String sahabaTodayDate(String date);

  /// No description provided for @sahabaYesterdayDate.
  ///
  /// In en, this message translates to:
  /// **'Yesterday • {date}'**
  String sahabaYesterdayDate(String date);

  /// No description provided for @sahabaTwoDaysAgoDate.
  ///
  /// In en, this message translates to:
  /// **'2 days ago • {date}'**
  String sahabaTwoDaysAgoDate(String date);

  /// No description provided for @sahabaDaysAgoDate.
  ///
  /// In en, this message translates to:
  /// **'{days} days ago • {date}'**
  String sahabaDaysAgoDate(String days, String date);

  /// No description provided for @sahabaGreetMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get sahabaGreetMorning;

  /// No description provided for @sahabaGreetAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get sahabaGreetAfternoon;

  /// No description provided for @sahabaGreetEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get sahabaGreetEvening;

  /// No description provided for @sahabaJourneyBeginsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey begins now'**
  String get sahabaJourneyBeginsTitle;

  /// No description provided for @sahabaJourneyBeginsBody.
  ///
  /// In en, this message translates to:
  /// **'Answer today’s question to earn your very first medal.'**
  String get sahabaJourneyBeginsBody;

  /// No description provided for @sahabaStreakWaitingTitle.
  ///
  /// In en, this message translates to:
  /// **'Your {days}-day streak is waiting'**
  String sahabaStreakWaitingTitle(String days);

  /// No description provided for @sahabaStreakWaitingBody.
  ///
  /// In en, this message translates to:
  /// **'Answer before midnight to keep it and earn +5 bonus points.'**
  String get sahabaStreakWaitingBody;

  /// No description provided for @sahabaTodayReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Today’s question is ready. A few minutes make a big difference.'**
  String get sahabaTodayReadyBody;

  /// No description provided for @sahabaChestReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your chest is ready!'**
  String get sahabaChestReadyTitle;

  /// No description provided for @sahabaChestReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Daily quests complete. Open the chest in the Arena for free lifelines.'**
  String get sahabaChestReadyBody;

  /// No description provided for @sahabaAlmostRankTitle.
  ///
  /// In en, this message translates to:
  /// **'Almost a new rank'**
  String get sahabaAlmostRankTitle;

  /// No description provided for @sahabaAlmostRankBody.
  ///
  /// In en, this message translates to:
  /// **'Only {pts} points to reach “{rank}”.'**
  String sahabaAlmostRankBody(String pts, String rank);

  /// No description provided for @sahabaMissedCountTitle.
  ///
  /// In en, this message translates to:
  /// **'You have {count} missed questions'**
  String sahabaMissedCountTitle(String count);

  /// No description provided for @sahabaMissedCountBody.
  ///
  /// In en, this message translates to:
  /// **'Every correct answer, even an old one, unlocks a new medal.'**
  String get sahabaMissedCountBody;

  /// No description provided for @sahabaOutstandingTitle.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get sahabaOutstandingTitle;

  /// No description provided for @sahabaOutstandingBody.
  ///
  /// In en, this message translates to:
  /// **'Your accuracy is {pct}% so far. Keep it up!'**
  String sahabaOutstandingBody(String pct);

  /// No description provided for @sahabaWellDoneTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Well done today'**
  String get sahabaWellDoneTodayTitle;

  /// No description provided for @sahabaWellDoneTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Every question brings you closer to the Companions’ stories. See you tomorrow, insha’Allah.'**
  String get sahabaWellDoneTodayBody;

  /// No description provided for @sahabaSeerahRanks.
  ///
  /// In en, this message translates to:
  /// **'Seerah ranks'**
  String get sahabaSeerahRanks;

  /// No description provided for @sahabaSeerahRanksSub.
  ///
  /// In en, this message translates to:
  /// **'Every correct answer brings you closer to the next rank'**
  String get sahabaSeerahRanksSub;

  /// No description provided for @sahabaYourRankUpper.
  ///
  /// In en, this message translates to:
  /// **'YOUR RANK'**
  String get sahabaYourRankUpper;

  /// No description provided for @sahabaPointsUnit.
  ///
  /// In en, this message translates to:
  /// **'points'**
  String get sahabaPointsUnit;

  /// No description provided for @sahabaPtsShort.
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get sahabaPtsShort;

  /// No description provided for @sahabaHighestRankReached.
  ///
  /// In en, this message translates to:
  /// **'👑 You reached the highest rank'**
  String get sahabaHighestRankReached;

  /// No description provided for @sahabaPtsToRank.
  ///
  /// In en, this message translates to:
  /// **'{pts} pts to {rank}'**
  String sahabaPtsToRank(String pts, String rank);

  /// No description provided for @sahabaStatAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get sahabaStatAnswered;

  /// No description provided for @sahabaStatAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get sahabaStatAccuracy;

  /// No description provided for @sahabaStatMedals.
  ///
  /// In en, this message translates to:
  /// **'Medals'**
  String get sahabaStatMedals;

  /// No description provided for @sahabaArenaTitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge Arena'**
  String get sahabaArenaTitle;

  /// No description provided for @sahabaArenaDefaultSub.
  ///
  /// In en, this message translates to:
  /// **'Daily 10 • Survival • quests & rewards'**
  String get sahabaArenaDefaultSub;

  /// No description provided for @sahabaArenaChestSub.
  ///
  /// In en, this message translates to:
  /// **'🎁 Your chest is ready! Open it now'**
  String get sahabaArenaChestSub;

  /// No description provided for @sahabaArenaDailyWaiting.
  ///
  /// In en, this message translates to:
  /// **'Your Daily 10 is waiting'**
  String get sahabaArenaDailyWaiting;

  /// No description provided for @sahabaArenaDailyLeft.
  ///
  /// In en, this message translates to:
  /// **'Finish the Daily 10 • {left} left'**
  String sahabaArenaDailyLeft(String left);

  /// No description provided for @sahabaArenaSurvivalBest.
  ///
  /// In en, this message translates to:
  /// **'Your survival best: {best}'**
  String sahabaArenaSurvivalBest(String best);

  /// No description provided for @sahabaQuestionOfDay.
  ///
  /// In en, this message translates to:
  /// **'🎯 Question of the day'**
  String get sahabaQuestionOfDay;

  /// No description provided for @sahabaPlusPts.
  ///
  /// In en, this message translates to:
  /// **'+{pts} pts'**
  String sahabaPlusPts(String pts);

  /// No description provided for @sahabaWellDone.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get sahabaWellDone;

  /// No description provided for @sahabaNotThisTime.
  ///
  /// In en, this message translates to:
  /// **'Not this time'**
  String get sahabaNotThisTime;

  /// No description provided for @sahabaAnswerPrefix.
  ///
  /// In en, this message translates to:
  /// **'Answer: {answer}'**
  String sahabaAnswerPrefix(String answer);

  /// No description provided for @sahabaDidYouKnow.
  ///
  /// In en, this message translates to:
  /// **'Did you know?'**
  String get sahabaDidYouKnow;

  /// No description provided for @sahabaNiceTry.
  ///
  /// In en, this message translates to:
  /// **'Nice try! Every day is a new chance 🌿'**
  String get sahabaNiceTry;

  /// No description provided for @sahabaMissedBtnLeft.
  ///
  /// In en, this message translates to:
  /// **'A missed question ({count} left)'**
  String sahabaMissedBtnLeft(String count);

  /// No description provided for @sahabaFinishedAll.
  ///
  /// In en, this message translates to:
  /// **'🎉 You finished everything available'**
  String get sahabaFinishedAll;

  /// No description provided for @sahabaNewQuestionIn.
  ///
  /// In en, this message translates to:
  /// **'New question in '**
  String get sahabaNewQuestionIn;

  /// No description provided for @sahabaAcedToday.
  ///
  /// In en, this message translates to:
  /// **'You aced today’s challenge!'**
  String get sahabaAcedToday;

  /// No description provided for @sahabaAttemptDone.
  ///
  /// In en, this message translates to:
  /// **'Today’s attempt is done'**
  String get sahabaAttemptDone;

  /// No description provided for @sahabaKeepStreakTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow to keep your streak 🔥'**
  String get sahabaKeepStreakTomorrow;

  /// No description provided for @sahabaTomorrowNewChance.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow is a new chance, insha’Allah'**
  String get sahabaTomorrowNewChance;

  /// No description provided for @sahabaTomorrowQuestionIn.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow’s question in '**
  String get sahabaTomorrowQuestionIn;

  /// No description provided for @sahabaAnswerMissedBtn.
  ///
  /// In en, this message translates to:
  /// **'Answer a missed question ({count})'**
  String sahabaAnswerMissedBtn(String count);

  /// No description provided for @sahabaYourJourney.
  ///
  /// In en, this message translates to:
  /// **'Your journey'**
  String get sahabaYourJourney;

  /// No description provided for @sahabaJourneySub.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days • {ok} correct'**
  String sahabaJourneySub(String days, String ok);

  /// No description provided for @sahabaMissedSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'📅 Missed questions ({count})'**
  String sahabaMissedSectionTitle(String count);

  /// No description provided for @sahabaMissedSectionSub.
  ///
  /// In en, this message translates to:
  /// **'Answer them any time for half points and unlock medals'**
  String get sahabaMissedSectionSub;

  /// No description provided for @sahabaStartBtn.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get sahabaStartBtn;

  /// No description provided for @sahabaShowMoreBtn.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get sahabaShowMoreBtn;

  /// No description provided for @sahabaMedalsTitle.
  ///
  /// In en, this message translates to:
  /// **'🏅 Medals & gifts'**
  String get sahabaMedalsTitle;

  /// No description provided for @sahabaAllMedalsCollected.
  ///
  /// In en, this message translates to:
  /// **'👑 You collected every medal, masha’Allah!'**
  String get sahabaAllMedalsCollected;

  /// No description provided for @sahabaNextMedalHint.
  ///
  /// In en, this message translates to:
  /// **'One correct answer unlocks the next medal'**
  String get sahabaNextMedalHint;

  /// No description provided for @sahabaLockedMedalSnack.
  ///
  /// In en, this message translates to:
  /// **'🔒 {count} more correct answers to unlock this medal'**
  String sahabaLockedMedalSnack(String count);

  /// No description provided for @sahabaCorrectExcl.
  ///
  /// In en, this message translates to:
  /// **'Correct!'**
  String get sahabaCorrectExcl;

  /// No description provided for @sahabaNewMedal.
  ///
  /// In en, this message translates to:
  /// **'New medal'**
  String get sahabaNewMedal;

  /// No description provided for @sahabaNewRankUnlocked.
  ///
  /// In en, this message translates to:
  /// **'New rank unlocked!'**
  String get sahabaNewRankUnlocked;

  /// No description provided for @sahabaThanksBtn.
  ///
  /// In en, this message translates to:
  /// **'Thank you!'**
  String get sahabaThanksBtn;

  /// No description provided for @sahabaMedalWord.
  ///
  /// In en, this message translates to:
  /// **'Medal'**
  String get sahabaMedalWord;

  /// No description provided for @sahabaYouBadge.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get sahabaYouBadge;

  /// No description provided for @sahabaStartingRank.
  ///
  /// In en, this message translates to:
  /// **'Starting rank'**
  String get sahabaStartingRank;

  /// No description provided for @sahabaPointsToGo.
  ///
  /// In en, this message translates to:
  /// **'{pts} points to go'**
  String sahabaPointsToGo(String pts);

  /// No description provided for @sahabaGotItBadge.
  ///
  /// In en, this message translates to:
  /// **'You got it'**
  String get sahabaGotItBadge;

  /// No description provided for @sahabaMissedBadge.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get sahabaMissedBadge;

  /// No description provided for @sahabaDiffUpToast.
  ///
  /// In en, this message translates to:
  /// **'Difficulty up: {level}'**
  String sahabaDiffUpToast(String level);

  /// No description provided for @sahabaCombo5Toast.
  ///
  /// In en, this message translates to:
  /// **'COMBO! 5 in a row'**
  String get sahabaCombo5Toast;

  /// No description provided for @sahabaOnFire3Toast.
  ///
  /// In en, this message translates to:
  /// **'On fire! 3 in a row'**
  String get sahabaOnFire3Toast;

  /// No description provided for @sahabaInARowToast.
  ///
  /// In en, this message translates to:
  /// **'{count} in a row, amazing!'**
  String sahabaInARowToast(String count);

  /// No description provided for @sahabaLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave the challenge?'**
  String get sahabaLeaveTitle;

  /// No description provided for @sahabaLeaveDailyBody.
  ///
  /// In en, this message translates to:
  /// **'The current question will count as wrong. You can continue the rest later today. The clock keeps running.'**
  String get sahabaLeaveDailyBody;

  /// No description provided for @sahabaLeaveSurvivalBody.
  ///
  /// In en, this message translates to:
  /// **'Your current run will end; your best score is already saved. The clock keeps running.'**
  String get sahabaLeaveSurvivalBody;

  /// No description provided for @sahabaKeepPlaying.
  ///
  /// In en, this message translates to:
  /// **'Keep playing'**
  String get sahabaKeepPlaying;

  /// No description provided for @sahabaLeaveBtn.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get sahabaLeaveBtn;

  /// No description provided for @sahabaArenaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge of the Companions under pressure'**
  String get sahabaArenaSubtitle;

  /// No description provided for @sahabaBestLabel.
  ///
  /// In en, this message translates to:
  /// **'Best {best}'**
  String sahabaBestLabel(String best);

  /// No description provided for @sahabaSkipWord.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get sahabaSkipWord;

  /// No description provided for @sahabaDaily10Title.
  ///
  /// In en, this message translates to:
  /// **'Daily 10'**
  String get sahabaDaily10Title;

  /// No description provided for @sahabaDaily10Sub.
  ///
  /// In en, this message translates to:
  /// **'Same questions for everyone • one attempt'**
  String get sahabaDaily10Sub;

  /// No description provided for @sahabaContinueChallenge.
  ///
  /// In en, this message translates to:
  /// **'Continue • {done}/{total}'**
  String sahabaContinueChallenge(String done, String total);

  /// No description provided for @sahabaStartChallengeBtn.
  ///
  /// In en, this message translates to:
  /// **'Start the challenge'**
  String get sahabaStartChallengeBtn;

  /// No description provided for @sahabaDaily10Rule.
  ///
  /// In en, this message translates to:
  /// **'20 seconds per question. Leaving mid-question counts it as wrong.'**
  String get sahabaDaily10Rule;

  /// No description provided for @sahabaNextChallengeIn.
  ///
  /// In en, this message translates to:
  /// **'Next challenge in '**
  String get sahabaNextChallengeIn;

  /// No description provided for @sahabaCopyChallengeFriends.
  ///
  /// In en, this message translates to:
  /// **'Copy result and challenge friends'**
  String get sahabaCopyChallengeFriends;

  /// No description provided for @sahabaSurvivalTitle.
  ///
  /// In en, this message translates to:
  /// **'Survival'**
  String get sahabaSurvivalTitle;

  /// No description provided for @sahabaSurvivalDesc.
  ///
  /// In en, this message translates to:
  /// **'3 lives and questions that get harder: easy, medium, then hard. How far can you go?'**
  String get sahabaSurvivalDesc;

  /// No description provided for @sahabaStartSurvivalBtn.
  ///
  /// In en, this message translates to:
  /// **'Start survival'**
  String get sahabaStartSurvivalBtn;

  /// No description provided for @sahabaDailyQuestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily quests'**
  String get sahabaDailyQuestsTitle;

  /// No description provided for @sahabaDailyQuestsSub.
  ///
  /// In en, this message translates to:
  /// **'Complete all to open the chest'**
  String get sahabaDailyQuestsSub;

  /// No description provided for @sahabaQuestAnswerToday.
  ///
  /// In en, this message translates to:
  /// **'Answer today’s question'**
  String get sahabaQuestAnswerToday;

  /// No description provided for @sahabaQuestFinishDaily10.
  ///
  /// In en, this message translates to:
  /// **'Finish the Daily 10'**
  String get sahabaQuestFinishDaily10;

  /// No description provided for @sahabaQuest5InRow.
  ///
  /// In en, this message translates to:
  /// **'5 correct in a row'**
  String get sahabaQuest5InRow;

  /// No description provided for @sahabaChestStreak.
  ///
  /// In en, this message translates to:
  /// **'🔥 Chest streak'**
  String get sahabaChestStreak;

  /// No description provided for @sahabaChestWeekHint.
  ///
  /// In en, this message translates to:
  /// **'{progress}/7 • big chest on day 7'**
  String sahabaChestWeekHint(String progress);

  /// No description provided for @sahabaChestOpenedToday.
  ///
  /// In en, this message translates to:
  /// **'Chest opened today'**
  String get sahabaChestOpenedToday;

  /// No description provided for @sahabaOpenChestBtn.
  ///
  /// In en, this message translates to:
  /// **'Open chest (free lifelines)'**
  String get sahabaOpenChestBtn;

  /// No description provided for @sahabaFinishQuestsChest.
  ///
  /// In en, this message translates to:
  /// **'Finish quests to unlock the chest'**
  String get sahabaFinishQuestsChest;

  /// No description provided for @sahabaGetReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready…'**
  String get sahabaGetReady;

  /// No description provided for @sahabaSecondsShort.
  ///
  /// In en, this message translates to:
  /// **'{sec} s'**
  String sahabaSecondsShort(String sec);

  /// No description provided for @sahabaQuestionNumOf.
  ///
  /// In en, this message translates to:
  /// **'Question {num} of {total}'**
  String sahabaQuestionNumOf(String num, String total);

  /// No description provided for @sahabaQuestionNum.
  ///
  /// In en, this message translates to:
  /// **'Question {num}'**
  String sahabaQuestionNum(String num);

  /// No description provided for @sahabaTimeIsUpExcl.
  ///
  /// In en, this message translates to:
  /// **'Time is up!'**
  String get sahabaTimeIsUpExcl;

  /// No description provided for @sahabaWrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'Wrong answer'**
  String get sahabaWrongAnswer;

  /// No description provided for @sahabaResultsBtn.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get sahabaResultsBtn;

  /// No description provided for @sahabaGradePerfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect!'**
  String get sahabaGradePerfect;

  /// No description provided for @sahabaGradeExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent!'**
  String get sahabaGradeExcellent;

  /// No description provided for @sahabaGradeGood.
  ///
  /// In en, this message translates to:
  /// **'Good job'**
  String get sahabaGradeGood;

  /// No description provided for @sahabaGradeTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow will be better'**
  String get sahabaGradeTomorrow;

  /// No description provided for @sahabaGradeNewRecord.
  ///
  /// In en, this message translates to:
  /// **'New record!'**
  String get sahabaGradeNewRecord;

  /// No description provided for @sahabaGradeChampion.
  ///
  /// In en, this message translates to:
  /// **'Seerah champion'**
  String get sahabaGradeChampion;

  /// No description provided for @sahabaGradeWarrior.
  ///
  /// In en, this message translates to:
  /// **'Brave warrior'**
  String get sahabaGradeWarrior;

  /// No description provided for @sahabaGradeGoodStart.
  ///
  /// In en, this message translates to:
  /// **'A good start'**
  String get sahabaGradeGoodStart;

  /// No description provided for @sahabaDaily10ResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily 10 result'**
  String get sahabaDaily10ResultTitle;

  /// No description provided for @sahabaSurvivalOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Survival run over'**
  String get sahabaSurvivalOverTitle;

  /// No description provided for @sahabaPersonalBestBadge.
  ///
  /// In en, this message translates to:
  /// **'Personal best'**
  String get sahabaPersonalBestBadge;

  /// No description provided for @sahabaCombo5TodayBadge.
  ///
  /// In en, this message translates to:
  /// **'Combo ×5 today'**
  String get sahabaCombo5TodayBadge;

  /// No description provided for @sahabaStatCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get sahabaStatCorrect;

  /// No description provided for @sahabaStatWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get sahabaStatWrong;

  /// No description provided for @sahabaStatYourBest.
  ///
  /// In en, this message translates to:
  /// **'Your best'**
  String get sahabaStatYourBest;

  /// No description provided for @sahabaStatTopStage.
  ///
  /// In en, this message translates to:
  /// **'Top stage'**
  String get sahabaStatTopStage;

  /// No description provided for @sahabaPlayAgainBtn.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get sahabaPlayAgainBtn;

  /// No description provided for @sahabaBackToArena.
  ///
  /// In en, this message translates to:
  /// **'Back to the Arena'**
  String get sahabaBackToArena;

  /// No description provided for @sahabaGrandChest.
  ///
  /// In en, this message translates to:
  /// **'Grand chest!'**
  String get sahabaGrandChest;

  /// No description provided for @sahabaChestOpened.
  ///
  /// In en, this message translates to:
  /// **'Chest opened!'**
  String get sahabaChestOpened;

  /// No description provided for @sahabaChestStreakDays.
  ///
  /// In en, this message translates to:
  /// **'🔥 Chest streak: {days} days'**
  String sahabaChestStreakDays(String days);

  /// No description provided for @sahabaAwesomeBtn.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get sahabaAwesomeBtn;

  /// No description provided for @lifeUndoAction.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get lifeUndoAction;

  /// No description provided for @lifeRamadanTitle.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Intentions'**
  String get lifeRamadanTitle;

  /// No description provided for @lifeRamadanCompletedToday.
  ///
  /// In en, this message translates to:
  /// **'🌙 MashaAllah! You completed today’s intentions'**
  String get lifeRamadanCompletedToday;

  /// No description provided for @lifeIntentionRemoved.
  ///
  /// In en, this message translates to:
  /// **'Intention removed'**
  String get lifeIntentionRemoved;

  /// No description provided for @lifeSealTitle.
  ///
  /// In en, this message translates to:
  /// **'Seal your intentions 🔒'**
  String get lifeSealTitle;

  /// No description provided for @lifeSealBody.
  ///
  /// In en, this message translates to:
  /// **'Sealed intentions stay hidden and locked until 1 Ramadan, then open so you can track them day by day. You can still add new ones after sealing.'**
  String get lifeSealBody;

  /// No description provided for @lifeNotYetBtn.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get lifeNotYetBtn;

  /// No description provided for @lifeSealBtn.
  ///
  /// In en, this message translates to:
  /// **'Seal'**
  String get lifeSealBtn;

  /// No description provided for @lifeNextRamadanTitle.
  ///
  /// In en, this message translates to:
  /// **'Next Ramadan 🌙'**
  String get lifeNextRamadanTitle;

  /// No description provided for @lifeRollOverBody.
  ///
  /// In en, this message translates to:
  /// **'Your result ({pct}%) will be saved to your history. Carry over the {count} unfinished intentions?'**
  String lifeRollOverBody(String pct, String count);

  /// No description provided for @lifeStartFreshBtn.
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get lifeStartFreshBtn;

  /// No description provided for @lifeCarryOverBtn.
  ///
  /// In en, this message translates to:
  /// **'Carry over'**
  String get lifeCarryOverBtn;

  /// No description provided for @lifeNewIntention.
  ///
  /// In en, this message translates to:
  /// **'New intention'**
  String get lifeNewIntention;

  /// No description provided for @lifeEditIntention.
  ///
  /// In en, this message translates to:
  /// **'Edit intention'**
  String get lifeEditIntention;

  /// No description provided for @lifeIntentionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Finish the Quran twice'**
  String get lifeIntentionHint;

  /// No description provided for @lifeTrackDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Track it every day of Ramadan'**
  String get lifeTrackDailyTitle;

  /// No description provided for @lifeTrackDailySub.
  ///
  /// In en, this message translates to:
  /// **'30 boxes, tick one each day'**
  String get lifeTrackDailySub;

  /// No description provided for @lifeOneTimeGoalSub.
  ///
  /// In en, this message translates to:
  /// **'A one-time goal'**
  String get lifeOneTimeGoalSub;

  /// No description provided for @lifeQuickIdeas.
  ///
  /// In en, this message translates to:
  /// **'Quick ideas'**
  String get lifeQuickIdeas;

  /// No description provided for @lifeWriteFirstIntention.
  ///
  /// In en, this message translates to:
  /// **'Write your first intention.\nEach one is a point you can track and edit.'**
  String get lifeWriteFirstIntention;

  /// No description provided for @lifeAddOneTap.
  ///
  /// In en, this message translates to:
  /// **'Add with one tap'**
  String get lifeAddOneTap;

  /// No description provided for @lifeUntilRamadan.
  ///
  /// In en, this message translates to:
  /// **'Until Ramadan {year} AH'**
  String lifeUntilRamadan(String year);

  /// No description provided for @lifeDaysWord.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get lifeDaysWord;

  /// No description provided for @lifePrepareRamadanSub.
  ///
  /// In en, this message translates to:
  /// **'Prepare now; whoever plans for Ramadan meets it with a clear heart and clear intentions.'**
  String get lifePrepareRamadanSub;

  /// No description provided for @lifeSealedWaiting.
  ///
  /// In en, this message translates to:
  /// **'🔒 {count} sealed intentions wait for 1 Ramadan'**
  String lifeSealedWaiting(String count);

  /// No description provided for @lifeSealWrittenBtn.
  ///
  /// In en, this message translates to:
  /// **'Seal written intentions'**
  String get lifeSealWrittenBtn;

  /// No description provided for @lifeRamadanKareem.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Kareem 🌙'**
  String get lifeRamadanKareem;

  /// No description provided for @lifeDayOf30.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of 30'**
  String lifeDayOf30(String day);

  /// No description provided for @lifeLastTenBanner.
  ///
  /// In en, this message translates to:
  /// **'🌟 The last ten: strive, and seek Laylat al-Qadr in its odd nights.'**
  String get lifeLastTenBanner;

  /// No description provided for @lifeSmallDeedToday.
  ///
  /// In en, this message translates to:
  /// **'Small deed for today'**
  String get lifeSmallDeedToday;

  /// No description provided for @lifeEidMubarakHeading.
  ///
  /// In en, this message translates to:
  /// **'🌙 Eid Mubarak. How did it go?'**
  String get lifeEidMubarakHeading;

  /// No description provided for @lifeAfterMsgGreat.
  ///
  /// In en, this message translates to:
  /// **'MashaAllah! A fruitful Ramadan. May Allah keep you steady after it.'**
  String get lifeAfterMsgGreat;

  /// No description provided for @lifeAfterMsgGood.
  ///
  /// In en, this message translates to:
  /// **'Good steps. What you missed can be made up by consistency.'**
  String get lifeAfterMsgGood;

  /// No description provided for @lifeAfterMsgGentle.
  ///
  /// In en, this message translates to:
  /// **'Don’t be sad; Allah loves small, steady deeds. Begin again next Ramadan.'**
  String get lifeAfterMsgGentle;

  /// No description provided for @lifeWriteNextRamadan.
  ///
  /// In en, this message translates to:
  /// **'Write for next Ramadan'**
  String get lifeWriteNextRamadan;

  /// No description provided for @lifeNoIntentionsThisYear.
  ///
  /// In en, this message translates to:
  /// **'No intentions this year. Start now for next Ramadan.'**
  String get lifeNoIntentionsThisYear;

  /// No description provided for @lifePastRamadans.
  ///
  /// In en, this message translates to:
  /// **'Your past Ramadans'**
  String get lifePastRamadans;

  /// No description provided for @lifeIntentionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} intentions'**
  String lifeIntentionsCount(String count);

  /// No description provided for @lifeSealedIntention.
  ///
  /// In en, this message translates to:
  /// **'Sealed intention'**
  String get lifeSealedIntention;

  /// No description provided for @lifeDailyFreq.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get lifeDailyFreq;

  /// No description provided for @lifeOnceFreq.
  ///
  /// In en, this message translates to:
  /// **'Once'**
  String get lifeOnceFreq;

  /// No description provided for @lifeYourAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'At Your Age'**
  String get lifeYourAgeTitle;

  /// No description provided for @lifeGoalAtAge.
  ///
  /// In en, this message translates to:
  /// **'My goal at age {age}'**
  String lifeGoalAtAge(String age);

  /// No description provided for @lifeGoalYearHint.
  ///
  /// In en, this message translates to:
  /// **'What do you want to achieve this year?'**
  String get lifeGoalYearHint;

  /// No description provided for @lifeChangeBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Change birth date'**
  String get lifeChangeBirthDate;

  /// No description provided for @lifeGridTitle.
  ///
  /// In en, this message translates to:
  /// **'Your life grid'**
  String get lifeGridTitle;

  /// No description provided for @lifeGridSub.
  ///
  /// In en, this message translates to:
  /// **'Each circle is a year. Gold-dotted years hold stories. Tap any year.'**
  String get lifeGridSub;

  /// No description provided for @lifeDuaFortyTitle.
  ///
  /// In en, this message translates to:
  /// **'The dua of turning forty'**
  String get lifeDuaFortyTitle;

  /// No description provided for @lifeHadithLifespan.
  ///
  /// In en, this message translates to:
  /// **'“The lifespans of my Ummah are between sixty and seventy, and few exceed that.” — al-Tirmidhi'**
  String get lifeHadithLifespan;

  /// No description provided for @lifeAgesApproxNote.
  ///
  /// In en, this message translates to:
  /// **'Ages are approximate; historians differ on some.'**
  String get lifeAgesApproxNote;

  /// No description provided for @lifeAgeIntro.
  ///
  /// In en, this message translates to:
  /// **'Discover what the Companions and scholars did at your age'**
  String get lifeAgeIntro;

  /// No description provided for @lifePickBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Pick your birth date'**
  String get lifePickBirthDate;

  /// No description provided for @lifeChirp1.
  ///
  /// In en, this message translates to:
  /// **'Every day is an opportunity. Ask: what did I do with it?'**
  String get lifeChirp1;

  /// No description provided for @lifeChirp2.
  ///
  /// In en, this message translates to:
  /// **'The Companions were human like you; they simply started early.'**
  String get lifeChirp2;

  /// No description provided for @lifeChirp3.
  ///
  /// In en, this message translates to:
  /// **'Seize your youth before old age.'**
  String get lifeChirp3;

  /// No description provided for @lifeHappyBirthday.
  ///
  /// In en, this message translates to:
  /// **'🎂 Happy birthday! A new year, a new goal'**
  String get lifeHappyBirthday;

  /// No description provided for @lifeYouAreLabel.
  ///
  /// In en, this message translates to:
  /// **'You are'**
  String get lifeYouAreLabel;

  /// No description provided for @lifeYearsUnit.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get lifeYearsUnit;

  /// No description provided for @lifeDaysLived.
  ///
  /// In en, this message translates to:
  /// **'days lived'**
  String get lifeDaysLived;

  /// No description provided for @lifePrayersPassed.
  ///
  /// In en, this message translates to:
  /// **'prayers passed'**
  String get lifePrayersPassed;

  /// No description provided for @lifeRamadansPassed.
  ///
  /// In en, this message translates to:
  /// **'Ramadans'**
  String get lifeRamadansPassed;

  /// No description provided for @lifeDaysToBirthday.
  ///
  /// In en, this message translates to:
  /// **'{days} days to your birthday'**
  String lifeDaysToBirthday(String days);

  /// No description provided for @lifeRoleModelOfDay.
  ///
  /// In en, this message translates to:
  /// **'Role model of the day · age {age}'**
  String lifeRoleModelOfDay(String age);

  /// No description provided for @lifeSavedFilter.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get lifeSavedFilter;

  /// No description provided for @lifeSavedStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'⭐ Your saved stories'**
  String get lifeSavedStoriesTitle;

  /// No description provided for @lifeAtAgeHeading.
  ///
  /// In en, this message translates to:
  /// **'At age {age}'**
  String lifeAtAgeHeading(String age);

  /// No description provided for @lifeYourAgeTag.
  ///
  /// In en, this message translates to:
  /// **' (you)'**
  String get lifeYourAgeTag;

  /// No description provided for @lifeNothingSavedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet. Tap ⭐ on any story.'**
  String get lifeNothingSavedYet;

  /// No description provided for @lifeNoStoryAtAge.
  ///
  /// In en, this message translates to:
  /// **'No recorded story at this age, but here are the nearest:'**
  String get lifeNoStoryAtAge;

  /// No description provided for @lifeAgeTagShort.
  ///
  /// In en, this message translates to:
  /// **'age {age}'**
  String lifeAgeTagShort(String age);

  /// No description provided for @lifeWhatLiesAhead.
  ///
  /// In en, this message translates to:
  /// **'What lies ahead'**
  String get lifeWhatLiesAhead;

  /// No description provided for @lifeGoalThisYear.
  ///
  /// In en, this message translates to:
  /// **'My goal for this year'**
  String get lifeGoalThisYear;

  /// No description provided for @lifeWriteOneGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Write one goal you commit to at this age'**
  String get lifeWriteOneGoalHint;

  /// No description provided for @lifeGoalYearPassed.
  ///
  /// In en, this message translates to:
  /// **'A year has passed. Did you? Tap to write a new goal'**
  String get lifeGoalYearPassed;

  /// No description provided for @lifeDuaJarTitle.
  ///
  /// In en, this message translates to:
  /// **'Dua Jar'**
  String get lifeDuaJarTitle;

  /// No description provided for @lifeJarFullSnack.
  ///
  /// In en, this message translates to:
  /// **'🫙 Your jar is full today. May Allah accept'**
  String get lifeJarFullSnack;

  /// No description provided for @lifeWhoPrayFor.
  ///
  /// In en, this message translates to:
  /// **'Who would you like to pray for?'**
  String get lifeWhoPrayFor;

  /// No description provided for @lifeNameOrDescHint.
  ///
  /// In en, this message translates to:
  /// **'A name or description'**
  String get lifeNameOrDescHint;

  /// No description provided for @lifeAddToJarBtn.
  ///
  /// In en, this message translates to:
  /// **'Add to the jar'**
  String get lifeAddToJarBtn;

  /// No description provided for @lifeRemovedFromJar.
  ///
  /// In en, this message translates to:
  /// **'Removed from the jar'**
  String get lifeRemovedFromJar;

  /// No description provided for @lifeAddSomeoneBtn.
  ///
  /// In en, this message translates to:
  /// **'Add someone'**
  String get lifeAddSomeoneBtn;

  /// No description provided for @lifeJarEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your jar is empty'**
  String get lifeJarEmptyTitle;

  /// No description provided for @lifePrayedForCount.
  ///
  /// In en, this message translates to:
  /// **'Prayed for {done} of {total}'**
  String lifePrayedForCount(String done, String total);

  /// No description provided for @lifeBestStreakColon.
  ///
  /// In en, this message translates to:
  /// **'Best streak: {best}'**
  String lifeBestStreakColon(String best);

  /// No description provided for @lifePrayedForAllBtn.
  ///
  /// In en, this message translates to:
  /// **'Prayed for all 🤲'**
  String get lifePrayedForAllBtn;

  /// No description provided for @lifeTodayJarComplete.
  ///
  /// In en, this message translates to:
  /// **'✨ Today’s jar is complete'**
  String get lifeTodayJarComplete;

  /// No description provided for @lifeSuggestedDuaTap.
  ///
  /// In en, this message translates to:
  /// **'Suggested dua · tap for another'**
  String get lifeSuggestedDuaTap;

  /// No description provided for @lifeJarEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add people you love and return daily to pray for them. A Muslim’s dua for his brother in his absence is answered, and an angel says: “Ameen, and for you the same.”'**
  String get lifeJarEmptyBody;

  /// No description provided for @lifePrayedTimes.
  ///
  /// In en, this message translates to:
  /// **'Prayed {count} times'**
  String lifePrayedTimes(String count);

  /// No description provided for @lifeBlessingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Blessings'**
  String get lifeBlessingsTitle;

  /// No description provided for @lifeBlessingsCompleteSnack.
  ///
  /// In en, this message translates to:
  /// **'🌴 Alhamdulillah, today’s 3 blessings are complete'**
  String get lifeBlessingsCompleteSnack;

  /// No description provided for @lifeNoOldBlessings.
  ///
  /// In en, this message translates to:
  /// **'No older blessings yet. Come back tomorrow for memories.'**
  String get lifeNoOldBlessings;

  /// No description provided for @lifeStageSeed.
  ///
  /// In en, this message translates to:
  /// **'A seed of gratitude'**
  String get lifeStageSeed;

  /// No description provided for @lifeStageSprout.
  ///
  /// In en, this message translates to:
  /// **'A sprout of gratitude'**
  String get lifeStageSprout;

  /// No description provided for @lifeStageTree.
  ///
  /// In en, this message translates to:
  /// **'A tree of gratitude'**
  String get lifeStageTree;

  /// No description provided for @lifeStagePalm.
  ///
  /// In en, this message translates to:
  /// **'A palm of gratitude'**
  String get lifeStagePalm;

  /// No description provided for @lifeBlessingsCounted.
  ///
  /// In en, this message translates to:
  /// **'{count} blessings counted'**
  String lifeBlessingsCounted(String count);

  /// No description provided for @lifeTodayBlessingsHeading.
  ///
  /// In en, this message translates to:
  /// **'Today’s blessings ({count}/{max})'**
  String lifeTodayBlessingsHeading(String count, String max);

  /// No description provided for @lifeBlessingsVerseNote.
  ///
  /// In en, this message translates to:
  /// **'“If you tried to count Allah’s blessings, you could not enumerate them.” (16:18)\nAllah’s blessings upon us are beyond counting; we pause for three each day simply to remind our hearts and feel His grace.'**
  String get lifeBlessingsVerseNote;

  /// No description provided for @lifeAlhamdulillahForHint.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah for…'**
  String get lifeAlhamdulillahForHint;

  /// No description provided for @lifeBlessingsDoneBanner.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah, you noted 3 blessings today — and Allah’s blessings never end. See you tomorrow with a grateful heart.'**
  String get lifeBlessingsDoneBanner;

  /// No description provided for @lifeRemindOldBlessing.
  ///
  /// In en, this message translates to:
  /// **'💌 Remind me of an old blessing'**
  String get lifeRemindOldBlessing;

  /// No description provided for @lifePreviousDays.
  ///
  /// In en, this message translates to:
  /// **'Previous days'**
  String get lifePreviousDays;

  /// No description provided for @ghazawatTitle.
  ///
  /// In en, this message translates to:
  /// **'Campaigns of the Prophet ﷺ'**
  String get ghazawatTitle;

  /// No description provided for @ghazawatExperimentalBadge.
  ///
  /// In en, this message translates to:
  /// **'Experimental'**
  String get ghazawatExperimentalBadge;

  /// No description provided for @ghazawatSoonBadge.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get ghazawatSoonBadge;

  /// No description provided for @ghazawatIntroBanner.
  ///
  /// In en, this message translates to:
  /// **'Experimental: animated scenes that re-enact each campaign on its map. An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted.'**
  String get ghazawatIntroBanner;

  /// No description provided for @ghazwaBadrName.
  ///
  /// In en, this message translates to:
  /// **'The Battle of Badr'**
  String get ghazwaBadrName;

  /// No description provided for @ghazwaUhudName.
  ///
  /// In en, this message translates to:
  /// **'The Battle of Uhud'**
  String get ghazwaUhudName;

  /// No description provided for @ghazwaKhandaqName.
  ///
  /// In en, this message translates to:
  /// **'The Battle of the Trench'**
  String get ghazwaKhandaqName;

  /// No description provided for @ghazwaFathName.
  ///
  /// In en, this message translates to:
  /// **'The Conquest of Makkah'**
  String get ghazwaFathName;

  /// No description provided for @ghazwaHunaynName.
  ///
  /// In en, this message translates to:
  /// **'The Battle of Hunayn'**
  String get ghazwaHunaynName;

  /// No description provided for @ghazwaMuslimsSide.
  ///
  /// In en, this message translates to:
  /// **'Muslims'**
  String get ghazwaMuslimsSide;

  /// No description provided for @ghazwaQurayshSide.
  ///
  /// In en, this message translates to:
  /// **'Quraysh'**
  String get ghazwaQurayshSide;

  /// No description provided for @ghazwaConfederatesSide.
  ///
  /// In en, this message translates to:
  /// **'Confederates'**
  String get ghazwaConfederatesSide;

  /// No description provided for @ghazwaIdolsSide.
  ///
  /// In en, this message translates to:
  /// **'Idols'**
  String get ghazwaIdolsSide;

  /// No description provided for @ghazwaMartyrsLabel.
  ///
  /// In en, this message translates to:
  /// **'Martyrs'**
  String get ghazwaMartyrsLabel;

  /// No description provided for @ghazwaSlainLabel.
  ///
  /// In en, this message translates to:
  /// **'Slain'**
  String get ghazwaSlainLabel;

  /// No description provided for @ghazwaCaptivesLabel.
  ///
  /// In en, this message translates to:
  /// **'Captives'**
  String get ghazwaCaptivesLabel;

  /// No description provided for @ghazwaSlainKhandama.
  ///
  /// In en, this message translates to:
  /// **'Slain at Khandama'**
  String get ghazwaSlainKhandama;

  /// No description provided for @ghazwaSceneNum.
  ///
  /// In en, this message translates to:
  /// **'SCENE {num}'**
  String ghazwaSceneNum(String num);

  /// No description provided for @ghazwaDisclaimer1.
  ///
  /// In en, this message translates to:
  /// **'An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted: soldiers are dots, light is a symbol.'**
  String get ghazwaDisclaimer1;

  /// No description provided for @ghazwaDisclaimer2.
  ///
  /// In en, this message translates to:
  /// **'An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted: soldiers are dots (each dot = two fighters), light is a symbol.'**
  String get ghazwaDisclaimer2;

  /// No description provided for @ghazwaBadrEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Victory on 17 Ramadan'**
  String get ghazwaBadrEndTitle;

  /// No description provided for @ghazwaBadrEndNote.
  ///
  /// In en, this message translates to:
  /// **'‘Ubayda ibn al-Harith is counted among the fourteen: he died of his wounds after the battle.'**
  String get ghazwaBadrEndNote;

  /// No description provided for @ghazwaUhudEndTitle.
  ///
  /// In en, this message translates to:
  /// **'A lesson never forgotten'**
  String get ghazwaUhudEndTitle;

  /// No description provided for @ghazwaUhudArchersStat.
  ///
  /// In en, this message translates to:
  /// **'archers left their post'**
  String get ghazwaUhudArchersStat;

  /// No description provided for @ghazwaUhudEndNote.
  ///
  /// In en, this message translates to:
  /// **'Holding to orders wins victories; abandoning them — even for spoils — turns the tide. Uhud remains a lesson in patience and devotion.'**
  String get ghazwaUhudEndNote;

  /// No description provided for @ghazwaKhandaqEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Victory through patience & cunning'**
  String get ghazwaKhandaqEndTitle;

  /// No description provided for @ghazwaKhandaqSiegeStat.
  ///
  /// In en, this message translates to:
  /// **'nights of siege'**
  String get ghazwaKhandaqSiegeStat;

  /// No description provided for @ghazwaKhandaqEndNote.
  ///
  /// In en, this message translates to:
  /// **'A trench they dug, patience that held them, a ruse that split the coalition, and a wind that ended the siege.'**
  String get ghazwaKhandaqEndNote;

  /// No description provided for @ghazwaFathEndTitle.
  ///
  /// In en, this message translates to:
  /// **'The Greatest Conquest'**
  String get ghazwaFathEndTitle;

  /// No description provided for @ghazwaFathIdolsStat.
  ///
  /// In en, this message translates to:
  /// **'idols brought down'**
  String get ghazwaFathIdolsStat;

  /// No description provided for @ghazwaFathDaysStat.
  ///
  /// In en, this message translates to:
  /// **'days in Makkah'**
  String get ghazwaFathDaysStat;

  /// No description provided for @ghazwaFathEndNote.
  ///
  /// In en, this message translates to:
  /// **'They entered Makkah with almost no fighting — and he said to its people: “Go — you are free.”'**
  String get ghazwaFathEndNote;

  /// No description provided for @weeklyShareTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get weeklyShareTooltip;

  /// No description provided for @weeklyEmptyPrompt.
  ///
  /// In en, this message translates to:
  /// **'No prayers logged this week yet. Start from your garden on Home 🌱'**
  String get weeklyEmptyPrompt;

  /// No description provided for @weeklyShareTreeBtn.
  ///
  /// In en, this message translates to:
  /// **'Share your weekly tree'**
  String get weeklyShareTreeBtn;

  /// No description provided for @weeklyFridayNote.
  ///
  /// In en, this message translates to:
  /// **'Every Friday evening you get a notification with your weekly summary.'**
  String get weeklyFridayNote;

  /// No description provided for @ornamentScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Ornament of the month'**
  String get ornamentScreenTitle;

  /// No description provided for @ornamentShareHeader.
  ///
  /// In en, this message translates to:
  /// **'Ornament of {month} {year} AH'**
  String ornamentShareHeader(String month, String year);

  /// No description provided for @ornamentLitPrayers.
  ///
  /// In en, this message translates to:
  /// **'You lit {prayed} of {possible} prayers this month'**
  String ornamentLitPrayers(String prayed, String possible);

  /// No description provided for @ornamentDesc.
  ///
  /// In en, this message translates to:
  /// **'Each ring is a prayer, each petal a day. The more you keep, the more it glows — and it looks different every month. Share it or save it as a phone wallpaper.'**
  String get ornamentDesc;

  /// No description provided for @ornamentShareSaveBtn.
  ///
  /// In en, this message translates to:
  /// **'Share / save as image'**
  String get ornamentShareSaveBtn;

  /// No description provided for @hijriEraSuffix.
  ///
  /// In en, this message translates to:
  /// **'AH'**
  String get hijriEraSuffix;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'hi',
    'id',
    'it',
    'tr',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
