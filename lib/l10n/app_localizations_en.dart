// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Boshra';

  @override
  String get onboarding1Title =>
      'Bushra... Your companion on the path of goodness';

  @override
  String get onboarding1Desc =>
      'Make your day closer to Allah, with simple steps and acts of worship always present with you.';

  @override
  String get onboarding2Title =>
      'Everything you need for your worship, in one place';

  @override
  String get onboarding2Desc =>
      'Quran, prayer times, Adhkar, Qibla, and supplications... in a simple experience.';

  @override
  String get onboarding3Title => 'A small step every day... makes a big impact';

  @override
  String get onboarding3Desc =>
      'Build your faith habits, and seize the moments of your day.';

  @override
  String get startJourney => 'Start your journey';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navAzkar => 'Azkar';

  @override
  String get navQibla => 'Qibla';

  @override
  String get navRadio => 'Radio';

  @override
  String get navMore => 'More';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'Until $prayerName';
  }

  @override
  String get greeting => 'Assalamu Alaikum👋';

  @override
  String get surahs => 'Surahs';

  @override
  String get juzs => 'Juzs';

  @override
  String get prayerSettingsTitle => 'Prayer and Adhan Settings';

  @override
  String get prePrayerAlertTitle => 'Pre-Prayer Alert (Before Adhan)';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes minutes before Adhan';
  }

  @override
  String get enablePrayerAlertsTitle => 'Enable Prayer Alerts';

  @override
  String get fajr => 'Fajr';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String get ayahOfTheDay => 'Ayah of the Day';

  @override
  String get listen => 'Listen';

  @override
  String get tafseer => 'Tafseer';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • Verse $verseNumber';
  }

  @override
  String get dailyWird => 'Complete Your Daily Wird';

  @override
  String get morningAzkar => 'Morning Azkar';

  @override
  String get eveningAzkar => 'Evening Azkar';

  @override
  String get continueReading => 'Continue';

  @override
  String get morningAzkarNotificationTitle => 'Morning Azkar 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'Start your day with the remembrance of Allah';

  @override
  String get eveningAzkarNotificationTitle => 'Evening Azkar 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'End your day with the remembrance of Allah';

  @override
  String get quickAccess => 'Quick Access';

  @override
  String get qibla => 'Qibla';

  @override
  String get recitation => 'Recitation';

  @override
  String get quran => 'Quran';

  @override
  String get quranRadio => 'Quran Radio';

  @override
  String get azkar => 'Azkar';

  @override
  String get continueReadingCardTitle => 'Continue Reading';

  @override
  String surahName(String surahName) {
    return 'Surah $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'Ayah $number';
  }

  @override
  String get selectedRecitationTitle => 'Selected Recitation';

  @override
  String get live => 'Live';

  @override
  String get quranScreenTitle => 'The Holy Quran';

  @override
  String get startQuranJourney => 'Start your journey with the Quran';

  @override
  String get openSurahAndRead => 'Open a Surah and start reading';

  @override
  String get browseSurahs => 'Browse Surahs';

  @override
  String get searchSurah => 'Search for a Surah...';

  @override
  String get tabSurahs => 'Surahs';

  @override
  String get tabJuzs => 'Juzs';

  @override
  String get tabHizbs => 'Hizbs';

  @override
  String get meccan => 'Meccan';

  @override
  String get medinan => 'Medinan';

  @override
  String ayahsCount(Object count) {
    return '$count Verses';
  }

  @override
  String get tafsirOption => 'Tafsir';

  @override
  String get recitationOption => 'Recitation';

  @override
  String get downloadOption => 'Download';

  @override
  String get shareOption => 'Share';

  @override
  String get infoOption => 'Information';

  @override
  String get copyOption => 'Copy';

  @override
  String get copiedSuccessfully => 'Ayah copied to clipboard';

  @override
  String get azkarScreenTitle => 'Azkar';

  @override
  String get azkarScreenSubtitle => 'Close to Allah... in every moment';

  @override
  String get azkarCategoryMorning => 'Morning Azkar';

  @override
  String get azkarCategoryMorningSub => 'Remembrances for the morning';

  @override
  String get azkarCategoryEvening => 'Evening Azkar';

  @override
  String get azkarCategoryEveningSub => 'Remembrances for the evening';

  @override
  String get azkarCategoryPrayer => 'After Prayer';

  @override
  String get azkarCategoryPrayerSub => 'Remembrances after prayer';

  @override
  String get azkarCategorySleep => 'Sleep Azkar';

  @override
  String get azkarCategorySleepSub => 'Remembrances before sleep';

  @override
  String get azkarCategoryProtection => 'Protection Azkar';

  @override
  String get azkarCategoryProtectionSub => 'For protection and tranquility';

  @override
  String get azkarCategoryDaily => 'Daily Azkar';

  @override
  String get azkarCategoryDailySub => 'Various remembrances for the day';

  @override
  String get azkarAllCategories => 'All Categories';

  @override
  String get quranMessageNotificationTitle => 'Message from the Quran 🌿';

  @override
  String get saveBookmark => 'Save Bookmark';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'Bookmark saved at Surah $surahName Ayah $ayahNumber';
  }

  @override
  String get qiblaDirection => 'Qibla Direction';

  @override
  String get qiblaAccurate => 'Qibla is Accurate';

  @override
  String get youAreFacingQibla => 'You are now facing the Qibla';

  @override
  String get qiblaCalibration => 'Qibla Calibration';

  @override
  String get qiblaCalibrationDesc =>
      'Please move your phone slowly in a figure-8 motion until the compass is calibrated.';

  @override
  String get findingLocation => 'Finding location...';

  @override
  String get locationPermissionError =>
      'Unable to access location. Please enable GPS.';

  @override
  String get locationPermissionTitle => 'Allow Location Access';

  @override
  String get locationPermissionDesc =>
      'We need your location to accurately calculate the Qibla direction based on your current position.';

  @override
  String get preciseQibla => 'Precise Qibla';

  @override
  String get exactLocation => 'Your Exact Location';

  @override
  String get alwaysUpToDate => 'Always Up to Date';

  @override
  String get allowLocationBtn => 'Allow Location Access';

  @override
  String get notNow => 'Not Now';

  @override
  String get startupLocationTitle => 'Location Access';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'We need your location for accurate Prayer Times and Qibla direction.\n\nIf you choose not to allow, we will use your last saved location: $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'We need your location for accurate Prayer Times and Qibla direction.\n\nIf you choose not to allow, we will use the default location: Mecca, Saudi Arabia.';

  @override
  String get moreScreenTitle => 'More';

  @override
  String get generalSettings => 'General';

  @override
  String get appearance => 'Appearance';

  @override
  String get systemDefault => 'System Default';

  @override
  String get appLanguage => 'App Language';

  @override
  String get alertsSettings => 'Alerts';

  @override
  String get notifications => 'Notifications';

  @override
  String get adhanAndReminders => 'Adhan & prayer reminders';

  @override
  String get dataAndStorage => 'Data & Storage';

  @override
  String get storage => 'Storage';

  @override
  String get storageDesc => 'Manage downloaded Surahs';

  @override
  String get infoAndSupport => 'Info & Support';

  @override
  String get privacyAndPermissions => 'Privacy & Permissions';

  @override
  String get aboutBoshra => 'About Boshra';

  @override
  String get downloadedOption => 'Downloaded';

  @override
  String get totalUsed => 'Total Used';

  @override
  String get systemApp => 'System (App Size)';

  @override
  String get downloadedSurahs => 'Downloaded Surahs';

  @override
  String get cache => 'Cache';

  @override
  String get manageDownloads => 'Manage Downloads';

  @override
  String get clearCache => 'Clear Cache';

  @override
  String get clearAllDownloads => 'Clear All Downloads';

  @override
  String get clearWarning =>
      'This will remove all downloaded content and cannot be undone.';

  @override
  String get notEnoughSpace => 'Not enough storage space (Limit 3GB reached).';

  @override
  String get clearCacheWarning =>
      'Are you sure? This will delete some temporary data like your saved location.';

  @override
  String get clearAllData => 'Clear All Data';

  @override
  String get clearDataWarning =>
      'Are you sure? This will delete all your data, settings, and downloads. The app will return to its initial state.';

  @override
  String get yesClear => 'Yes, Clear';

  @override
  String get cancel => 'Cancel';

  @override
  String get yourPrivacyMatters => 'Your privacy matters to us.';

  @override
  String get privacyRequestsDesc =>
      'Boshra requests only the permissions needed to provide its features.';

  @override
  String get permissions => 'Permissions';

  @override
  String get locationPermDesc =>
      'Used to calculate accurate prayer times and determine the Qibla direction based on your location.';

  @override
  String get statusAllowed => 'Allowed';

  @override
  String get statusDenied => 'Denied';

  @override
  String get notificationsPermDesc =>
      'Used to send prayer times, Adhan alerts, and Azkar reminders.';

  @override
  String get yourData => 'Your Data';

  @override
  String get yourDataDesc1 => 'Boshra does not require an account or sign-in.';

  @override
  String get yourDataDesc2 =>
      'Your preferences, downloaded content, and local app settings may be stored on your device to provide the app\'s features.';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyPolicyDesc =>
      'Learn how Boshra collects, uses, stores, and protects information.';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get termsDesc => 'Read the terms governing your use of Boshra.';

  @override
  String get dataAndPrivacy => 'Data & Privacy';

  @override
  String get dataPrivacyDesc =>
      'Learn about the information processed by Boshra and your privacy choices.';

  @override
  String get permissionManagement => 'Permission Management';

  @override
  String get manageLocationPerm => 'Manage Location Permission';

  @override
  String get manageLocationDesc =>
      'Open your device settings to change location access.';

  @override
  String get manageNotificationsPerm => 'Manage Notification Permission';

  @override
  String get manageNotificationsDesc =>
      'Open your device settings to change notification access.';

  @override
  String get localData => 'Local Data';

  @override
  String get clearLocalDataDesc =>
      'Remove locally stored Boshra data from this device.';

  @override
  String get clearDownloadsDesc =>
      'Remove downloaded Quran audio and other offline content.';

  @override
  String get privacyNote => 'Privacy Note';

  @override
  String get privacyNoteDesc =>
      'Boshra uses location only for features that require it, such as Prayer Times and Qibla direction.';

  @override
  String get boshraTagline =>
      'Your daily companion for Quran, prayer and remembrance.';

  @override
  String get boshraAboutDesc =>
      'Boshra is an Islamic companion designed to make everyday worship easier, calmer, and more accessible.';

  @override
  String get whatYouCanDo => 'What you can do with Boshra';

  @override
  String get quranDesc =>
      'Read the Quran with a clean and comfortable reading experience.';

  @override
  String get quranRecitation => 'Quran Recitation';

  @override
  String get quranRecitationDesc =>
      'Listen to Quran recitations from your preferred reciter.';

  @override
  String get azkarDesc =>
      'Keep your daily remembrance close with organized and easy-to-use Azkar.';

  @override
  String get prayerTimesDesc =>
      'Get accurate prayer times based on your location.';

  @override
  String get qiblaDesc =>
      'Find the direction of the Kaaba using your device\'s location and compass.';

  @override
  String get reminders => 'Reminders';

  @override
  String get remindersDesc =>
      'Receive timely reminders to help you stay connected throughout the day.';

  @override
  String get appInfo => 'App Information';

  @override
  String get version => 'Version';

  @override
  String get buildNumber => 'Build';

  @override
  String get moreOptions => 'More';

  @override
  String get rateBoshra => 'Rate Boshra';

  @override
  String get rateBoshraDesc => 'Support Boshra by leaving a review.';

  @override
  String get shareBoshra => 'Share Boshra';

  @override
  String get shareBoshraDesc => 'Share Boshra with family and friends.';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get contactUsDesc => 'Get in touch with Mahmoud Ashraf.';

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String get openSourceDesc =>
      'View the licenses for third-party open-source software used by Boshra.';

  @override
  String get madeWithCare =>
      'Made with care for everyone seeking a closer connection with the Quran and remembrance.';

  @override
  String get locationText => 'Location';

  @override
  String get privacyPolicyText => 'Privacy Policy';

  @override
  String get clearLocalDataText => 'Clear Local Data';

  @override
  String get prayerTimesText => 'Prayer Times';

  @override
  String get themeLight => 'Light';

  @override
  String get themeLightDesc => 'Clean warm cream interface';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeDarkDesc => 'Deep olive dark interface';

  @override
  String get themeSystem => 'System';

  @override
  String get themeSystemDesc => 'Follow device settings';

  @override
  String get soundType => 'Notification Type';

  @override
  String get soundSilent => 'Silent (No sound)';

  @override
  String get soundShort => 'Short Beep';

  @override
  String get soundAdhan => 'Full Adhan';

  @override
  String get prePrayerAlertDesc => 'Alert me before Adhan by';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'It’s time for $prayerName prayer';
  }

  @override
  String get prayerNotifBody => 'Hasten to the prayer';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return '$prayerName prayer is near';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return '$minutes minutes left until the Adhan';
  }

  @override
  String get notifDisabledTitle => 'Notifications are turned off';

  @override
  String get notifDisabledDesc =>
      'Turn notifications on so the Adhan and reminders reach you on time.';

  @override
  String get exactAlarmTitle => 'Exact alarms are off';

  @override
  String get exactAlarmDesc =>
      'Allow “Alarms & reminders” so the Adhan arrives at the exact time.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get retry => 'Retry';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorNoInternet =>
      'No internet connection. Check your connection and try again.';

  @override
  String get errorLoadFailed => 'Couldn’t load the content.';

  @override
  String get downloadingProgress => 'Downloading…';

  @override
  String get downloadSuccess => 'Downloaded successfully';

  @override
  String get downloadFailed => 'Download failed. Please try again.';

  @override
  String get shareFailed => 'Couldn’t create the image. Please try again.';

  @override
  String get audioLoadFailed =>
      'Couldn’t play the audio. Check your connection.';

  @override
  String get radioLoadFailed => 'Couldn’t load radio stations';

  @override
  String get continueReadingBtn => 'Continue Reading';

  @override
  String get permSetupTitle => 'Never miss a prayer';

  @override
  String get permSetupSubtitle =>
      'Allow a few permissions once so the Adhan and reminders always arrive on time — even when the app is closed.';

  @override
  String get permNotifTitle => 'Notifications';

  @override
  String get permNotifDesc =>
      'To show the Adhan, prayer reminders, Azkar and Quran messages.';

  @override
  String get permExactTitle => 'Alarms & reminders';

  @override
  String get permExactDesc =>
      'Lets Android deliver the Adhan at the exact minute.';

  @override
  String get permBatteryTitle => 'Unrestricted battery';

  @override
  String get permBatteryDesc =>
      'Stops the system from putting the app to sleep and dropping notifications.';

  @override
  String get permAutostartTitle => 'Auto-start & background';

  @override
  String permAutostartDesc(String brand) {
    return 'Your phone brand ($brand) may block background apps. Allow Boshra to auto-start and run in the background.';
  }

  @override
  String get permChannelsTitle => 'Notification categories & sound';

  @override
  String get permChannelsDesc =>
      'Some notification categories are turned off. Turn them on to hear the Adhan.';

  @override
  String get permAllowAll => 'Allow all';

  @override
  String get permAllow => 'Allow';

  @override
  String get permGranted => 'Allowed';

  @override
  String get permContinue => 'Continue';

  @override
  String get permLater => 'Later';

  @override
  String get permAllSet => 'All set! Notifications will arrive reliably.';

  @override
  String get permMissingNote =>
      'Some permissions are still off. Notifications may be late or missing.';

  @override
  String get permFix => 'Fix now';

  @override
  String get adhanStopAction => 'Stop Adhan';

  @override
  String get adhanBannerTitle => 'Adhan banner';

  @override
  String get adhanBannerDesc =>
      'Appears at the top of the screen and on the lock screen at Adhan time, with a button to stop it.';

  @override
  String get adhanBannerPreview => 'Banner preview';

  @override
  String get adhanBannerVerse =>
      'Indeed, prayer has been decreed upon the believers at specified times.';

  @override
  String get notifSettingsTitle => 'Notifications & Adhan';

  @override
  String get modeSilent => 'Silent';

  @override
  String get modeShort => 'Short alert';

  @override
  String get modeAdhan => 'Full Adhan';

  @override
  String get modeSilentDesc => 'Notification without sound';

  @override
  String get modeShortDesc => 'Regular notification sound';

  @override
  String get modeAdhanDesc => 'Full Adhan with a Stop button';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get remindersSection => 'Daily reminders';

  @override
  String afterFajrDesc(int minutes) {
    return '$minutes min after Fajr';
  }

  @override
  String afterAsrDesc(int minutes) {
    return '$minutes min after Asr (before sunset)';
  }

  @override
  String get ayahReminderTitle => 'Ayah of the day';

  @override
  String get ayahReminderDesc => 'A new verse every day at the time you choose';

  @override
  String get reminderTime => 'Time';

  @override
  String get muadhinTitle => 'Muadhin';

  @override
  String get atAdhanTime => 'At Adhan time';

  @override
  String get advancedSection => 'Accuracy & calculation';

  @override
  String get calcMethodTitle => 'Calculation method';

  @override
  String get calcMethodAuto => 'Automatic (by your location)';

  @override
  String get asrSchoolTitle => 'Asr calculation';

  @override
  String get asrStandard => 'Standard (Shafi’i, Maliki, Hanbali)';

  @override
  String get asrHanafi => 'Hanafi';

  @override
  String get adjustTimesTitle => 'Fine-tune times (minutes)';

  @override
  String get testAdhanButton => 'Test the Adhan now';

  @override
  String get locationFallbackWarning =>
      'Your location is unavailable, so times are calculated for Makkah. Turn on location for accurate times.';

  @override
  String get sadaqaJariyaTitle => 'Ongoing Charity';

  @override
  String get sadaqaHadith =>
      '“Whoever guides someone to goodness will have a reward like one who did it.”';

  @override
  String get narratedByMuslim => 'Narrated by Muslim';

  @override
  String get yourInviteCode => 'Your invite code';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get shareAppButton => 'Share the app';

  @override
  String get shareViaWhatsApp => 'Share via WhatsApp';

  @override
  String get startFirstShare => 'Make your first share 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'You shared the app $count time(s) — may Allah accept it';
  }

  @override
  String get haveFriendCode => 'Have a friend\'s invite code?';

  @override
  String recordedInviteFrom(Object code) {
    return 'Recorded invite $code — may Allah reward them';
  }

  @override
  String get invalidInviteCode => 'Invalid code (e.g. BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'That is your own code 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'I use \"Boshra\" for Adhan, Quran and Azkar — I recommend it 🌙\nShare it as an ongoing charity — “Whoever guides someone to goodness will have a reward like one who did it.”\n\n$link\nInvite code: $code';
  }

  @override
  String get diagTitle => 'Will the Adhan ring?';

  @override
  String get diagAllGood =>
      'All good — the Adhan will ring on time insha\'Allah';

  @override
  String diagCanImprove(Object count) {
    return 'The Adhan should ring, but $count item(s) can be improved';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count problem(s) may stop the Adhan — fix with the buttons below';
  }

  @override
  String get diagFix => 'Fix';

  @override
  String get diagTestAdhanNow => 'Test Adhan now';

  @override
  String get diagReschedule => 'Re-schedule';

  @override
  String get diagRecentEvents => 'Recent events';

  @override
  String get diagNoEvents => 'No events yet';

  @override
  String get diagCopyReport => 'Copy report for support';

  @override
  String get diagReportCopied => 'Support report copied';

  @override
  String get diagNotifications => 'Notifications';

  @override
  String get diagNotifEnabled => 'Enabled';

  @override
  String get diagNotifBlocked => 'Blocked — the Adhan cannot show';

  @override
  String get diagEnable => 'Enable';

  @override
  String get diagChannels => 'Notification channels';

  @override
  String get diagChannelsAllEnabled => 'All enabled';

  @override
  String get diagChannelMuted => 'A channel is muted in system settings';

  @override
  String get diagOpenSettings => 'Open settings';

  @override
  String get diagExactAlarms => 'Exact alarms';

  @override
  String get diagExactAlarmsAllowed => 'Allowed — Adhan fires on the second';

  @override
  String get diagExactAlarmsNotAllowed => 'Not allowed — the Adhan may be late';

  @override
  String get diagAllow => 'Allow';

  @override
  String get diagBattery => 'Battery optimisation';

  @override
  String get diagBatteryExempt => 'App is exempt';

  @override
  String get diagBatteryMayKill => 'The system may stop the app in background';

  @override
  String get diagExempt => 'Exempt';

  @override
  String get diagPrayerMode => 'Prayer mode';

  @override
  String get diagPrayerModeFullSilence =>
      'Full silence ready (DND access granted)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'Without \"Do Not Disturb access\" we can only switch to vibrate';

  @override
  String get diagGrantPermission => 'Grant access';

  @override
  String get diagAutostart => 'Auto-start';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'Configured ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return '$brand kills background apps — enable auto-start';
  }

  @override
  String get diagOpen => 'Open';

  @override
  String get diagLocation => 'Location';

  @override
  String diagLocationManual(Object city) {
    return 'Manual city: $city';
  }

  @override
  String get diagLocationApprox => 'Approximate';

  @override
  String get diagLocationUnknown => 'Unknown — using a default city';

  @override
  String get diagLocationGpsOff => 'Location service (GPS) is off';

  @override
  String get diagLocationDenied => 'Location permission denied';

  @override
  String get diagLocationPermanentlyDenied =>
      'Permission permanently denied — open settings';

  @override
  String get diagLocationNoFix =>
      'Device could not get a fix (weak signal / Location accuracy off)';

  @override
  String get diagLocationMock =>
      'A mock location is active on the device — ignored';

  @override
  String get diagLocationTzMismatch =>
      'Fix contradicts the device time zone (mock location?)';

  @override
  String get diagFixLocation => 'Fix location';

  @override
  String get diagSetLocation => 'Set';

  @override
  String get diagLastScheduling => 'Last scheduling';

  @override
  String get diagNeverScheduled => 'Never scheduled yet';

  @override
  String get diagScheduleNow => 'Schedule now';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count alerts';
  }

  @override
  String get diagScheduleIncomplete => 'incomplete (offline calc)';

  @override
  String get diagScheduleError => 'error';

  @override
  String get diagNextAdhan => 'Next Adhan';

  @override
  String get diagAllPrayersSilent =>
      'All prayers are set to short/silent (no full Adhan)';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count Adhans armed in the system';
  }

  @override
  String get diagNoAdhanArmed =>
      'No Adhan is armed in the alarm system! Tap schedule';

  @override
  String get diagOfflineMode => 'Offline mode';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count months cached — works without internet';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'Only $count month cached (auto-completes online)';
  }

  @override
  String get diagInternet => 'Internet';

  @override
  String get diagInternetConnected => 'Reaching the prayer-times server';

  @override
  String get diagInternetUnavailable =>
      'Unavailable now — cached times are enough';

  @override
  String get diagTestAdhanTitle => 'Adhan test';

  @override
  String get diagTestAdhanBody => 'If you hear this, everything works';

  @override
  String get diagStop => 'Stop';

  @override
  String get diagAgoJustNow => 'just now';

  @override
  String diagAgoMinutes(Object m) {
    return '$m min ago';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h h ago';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d d ago';
  }

  @override
  String get zakatCalculatorTitle => 'Zakat Calculator';

  @override
  String get zakatCurrency => 'Currency';

  @override
  String get zakatTodayPricesGram => 'Today\'s prices (per gram)';

  @override
  String get zakatRefresh => 'Refresh';

  @override
  String get zakatEditManually => 'Edit manually';

  @override
  String get zakatCouldNotLoadPrices =>
      'Could not load prices (offline). Tap ✏️ to enter the per-gram price.';

  @override
  String get zakatGold24 => 'Gold 24k';

  @override
  String get zakatGold21 => 'Gold 21k';

  @override
  String get zakatGold18 => 'Gold 18k';

  @override
  String get zakatSilver => 'Silver';

  @override
  String get zakatGram => 'g';

  @override
  String get zakatUsingManualPrices => '✏️ Using your manual prices';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'World price × exchange rate — updated $date';
  }

  @override
  String get zakatPriceOld => ' (old)';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatGoldNisab => 'Gold (85 g)';

  @override
  String get zakatSilverNisab => 'Silver (595 g)';

  @override
  String get zakatNisabExplanation =>
      'Use the nisab your trusted scholarly authority uses. The silver nisab is lower in value, so it covers more people.';

  @override
  String get zakatYourWealth => 'Your wealth';

  @override
  String get zakatCashSavings => 'Cash, savings & bank accounts';

  @override
  String get zakatSharesInvestments => 'Shares & investments';

  @override
  String get zakatTradeGoods => 'Trade goods (market value)';

  @override
  String get zakatMoneyOwedToYou => 'Money owed to you (reliable)';

  @override
  String get zakatDebtsDue => 'Debts you owe now (deducted)';

  @override
  String get zakatJewelleryNote =>
      'Scholars differ on zakat for worn jewellery; it is counted here — leave the gold fields empty if you follow the other view.';

  @override
  String get zakatTotalZakatableWealth => 'Total zakatable wealth';

  @override
  String get zakatEnterPriceForNisab =>
      'Enter the gold/silver price to compute the nisab';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'Nisab: $amount $cur';
  }

  @override
  String get zakatDue25 => 'Zakat due (2.5%)';

  @override
  String get zakatHawlCondition =>
      'Provided a full lunar year has passed over it.';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'Below the nisab ($amount $cur short) — no zakat is due now.';
  }

  @override
  String get zakatCopyResult => 'Copy result';

  @override
  String get zakatResultCopied => 'Result copied';

  @override
  String get zakatYearlyReminder => 'Yearly zakat reminder';

  @override
  String get zakatReminderExplanation =>
      'Pick the date your wealth reached the nisab. We remind you a week before the lunar year completes and on the day, every year (≈354 days).';

  @override
  String get zakatSetDate => 'Set date';

  @override
  String zakatNextDue(Object date) {
    return 'Next due: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'Note: general guidance only. For special cases (stocks, companies, debts, trade property…) ask a scholar.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'Manual local prices ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'Your local jeweller price may differ from the world price. Enter your own per-gram price, or leave empty to use the automatic one.';

  @override
  String get zakatGold24PerGram => 'Gold 24k per gram';

  @override
  String get zakatSilverPerGram => 'Silver per gram';

  @override
  String get zakatPickHawlHelp => 'Date your wealth reached the nisab';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'Zakat — Boshra\nZakatable wealth: $total $cur\nNisab ($nisabType): $nisabVal $cur\nZakat due (2.5%): $due $cur';
  }

  @override
  String get trackerTitle => 'Prayer tracker';

  @override
  String get trackerTimeNotStarted => 'Its time has not started yet 🌙';

  @override
  String get trackerLearningHabits => '🧠 Learning your habits';

  @override
  String get trackerLearningDesc =>
      'Log your prayers for at least 5 days, and we will suggest personalized improvements (analyzed only on your device).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 Fajr slips away: $missed of the last $days days';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'Your early-sleep reminder is on at $time every night 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'Missing Fajr is usually about sleeping late. Want a nightly reminder to sleep early?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'Turn on ($time)';
  }

  @override
  String get trackerNotNow => 'Not now';

  @override
  String get trackerChangeTime => 'Change time';

  @override
  String get trackerTurnOff => 'Turn off';

  @override
  String get trackerPickAnotherTime => 'Pick another time';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer is usually near the end of its time';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'Your gentle reminder for $prayer now arrives earlier (mid-window instead of near the end).';
  }

  @override
  String get trackerGreatConsistency => '✨ Great consistency';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 Your weakest prayer: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'No prayer is slipping repeatedly. Keep going!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'Missed $missed times in the last $days days. The gentle reminder helps.';
  }

  @override
  String get trackerTurnOffNudge => 'Turn off gentle reminder';

  @override
  String get trackerTurnOnNudge => 'Turn on gentle reminder';

  @override
  String get trackerStopLearning => 'Stop learning my habits';

  @override
  String get trackerStartLearning => 'Learn my habits';

  @override
  String get trackerStartStreakToday => 'Start your streak today';

  @override
  String trackerStreakDays(Object count) {
    return '$count-day streak, all five prayers';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'Best streak: $best — this week: $pct%';
  }

  @override
  String get trackerToday => 'Today';

  @override
  String get trackerYesterday => 'Yesterday';

  @override
  String get trackerYourGarden => 'Your garden 🌳';

  @override
  String get trackerGardenDesc =>
      'Every prayer has a tree that grows with each day you keep it';

  @override
  String get trackerDayUnit => 'd';

  @override
  String get trackerTodayPrayers => 'Today\'s prayers';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'Prayers $date';
  }

  @override
  String get trackerPrayedMark => 'Prayed ✓';

  @override
  String get trackerNotMarked => 'Not marked';

  @override
  String get trackerThisWeek => 'This week';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'Total logged: $count prayers';
  }

  @override
  String get gardenTitle => 'My garden';

  @override
  String get gardenHomeCardTitle => 'Your prayer garden 🌳';

  @override
  String get gardenEnterFull => 'Enter your full garden 🌿';

  @override
  String get gardenTooEarlySeed => 'Too early… the seed is waiting 🌱';

  @override
  String get gardenChooseMonth => 'Choose the month';

  @override
  String get gardenOf => 'Garden of';

  @override
  String get gardenHijriSuffix => 'AH';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count perfect days';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'Best streak $count';
  }

  @override
  String get gardenBlessedForest => 'A blessed forest';

  @override
  String gardenWeekNumber(Object num) {
    return 'Week $num';
  }

  @override
  String get gardenMsgFlourishing => 'Masha Allah! A flourishing garden 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'A lovely garden — keep going and it becomes a forest 🌿';

  @override
  String get gardenMsgWaterToday =>
      'Every prayer waters a tree. Start today 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'The garden is waiting… your first prayer plants the first tree 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'Prayed ✓ at $time';
  }

  @override
  String get plantStatusPrayed => 'Prayed ✓';

  @override
  String get plantStatusPending => 'Its time has come — not logged yet 💧';

  @override
  String get plantStatusMissed => 'Not logged — the tree needs water';

  @override
  String get plantStatusUpcoming => 'Its time has not come yet 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'A fruit-bearing tree! $streak days in a row on $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$streak days in a row on $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'Day $streak of your streak on $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'Every prayer grows the tree — consistency is its water 💧';

  @override
  String get plantUndo => 'Undo';

  @override
  String get plantWaterAction => 'I prayed it — water the tree 💧';

  @override
  String get plantStageSeed => 'Seed';

  @override
  String get plantStageSprout => 'Sprout';

  @override
  String get plantStageSapling => 'Sapling';

  @override
  String get plantStageYoungTree => 'Young tree';

  @override
  String get plantStageTree => 'Tree';

  @override
  String get plantStageFruitTree => 'Fruit tree';

  @override
  String get treeCherryBlossom => 'Cherry blossom';

  @override
  String get treeDatePalm => 'Date palm';

  @override
  String get treeOrangeTree => 'Orange tree';

  @override
  String get treePomegranate => 'Pomegranate';

  @override
  String get treeCypress => 'Cypress';

  @override
  String get weeklySummaryTitle => 'Weekly summary';

  @override
  String get weeklyShareAsImage => 'Share as image';

  @override
  String get weeklyNoPrayersLogged =>
      'No prayers logged this week yet. Start from your garden on Home 🌱';

  @override
  String get weeklyShareYourTree => 'Share your weekly tree';

  @override
  String get weeklyNotificationHint =>
      'Every Friday evening you get a notification with your weekly summary.';

  @override
  String get weeklyImageError => 'Could not create the image, try again';

  @override
  String get weeklyCardTitle => 'My weekly summary';

  @override
  String get weeklyCardTreeSubtitle => 'My prayer tree this week 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct% of my prayers logged';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'Strongest: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'Weakest: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 $count-day streak, all five prayers';
  }

  @override
  String get weeklyCardAppBranding => 'Boshra — Adhan, Azkar & Quran';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'You prayed $total of $max';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'strongest: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'weakest: $prayer';
  }

  @override
  String get amLabel => 'AM';

  @override
  String get pmLabel => 'PM';

  @override
  String get exactAlarmPermissionTitle => 'Exact Alarms';

  @override
  String get exactAlarmPermissionDesc =>
      'Ensures Adhan triggers at the exact second even when the device is idle or screen is locked';

  @override
  String get storagePermissionTitle => 'Device Storage';

  @override
  String get storagePermissionDesc =>
      'To store downloaded Quran recitations locally for offline playback';

  @override
  String get notificationsPermissionFullDesc =>
      'To deliver timely Adhan prayer alerts, pre-prayer alerts, and daily Azkar reminders';

  @override
  String get noCommercialTrackingDesc =>
      'Boshra is 100% ad-free with zero commercial trackers, profit analytics, or data monetization; provided purely as a continuous charity (Sadaqah Jariyah).';

  @override
  String get quranRecitationsFeatureDesc =>
      'Soulful recitations by renowned reciters with Tafsir, verse repetitions, and offline downloads';

  @override
  String get islamicRadiosFeatureTitle => 'Islamic Radios';

  @override
  String get islamicRadiosFeatureDesc =>
      'Live streaming of 165+ Quran and Islamic radio stations available 24/7';

  @override
  String get prayerTimesFeatureDesc =>
      'Accurate prayer times with 9 renowned Muadhin voices, pre-prayer alerts, and dismissible banners';

  @override
  String get smartTasbeehFeatureTitle => 'Smart Tasbeeh';

  @override
  String get smartTasbeehFeatureDesc =>
      'Interactive digital Tasbeeh counter with haptic feedback, presets, and history tracking';

  @override
  String get visitWebsite => 'Visit Our Website';

  @override
  String get visitWebsiteDesc =>
      'Explore features, download recitations, and more';

  @override
  String get viewMoreOnWebsite => 'View more on our website';

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String get quickZakat => 'Zakat';

  @override
  String get quickMemorise => 'Memorise';

  @override
  String get quickGratitude => 'Gratitude';

  @override
  String get quickTheMoon => 'The Moon';

  @override
  String get discoverTitle => 'Discover';

  @override
  String get prophetsCampaignsTitle => 'Prophet’s Campaigns ﷺ';

  @override
  String get todaysFunTitle => 'Today’s Challenges';

  @override
  String get guessCompanionTitle => 'Guess the Companion';

  @override
  String get todaysQuestionReady => 'Today’s question';

  @override
  String missedQuestionsCount(String count) {
    return '$count missed';
  }

  @override
  String get doneCheck => 'Done ✓';

  @override
  String get nameOfTheDayTitle => 'Name of the Day';

  @override
  String get fridayChestTitle => 'Friday Chest';

  @override
  String get readyToOpen => 'Ready to open!';

  @override
  String get closedStatus => 'Closed';

  @override
  String get myQuranMarksTitle => 'My Quran Marks';

  @override
  String get viewAll => 'View all';

  @override
  String get prayerModeIqamaTitle => 'Prayer mode & Iqama';

  @override
  String get prayerModeIqamaSub =>
      'Auto-silence after the Adhan + alert X minutes after the Adhan';

  @override
  String get vibrationLightAlertsTitle => 'Vibration & Light Alerts';

  @override
  String get vibrationLightAlertsSub =>
      'Optional — for those who prefer not to rely on sound';

  @override
  String get willAdhanRingTitle => 'Will the Adhan ring?';

  @override
  String get willAdhanRingSub =>
      'Green/red check of everything that can silence the Adhan, with one-tap fixes';

  @override
  String get smartTasbihTitle => 'Smart Tasbih';

  @override
  String get smartTasbihSub =>
      'Real beads with haptics • after-prayer set • daily goal & stats';

  @override
  String get zakatCalcTitle => 'Zakat Calculator';

  @override
  String get zakatCalcSub =>
      'With live gold & silver prices in your currency + yearly reminder';

  @override
  String get prayerTrackerTitle => 'Prayer Tracker';

  @override
  String get prayerTrackerSub => 'Log your prayers and grow your trees';

  @override
  String get myGardenTitle => 'My Garden';

  @override
  String get myGardenSub =>
      'A monthly Hijri garden — a tree for every prayer, every day';

  @override
  String get weeklySummarySub => 'Your prayers this week + your tree to share';

  @override
  String get shukranLillahTitle => 'Shukran Lillah';

  @override
  String get shukranLillahSub =>
      'A nightly question: what blessing did you notice today?';

  @override
  String get letterToMyselfTitle => 'A Letter to Myself';

  @override
  String get letterToMyselfSub => 'Sealed until a Hijri date you choose';

  @override
  String get hijriDayStoryTitle => 'Story of the Hijri Day';

  @override
  String get hijriDayStorySub => 'A historical event or benefit for every day';

  @override
  String get campaignsBetaTitle => 'Campaigns of the Prophet ﷺ';

  @override
  String get campaignsBetaSub => 'Animated map scenes — starting with Badr';

  @override
  String get hijrahRoadBetaTitle => 'On the Road of the Hijrah (beta)';

  @override
  String get hijrahRoadBetaSub =>
      'Imaginary simulation: walk to the cave of Thawr';

  @override
  String get theMoonTitle => 'The Moon';

  @override
  String get theMoonSub => 'Moon phase and the crescent-watching night';

  @override
  String get qiblaShadowTitle => 'Qibla Shadow';

  @override
  String get qiblaShadowSub => 'The day the Sun is directly above the Kaaba';

  @override
  String get ongoingCharityTitle => 'Ongoing Charity';

  @override
  String get ongoingCharitySub => 'Share the app with your invite code';

  @override
  String get seasonThemeTitle => 'Month of the Moment';

  @override
  String get seasonThemeSub =>
      'During Rajab: a moonlit home sky, the Rajab → Ramadan card and calmer colours.';

  @override
  String get openRajabJourney => 'Open the Rajab journey';

  @override
  String get replayRajabIntro => 'Replay the “crescent of Rajab” scene';

  @override
  String get livingThemeTitle => 'Living Theme';

  @override
  String get livingThemeSub =>
      'Dawn, sunrise, noon, sunset… the sun and moon at their real place in your city.';

  @override
  String get azkarSearchHint => 'Search Azkar (e.g., Travel, Rain)...';

  @override
  String get azkarNoResults => 'No results found';

  @override
  String get azkarEmptyCategory => 'No Azkar found for this category.';

  @override
  String get storageAppData => 'App Data';

  @override
  String get storageBoshraLimit => 'Boshra Storage Limit';

  @override
  String get radioLiveBadge => 'Live';

  @override
  String get tafsirUnavailableNow => 'Sorry, Tafsir is currently unavailable.';

  @override
  String get privacyStatusActive => 'Active';

  @override
  String get privacyStatusOff => 'Off';

  @override
  String get privacyHeroTitle => 'Your Privacy Is Our Sacred Trust';

  @override
  String get privacyHeroBody =>
      'Boshra is 100% free for the sake of Allah, designed with zero ads, zero tracking, and no collection of personal data. Everything stays on your device, except the optional Boshra’s Post if you turn it on.';

  @override
  String get privacyBadgeNoAccount => 'No Account';

  @override
  String get privacyBadgeLocalDefault => 'Local by Default';

  @override
  String get privacyBadgeZeroAds => 'Zero Ads';

  @override
  String get termsOfficialDoc => 'Official Terms of Use';

  @override
  String get termsUpdatedDec2026 => 'Boshra • Updated: December 2026';

  @override
  String get termsKeyPrinciples => 'Key Principles Summary:';

  @override
  String get termsPillFree => '100% Free Waqf';

  @override
  String get termsPillNoAds => 'Zero Ads Ever';

  @override
  String get termsPillPrivacy => 'Complete Privacy';

  @override
  String get termsPillVerified => 'Verified Content';

  @override
  String get termsPillPost => 'Optional Boshra’s Post';

  @override
  String get termsPillVoice => 'Optional Voice Search';

  @override
  String get termsPostRulesSub => 'Usage & Safe Content Guidelines';

  @override
  String get termsPostAutoModeration =>
      'Letters are screened automatically to block offensive language, personal info, links, and names. Recipients can report any letter for immediate removal; repeat offenders are blocked.';

  @override
  String get tafsirCachedOffline => 'Saved offline';

  @override
  String get tafsirTypeExegesis => 'Tafsir';

  @override
  String get tafsirTypeTranslation => 'Translation of Meaning';

  @override
  String tafsirSourceLabel(String source) {
    return 'Source: $source';
  }

  @override
  String get tafsirLoadError =>
      'Could not load Tafsir. Check your internet connection and try again.';

  @override
  String get tafsirRetry => 'Retry';

  @override
  String get qiblaUnsupportedTitle => 'Compass Sensor Unavailable';

  @override
  String get qiblaUnsupportedDesc =>
      'Your device does not provide magnetometer readings. You can still face the Qibla using the exact bearing from True North below.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° from True North';
  }

  @override
  String get qiblaUsingCachedLocation => 'Using last saved location';

  @override
  String get radioSleepTitle => 'Sleep timer';

  @override
  String get radioSleepSubtitle =>
      'The radio stops automatically after the time you choose';

  @override
  String get radioSleepFade => 'Gradual fade-out';

  @override
  String get radioSleepFadeSub => 'The volume lowers gently before stopping';

  @override
  String get radioSleepCancel => 'Cancel timer';

  @override
  String get radioSleepAdd15 => '+15 min';

  @override
  String radioSleepLeft(String time) {
    return 'Stops in $time';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count min';
  }

  @override
  String get radioSleepOneHour => '1 h';

  @override
  String get radioSleepTwoHours => '2 h';

  @override
  String radioSleepHours(String count) {
    return '$count h';
  }

  @override
  String get radioAdhanPause => 'Pause the radio at Adhan';

  @override
  String get radioAdhanPauseSub =>
      'Pauses temporarily and resumes after the Adhan';

  @override
  String get radioAdhanPaused => 'Paused for the Adhan';

  @override
  String get radioLiveStream => 'Live stream';

  @override
  String get radioStationsTitle => 'Stations';

  @override
  String get radioSearchHint => 'Search a reciter or station…';

  @override
  String get radioFilterAll => 'All';

  @override
  String get radioFilterFavorites => 'Favorites';

  @override
  String get radioFilterRecent => 'Recent';

  @override
  String get radioNoResults => 'No results';

  @override
  String get radioNoFavorites => 'Tap ♥ to add a station to your favorites';

  @override
  String get radioNoRecent => 'You haven\'t listened to a station yet';

  @override
  String get radioAddFavorite => 'Add to favorites';

  @override
  String get radioRemoveFavorite => 'Remove from favorites';

  @override
  String get radioRiwayaLabel => 'Recitation';

  @override
  String get radioReconnecting => 'Reconnecting…';

  @override
  String get radioPlaybackFailed => 'Couldn\'t play this station right now';

  @override
  String get radioContinueListening => 'Continue listening';

  @override
  String get radioTapToPlay => 'Tap to play';

  @override
  String get radioKindQuran => 'Quran';

  @override
  String get radioKindTafsir => 'Tafsir';

  @override
  String get radioKindLectures => 'Seerah & lectures';

  @override
  String get radioKindHadith => 'Hadith & fiqh';

  @override
  String get radioKindDhikr => 'Dhikr & ruqyah';

  @override
  String get radioKindTranslation => 'Translations';

  @override
  String get radioKindNasheed => 'Nasheeds';

  @override
  String get radioRiwayaWarsh => 'Warsh';

  @override
  String get radioRiwayaQalun => 'Qalun';

  @override
  String get radioRiwayaDuri => 'Al-Duri';

  @override
  String get radioRiwayaSusi => 'Al-Susi';

  @override
  String get radioRiwayaShuba => 'Shu\'ba';

  @override
  String get radioRiwayaBazzi => 'Al-Bazzi';

  @override
  String get radioRiwayaQunbul => 'Qunbul';

  @override
  String get homeRamadanLetterChip => '✉️ Ramadan letter';

  @override
  String get homeAtYourAgeChip => '🎂 At your age';

  @override
  String get homeDuaJarChip => '🫙 Dua jar';

  @override
  String get homeDailyBlessingsChip => '🌴 Daily blessings';

  @override
  String get khatmaAcceptedTitle => 'May Allah accept your khatma 🎉';

  @override
  String get khatmaStartTitle => 'Start your khatma';

  @override
  String get khatmaStartSub =>
      'A daily wird that fits your time — we track your progress.';

  @override
  String get khatmaTodayWirdTitle => 'Today’s Quran wird';

  @override
  String khatmaStartsOn(String date) {
    return 'Starts $date';
  }

  @override
  String get khatmaTodayDone => 'Today’s wird done ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count pages left';
  }

  @override
  String get khatmaContinueBtn => 'Read';

  @override
  String marksViewAllCount(String count) {
    return 'View all marks ($count)';
  }

  @override
  String get marksEmptyTitle => 'Save your favourite ayahs';

  @override
  String get marksEmptyDesc =>
      'Tap any ayah while reading to add a bookmark, highlight, or note and reach it quickly here.';

  @override
  String get ayahLabel => 'Ayah';

  @override
  String get unknownLabel => 'Unknown';

  @override
  String get termsQuestionsPrompt => 'Have questions about these terms?';

  @override
  String get emailAction => 'Email';

  @override
  String get sadaqaTitle => 'Ongoing charity';

  @override
  String get sadaqaNarratedMuslim => 'Narrated by Muslim';

  @override
  String get sadaqaYourInviteCode => 'Your invite code';

  @override
  String get sadaqaCodeCopied => 'Code copied';

  @override
  String get sadaqaShareApp => 'Share the app';

  @override
  String get sadaqaShareWhatsApp => 'Share via WhatsApp';

  @override
  String get sadaqaFirstSharePrompt => 'Make your first share 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'You shared $count time(s) — may Allah accept it';
  }

  @override
  String get sadaqaFriendCodePrompt => 'Have a friend\'s invite code?';

  @override
  String get sadaqaInvalidCode => 'Invalid code (e.g. BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'That is your own code';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'Recorded invite $code — may Allah reward them';
  }

  @override
  String get gratitudeTitle => 'Shukran lillah';

  @override
  String get gratitudePrompt => 'What blessing did you notice today? 🤍';

  @override
  String get gratitudeHint => 'e.g. a quiet cup of tea, a call from my mother…';

  @override
  String get gratitudeSavedLabel => 'Saved ✓ — Alhamdulillah';

  @override
  String get gratitudeNightlyTitle => 'A question every night';

  @override
  String get gratitudeNightlySub =>
      'A calm notification an hour after Isha (skipped if you already wrote today)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'Gratitude card — $month $year AH';
  }

  @override
  String get gratitudeMonthEmpty =>
      'No blessings written this month yet. Tonight’s first line starts the card 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count blessings this month — at the end of the month your card is ready to share.';
  }

  @override
  String get gratitudeShareCard => 'Share the month card';

  @override
  String get gratitudeHistoryTitle => 'Your blessings';

  @override
  String get gratitudeDeviceOnlyNote =>
      'Everything you write stays on your device only.';

  @override
  String get gratitudeImageError => 'Could not create the image';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'Blessings of $month $year AH';
  }

  @override
  String get gratitudeCardSubtitle => 'Alhamdulillah for what He blessed 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'and $count more…';
  }

  @override
  String get gratitudeCardFooter => 'Boshra app';

  @override
  String get treasureTitle => 'Treasure Chest';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ My collection ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'Your Friday chest is ready!';

  @override
  String get treasureClosedTitle => 'The chest is closed';

  @override
  String get treasureReadySub =>
      'A surprise inside: a rare dua, a fact or a short story';

  @override
  String treasureNextInDays(String days) {
    return 'Next chest in $days day(s)';
  }

  @override
  String get treasureOpenBtn => 'Open the chest';

  @override
  String get treasureLocked => 'Locked';

  @override
  String get treasureKindDua => '🤲 Dua';

  @override
  String get treasureKindFact => '💡 Fact';

  @override
  String get treasureKindStory => '📖 Story';

  @override
  String get treasureRarityRare => 'Rare ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'Special ⭐⭐';

  @override
  String get treasureRarityCommon => 'Common ⭐';

  @override
  String get treasureNewBanner => '🎉 New treasure!';

  @override
  String get namesOfAllahTitle => 'Names of Allah';

  @override
  String get namesTestYourself => 'Test yourself';

  @override
  String namesMemorizedProgress(String done, String total) {
    return 'Memorized $done of $total';
  }

  @override
  String get namesFilterMemorized => 'Memorized';

  @override
  String get namesFilterRemaining => 'Remaining';

  @override
  String get namesMemorizedCheck => 'Memorized ✓';

  @override
  String get namesMarkMemorized => 'I memorized it';

  @override
  String get namesLearnMore => 'Learn more';

  @override
  String namesPracticeScore(String score, String total) {
    return 'Your score: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'Which Name of Allah means:';

  @override
  String get copiedToClipboard => 'Copied';

  @override
  String get copy => 'Copy';

  @override
  String get save => 'Save';

  @override
  String get back => 'Back';

  @override
  String get adhanChooseMuadhin => 'Choose Muadhin';

  @override
  String get adhanMuadhinDesc =>
      'The selected Muadhin plays when the prayer time arrives.';

  @override
  String get defaultLabel => 'Default';

  @override
  String get placeSearchHint => 'Search a city, neighbourhood or address…';

  @override
  String get placeLocateFailed => 'Could not locate that place, try another';

  @override
  String placeNoResults(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get mapCurrentLocFailed => 'Could not get your current location';

  @override
  String get mapPrayerLocationLabel => 'Prayer-times location';

  @override
  String get mapFindingName => 'Finding the name…';

  @override
  String get mapPointOnMap => 'Point on the map';

  @override
  String get mapConfirmLocation => 'Confirm this location';

  @override
  String get locHelpServiceOff => 'Location service (GPS) is off';

  @override
  String get locHelpPermissionDenied => 'Location permission is not granted';

  @override
  String get locHelpMockLocation => 'The phone is using a mock location';

  @override
  String get locHelpTzMismatch => 'Location contradicts the device time zone';

  @override
  String get locHelpInaccurate => 'The phone could not get an accurate fix';

  @override
  String get locHelpIntro => 'Try these steps in order (fixes ~95% of cases):';

  @override
  String get locHelpStepCommon =>
      'Make sure Location is ON from quick settings.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'Settings → Location → turn on Google Location Accuracy.';

  @override
  String get locHelpStepAppPerm =>
      'Settings → Apps → Boshra → Permissions → Location: While using + Precise location.';

  @override
  String get locHelpStepBattery =>
      'Settings → Battery → Boshra → allow unrestricted background activity.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'Settings → Location → Location services → Improve accuracy: enable Wi-Fi and Bluetooth scanning.';

  @override
  String get locHelpStepPowerSaving =>
      'Turn off Power saving temporarily, then tap Retry and wait ~20 s near a window.';

  @override
  String get locHelpStepMockOff =>
      'If a Mock location app is enabled in Developer options, turn it off.';

  @override
  String get locHelpStepHuawei =>
      'Enable: Settings → Location → Advanced → Improve location accuracy.';

  @override
  String get locHelpOpenAccuracy => 'Open location accuracy settings';

  @override
  String get locHelpOpenAppSettings => 'App settings (permissions)';

  @override
  String get locHelpChooseCity => 'Choose city manually (100% reliable)';

  @override
  String get ayahSajdaNote =>
      'This ayah is a place of prostration (sajdat al-tilawah).';

  @override
  String get ayahPlayFromHere => 'Play from here (follow along)';

  @override
  String get ayahMarkHighlightNote => 'Bookmark · highlight · note';

  @override
  String get surahInfoFetchFailed =>
      'Sorry, could not fetch information for this Surah.';

  @override
  String get surahInfoServerError =>
      'An error occurred while connecting to the server.';

  @override
  String get storageOf3Gb => 'of 3 GB';

  @override
  String get prayerLocUpdatedPrecisely => 'Location updated precisely ✓';

  @override
  String get prayerLocManual => 'Chosen manually';

  @override
  String get prayerLocDefault => 'Default location (not accurate)';

  @override
  String get prayerLocNetwork =>
      'Approximate (network) — please confirm your city';

  @override
  String get prayerLocCached => 'Last saved location';

  @override
  String get prayerLocAutoGps => 'Automatic (GPS)';

  @override
  String get prayerAlertTypeTitle => 'Alert type per prayer';

  @override
  String get prayerAlertTypeSub =>
      'Full Adhan / short alert / silent — with live preview';

  @override
  String get openAction => 'Open';

  @override
  String get checkNowAction => 'Check now';

  @override
  String get willAdhanWorkSub =>
      'Check permissions, battery, location and the last schedule';

  @override
  String get chooseYourCityAction => 'Choose your city';

  @override
  String get updateMyLocationAction => 'Update my location';

  @override
  String get showOnMapAction => 'Show on map';

  @override
  String get changeCityAction => 'Change city';

  @override
  String get wrongLocationAction => 'Wrong location?';

  @override
  String get fridayRemindersTitle => 'Friday reminders';

  @override
  String get fridayRemindersSub =>
      '5 alerts: blessings upon the Prophet ﷺ and Surat Al-Kahf (Thursday night → Asr)';

  @override
  String get fridayRemindersTimes =>
      'Thu after Isha · before Fajr · sunrise · after Dhuhr · after Asr';

  @override
  String get aboutTitle => 'About Boshra';

  @override
  String get aboutTagline =>
      'Your Daily Islamic Companion • 100% Free & Ad-Free';

  @override
  String get aboutMissionTitle => 'Our Mission';

  @override
  String get aboutMissionBody =>
      'Boshra was crafted to be your peaceful spiritual sanctuary; combining accurate prayer times and Adhan, Quran reading and contemplation, prayer habit tracking through your prayer garden and Bushra bird, alongside Islamic knowledge with the Sahaba quiz and the 99 Names of Allah — all in an ad-free, distraction-free environment.';

  @override
  String get aboutCoreFeatures => 'Core Features';

  @override
  String get aboutFeatQuranTitle => 'The Holy Quran & Tafsir';

  @override
  String get aboutFeatQuranSub =>
      'Uthmanic script, easy Tafsir, Surah index, and personalized Khatma plans.';

  @override
  String get aboutFeatAudioTitle => 'Quran Audio & Offline Downloads';

  @override
  String get aboutFeatAudioSub =>
      'Soulful recitations by renowned reciters with complete offline Surah downloads.';

  @override
  String get aboutFeatPrayerTitle => 'Accurate Prayer Times & Adhan';

  @override
  String get aboutFeatPrayerSub =>
      'Precise calculation, 9 iconic Muadhin voices, dismissible Adhan banner, and pre-prayer alerts.';

  @override
  String get aboutFeatBirdTitle => 'Bushra Companion Bird';

  @override
  String get aboutFeatBirdSub =>
      'An interactive companion that shares your prayers, visits the mosque, and brings prophetic gifts.';

  @override
  String get aboutFeatGardenTitle => 'Prayer Garden & Streaks';

  @override
  String get aboutFeatGardenSub =>
      'A growing spiritual garden with species per prayer, flourishing with your daily streak.';

  @override
  String get aboutFeatQuizTitle => 'Sahaba Quiz (365 Days)';

  @override
  String get aboutFeatQuizSub =>
      'A daily question from the Seerah with difficulty levels, points, and honorary medals.';

  @override
  String get aboutFeatNamesTitle => '99 Names of Allah';

  @override
  String get aboutFeatNamesSub =>
      'Explore meanings, explanations, and spiritual reflections of the 99 Divine Names.';

  @override
  String get aboutFeatChestTitle => 'Friday Chest & Weekly Treasures';

  @override
  String get aboutFeatChestSub =>
      'Weekly Friday gifts, prophetic Sunnahs, and spiritual reminders for Jumu‘ah.';

  @override
  String get aboutFeatTasbihTitle => 'Smart Tasbih & Azkar';

  @override
  String get aboutFeatTasbihSub =>
      'Morning/evening Azkar, Fortress of the Muslim, with haptic-enabled digital tasbih.';

  @override
  String get aboutFeatQiblaTitle => 'Precise Qibla Compass';

  @override
  String get aboutFeatQiblaSub =>
      'Real-time compass pointing accurately towards the Holy Kaaba.';

  @override
  String get aboutFeatRadioTitle => '165+ Live Islamic Radios';

  @override
  String get aboutFeatRadioSub =>
      '24/7 streaming for international Quran stations, Tafsir, and Islamic relays.';

  @override
  String get aboutFeatBattlesTitle => 'Interactive Battle Simulators';

  @override
  String get aboutFeatBattlesSub =>
      'Interactive animated canvas and strategic historical recap of early Islamic battles.';

  @override
  String get aboutFeatThemeTitle => 'Living Sky Theme';

  @override
  String get aboutFeatThemeSub =>
      'Dynamic aesthetic that breathes with real-time solar phases and sky ambiance.';

  @override
  String get aboutConnectSection => 'Connect & Support';

  @override
  String get aboutRateTitle => 'Rate Boshra on Google Play';

  @override
  String get aboutRateSub =>
      'Your 5-star review helps more Muslims discover Boshra';

  @override
  String get aboutShareTitle => 'Share Boshra with Loved Ones';

  @override
  String get aboutShareSub =>
      'Share the reward by spreading the app to family and friends';

  @override
  String get aboutShareMessage =>
      'Boshra: Your daily Islamic companion with Quran, Adhan, Azkar, and habit tracking — 100% free and ad-free:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'WhatsApp Support';

  @override
  String get aboutWhatsappSub =>
      'Suggest new features or report any feedback directly';

  @override
  String get aboutEmailTitle => 'Email the Developer';

  @override
  String get aboutLicensesTitle => 'Open Source Licenses';

  @override
  String get aboutLicensesSub =>
      'Third-party open-source libraries that make Boshra possible';

  @override
  String get aboutLegalese =>
      'Boshra is a free waqf for the sake of Allah • Dedicated to the Ummah';

  @override
  String get aboutDevelopedBy => 'Developed By';

  @override
  String get aboutDeveloperName => 'Eng. Mahmoud Ashraf';

  @override
  String get aboutDedicationBadge => 'Sadaqah Jariyah • In Loving Memory';

  @override
  String get aboutDedicationPerson =>
      'Please pray for the mercy and forgiveness of the late:\nBoshra Mohamed';

  @override
  String get aboutDedicationDua =>
      '“May Allah grant her His vast mercy and forgiveness, illuminate her resting place, and admit her into the Highest Paradise (Al-Firdaws) without reckoning.”';

  @override
  String get aboutClosingDua =>
      '“O Allah, make this work purely for Your Noble Face, and an ongoing charity on behalf of myself, my parents, and everyone who contributed to its development and spread.”';

  @override
  String aboutVersionLine(String build, String version) {
    return 'Version $version (Build $build)';
  }

  @override
  String get aboutFooterLove => 'Crafted with devotion for the Ummah 🤍';

  @override
  String get privacyPermsSectionTitle => 'Permissions & Why They Are Needed';

  @override
  String get privacyPermsSectionSub =>
      'We only request permissions essential for accurate religious features:';

  @override
  String get privacyPermLocationTitle => 'Location Access (Optional)';

  @override
  String get privacyPermLocationReason =>
      'Optional — used to compute accurate prayer times, Qibla direction (locally), and nearby mosques. When online, coordinates are sent only to the specific external service needed (AlAdhan, Open-Meteo, and Google Maps/Places or OpenStreetMap only when opening the map or nearest mosque). You can deny permission and pick any city manually.';

  @override
  String get privacyPermLocationStatus => 'Optional • Manual City Supported';

  @override
  String get privacyPermNotifTitle => 'Notification Permission';

  @override
  String get privacyPermNotifReason =>
      'To sound the Adhan at prayer times, pre-prayer alerts, daily morning/evening Azkar, and a notice when a letter from Boshra\'s Post arrives (if enabled).';

  @override
  String get privacyPermNotifStatus => 'Adhan Alerts';

  @override
  String get privacyPermAlarmTitle => 'Exact Alarm Permission';

  @override
  String get privacyPermAlarmReason =>
      'Required on Android to trigger the Adhan on the exact second, even when the device is asleep.';

  @override
  String get privacyPermAlarmStatus => 'Exact Timing';

  @override
  String get privacyPermStorageTitle => 'Storage Access';

  @override
  String get privacyPermStorageReason =>
      'To save downloaded Quran recitations for offline spiritual listening without internet.';

  @override
  String get privacyPermStorageStatus => 'Offline Audio';

  @override
  String get privacyPermMicTitle => 'Microphone & Voice Search';

  @override
  String get privacyPermMicReason =>
      'Used optionally only when you tap voice search to search within Quran verses. Your voice is never recorded, stored, or sent to our servers.';

  @override
  String get privacyPermMicStatus => 'Optional • Search Only';

  @override
  String get privacyPermBatteryTitle => 'Battery Saver Exclusion';

  @override
  String get privacyPermBatteryReason =>
      'Prevents Android power management from killing or delaying background Adhan alarms.';

  @override
  String get privacyPermBatteryStatus => 'Background Keep-alive';

  @override
  String get privacyGuaranteesTitle => 'Data & Privacy Guarantees';

  @override
  String get privacyGuaranteesSub => 'Principles we never compromise on:';

  @override
  String get privacyGuarLocalTitle => 'Your Data Stays on Your Device';

  @override
  String get privacyGuarLocalDesc =>
      'Your prayers, garden progress, sahaba quiz points, khatma plans, and tasbih counts are stored strictly on your local device. The only exception is the optional Boshra\'s Post, explained below.';

  @override
  String get privacyGuarNoAdsTitle => '100% Non-Commercial & Ad-Free';

  @override
  String get privacyGuarNoAdsDesc =>
      'No advertising networks, no commercial tracking SDKs, and zero monetization. A pure waqf for the sake of Allah.';

  @override
  String get privacyGuarRadioTitle => 'Public & Authorized Relays';

  @override
  String get privacyGuarRadioDesc =>
      'Live Islamic radios and Quran audio are streamed directly from trusted, publicly available Islamic relays.';

  @override
  String get privacyGuarExternalTitle => 'External Services & GPS vs. IP';

  @override
  String get privacyGuarExternalDesc =>
      'Boshra does not run a server that stores your location. When needed, coordinates are sent directly to AlAdhan (prayer times), Open-Meteo (weather & timezone), and Google Maps/Places or OpenStreetMap (only when opening the map or nearest mosque). If GPS is denied, an approximate city lookup may use IP only. Zakat metal & currency rates are fetched from public APIs only when opened.';

  @override
  String get privacyZeroServerTitle => 'Zero Server Contact Before Consent';

  @override
  String get privacyZeroServerDesc =>
      'Firebase, anonymous sign-in, and push notification tokens are never initialized or sent unless you explicitly opt in to Boshra\'s Post.';

  @override
  String get privacyManageTitle => 'Manage Permissions';

  @override
  String get privacyOpenAppPermsTitle => 'Open App Permission Settings';

  @override
  String get privacyOpenAppPermsSub =>
      'Modify location, microphone, storage, and notification permissions in system settings';

  @override
  String get privacySystemNotifTitle => 'System Notification Settings';

  @override
  String get privacySystemNotifSub =>
      'Configure notification channels, Adhan sounds, and lock-screen banners';

  @override
  String get privacyReadTermsTitle => 'Read Full Terms & Conditions';

  @override
  String get privacyReadTermsSub =>
      'Official usage guidelines and religious content terms';

  @override
  String get privacyFooterNote =>
      'We value your privacy and security as we value our own. May Allah accept our collective good deeds.';

  @override
  String get tasbihTitle => 'Smart tasbih';

  @override
  String tasbihGoalReached(String goal) {
    return 'Mashaa Allah! Daily goal of $goal reached 🎯';
  }

  @override
  String get tasbihNewBadge => 'New badge';

  @override
  String get tasbihYourGift => 'Your gift';

  @override
  String get tasbihMayAllahAccept => 'May Allah accept it 🤍';

  @override
  String get tasbihSeqComplete =>
      'Set complete — may Allah accept it.\nTo make it 100: “La ilaha illallah wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay’in qadir”';

  @override
  String get tasbihNextLabel => 'Next';

  @override
  String get tasbihRestartTitle => 'Restart the count from zero?';

  @override
  String get tasbihRestartBody =>
      'Your all-time total stays in the statistics.';

  @override
  String get tasbihRestartAction => 'Restart';

  @override
  String get tasbihSeqFixedToast =>
      'The round size is fixed during the after-prayer set';

  @override
  String get tasbihEyesFreeToast => 'Eyes-free mode — tap anywhere';

  @override
  String get tasbihEyesFreeTip => 'Eyes-free mode';

  @override
  String get tasbihStatsTip => 'Statistics';

  @override
  String get tasbihSugFriday =>
      'It’s Friday — send many blessings upon the Prophet ﷺ';

  @override
  String get tasbihSugMorning => 'Morning set: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugEvening => 'Evening set: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugNight => 'Close your day with istighfar';

  @override
  String get tasbihSugTahlil => 'The best dhikr: La ilaha illallah';

  @override
  String get tasbihEndSetTip => 'End the set';

  @override
  String tasbihGoalRaised(String goal) {
    return 'Daily goal raised to $goal 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count rounds done';
  }

  @override
  String get tasbihUndoTip => 'Undo one bead';

  @override
  String tasbihRoundPill(String count) {
    return 'Round: $count';
  }

  @override
  String get tasbihOpenCount => 'Open count';

  @override
  String get tasbihResetTip => 'Restart';

  @override
  String get tasbihGestureHint =>
      'Tap anywhere · or swipe up like pulling a bead';

  @override
  String get tasbihExitTip => 'Exit';

  @override
  String get tasbihTodayWord => 'today';

  @override
  String get tasbihMyOwnDhikr => 'My own dhikr';

  @override
  String get tasbihTypeDhikrHint => 'Type your dhikr or dua';

  @override
  String get addAction => 'Add';

  @override
  String get tasbihCustomCountTitle => 'Custom count';

  @override
  String get tasbihCustomCountHint => 'e.g. 700';

  @override
  String get doneAction => 'Done';

  @override
  String get tasbihChooseDhikr => 'Choose your dhikr';

  @override
  String get tasbihAfterPrayerSet => 'After-prayer set';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'Today $today · All-time $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'Delete this dhikr?';

  @override
  String get tasbihRoundSizeTitle => 'Round size';

  @override
  String get tasbihOpenInfinity => 'Open ∞';

  @override
  String get tasbihCustomLabel => 'Custom';

  @override
  String get tasbihSettingsTitle => 'Tasbih settings';

  @override
  String get tasbihHapticsLabel => 'Haptics on every bead';

  @override
  String get tasbihHapticOff => 'Off';

  @override
  String get tasbihHapticSoft => 'Soft';

  @override
  String get tasbihHapticStrong => 'Strong';

  @override
  String get tasbihClickSound => 'Soft click sound';

  @override
  String get tasbihDailyGoalLabel => 'Daily goal';

  @override
  String get tasbihBeadMaterialLabel =>
      'Bead material — unlocked by goals & badges';

  @override
  String get tasbihNewTag => 'New';

  @override
  String get tasbihBadgeEarned => 'Congratulations — badge earned ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'Gifts of this badge';

  @override
  String get tasbihUseItAction => 'Use it';

  @override
  String get tasbihStatsTitle => 'Tasbih statistics';

  @override
  String get tasbihLast7Days => 'Last 7 days';

  @override
  String get tasbihLast12Weeks => 'Last 12 weeks';

  @override
  String get tasbihByDhikr => 'By dhikr';

  @override
  String get tasbihYourBadges => 'Your badges';

  @override
  String get tasbihAllTimeTitle => 'Your all-time tasbih';

  @override
  String get tasbihTitlePrefix => 'Title';

  @override
  String get tasbihAllMilestonesPassed =>
      'You passed every milestone — may Allah bless you 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$left to reach $target';
  }

  @override
  String get tasbihThisWeek => 'This week';

  @override
  String get tasbihDayStreak => 'Day streak';

  @override
  String get tasbihBestStreak => 'Best streak';

  @override
  String get tasbihRoundsLabel => 'Rounds done';

  @override
  String get tasbihBestDay => 'Best day';

  @override
  String get tasbihGoalsReached => 'Goals reached';

  @override
  String get tasbihSalawatLabel => 'Salawat';

  @override
  String get tasbihBadgesLabel => 'Badges';

  @override
  String get tasbihLessLabel => 'Less';

  @override
  String get tasbihMoreLabel => 'More';

  @override
  String get tasbihEmptyStats =>
      'Count your first tasbih and every dhikr will show up here 🌱';

  @override
  String get tasbihOtherAdhkar => 'Other adhkar';

  @override
  String get tasbihNextReward => 'Your next reward';

  @override
  String get tasbihLeftWord => 'Left';

  @override
  String get tasbihShareCardTitle => 'My tasbih on Boshra';

  @override
  String get tasbihShareTodaySub => 'tasbih today';

  @override
  String get deleteAction => 'Delete';

  @override
  String get settingsLabel => 'Settings';

  @override
  String get todayLabel => 'Today';

  @override
  String get shareAchievementTip => 'Share';

  @override
  String get loadingEllipsis => 'Loading…';

  @override
  String get stopAction => 'Stop';

  @override
  String get readerFollowAlongTip => 'Follow along';

  @override
  String get readerRepeatTip => 'Repeat';

  @override
  String get readerRepeatEachAyah => 'Repeat each ayah';

  @override
  String get readerRepeatEachSub => 'Great for memorising and reviewing.';

  @override
  String get readerRepeatOff => 'Off';

  @override
  String get readerRepeatEndless => 'Endless ∞';

  @override
  String get readerLoopSurah => 'Loop the surah';

  @override
  String get readerAutoNextSurah => 'Continue to the next surah';

  @override
  String get readerSleepChip => 'Sleep';

  @override
  String get readerEndOfSurah => 'End of surah';

  @override
  String get readerAtEndOfSurah => 'At the end of the surah';

  @override
  String get readerBgLabel => 'Background';

  @override
  String get readerThemeAuto => 'Auto';

  @override
  String get readerThemePaper => 'Warm paper';

  @override
  String get readerThemeWarmNight => 'Warm night';

  @override
  String get readerThemeBlack => 'Black';

  @override
  String get readerThemeSky => 'Follow the sky';

  @override
  String get readerThemeSkyHint =>
      'Switches to a warm night page after Maghrib until Fajr, based on your location.';

  @override
  String get readerFontLabel => 'Font';

  @override
  String get readerFontSizeLabel => 'Font size';

  @override
  String get readerLineSpacingLabel => 'Line spacing';

  @override
  String get readerTajweedTitle => 'Tajweed colours';

  @override
  String get readerTajweedSub => 'Colours come from a vetted tajweed text.';

  @override
  String get readerTajweedMissingTitle => 'Tajweed data not installed';

  @override
  String get readerTajweedMissingBody =>
      'Tajweed colour data is not bundled yet; rules are never guessed automatically to preserve accuracy.';

  @override
  String get readerAutoScrollTitle => 'Auto-scroll';

  @override
  String get readerFocusModeTitle => 'Focus mode';

  @override
  String get readerFocusModeSub =>
      'Hides the top and bottom bars. Tap the eye button to return.';

  @override
  String get okAction => 'OK';

  @override
  String get marksScreenTitle => 'My marks';

  @override
  String get marksNewCollection => 'New collection';

  @override
  String get marksCollectionNameHint => 'Name';

  @override
  String get marksCollectionLabel => 'Collection';

  @override
  String get marksHighlightColorLabel => 'Highlight colour';

  @override
  String get marksNoteOptionalLabel => 'Note (optional)';

  @override
  String get marksDeleteCollectionTitle => 'Delete collection?';

  @override
  String get marksDeleteCollectionBody => 'Its marks will move to “Bookmarks”.';

  @override
  String get marksEmptyScreenHint =>
      'No marks yet.\nTap any ayah while reading, then “Bookmark · highlight · note”.';

  @override
  String get editAction => 'Edit';

  @override
  String get marksListenAndFollow => 'Listen & follow';

  @override
  String get moodAyahTitle => 'Ayah for your mood';

  @override
  String get moodHowDoYouFeel => 'How do you feel right now?';

  @override
  String get moodChooseSub =>
      'Choose, and we’ll show ayahs that meet you there.';

  @override
  String get moodWriteGratitude => 'Write today’s gratitude';

  @override
  String get moodShuffle => 'Shuffle';

  @override
  String get moodAudioError => 'Could not play audio';

  @override
  String get readingStatsTitle => 'My statistics';

  @override
  String get readingStatsTodayTime => 'Today';

  @override
  String get readingStatsAyahsRead => 'Ayahs read/heard';

  @override
  String get readingStatsCalendar => 'Reading calendar';

  @override
  String readingStatsYourYear(String year) {
    return 'Your $year with the Quran';
  }

  @override
  String get readingStatsShareSummary => 'Share your summary';

  @override
  String get readingStatsShareFailed => 'Sharing failed';

  @override
  String readingStatsMyYear(String year) {
    return 'My $year with the Quran';
  }

  @override
  String get readingStatsWithQuran => 'with the Quran';

  @override
  String get readingStatsAyahsWord => 'ayahs';

  @override
  String get readingStatsActiveDays => 'active days';

  @override
  String get readingStatsMostVisited => 'Most visited surah';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'Completed khatmas: $count';
  }

  @override
  String get khatmaPlanTitle => 'Khatma plan';

  @override
  String get khatmaSetupHeadline => 'Start a khatma that fits you';

  @override
  String get khatmaSetupSub =>
      'We spread the Mushaf (604 pages) over the days and track your progress as you read.';

  @override
  String get khatmaPreset30Days => '30-day khatma';

  @override
  String get khatmaPresetRamadan => 'Ramadan khatma';

  @override
  String get khatmaPreset3Months => '3-month khatma';

  @override
  String get khatmaPresetCustom => 'Custom length';

  @override
  String khatmaDaysCount(String days) {
    return '$days days';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'Your daily wird ≈ $pages pages';
  }

  @override
  String get khatmaStartDate => 'Start date';

  @override
  String get khatmaStartFromLast => 'Start from where I stopped';

  @override
  String get khatmaStartFromLastSub => 'Otherwise we start from the beginning.';

  @override
  String get khatmaRemindAfterFajr => 'Remind me after Fajr';

  @override
  String get khatmaAfterFajrBy => 'After Fajr by';

  @override
  String get khatmaStartBtn => 'Start khatma';

  @override
  String khatmaAheadBy(String pages) {
    return 'Ahead of plan by $pages pages';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'Behind by $pages pages';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'Day $day of $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target pages';
  }

  @override
  String get khatmaTodayWirdShort => 'Today’s wird';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'You missed $behind pages. Read $remaining today to catch up, or spread them over the remaining days ($perDay pages a day).';
  }

  @override
  String get khatmaRespawnPlan => 'Re-spread the plan';

  @override
  String get khatmaOverdueNotice =>
      'The plan period ended with pages left. Continue with a new 7-day plan?';

  @override
  String get yesAction => 'Yes';

  @override
  String get khatmasWord => 'Khatmas';

  @override
  String get khatmaLast10NightsTitle => 'Last ten nights of Ramadan reminder';

  @override
  String get khatmaLast10NightsSub =>
      'A notification each night after Isha, highlighting the odd nights.';

  @override
  String get khatmaFinishedBtn => 'I finished it';

  @override
  String get khatmaDeletePlan => 'Delete plan';

  @override
  String get khatmaDeletePlanBody =>
      'Your progress in this plan will be removed.';

  @override
  String get khatmaDuaText =>
      'O Allah, have mercy on me through the Quran, and make it a guide, a light, and a mercy for me.';

  @override
  String get khatmaStartNewBtn => 'Start a new khatma';

  @override
  String get quranSajdaToast =>
      '۩ A place of prostration — it is recommended to prostrate when hearing it.';

  @override
  String get quranCloseSurahTip => 'Close Surah';

  @override
  String get quranSearchTip => 'Search the Quran';

  @override
  String get quranSurahsListTip => 'Surahs list';

  @override
  String get quranShowBarsTip => 'Show bars';

  @override
  String get quranSearchBarPlaceholder =>
      'Search by word, ayah, topic, or voice…';

  @override
  String get quranCardKhatmaSub => 'A daily wird that fits you';

  @override
  String get quranCardMarksSub => 'Bookmarks, highlights, notes';

  @override
  String get quranCardMoodSub => 'Ayahs that meet how you feel';

  @override
  String get quranCardStatsSub => 'Your year with the Quran';

  @override
  String get recitationBgEnabled =>
      'Background playback enabled, you can lock your screen now';

  @override
  String get recitationCurrentAyah => 'Current Ayah';

  @override
  String get recitationSelectReciter => 'Select Reciter';

  @override
  String get searchRecitationFailed => 'Could not play the recitation';

  @override
  String get searchPickSecondCompare => 'Pick a second ayah and tap “Compare”';

  @override
  String get searchFilterResults => 'Filter results';

  @override
  String get searchSurahLabel => 'Surah';

  @override
  String get searchAllSurahs => 'All surahs';

  @override
  String get searchJuzLabel => 'Juz';

  @override
  String get searchAllJuz => 'All juz';

  @override
  String get searchMakki => 'Makki';

  @override
  String get searchMadani => 'Madani';

  @override
  String get clearAction => 'Clear';

  @override
  String get applyAction => 'Apply';

  @override
  String get searchBoxHint => 'Search: a word, ayah, surah, topic…';

  @override
  String get searchVoiceTip => 'Voice search';

  @override
  String get searchFilterTip => 'Filter';

  @override
  String get searchPreparingIndex => 'Preparing the Quran index…';

  @override
  String get searchModeAnywhere => 'Anywhere';

  @override
  String get searchModeStartsWith => 'Starts with';

  @override
  String get searchModeEndsWith => 'Ends with';

  @override
  String get searchScopeWholeQuran => 'Whole Quran';

  @override
  String get searchScopeSharedByMe => 'Shared by me';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'Comparing with $surah $ayah — pick another ayah';
  }

  @override
  String get searchNoMarksYet => 'No marks yet';

  @override
  String get searchNoSharedYet => 'You have not shared any ayah yet';

  @override
  String get searchScopeEmptySub =>
      'They will show up here and you can search inside them.';

  @override
  String searchVoiceClosest(String query) {
    return 'Closest ayahs to what you said: “$query”';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'Did you mean: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'For when you feel: $mood';
  }

  @override
  String get searchDirectResult => 'Direct result';

  @override
  String get searchFromMarksNotes => 'From your marks & notes';

  @override
  String searchPartialResults(String count) {
    return 'No ayah has all the words — closest $count';
  }

  @override
  String searchResultsCount(String count) {
    return '$count results';
  }

  @override
  String get searchNoResultsSub =>
      'Try a shorter word, without diacritics, or relax the mode / filters.';

  @override
  String searchShowMore(String count) {
    return 'Show more ($count)';
  }

  @override
  String get searchSurahWordsTip => 'Surah words';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count curated ayahs';
  }

  @override
  String get searchRecentTitle => 'Recent searches';

  @override
  String get searchTryTyping => 'Try typing…';

  @override
  String get searchByMoodTitle => 'By how you feel';

  @override
  String get searchTopicsTitle => 'Topics';

  @override
  String get searchVoiceTileTitle => 'Remember part of an ayah? Recite it';

  @override
  String get searchVoiceTileSub => 'We suggest the closest ayahs';

  @override
  String get micConsentTitle => 'Voice Search in the Quran';

  @override
  String get micConsentSub =>
      'Recite part of an ayah you remember and find it instantly';

  @override
  String get micPillNoRecord => 'No Recording';

  @override
  String get micPillInstant => 'Instant';

  @override
  String get micPillOptional => 'Optional';

  @override
  String get micRow1Title => 'Speech-to-Text for Search Only';

  @override
  String get micRow1Sub =>
      'The microphone activates only when you tap voice search.';

  @override
  String get micRow2Title => 'Your Privacy Stays Protected';

  @override
  String get micRow2Sub =>
      'Your voice is never recorded, stored, or sent to Boshra servers.';

  @override
  String get micRow3Title => 'Always Under Your Control';

  @override
  String get micRow3Sub =>
      'You can revoke microphone access anytime from device settings.';

  @override
  String get micPermDeniedBanner =>
      'Microphone access was previously denied. Enable it from app settings.';

  @override
  String get micDeniedOnceNote =>
      'Permission was not granted. You can try again or use text search.';

  @override
  String get micAllowBtn => 'Allow Voice Search';

  @override
  String get micOpenSettingsBtn => 'Open App Settings';

  @override
  String get notNowAction => 'Not Now';

  @override
  String get voiceUnavailableErr =>
      'Speech recognition is unavailable or the microphone permission was denied.';

  @override
  String get voiceRecitePrompt => 'Recite the ayah you remember';

  @override
  String get voiceListening => 'Listening…';

  @override
  String get searchContextTip => 'Context';

  @override
  String get searchSimilarAyahsTip => 'Similar ayahs';

  @override
  String get searchCompareAction => 'Compare';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'Appears $occurrences× in $ayahs ayahs across $surahs surahs (all forms)';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'Makki: $makki · Madani: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count more surahs';
  }

  @override
  String get searchCompareTwoTitle => 'Compare two ayahs';

  @override
  String get searchCompareDiffHint => 'Different words are highlighted in red';

  @override
  String get searchSimilarSheetTitle => 'Ayahs that resemble this one';

  @override
  String get searchNoSimilarFound => 'No close matches found.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'Most repeated words in $surah';
  }

  @override
  String get searchTopWordsSub =>
      'Derived forms are grouped · tap a word to search inside the surah';

  @override
  String get hifzSystemBtn => 'Memorisation system';

  @override
  String get hifzSettingsTitle => 'Memorisation settings';

  @override
  String get hifzDailyTargets => 'Daily targets';

  @override
  String get hifzTimeLabel => 'Time';

  @override
  String hifzDailyNewLabel(String count) {
    return 'New memorisation (no goal): $count ayahs / day';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'Portions per review session: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'Longest gap between reviews: $days days';
  }

  @override
  String get hifzWhileLearning => 'While learning';

  @override
  String hifzRepeatListen(String count) {
    return 'Times each ayah repeats: $count';
  }

  @override
  String get hifzHintInReviews => 'Hint in reviews';

  @override
  String get hifzHintInReviewsSub =>
      'Show the first words of the portion before reciting.';

  @override
  String get hifzRemindersSection => 'Reminders & encouragement';

  @override
  String get hifzDailyNewReminder => 'Daily new-portion reminder';

  @override
  String get hifzReviewReminder => 'Review reminder';

  @override
  String get hifzStreakProtection =>
      'Streak protection (if you have not practised)';

  @override
  String get hifzComebackTitle => '“We miss you” after a break';

  @override
  String get hifzComebackSub =>
      'A gentle nudge after 2, 4, 7, 14 days without review.';

  @override
  String get hifzReminderFootnote =>
      'Each reminder carries an encouraging hadith or verse, and is cancelled automatically once you have done what it asks.';

  @override
  String get hifzStatsTitle => 'Stats & achievements';

  @override
  String get hifzAyahsMemorised => 'Ayahs memorised';

  @override
  String get hifzStrengthLabel => 'Strength';

  @override
  String get hifzReviewsDone => 'Reviews done';

  @override
  String get hifzNewThisWeek => 'New ayahs this week';

  @override
  String get hifzTotalTime => 'Total time';

  @override
  String get hifzExamAverage => 'Exam average';

  @override
  String get hifzLast30Days => 'Last 30 days';

  @override
  String get hifzLegendNew => 'New';

  @override
  String get hifzLegendReview => 'Review';

  @override
  String get hifzExamsSection => 'Exams';

  @override
  String get hifzExamOral => 'Oral';

  @override
  String get hifzExamQuiz => 'Quiz';

  @override
  String get hifzAchievementsSection => 'Achievements';

  @override
  String get hifzSearchSurahHint => 'Search a surah…';

  @override
  String get hifzNewAchievementTitle => 'New achievement!';

  @override
  String get alhamdulillahAction => 'Alhamdulillah';

  @override
  String get hifzToReviewLabel => 'to review';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'Today: $newAyahs new · $reviews reviews';
  }

  @override
  String get hifzBeginJourney => 'Begin your journey with a first portion 🌱';

  @override
  String get hifzReviewNowPrompt => 'Review now before it slips away';

  @override
  String get hifzReviewsDoneMsg => 'Reviews done — barakallahu feek 🌟';

  @override
  String get hifzStartReview => 'Start review';

  @override
  String get hifzLearnNewBtn => 'Learn new';

  @override
  String get hifzYourGoalSection => 'Your goal';

  @override
  String get hifzSetGoalTitle => 'Set a memorisation goal';

  @override
  String get hifzSetGoalSub =>
      'Pick what and by when — we work out your daily amount and remind you.';

  @override
  String get hifzToolsSection => 'Tools';

  @override
  String get hifzQuizTitle => 'Quiz';

  @override
  String get hifzQuizSub => 'Test yourself';

  @override
  String get hifzOralSub => 'For a teacher / parent';

  @override
  String get hifzMyMapTitle => 'My memorisation';

  @override
  String get hifzMyMapSub => 'Surahs & juz';

  @override
  String get hifzLast14Days => 'Last 14 days';

  @override
  String get hifzWeakestPortions => 'Your weakest portions';

  @override
  String get hifzReviewThem => 'Review them';

  @override
  String get hifzGoalComplete => 'Goal complete — alhamdulillah 🎉';

  @override
  String get hifzGoalOverdue => 'Past the deadline — adjust or extend the goal';

  @override
  String hifzGoalAhead(String amount) {
    return 'On track — ahead by $amount';
  }

  @override
  String hifzGoalBehind(String amount) {
    return 'Behind by $amount — pick up the pace a little';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days study days left';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'at your pace $date';
  }

  @override
  String get hifzRestDayToday => 'Rest day today 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'Today: $perDay · done $done';
  }

  @override
  String get hifzEditGoal => 'Edit goal';

  @override
  String get hifzGoalScreenTitle => 'Memorisation goal';

  @override
  String get hifzWhatToMemorise => 'What do you want to memorise?';

  @override
  String get hifzRangeAmma => 'Juz Amma';

  @override
  String get hifzRangeJuz2930 => 'Juz 29 & 30';

  @override
  String get hifzRangeWholeQuran => 'The whole Quran';

  @override
  String get hifzRangeJuzRange => 'Juz range';

  @override
  String get hifzRangeSurahRange => 'Surah range';

  @override
  String get hifzFromJuz => 'From juz';

  @override
  String get hifzToJuz => 'To juz';

  @override
  String get hifzStartFromEnd => 'Start from the end of the range';

  @override
  String get hifzStartFromEndSub =>
      'The common path for beginners: from An-Nas back to An-Naba (short surahs first).';

  @override
  String get hifzTimeframeSection => 'Your timeframe';

  @override
  String get hifzPickDateMode => 'I pick a date';

  @override
  String get hifzPickPaceMode => 'I pick my daily pace';

  @override
  String get hifzFinishByLabel => 'I want to finish by';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'My pace: $amount per day';
  }

  @override
  String get hifzRestDaysLabel => 'Rest days (no new memorisation)';

  @override
  String get hifzDaySat => 'Sat';

  @override
  String get hifzDaySun => 'Sun';

  @override
  String get hifzDayMon => 'Mon';

  @override
  String get hifzDayTue => 'Tue';

  @override
  String get hifzDayWed => 'Wed';

  @override
  String get hifzDayThu => 'Thu';

  @override
  String get hifzDayFri => 'Fri';

  @override
  String get hifzYourPlanSection => 'Your plan';

  @override
  String get hifzAlreadyMemorisedRange =>
      'You already memorised this whole range 🎉 Pick another one.';

  @override
  String get hifzPlanTotalLabel => 'Total';

  @override
  String get hifzPlanDoneLabel => 'done';

  @override
  String get hifzPlanRemainingLabel => 'Remaining';

  @override
  String get hifzPlanNewEachDay => 'New each day';

  @override
  String get hifzPageUnit => 'page';

  @override
  String get hifzPlanFinishLabel => 'Finish';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days study days';
  }

  @override
  String get hifzDailyTimeLabel => 'Daily time';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes min (estimate)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ That is a heavy pace — we recommend under 12 ayahs a day. Consider a longer timeframe.';

  @override
  String get hifzSetGoalBtn => 'Set the goal';

  @override
  String get hifzUpdateGoalBtn => 'Update the goal';

  @override
  String get hifzGoalSavedSnack => 'Goal set — we will remind you every day 💚';

  @override
  String get hifzRemoveGoalBtn => 'Remove goal';

  @override
  String get hifzAlsoSection => 'Also';

  @override
  String get hifzCurrentGoalLabel => 'Your current goal';

  @override
  String get hifzCompleteTag => 'Complete 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return 'Ahead by $amount';
  }

  @override
  String hifzBehindByShort(String amount) {
    return 'Behind by $amount';
  }

  @override
  String get hifzAddWhatIKnow => 'Add what I know';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz full juz  ·  $surahs full surahs';
  }

  @override
  String get hifzJuzPlural => 'Juz';

  @override
  String get hifzSurahsPlural => 'Surahs';

  @override
  String get hifzTapSurahHint => 'Tap a surah';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total ayahs memorised';
  }

  @override
  String get hifzNothingInSurahYet => 'Nothing memorised in this surah yet.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'Ayahs $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'next';

  @override
  String get hifzNowLabel => 'now';

  @override
  String get hifzReviewAction => 'Review';

  @override
  String get hifzRemovePortionTitle => 'Remove from memorised?';

  @override
  String get hifzRemovePortionBody =>
      'This portion will leave the review system.';

  @override
  String get hifzImportTitle => 'Add what you already know';

  @override
  String get hifzImportSub =>
      'We split it into portions and spread the first reviews over the coming days so they do not pile up.';

  @override
  String hifzJuzNum(String num) {
    return 'Juz $num';
  }

  @override
  String get hifzFromPrefix => 'From';

  @override
  String get hifzToPrefix => 'To';

  @override
  String get hifzHowWellKnow => 'How well do you know it?';

  @override
  String get hifzLevelWeak => 'Weak';

  @override
  String get hifzLevelMedium => 'Medium';

  @override
  String get hifzLevelStrong => 'Strong';

  @override
  String get hifzAlreadyAddedRange => 'This range was already added.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count portions added to your reviews 💚';
  }

  @override
  String get hifzReviewTitle => 'Review';

  @override
  String get hifzAudioPlayError => 'Could not play audio';

  @override
  String get hifzAudioConnError =>
      'Could not play audio — check your connection';

  @override
  String get hifzNothingToReview => 'Nothing to review today 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'Your memorisation is safe. Learn something new or take an exam.';

  @override
  String get hifzPracticeAgain => 'Practice again';

  @override
  String get hifzReciteThenShow =>
      'Recite the whole portion from memory, then tap “Show”';

  @override
  String get hifzHintLabel => 'Hint';

  @override
  String get hifzShowBtn => 'Show';

  @override
  String get hifzRepeatedNext => 'Repeated it — next';

  @override
  String get hifzHowWellRecalled => 'How well did you recall it?';

  @override
  String get hifzGradeForgot => 'Forgot';

  @override
  String get hifzGradeHard => 'Hard';

  @override
  String get hifzGradeGood => 'Good';

  @override
  String get hifzGradeEasy => 'Easy';

  @override
  String get hifzSolidLabel => 'Solid';

  @override
  String get hifzSessionTime => 'Session time';

  @override
  String hifzLeftKeepGoing(String count) {
    return '$count left — keep going';
  }

  @override
  String get hifzLearnTitle => 'Learn new';

  @override
  String get hifzLearnIntro =>
      'We guide you step by step: listen, read, then recall with fewer and fewer hints.';

  @override
  String get hifzSuggestedToday => 'Suggested for today';

  @override
  String get hifzGoalShortLabel => 'goal';

  @override
  String get hifzDayUnit => 'day';

  @override
  String get hifzFromAyah => 'From ayah';

  @override
  String get hifzToAyah => 'To ayah';

  @override
  String get hifzLongPortionWarn =>
      'That is long — up to 15 ayahs is easier to master.';

  @override
  String get hifzOverlapWarn =>
      'Part of this range is already memorised. Choose another range.';

  @override
  String get hifzStartMemorising => 'Start memorising';

  @override
  String get hifzStep1Listen => '1) Listen';

  @override
  String hifzStep1Hint(String times) {
    return 'Listen closely while following the text. It repeats $times times.';
  }

  @override
  String get hifzStep2Read => '2) Read aloud';

  @override
  String get hifzStep2Hint =>
      'Read the ayah aloud 3 times, tapping “I read it” each time.';

  @override
  String hifzStep3Recall(String level) {
    return '3) Recall — level $level of 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'Fully hidden. Recite it from memory, then check.';

  @override
  String get hifzStep3PartialHidden =>
      'Some words are hidden. Complete the ayah from memory, then check.';

  @override
  String get hifzStep4Chain => '4) Link the ayahs';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'Recite ayah $from to $to in one go from memory, then check.';
  }

  @override
  String get hifzKnowItTestMe => 'I know it — test me';

  @override
  String get hifzPlayBtn => 'Play';

  @override
  String get hifzIListenedNext => 'I listened — next';

  @override
  String get hifzSkipAudio => 'Skip audio';

  @override
  String hifzIReadItCount(String count) {
    return 'I read it ($count/3)';
  }

  @override
  String get hifzGreatNext => 'Great — next';

  @override
  String get hifzCheckBtn => 'Check';

  @override
  String get hifzTryAgainBtn => 'Try again';

  @override
  String get hifzGotItBtn => 'Got it';

  @override
  String get hifzOverlapSaveErr =>
      'Could not save: it overlaps something already memorised.';

  @override
  String get hifzMemorisedDoneTitle => 'Masha’Allah! You memorised it';

  @override
  String get hifzSrsReminderInfo =>
      'We will remind you to review it tomorrow, then after 3 days, a week… until it is firm, in sha Allah.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'Today: $todayNew · goal progress $pct';
  }

  @override
  String get hifzLearnNextPortion => 'Learn the next portion';

  @override
  String get hifzExamTitle => 'Exam';

  @override
  String get hifzScopeMine => 'My memorisation';

  @override
  String get hifzScopeWeakest => 'My weakest';

  @override
  String get hifzExamTooLittle =>
      'Too little material. Memorise more or pick a surah/juz.';

  @override
  String get hifzExamPrepError => 'Could not prepare questions for this range.';

  @override
  String get hifzExamTestHeading => 'Test your memorisation';

  @override
  String get hifzOralExaminerTab => 'Oral (examiner)';

  @override
  String get hifzOralDesc =>
      'For a teacher or parent: the student recites, the examiner follows and scores out of 100.';

  @override
  String get hifzQuizDesc =>
      'Varied questions with deliberately similar options, to reveal real memorisation.';

  @override
  String get hifzScopeSection => 'Scope';

  @override
  String get hifzNumPrompts => 'Number of prompts';

  @override
  String get hifzNumQuestions => 'Number of questions';

  @override
  String get hifzOralAyahsPrompt => 'Ayahs to recite after each prompt';

  @override
  String get hifzQuestionTypes => 'Question types';

  @override
  String get hifzTimedLabel => 'Timed (30 s per question)';

  @override
  String get hifzStartExamBtn => 'Start exam';

  @override
  String get hifzRecentExams => 'Recent exams';

  @override
  String get hifzPlayAgain => 'Play again';

  @override
  String get hifzCorrectFeedback => 'Correct! ✓';

  @override
  String get hifzTimeUpFeedback => 'Time is up ⏱';

  @override
  String get hifzRightAnswerLabel => 'The right answer:';

  @override
  String get hifzSeeResultBtn => 'See result';

  @override
  String get hifzNextBtn => 'Next';

  @override
  String get hifzReadToStudent => 'Read this ayah to the student:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'Ask the student to continue from ayah $from to $to from memory.';
  }

  @override
  String get hifzShowAnswerExaminer => 'Show the answer to the examiner';

  @override
  String get hifzScoreStudent => 'Score the student’s recitation:';

  @override
  String get hifzOralFlawless => 'Flawless';

  @override
  String get hifzOralHesitant => 'Hesitant';

  @override
  String get hifzOralMistakes => 'Mistakes';

  @override
  String get hifzOralFailed => 'Failed';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score of $total points';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score correct of $total';
  }

  @override
  String get hifzResultExcellent => 'Masha’Allah, a solid memorisation 🌟';

  @override
  String get hifzResultGood => 'Good — review the weak spots to lock them in.';

  @override
  String get hifzResultNeedsWork =>
      'That is fine — this exam shows what needs work. It will come back soon.';

  @override
  String get hifzYourAverage => 'Your average';

  @override
  String hifzYourMistakesCount(String count) {
    return 'Your mistakes ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'The portions you missed were added back to today’s review automatically.';

  @override
  String get hifzSpotsToRevise => 'Spots to revise';

  @override
  String get hifzNewExamBtn => 'New exam';

  @override
  String hifzReviewNowCount(String count) {
    return 'Review now ($count)';
  }

  @override
  String get sahabaTitle => 'Guess the Companion';

  @override
  String get sahabaDiffEasy => 'Easy';

  @override
  String get sahabaDiffMedium => 'Medium';

  @override
  String get sahabaDiffHard => 'Hard';

  @override
  String sahabaTodayDate(String date) {
    return 'Today • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'Yesterday • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return '2 days ago • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days days ago • $date';
  }

  @override
  String get sahabaGreetMorning => 'Good morning';

  @override
  String get sahabaGreetAfternoon => 'Good afternoon';

  @override
  String get sahabaGreetEvening => 'Good evening';

  @override
  String get sahabaJourneyBeginsTitle => 'Your journey begins now';

  @override
  String get sahabaJourneyBeginsBody =>
      'Answer today’s question to earn your very first medal.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'Your $days-day streak is waiting';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'Answer before midnight to keep it and earn +5 bonus points.';

  @override
  String get sahabaTodayReadyBody =>
      'Today’s question is ready. A few minutes make a big difference.';

  @override
  String get sahabaChestReadyTitle => 'Your chest is ready!';

  @override
  String get sahabaChestReadyBody =>
      'Daily quests complete. Open the chest in the Arena for free lifelines.';

  @override
  String get sahabaAlmostRankTitle => 'Almost a new rank';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'Only $pts points to reach “$rank”.';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'You have $count missed questions';
  }

  @override
  String get sahabaMissedCountBody =>
      'Every correct answer, even an old one, unlocks a new medal.';

  @override
  String get sahabaOutstandingTitle => 'Outstanding';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'Your accuracy is $pct% so far. Keep it up!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'Well done today';

  @override
  String get sahabaWellDoneTodayBody =>
      'Every question brings you closer to the Companions’ stories. See you tomorrow, insha’Allah.';

  @override
  String get sahabaSeerahRanks => 'Seerah ranks';

  @override
  String get sahabaSeerahRanksSub =>
      'Every correct answer brings you closer to the next rank';

  @override
  String get sahabaYourRankUpper => 'YOUR RANK';

  @override
  String get sahabaPointsUnit => 'points';

  @override
  String get sahabaPtsShort => 'pts';

  @override
  String get sahabaHighestRankReached => '👑 You reached the highest rank';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$pts pts to $rank';
  }

  @override
  String get sahabaStatAnswered => 'Answered';

  @override
  String get sahabaStatAccuracy => 'Accuracy';

  @override
  String get sahabaStatMedals => 'Medals';

  @override
  String get sahabaArenaTitle => 'Challenge Arena';

  @override
  String get sahabaArenaDefaultSub => 'Daily 10 • Survival • quests & rewards';

  @override
  String get sahabaArenaChestSub => '🎁 Your chest is ready! Open it now';

  @override
  String get sahabaArenaDailyWaiting => 'Your Daily 10 is waiting';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'Finish the Daily 10 • $left left';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'Your survival best: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 Question of the day';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts pts';
  }

  @override
  String get sahabaWellDone => 'Well done!';

  @override
  String get sahabaNotThisTime => 'Not this time';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'Answer: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'Did you know?';

  @override
  String get sahabaNiceTry => 'Nice try! Every day is a new chance 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'A missed question ($count left)';
  }

  @override
  String get sahabaFinishedAll => '🎉 You finished everything available';

  @override
  String get sahabaNewQuestionIn => 'New question in ';

  @override
  String get sahabaAcedToday => 'You aced today’s challenge!';

  @override
  String get sahabaAttemptDone => 'Today’s attempt is done';

  @override
  String get sahabaKeepStreakTomorrow =>
      'Come back tomorrow to keep your streak 🔥';

  @override
  String get sahabaTomorrowNewChance => 'Tomorrow is a new chance, insha’Allah';

  @override
  String get sahabaTomorrowQuestionIn => 'Tomorrow’s question in ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'Answer a missed question ($count)';
  }

  @override
  String get sahabaYourJourney => 'Your journey';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'Last $days days • $ok correct';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 Missed questions ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'Answer them any time for half points and unlock medals';

  @override
  String get sahabaStartBtn => 'Start';

  @override
  String get sahabaShowMoreBtn => 'Show more';

  @override
  String get sahabaMedalsTitle => '🏅 Medals & gifts';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 You collected every medal, masha’Allah!';

  @override
  String get sahabaNextMedalHint => 'One correct answer unlocks the next medal';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 $count more correct answers to unlock this medal';
  }

  @override
  String get sahabaCorrectExcl => 'Correct!';

  @override
  String get sahabaNewMedal => 'New medal';

  @override
  String get sahabaNewRankUnlocked => 'New rank unlocked!';

  @override
  String get sahabaThanksBtn => 'Thank you!';

  @override
  String get sahabaMedalWord => 'Medal';

  @override
  String get sahabaYouBadge => 'You';

  @override
  String get sahabaStartingRank => 'Starting rank';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts points to go';
  }

  @override
  String get sahabaGotItBadge => 'You got it';

  @override
  String get sahabaMissedBadge => 'Missed';

  @override
  String sahabaDiffUpToast(String level) {
    return 'Difficulty up: $level';
  }

  @override
  String get sahabaCombo5Toast => 'COMBO! 5 in a row';

  @override
  String get sahabaOnFire3Toast => 'On fire! 3 in a row';

  @override
  String sahabaInARowToast(String count) {
    return '$count in a row, amazing!';
  }

  @override
  String get sahabaLeaveTitle => 'Leave the challenge?';

  @override
  String get sahabaLeaveDailyBody =>
      'The current question will count as wrong. You can continue the rest later today. The clock keeps running.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'Your current run will end; your best score is already saved. The clock keeps running.';

  @override
  String get sahabaKeepPlaying => 'Keep playing';

  @override
  String get sahabaLeaveBtn => 'Leave';

  @override
  String get sahabaArenaSubtitle =>
      'Test your knowledge of the Companions under pressure';

  @override
  String sahabaBestLabel(String best) {
    return 'Best $best';
  }

  @override
  String get sahabaSkipWord => 'Skip';

  @override
  String get sahabaDaily10Title => 'Daily 10';

  @override
  String get sahabaDaily10Sub => 'Same questions for everyone • one attempt';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'Continue • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'Start the challenge';

  @override
  String get sahabaDaily10Rule =>
      '20 seconds per question. Leaving mid-question counts it as wrong.';

  @override
  String get sahabaNextChallengeIn => 'Next challenge in ';

  @override
  String get sahabaCopyChallengeFriends => 'Copy result and challenge friends';

  @override
  String get sahabaSurvivalTitle => 'Survival';

  @override
  String get sahabaSurvivalDesc =>
      '3 lives and questions that get harder: easy, medium, then hard. How far can you go?';

  @override
  String get sahabaStartSurvivalBtn => 'Start survival';

  @override
  String get sahabaDailyQuestsTitle => 'Daily quests';

  @override
  String get sahabaDailyQuestsSub => 'Complete all to open the chest';

  @override
  String get sahabaQuestAnswerToday => 'Answer today’s question';

  @override
  String get sahabaQuestFinishDaily10 => 'Finish the Daily 10';

  @override
  String get sahabaQuest5InRow => '5 correct in a row';

  @override
  String get sahabaChestStreak => '🔥 Chest streak';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • big chest on day 7';
  }

  @override
  String get sahabaChestOpenedToday => 'Chest opened today';

  @override
  String get sahabaOpenChestBtn => 'Open chest (free lifelines)';

  @override
  String get sahabaFinishQuestsChest => 'Finish quests to unlock the chest';

  @override
  String get sahabaGetReady => 'Get ready…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec s';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'Question $num of $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'Question $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'Time is up!';

  @override
  String get sahabaWrongAnswer => 'Wrong answer';

  @override
  String get sahabaResultsBtn => 'Results';

  @override
  String get sahabaGradePerfect => 'Perfect!';

  @override
  String get sahabaGradeExcellent => 'Excellent!';

  @override
  String get sahabaGradeGood => 'Good job';

  @override
  String get sahabaGradeTomorrow => 'Tomorrow will be better';

  @override
  String get sahabaGradeNewRecord => 'New record!';

  @override
  String get sahabaGradeChampion => 'Seerah champion';

  @override
  String get sahabaGradeWarrior => 'Brave warrior';

  @override
  String get sahabaGradeGoodStart => 'A good start';

  @override
  String get sahabaDaily10ResultTitle => 'Daily 10 result';

  @override
  String get sahabaSurvivalOverTitle => 'Survival run over';

  @override
  String get sahabaPersonalBestBadge => 'Personal best';

  @override
  String get sahabaCombo5TodayBadge => 'Combo ×5 today';

  @override
  String get sahabaStatCorrect => 'Correct';

  @override
  String get sahabaStatWrong => 'Wrong';

  @override
  String get sahabaStatYourBest => 'Your best';

  @override
  String get sahabaStatTopStage => 'Top stage';

  @override
  String get sahabaPlayAgainBtn => 'Play again';

  @override
  String get sahabaBackToArena => 'Back to the Arena';

  @override
  String get sahabaGrandChest => 'Grand chest!';

  @override
  String get sahabaChestOpened => 'Chest opened!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 Chest streak: $days days';
  }

  @override
  String get sahabaAwesomeBtn => 'Awesome!';

  @override
  String get lifeUndoAction => 'Undo';

  @override
  String get lifeRamadanTitle => 'Ramadan Intentions';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 MashaAllah! You completed today’s intentions';

  @override
  String get lifeIntentionRemoved => 'Intention removed';

  @override
  String get lifeSealTitle => 'Seal your intentions 🔒';

  @override
  String get lifeSealBody =>
      'Sealed intentions stay hidden and locked until 1 Ramadan, then open so you can track them day by day. You can still add new ones after sealing.';

  @override
  String get lifeNotYetBtn => 'Not yet';

  @override
  String get lifeSealBtn => 'Seal';

  @override
  String get lifeNextRamadanTitle => 'Next Ramadan 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'Your result ($pct%) will be saved to your history. Carry over the $count unfinished intentions?';
  }

  @override
  String get lifeStartFreshBtn => 'Start fresh';

  @override
  String get lifeCarryOverBtn => 'Carry over';

  @override
  String get lifeNewIntention => 'New intention';

  @override
  String get lifeEditIntention => 'Edit intention';

  @override
  String get lifeIntentionHint => 'e.g. Finish the Quran twice';

  @override
  String get lifeTrackDailyTitle => 'Track it every day of Ramadan';

  @override
  String get lifeTrackDailySub => '30 boxes, tick one each day';

  @override
  String get lifeOneTimeGoalSub => 'A one-time goal';

  @override
  String get lifeQuickIdeas => 'Quick ideas';

  @override
  String get lifeWriteFirstIntention =>
      'Write your first intention.\nEach one is a point you can track and edit.';

  @override
  String get lifeAddOneTap => 'Add with one tap';

  @override
  String lifeUntilRamadan(String year) {
    return 'Until Ramadan $year AH';
  }

  @override
  String get lifeDaysWord => 'days';

  @override
  String get lifePrepareRamadanSub =>
      'Prepare now; whoever plans for Ramadan meets it with a clear heart and clear intentions.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count sealed intentions wait for 1 Ramadan';
  }

  @override
  String get lifeSealWrittenBtn => 'Seal written intentions';

  @override
  String get lifeRamadanKareem => 'Ramadan Kareem 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'Day $day of 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 The last ten: strive, and seek Laylat al-Qadr in its odd nights.';

  @override
  String get lifeSmallDeedToday => 'Small deed for today';

  @override
  String get lifeEidMubarakHeading => '🌙 Eid Mubarak. How did it go?';

  @override
  String get lifeAfterMsgGreat =>
      'MashaAllah! A fruitful Ramadan. May Allah keep you steady after it.';

  @override
  String get lifeAfterMsgGood =>
      'Good steps. What you missed can be made up by consistency.';

  @override
  String get lifeAfterMsgGentle =>
      'Don’t be sad; Allah loves small, steady deeds. Begin again next Ramadan.';

  @override
  String get lifeWriteNextRamadan => 'Write for next Ramadan';

  @override
  String get lifeNoIntentionsThisYear =>
      'No intentions this year. Start now for next Ramadan.';

  @override
  String get lifePastRamadans => 'Your past Ramadans';

  @override
  String lifeIntentionsCount(String count) {
    return '$count intentions';
  }

  @override
  String get lifeSealedIntention => 'Sealed intention';

  @override
  String get lifeDailyFreq => 'Daily';

  @override
  String get lifeOnceFreq => 'Once';

  @override
  String get lifeYourAgeTitle => 'At Your Age';

  @override
  String lifeGoalAtAge(String age) {
    return 'My goal at age $age';
  }

  @override
  String get lifeGoalYearHint => 'What do you want to achieve this year?';

  @override
  String get lifeChangeBirthDate => 'Change birth date';

  @override
  String get lifeGridTitle => 'Your life grid';

  @override
  String get lifeGridSub =>
      'Each circle is a year. Gold-dotted years hold stories. Tap any year.';

  @override
  String get lifeDuaFortyTitle => 'The dua of turning forty';

  @override
  String get lifeHadithLifespan =>
      '“The lifespans of my Ummah are between sixty and seventy, and few exceed that.” — al-Tirmidhi';

  @override
  String get lifeAgesApproxNote =>
      'Ages are approximate; historians differ on some.';

  @override
  String get lifeAgeIntro =>
      'Discover what the Companions and scholars did at your age';

  @override
  String get lifePickBirthDate => 'Pick your birth date';

  @override
  String get lifeChirp1 =>
      'Every day is an opportunity. Ask: what did I do with it?';

  @override
  String get lifeChirp2 =>
      'The Companions were human like you; they simply started early.';

  @override
  String get lifeChirp3 => 'Seize your youth before old age.';

  @override
  String get lifeHappyBirthday => '🎂 Happy birthday! A new year, a new goal';

  @override
  String get lifeYouAreLabel => 'You are';

  @override
  String get lifeYearsUnit => 'years';

  @override
  String get lifeDaysLived => 'days lived';

  @override
  String get lifePrayersPassed => 'prayers passed';

  @override
  String get lifeRamadansPassed => 'Ramadans';

  @override
  String lifeDaysToBirthday(String days) {
    return '$days days to your birthday';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'Role model of the day · age $age';
  }

  @override
  String get lifeSavedFilter => 'Saved';

  @override
  String get lifeSavedStoriesTitle => '⭐ Your saved stories';

  @override
  String lifeAtAgeHeading(String age) {
    return 'At age $age';
  }

  @override
  String get lifeYourAgeTag => ' (you)';

  @override
  String get lifeNothingSavedYet => 'Nothing saved yet. Tap ⭐ on any story.';

  @override
  String get lifeNoStoryAtAge =>
      'No recorded story at this age, but here are the nearest:';

  @override
  String lifeAgeTagShort(String age) {
    return 'age $age';
  }

  @override
  String get lifeWhatLiesAhead => 'What lies ahead';

  @override
  String get lifeGoalThisYear => 'My goal for this year';

  @override
  String get lifeWriteOneGoalHint => 'Write one goal you commit to at this age';

  @override
  String get lifeGoalYearPassed =>
      'A year has passed. Did you? Tap to write a new goal';

  @override
  String get lifeDuaJarTitle => 'Dua Jar';

  @override
  String get lifeJarFullSnack => '🫙 Your jar is full today. May Allah accept';

  @override
  String get lifeWhoPrayFor => 'Who would you like to pray for?';

  @override
  String get lifeNameOrDescHint => 'A name or description';

  @override
  String get lifeAddToJarBtn => 'Add to the jar';

  @override
  String get lifeRemovedFromJar => 'Removed from the jar';

  @override
  String get lifeAddSomeoneBtn => 'Add someone';

  @override
  String get lifeJarEmptyTitle => 'Your jar is empty';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'Prayed for $done of $total';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'Best streak: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'Prayed for all 🤲';

  @override
  String get lifeTodayJarComplete => '✨ Today’s jar is complete';

  @override
  String get lifeSuggestedDuaTap => 'Suggested dua · tap for another';

  @override
  String get lifeJarEmptyBody =>
      'Add people you love and return daily to pray for them. A Muslim’s dua for his brother in his absence is answered, and an angel says: “Ameen, and for you the same.”';

  @override
  String lifePrayedTimes(String count) {
    return 'Prayed $count times';
  }

  @override
  String get lifeBlessingsTitle => 'Daily Blessings';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 Alhamdulillah, today’s 3 blessings are complete';

  @override
  String get lifeNoOldBlessings =>
      'No older blessings yet. Come back tomorrow for memories.';

  @override
  String get lifeStageSeed => 'A seed of gratitude';

  @override
  String get lifeStageSprout => 'A sprout of gratitude';

  @override
  String get lifeStageTree => 'A tree of gratitude';

  @override
  String get lifeStagePalm => 'A palm of gratitude';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count blessings counted';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'Today’s blessings ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '“If you tried to count Allah’s blessings, you could not enumerate them.” (16:18)\nAllah’s blessings upon us are beyond counting; we pause for three each day simply to remind our hearts and feel His grace.';

  @override
  String get lifeAlhamdulillahForHint => 'Alhamdulillah for…';

  @override
  String get lifeBlessingsDoneBanner =>
      'Alhamdulillah, you noted 3 blessings today — and Allah’s blessings never end. See you tomorrow with a grateful heart.';

  @override
  String get lifeRemindOldBlessing => '💌 Remind me of an old blessing';

  @override
  String get lifePreviousDays => 'Previous days';

  @override
  String get ghazawatTitle => 'Campaigns of the Prophet ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'Experimental';

  @override
  String get ghazawatSoonBadge => 'Soon';

  @override
  String get ghazawatIntroBanner =>
      'Experimental: animated scenes that re-enact each campaign on its map. An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted.';

  @override
  String get ghazwaBadrName => 'The Battle of Badr';

  @override
  String get ghazwaUhudName => 'The Battle of Uhud';

  @override
  String get ghazwaKhandaqName => 'The Battle of the Trench';

  @override
  String get ghazwaFathName => 'The Conquest of Makkah';

  @override
  String get ghazwaHunaynName => 'The Battle of Hunayn';

  @override
  String get ghazwaMuslimsSide => 'Muslims';

  @override
  String get ghazwaQurayshSide => 'Quraysh';

  @override
  String get ghazwaConfederatesSide => 'Confederates';

  @override
  String get ghazwaIdolsSide => 'Idols';

  @override
  String get ghazwaMartyrsLabel => 'Martyrs';

  @override
  String get ghazwaSlainLabel => 'Slain';

  @override
  String get ghazwaCaptivesLabel => 'Captives';

  @override
  String get ghazwaSlainKhandama => 'Slain at Khandama';

  @override
  String ghazwaSceneNum(String num) {
    return 'SCENE $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted: soldiers are dots, light is a symbol.';

  @override
  String get ghazwaDisclaimer2 =>
      'An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted: soldiers are dots (each dot = two fighters), light is a symbol.';

  @override
  String get ghazwaBadrEndTitle => 'Victory on 17 Ramadan';

  @override
  String get ghazwaBadrEndNote =>
      '‘Ubayda ibn al-Harith is counted among the fourteen: he died of his wounds after the battle.';

  @override
  String get ghazwaUhudEndTitle => 'A lesson never forgotten';

  @override
  String get ghazwaUhudArchersStat => 'archers left their post';

  @override
  String get ghazwaUhudEndNote =>
      'Holding to orders wins victories; abandoning them — even for spoils — turns the tide. Uhud remains a lesson in patience and devotion.';

  @override
  String get ghazwaKhandaqEndTitle => 'Victory through patience & cunning';

  @override
  String get ghazwaKhandaqSiegeStat => 'nights of siege';

  @override
  String get ghazwaKhandaqEndNote =>
      'A trench they dug, patience that held them, a ruse that split the coalition, and a wind that ended the siege.';

  @override
  String get ghazwaFathEndTitle => 'The Greatest Conquest';

  @override
  String get ghazwaFathIdolsStat => 'idols brought down';

  @override
  String get ghazwaFathDaysStat => 'days in Makkah';

  @override
  String get ghazwaFathEndNote =>
      'They entered Makkah with almost no fighting — and he said to its people: “Go — you are free.”';

  @override
  String get weeklyShareTooltip => 'Share as image';

  @override
  String get weeklyEmptyPrompt =>
      'No prayers logged this week yet. Start from your garden on Home 🌱';

  @override
  String get weeklyShareTreeBtn => 'Share your weekly tree';

  @override
  String get weeklyFridayNote =>
      'Every Friday evening you get a notification with your weekly summary.';

  @override
  String get ornamentScreenTitle => 'Ornament of the month';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'Ornament of $month $year AH';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'You lit $prayed of $possible prayers this month';
  }

  @override
  String get ornamentDesc =>
      'Each ring is a prayer, each petal a day. The more you keep, the more it glows — and it looks different every month. Share it or save it as a phone wallpaper.';

  @override
  String get ornamentShareSaveBtn => 'Share / save as image';

  @override
  String get hijriEraSuffix => 'AH';
}
