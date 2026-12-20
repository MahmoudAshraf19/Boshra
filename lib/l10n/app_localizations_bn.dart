// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'বুশরা';

  @override
  String get onboarding1Title => 'বুশরা... কল্যাণের পথে আপনার সঙ্গী';

  @override
  String get onboarding1Desc =>
      'সহজ পদক্ষেপ এবং সর্বদা আপনার সাথে থাকা ইবাদতের মাধ্যমে আপনার দিনটিকে আল্লাহর আরও কাছাকাছি নিয়ে আসুন।';

  @override
  String get onboarding2Title =>
      'আপনার ইবাদতের প্রয়োজনীয় সবকিছু, এক জায়গায়';

  @override
  String get onboarding2Desc =>
      'কুরআন, নামাজের সময়সূচী, জিকির, কিবলা এবং দোয়া... এক সহজ অভিজ্ঞতায়।';

  @override
  String get onboarding3Title =>
      'প্রতিদিনের একটি ছোট পদক্ষেপ... বড় প্রভাব ফেলে';

  @override
  String get onboarding3Desc =>
      'আপনার ঈমানী অভ্যাস গড়ে তুলুন এবং দিনের প্রতিটি মুহূর্তকে কাজে লাগান।';

  @override
  String get startJourney => 'আপনার যাত্রা শুরু করুন';

  @override
  String get next => 'পরবর্তী';

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get navHome => 'হোম';

  @override
  String get navQuran => 'কুরআন';

  @override
  String get navAzkar => 'জিকির';

  @override
  String get navQibla => 'কিবলা';

  @override
  String get navRadio => 'রেডিও';

  @override
  String get navMore => 'আরও';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return '$prayerName পর্যন্ত বাকি';
  }

  @override
  String get greeting => 'আসসালামু আলাইকুম👋';

  @override
  String get surahs => 'সূরা';

  @override
  String get juzs => 'পারা';

  @override
  String get prayerSettingsTitle => 'নামাজ ও আজান সেটিংস';

  @override
  String get prePrayerAlertTitle => 'নামাজ-পূর্ব সতর্কতা (আজানের আগে)';

  @override
  String minutesBeforeAdhan(int minutes) {
    return 'আজানের $minutes মিনিট আগে';
  }

  @override
  String get enablePrayerAlertsTitle => 'নামাজের সতর্কতা চালু করুন';

  @override
  String get fajr => 'ফজর';

  @override
  String get dhuhr => 'যোহর';

  @override
  String get asr => 'আসর';

  @override
  String get maghrib => 'মাগরিব';

  @override
  String get isha => 'এশা';

  @override
  String get ayahOfTheDay => 'দিনের আয়াত';

  @override
  String get listen => 'শুনুন';

  @override
  String get tafseer => 'তাফসীর';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • আয়াত $verseNumber';
  }

  @override
  String get dailyWird => 'আপনার দৈনিক অজিফা সম্পন্ন করুন';

  @override
  String get morningAzkar => 'সকালের জিকির';

  @override
  String get eveningAzkar => 'সন্ধ্যার জিকির';

  @override
  String get continueReading => 'পড়া চালিয়ে যান';

  @override
  String get morningAzkarNotificationTitle => 'সকালের জিকির 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'আল্লাহর স্মরণ দিয়ে আপনার দিন শুরু করুন';

  @override
  String get eveningAzkarNotificationTitle => 'সন্ধ্যার জিকির 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'আল্লাহর স্মরণ দিয়ে আপনার দিন শেষ করুন';

  @override
  String get quickAccess => 'দ্রুত অ্যাক্সেস';

  @override
  String get qibla => 'কিবলা';

  @override
  String get recitation => 'তিলাওয়াত';

  @override
  String get quran => 'কুরআন';

  @override
  String get quranRadio => 'কুরআন রেডিও';

  @override
  String get azkar => 'জিকির';

  @override
  String get continueReadingCardTitle => 'পড়া চালিয়ে যান';

  @override
  String surahName(String surahName) {
    return 'সূরা $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'আয়াত $number';
  }

  @override
  String get selectedRecitationTitle => 'নির্বাচিত তিলাওয়াত';

  @override
  String get live => 'লাইভ';

  @override
  String get quranScreenTitle => 'পবিত্র কুরআন';

  @override
  String get startQuranJourney => 'কুরআনের সাথে আপনার যাত্রা শুরু করুন';

  @override
  String get openSurahAndRead => 'একটি সূরা খুলুন এবং পড়া শুরু করুন';

  @override
  String get browseSurahs => 'সূরাসমূহ দেখুন';

  @override
  String get searchSurah => 'সূরা খুঁজুন...';

  @override
  String get tabSurahs => 'সূরা';

  @override
  String get tabJuzs => 'পারা';

  @override
  String get tabHizbs => 'হিযব';

  @override
  String get meccan => 'মাক্কী';

  @override
  String get medinan => 'মাদানী';

  @override
  String ayahsCount(Object count) {
    return '$countটি আয়াত';
  }

  @override
  String get tafsirOption => 'তাফসীর';

  @override
  String get recitationOption => 'তিলাওয়াত';

  @override
  String get downloadOption => 'ডাউনলোড';

  @override
  String get shareOption => 'শেয়ার';

  @override
  String get infoOption => 'তথ্য';

  @override
  String get copyOption => 'কপি';

  @override
  String get copiedSuccessfully => 'আয়াত ক্লিপবোর্ডে কপি করা হয়েছে';

  @override
  String get azkarScreenTitle => 'জিকির';

  @override
  String get azkarScreenSubtitle => 'প্রতিটি মুহূর্তে... আল্লাহর সান্নিধ্যে';

  @override
  String get azkarCategoryMorning => 'সকালের জিকির';

  @override
  String get azkarCategoryMorningSub => 'সকালের মাসনুন জিকির ও দোয়া';

  @override
  String get azkarCategoryEvening => 'সন্ধ্যার জিকির';

  @override
  String get azkarCategoryEveningSub => 'সন্ধ্যার মাসনুন জিকির ও দোয়া';

  @override
  String get azkarCategoryPrayer => 'নামাজের পর';

  @override
  String get azkarCategoryPrayerSub => 'ফরজ নামাজের পরের জিকিরসমূহ';

  @override
  String get azkarCategorySleep => 'ঘুমানোর জিকির';

  @override
  String get azkarCategorySleepSub => 'ঘুমানোর আগে পড়ার জিকিরসমূহ';

  @override
  String get azkarCategoryProtection => 'সুরক্ষার জিকির';

  @override
  String get azkarCategoryProtectionSub => 'সুরক্ষা ও মানসিক প্রশান্তির জন্য';

  @override
  String get azkarCategoryDaily => 'দৈনিক জিকির';

  @override
  String get azkarCategoryDailySub => 'সারাদিনের বিভিন্ন জিকির ও দোয়া';

  @override
  String get azkarAllCategories => 'সকল বিভাগ';

  @override
  String get quranMessageNotificationTitle => 'কুরআনের বাণী 🌿';

  @override
  String get saveBookmark => 'বুকমার্ক সংরক্ষণ করুন';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'সূরা $surahName-এর $ayahNumber নং আয়াতে বুকমার্ক সংরক্ষণ করা হয়েছে';
  }

  @override
  String get qiblaDirection => 'কিবলার দিক';

  @override
  String get qiblaAccurate => 'কিবলা সঠিক আছে';

  @override
  String get youAreFacingQibla => 'আপনি এখন কিবলামুখী আছেন';

  @override
  String get qiblaCalibration => 'কিবলা ক্যালিব্রেশন';

  @override
  String get qiblaCalibrationDesc =>
      'কম্পাস ক্যালিব্রেট না হওয়া পর্যন্ত আপনার ফোনটি ধীরে ধীরে ইংরেজি ৮ (figure-8) আকৃতিতে ঘোরান।';

  @override
  String get findingLocation => 'অবস্থান নির্ণয় করা হচ্ছে...';

  @override
  String get locationPermissionError =>
      'অবস্থান অ্যাক্সেস করা যাচ্ছে না। অনুগ্রহ করে GPS চালু করুন।';

  @override
  String get locationPermissionTitle => 'অবস্থান অ্যাক্সেসের অনুমতি দিন';

  @override
  String get locationPermissionDesc =>
      'আপনার বর্তমান অবস্থান অনুযায়ী সঠিকভাবে কিবলার দিক নির্ণয় করতে আমাদের আপনার অবস্থান প্রয়োজন।';

  @override
  String get preciseQibla => 'সঠিক কিবলা';

  @override
  String get exactLocation => 'আপনার সঠিক অবস্থান';

  @override
  String get alwaysUpToDate => 'সর্বদা হালনাগাদ';

  @override
  String get allowLocationBtn => 'অবস্থানের অনুমতি দিন';

  @override
  String get notNow => 'এখন নয়';

  @override
  String get startupLocationTitle => 'অবস্থান অ্যাক্সেস';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'সঠিক নামাজের সময়সূচী ও কিবলার দিক নির্ণয়ের জন্য আমাদের আপনার অবস্থান প্রয়োজন।\n\nঅনুমতি না দিলে আমরা আপনার সর্বশেষ সংরক্ষিত অবস্থান ব্যবহার করব: $locationName।';
  }

  @override
  String get startupLocationDescDefault =>
      'সঠিক নামাজের সময়সূচী ও কিবলার দিক নির্ণয়ের জন্য আমাদের আপনার অবস্থান প্রয়োজন।\n\nঅনুমতি না দিলে আমরা ডিফল্ট অবস্থান ব্যবহার করব: মক্কা, সৌদি আরব।';

  @override
  String get moreScreenTitle => 'আরও';

  @override
  String get generalSettings => 'সাধারণ';

  @override
  String get appearance => 'চেহারা ও থিম';

  @override
  String get systemDefault => 'সিস্টেম ডিফল্ট';

  @override
  String get appLanguage => 'অ্যাপের ভাষা';

  @override
  String get alertsSettings => 'সতর্কতা';

  @override
  String get notifications => 'নোটিফিকেশন';

  @override
  String get adhanAndReminders => 'আজান ও নামাজের রিমাইন্ডার';

  @override
  String get dataAndStorage => 'ডেটা ও স্টোরেজ';

  @override
  String get storage => 'স্টোরেজ';

  @override
  String get storageDesc => 'ডাউনলোড করা সূরাসমূহ পরিচালনা করুন';

  @override
  String get infoAndSupport => 'তথ্য ও সহায়তা';

  @override
  String get privacyAndPermissions => 'গোপনীয়তা ও অনুমতি';

  @override
  String get aboutBoshra => 'বুশরা সম্পর্কে';

  @override
  String get downloadedOption => 'ডাউনলোড করা হয়েছে';

  @override
  String get totalUsed => 'মোট ব্যবহৃত';

  @override
  String get systemApp => 'সিস্টেম (অ্যাপের আকার)';

  @override
  String get downloadedSurahs => 'ডাউনলোড করা সূরাসমূহ';

  @override
  String get cache => 'ক্যাশে';

  @override
  String get manageDownloads => 'ডাউনলোড পরিচালনা করুন';

  @override
  String get clearCache => 'ক্যাশে মুছুন';

  @override
  String get clearAllDownloads => 'সব ডাউনলোড মুছুন';

  @override
  String get clearWarning =>
      'এটি ডাউনলোড করা সকল কন্টেন্ট মুছে ফেলবে এবং তা আর ফেরানো যাবে না।';

  @override
  String get notEnoughSpace =>
      'পর্যাপ্ত স্টোরেজ নেই (৩ জিবি সীমা পূর্ণ হয়েছে)।';

  @override
  String get clearCacheWarning =>
      'আপনি কি নিশ্চিত? এটি আপনার সংরক্ষিত অবস্থানের মতো কিছু অস্থায়ী ডেটা মুছে ফেলবে।';

  @override
  String get clearAllData => 'সকল ডেটা মুছুন';

  @override
  String get clearDataWarning =>
      'আপনি কি নিশ্চিত? এটি আপনার সকল ডেটা, সেটিংস এবং ডাউনলোড মুছে ফেলবে। অ্যাপটি তার প্রাথমিক অবস্থায় ফিরে যাবে।';

  @override
  String get yesClear => 'হ্যাঁ, মুছুন';

  @override
  String get cancel => 'বাতিল';

  @override
  String get yourPrivacyMatters => 'আপনার গোপনীয়তা আমাদের কাছে গুরুত্বপূর্ণ।';

  @override
  String get privacyRequestsDesc =>
      'বুশরা কেবল তার ফিচারগুলো প্রদানের জন্য প্রয়োজনীয় অনুমতিই চেয়ে থাকে।';

  @override
  String get permissions => 'অনুমতিসমূহ';

  @override
  String get locationPermDesc =>
      'আপনার অবস্থান অনুযায়ী সঠিক নামাজের সময়সূচী গণনা এবং কিবলার দিক নির্ণয়ে ব্যবহৃত হয়।';

  @override
  String get statusAllowed => 'অনুমোদিত';

  @override
  String get statusDenied => 'প্রত্যাখ্যাত';

  @override
  String get notificationsPermDesc =>
      'নামাজের সময়, আজানের সতর্কতা এবং জিকিরের রিমাইন্ডার পাঠাতে ব্যবহৃত হয়।';

  @override
  String get yourData => 'আপনার ডেটা';

  @override
  String get yourDataDesc1 =>
      'বুশরা ব্যবহারে কোনো অ্যাকাউন্ট বা সাইন-ইন প্রয়োজন হয় না।';

  @override
  String get yourDataDesc2 =>
      'অ্যাপের ফিচারগুলো প্রদানের জন্য আপনার পছন্দ, ডাউনলোড করা কন্টেন্ট এবং স্থানীয় সেটিংস আপনার ডিভাইসে সংরক্ষিত থাকতে পারে।';

  @override
  String get privacy => 'গোপনীয়তা';

  @override
  String get privacyPolicyDesc =>
      'বুশরা কীভাবে তথ্য সংগ্রহ, ব্যবহার, সংরক্ষণ ও সুরক্ষা করে তা জানুন।';

  @override
  String get termsAndConditions => 'শর্তাবলী';

  @override
  String get termsDesc => 'বুশরা ব্যবহারের শর্তাবলী পড়ুন।';

  @override
  String get dataAndPrivacy => 'ডেটা ও গোপনীয়তা';

  @override
  String get dataPrivacyDesc =>
      'বুশরা দ্বারা প্রক্রিয়াকৃত তথ্য এবং আপনার গোপনীয়তার পছন্দগুলো জানুন।';

  @override
  String get permissionManagement => 'অনুমতি ব্যবস্থাপনা';

  @override
  String get manageLocationPerm => 'অবস্থানের অনুমতি পরিচালনা করুন';

  @override
  String get manageLocationDesc =>
      'অবস্থান অ্যাক্সেস পরিবর্তন করতে আপনার ডিভাইসের সেটিংস খুলুন।';

  @override
  String get manageNotificationsPerm => 'নোটিফিকেশনের অনুমতি পরিচালনা করুন';

  @override
  String get manageNotificationsDesc =>
      'নোটিফিকেশন অ্যাক্সেস পরিবর্তন করতে আপনার ডিভাইসের সেটিংস খুলুন।';

  @override
  String get localData => 'স্থানীয় ডেটা';

  @override
  String get clearLocalDataDesc =>
      'এই ডিভাইস থেকে স্থানীয়ভাবে সংরক্ষিত বুশরার ডেটা মুছুন।';

  @override
  String get clearDownloadsDesc =>
      'ডাউনলোড করা কুরআন অডিও এবং অন্যান্য অফলাইন কন্টেন্ট মুছুন।';

  @override
  String get privacyNote => 'গোপনীয়তা নোট';

  @override
  String get privacyNoteDesc =>
      'বুশরা কেবল যেসব ফিচারের জন্য অবস্থান প্রয়োজন—যেমন নামাজের সময়সূচী ও কিবলার দিক—তাদের জন্যই অবস্থান ব্যবহার করে।';

  @override
  String get boshraTagline => 'কুরআন, নামাজ ও জিকিরের আপনার দৈনন্দিন সঙ্গী।';

  @override
  String get boshraAboutDesc =>
      'বুশরা একটি ইসলামিক সহচর অ্যাপ, যা প্রতিদিনের ইবাদতকে আরও সহজ, প্রশান্তিময় এবং সহজলভ্য করার জন্য তৈরি করা হয়েছে।';

  @override
  String get whatYouCanDo => 'বুশরা দিয়ে আপনি যা করতে পারবেন';

  @override
  String get quranDesc =>
      'পরিচ্ছন্ন ও আরামদায়ক পাঠের অভিজ্ঞতায় পবিত্র কুরআন পড়ুন।';

  @override
  String get quranRecitation => 'কুরআন তিলাওয়াত';

  @override
  String get quranRecitationDesc =>
      'আপনার পছন্দের কারীর কণ্ঠে কুরআন তিলাওয়াত শুনুন।';

  @override
  String get azkarDesc =>
      'সাজানো ও সহজে ব্যবহারযোগ্য জিকিরের মাধ্যমে আপনার দৈনিক স্মরণকে কাছে রাখুন।';

  @override
  String get prayerTimesDesc =>
      'আপনার অবস্থান অনুযায়ী নামাজের সঠিক সময়সূচী পান।';

  @override
  String get qiblaDesc =>
      'আপনার ডিভাইসের অবস্থান ও কম্পাস ব্যবহার করে পবিত্র কাবার দিক নির্ণয় করুন।';

  @override
  String get reminders => 'রিমাইন্ডার';

  @override
  String get remindersDesc =>
      'সারাদিন ইবাদতের সাথে যুক্ত থাকতে সময়মতো রিমাইন্ডার পান।';

  @override
  String get appInfo => 'অ্যাপের তথ্য';

  @override
  String get version => 'সংস্করণ';

  @override
  String get buildNumber => 'বিল্ড';

  @override
  String get moreOptions => 'আরও';

  @override
  String get rateBoshra => 'বুশরাকে রেটিং দিন';

  @override
  String get rateBoshraDesc => 'একটি রিভিউ দিয়ে বুশরাকে সহায়তা করুন।';

  @override
  String get shareBoshra => 'বুশরা শেয়ার করুন';

  @override
  String get shareBoshraDesc => 'পরিবার ও বন্ধুদের সাথে বুশরা শেয়ার করুন।';

  @override
  String get contactUs => 'যোগাযোগ করুন';

  @override
  String get contactUsDesc => 'মাহমুদ আশরাফের সাথে যোগাযোগ করুন।';

  @override
  String get openSourceLicenses => 'ওপেন সোর্স লাইসেন্স';

  @override
  String get openSourceDesc =>
      'বুশরায় ব্যবহৃত তৃতীয় পক্ষের ওপেন সোর্স সফটওয়্যারের লাইসেন্স দেখুন।';

  @override
  String get madeWithCare =>
      'যারা কুরআন ও জিকিরের সাথে আরও গভীর সম্পর্ক গড়তে চান, তাদের সবার জন্য যত্নের সাথে নির্মিত।';

  @override
  String get locationText => 'অবস্থান';

  @override
  String get privacyPolicyText => 'গোপনীয়তা নীতি';

  @override
  String get clearLocalDataText => 'স্থানীয় ডেটা মুছুন';

  @override
  String get prayerTimesText => 'নামাজের সময়সূচী';

  @override
  String get themeLight => 'লাইট';

  @override
  String get themeLightDesc => 'পরিচ্ছন্ন ও স্নিগ্ধ ক্রিম ইন্টারফেস';

  @override
  String get themeDark => 'ডার্ক';

  @override
  String get themeDarkDesc => 'গভীর অলিভ ডার্ক ইন্টারফেস';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeSystemDesc => 'ডিভাইসের সেটিংস অনুসরণ করুন';

  @override
  String get soundType => 'নোটিফিকেশনের ধরন';

  @override
  String get soundSilent => 'নীরব (কোনো শব্দ নেই)';

  @override
  String get soundShort => 'সংক্ষিপ্ত বিপ';

  @override
  String get soundAdhan => 'পূর্ণ আজান';

  @override
  String get prePrayerAlertDesc => 'আজানের আগে আমাকে সতর্ক করুন';

  @override
  String prayerNotifTitle(String prayerName) {
    return '$prayerName নামাজের সময় হয়েছে';
  }

  @override
  String get prayerNotifBody => 'নামাজের দিকে আসুন';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return '$prayerName নামাজের সময় নিকটবর্তী';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'আজানের $minutes মিনিট বাকি আছে';
  }

  @override
  String get notifDisabledTitle => 'নোটিফিকেশন বন্ধ আছে';

  @override
  String get notifDisabledDesc =>
      'আজান ও রিমাইন্ডার সময়মতো পেতে নোটিফিকেশন চালু করুন।';

  @override
  String get exactAlarmTitle => 'সঠিক সময়ের অ্যালার্ম বন্ধ আছে';

  @override
  String get exactAlarmDesc =>
      'আজান ঠিক সময়ে বাজতে “অ্যালার্ম ও রিমাইন্ডার” অনুমতি দিন।';

  @override
  String get openSettings => 'সেটিংস খুলুন';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get errorGeneric =>
      'কিছু একটা ভুল হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get errorNoInternet =>
      'ইন্টারনেট সংযোগ নেই। সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get errorLoadFailed => 'কন্টেন্ট লোড করা যায়নি।';

  @override
  String get downloadingProgress => 'ডাউনলোড হচ্ছে…';

  @override
  String get downloadSuccess => 'সফলভাবে ডাউনলোড হয়েছে';

  @override
  String get downloadFailed =>
      'ডাউনলোড ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get shareFailed =>
      'ছবি তৈরি করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get audioLoadFailed => 'অডিও চালানো যায়নি। আপনার সংযোগ পরীক্ষা করুন।';

  @override
  String get radioLoadFailed => 'রেডিও স্টেশন লোড করা যায়নি';

  @override
  String get continueReadingBtn => 'পড়া চালিয়ে যান';

  @override
  String get permSetupTitle => 'একটি নামাজও বাদ দেবেন না';

  @override
  String get permSetupSubtitle =>
      'একবার কয়েকটি অনুমতি দিন যাতে অ্যাপ বন্ধ থাকলেও আজান ও রিমাইন্ডার সর্বদা সময়মতো পৌঁছায়।';

  @override
  String get permNotifTitle => 'নোটিফিকেশন';

  @override
  String get permNotifDesc =>
      'আজান, নামাজের রিমাইন্ডার, জিকির এবং কুরআনের বাণী দেখানোর জন্য।';

  @override
  String get permExactTitle => 'অ্যালার্ম ও রিমাইন্ডার';

  @override
  String get permExactDesc =>
      'অ্যান্ড্রয়েডকে ঠিক মিনিটেই আজান শোনানোর অনুমতি দেয়।';

  @override
  String get permBatteryTitle => 'অবাধ ব্যাটারি ব্যবহার';

  @override
  String get permBatteryDesc =>
      'সিস্টেম যেন অ্যাপটিকে ঘুমিয়ে না দেয় এবং নোটিফিকেশন বাদ না পড়ে।';

  @override
  String get permAutostartTitle => 'অটো-স্টার্ট ও ব্যাকগ্রাউন্ড';

  @override
  String permAutostartDesc(String brand) {
    return 'আপনার ফোনের ব্র্যান্ড ($brand) ব্যাকগ্রাউন্ড অ্যাপ বন্ধ করে দিতে পারে। বুশরাকে অটো-স্টার্ট ও ব্যাকগ্রাউন্ডে চলার অনুমতি দিন।';
  }

  @override
  String get permChannelsTitle => 'নোটিফিকেশন ক্যাটাগরি ও শব্দ';

  @override
  String get permChannelsDesc =>
      'কিছু নোটিফিকেশন ক্যাটাগরি বন্ধ আছে। আজান শুনতে সেগুলো চালু করুন।';

  @override
  String get permAllowAll => 'সব অনুমতি দিন';

  @override
  String get permAllow => 'অনুমতি দিন';

  @override
  String get permGranted => 'অনুমোদিত';

  @override
  String get permContinue => 'চালিয়ে যান';

  @override
  String get permLater => 'পরে';

  @override
  String get permAllSet => 'সব প্রস্তুত! নোটিফিকেশন নির্ভরযোগ্যভাবে পৌঁছাবে।';

  @override
  String get permMissingNote =>
      'কিছু অনুমতি এখনো বন্ধ আছে। নোটিফিকেশন দেরিতে আসতে পারে বা মিস হতে পারে।';

  @override
  String get permFix => 'এখনই ঠিক করুন';

  @override
  String get adhanStopAction => 'আজান থামান';

  @override
  String get adhanBannerTitle => 'আজান ব্যানার';

  @override
  String get adhanBannerDesc =>
      'আজানের সময় স্ক্রিনের উপরে ও লক স্ক্রিনে থামানোর বোতামসহ প্রদর্শিত হয়।';

  @override
  String get adhanBannerPreview => 'ব্যানার প্রিভিউ';

  @override
  String get adhanBannerVerse =>
      'নিশ্চয়ই নির্ধারিত সময়ে নামাজ আদায় করা মুমিনদের ওপর ফরজ করা হয়েছে।';

  @override
  String get notifSettingsTitle => 'নোটিফিকেশন ও আজান';

  @override
  String get modeSilent => 'নীরব';

  @override
  String get modeShort => 'সংক্ষিপ্ত সতর্কতা';

  @override
  String get modeAdhan => 'পূর্ণ আজান';

  @override
  String get modeSilentDesc => 'শব্দহীন নোটিফিকেশন';

  @override
  String get modeShortDesc => 'সাধারণ নোটিফিকেশন শব্দ';

  @override
  String get modeAdhanDesc => 'থামানোর বোতামসহ পূর্ণ আজান';

  @override
  String minutesShort(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get remindersSection => 'দৈনিক রিমাইন্ডার';

  @override
  String afterFajrDesc(int minutes) {
    return 'ফজরের $minutes মিনিট পর';
  }

  @override
  String afterAsrDesc(int minutes) {
    return 'আসরের $minutes মিনিট পর (সূর্যাস্তের আগে)';
  }

  @override
  String get ayahReminderTitle => 'দিনের আয়াত';

  @override
  String get ayahReminderDesc =>
      'আপনার নির্ধারিত সময়ে প্রতিদিন একটি নতুন আয়াত';

  @override
  String get reminderTime => 'সময়';

  @override
  String get muadhinTitle => 'মুয়াজ্জিন';

  @override
  String get atAdhanTime => 'আজানের সময়';

  @override
  String get advancedSection => 'সঠিকতা ও গণনা';

  @override
  String get calcMethodTitle => 'গণনা পদ্ধতি';

  @override
  String get calcMethodAuto => 'স্বয়ংক্রিয় (আপনার অবস্থান অনুযায়ী)';

  @override
  String get asrSchoolTitle => 'আসরের ওয়াক্ত গণনা';

  @override
  String get asrStandard => 'জমহুর (শাফেয়ী, মালেকী, হাম্বলী)';

  @override
  String get asrHanafi => 'হানাফী';

  @override
  String get adjustTimesTitle => 'সময় সমন্বয় (মিনিট)';

  @override
  String get testAdhanButton => 'এখনই আজান পরীক্ষা করুন';

  @override
  String get locationFallbackWarning =>
      'আপনার অবস্থান পাওয়া যায়নি, তাই মক্কার সময়সূচী দেখানো হচ্ছে। সঠিক সময়ের জন্য অবস্থান চালু করুন।';

  @override
  String get sadaqaJariyaTitle => 'সদকায়ে জারিয়া';

  @override
  String get sadaqaHadith =>
      '“যে ব্যক্তি কাউকে কল্যাণের পথ দেখায়, তার জন্য সেই কাজটি সম্পাদনকারীর সমান সওয়াব রয়েছে।”';

  @override
  String get narratedByMuslim => 'সহীহ মুসলিম';

  @override
  String get yourInviteCode => 'আপনার আমন্ত্রণ কোড';

  @override
  String get codeCopied => 'কোড কপি হয়েছে';

  @override
  String get shareAppButton => 'অ্যাপটি শেয়ার করুন';

  @override
  String get shareViaWhatsApp => 'হোয়াটসঅ্যাপে শেয়ার করুন';

  @override
  String get startFirstShare => 'আপনার প্রথম শেয়ার করুন 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'আপনি অ্যাপটি $count বার শেয়ার করেছেন — আল্লাহ কবুল করুন';
  }

  @override
  String get haveFriendCode => 'বন্ধুর আমন্ত্রণ কোড আছে?';

  @override
  String recordedInviteFrom(Object code) {
    return 'আমন্ত্রণ কোড $code সংরক্ষিত হয়েছে — আল্লাহ তাকে উত্তম প্রতিদান দিন';
  }

  @override
  String get invalidInviteCode => 'ভুল কোড (যেমন: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'এটি আপনার নিজের কোড 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'আমি আজান, কুরআন ও জিকিরের জন্য \"বুশরা\" ব্যবহার করি — আপনারও ভালো লাগবে 🌙\nসদকায়ে জারিয়া হিসেবে শেয়ার করুন — “যে ব্যক্তি কাউকে কল্যাণের পথ দেখায়, তার জন্য সেই কাজটি সম্পাদনকারীর সমান সওয়াব রয়েছে।”\n\n$link\nআমন্ত্রণ কোড: $code';
  }

  @override
  String get diagTitle => 'আজান কি বাজবে?';

  @override
  String get diagAllGood => 'সব ঠিক আছে — ইনশাআল্লাহ আজান সময়মতো বাজবে';

  @override
  String diagCanImprove(Object count) {
    return 'আজান বাজবে, তবে $countটি বিষয় আরও উন্নত করা যেতে পারে';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$countটি সমস্যা আজান বাজাতে বাধা দিতে পারে — নিচের বোতামগুলো দিয়ে ঠিক করুন';
  }

  @override
  String get diagFix => 'ঠিক করুন';

  @override
  String get diagTestAdhanNow => 'এখনই আজান পরীক্ষা করুন';

  @override
  String get diagReschedule => 'পুনরায় নির্ধারণ করুন';

  @override
  String get diagRecentEvents => 'সাম্প্রতিক কার্যক্রম';

  @override
  String get diagNoEvents => 'এখনো কোনো কার্যক্রম নেই';

  @override
  String get diagCopyReport => 'সহায়তার জন্য রিপোর্ট কপি করুন';

  @override
  String get diagReportCopied => 'সহায়তা রিপোর্ট কপি হয়েছে';

  @override
  String get diagNotifications => 'নোটিফিকেশন';

  @override
  String get diagNotifEnabled => 'চালু আছে';

  @override
  String get diagNotifBlocked => 'ব্লক করা আছে — আজান দেখানো যাবে না';

  @override
  String get diagEnable => 'চালু করুন';

  @override
  String get diagChannels => 'নোটিফিকেশন চ্যানেল';

  @override
  String get diagChannelsAllEnabled => 'সব চালু আছে';

  @override
  String get diagChannelMuted => 'সিস্টেম সেটিংসে একটি চ্যানেল মিউট করা আছে';

  @override
  String get diagOpenSettings => 'সেটিংস খুলুন';

  @override
  String get diagExactAlarms => 'সঠিক সময়ের অ্যালার্ম';

  @override
  String get diagExactAlarmsAllowed => 'অনুমোদিত — আজান ঠিক সেকেন্ডেই বাজবে';

  @override
  String get diagExactAlarmsNotAllowed =>
      'অনুমোদিত নয় — আজান দেরিতে বাজতে পারে';

  @override
  String get diagAllow => 'অনুমতি দিন';

  @override
  String get diagBattery => 'ব্যাটারি অপ্টিমাইজেশন';

  @override
  String get diagBatteryExempt => 'অ্যাপটি আওতামুক্ত';

  @override
  String get diagBatteryMayKill =>
      'সিস্টেম ব্যাকগ্রাউন্ডে অ্যাপটি বন্ধ করে দিতে পারে';

  @override
  String get diagExempt => 'আওতামুক্ত করুন';

  @override
  String get diagPrayerMode => 'নামাজ মোড';

  @override
  String get diagPrayerModeFullSilence =>
      'সম্পূর্ণ নীরব মোড প্রস্তুত (DND অনুমতি আছে)';

  @override
  String get diagPrayerModeVibrateOnly =>
      '\"Do Not Disturb অ্যাক্সেস\" ছাড়া কেবল ভাইব্রেট মোডে নেওয়া যাবে';

  @override
  String get diagGrantPermission => 'অনুমতি দিন';

  @override
  String get diagAutostart => 'অটো-স্টার্ট';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'কনফিগার করা হয়েছে ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return '$brand ব্যাকগ্রাউন্ড অ্যাপ বন্ধ করে দেয় — অটো-স্টার্ট চালু করুন';
  }

  @override
  String get diagOpen => 'খুলুন';

  @override
  String get diagLocation => 'অবস্থান';

  @override
  String diagLocationManual(Object city) {
    return 'ম্যানুয়াল শহর: $city';
  }

  @override
  String get diagLocationApprox => 'আনুমানিক';

  @override
  String get diagLocationUnknown => 'অজানা — ডিফল্ট শহর ব্যবহৃত হচ্ছে';

  @override
  String get diagLocationGpsOff => 'অবস্থান সেবা (GPS) বন্ধ আছে';

  @override
  String get diagLocationDenied => 'অবস্থানের অনুমতি প্রত্যাখ্যাত';

  @override
  String get diagLocationPermanentlyDenied =>
      'অনুমতি স্থায়ীভাবে প্রত্যাখ্যাত — সেটিংস খুলুন';

  @override
  String get diagLocationNoFix =>
      'ডিভাইস সঠিক অবস্থান পায়নি (দুর্বল সিগন্যাল / লোকেশন অ্যাকুরেসি বন্ধ)';

  @override
  String get diagLocationMock =>
      'ডিভাইসে মক লোকেশন চালু আছে — উপেক্ষা করা হয়েছে';

  @override
  String get diagLocationTzMismatch =>
      'অবস্থানটি ডিভাইসের টাইম জোনের সাথে মিলছে না (মক লোকেশন?)';

  @override
  String get diagFixLocation => 'অবস্থান ঠিক করুন';

  @override
  String get diagSetLocation => 'নির্ধারণ করুন';

  @override
  String get diagLastScheduling => 'সর্বশেষ সময় নির্ধারণ';

  @override
  String get diagNeverScheduled => 'এখনো কখনো নির্ধারণ করা হয়নি';

  @override
  String get diagScheduleNow => 'এখনই নির্ধারণ করুন';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$countটি সতর্কতা';
  }

  @override
  String get diagScheduleIncomplete => 'অসম্পূর্ণ (অফলাইন গণনা)';

  @override
  String get diagScheduleError => 'ত্রুটি';

  @override
  String get diagNextAdhan => 'পরবর্তী আজান';

  @override
  String get diagAllPrayersSilent =>
      'সব নামাজ সংক্ষিপ্ত/নীরব মোডে আছে (পূর্ণ আজান নেই)';

  @override
  String diagArmedAdhansCount(Object count) {
    return 'সিস্টেমে $countটি আজান প্রস্তুত আছে';
  }

  @override
  String get diagNoAdhanArmed =>
      'অ্যালার্ম সিস্টেমে কোনো আজান প্রস্তুত নেই! নির্ধারণ করুন-এ ট্যাপ করুন';

  @override
  String get diagOfflineMode => 'অফলাইন মোড';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count মাস ক্যাশে সংরক্ষিত — ইন্টারনেট ছাড়াই চলবে';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'মাত্র $count মাস ক্যাশে সংরক্ষিত (অনলাইনে স্বয়ংক্রিয়ভাবে পূর্ণ হবে)';
  }

  @override
  String get diagInternet => 'ইন্টারনেট';

  @override
  String get diagInternetConnected => 'নামাজের সময়সূচী সার্ভারে সংযুক্ত হচ্ছে';

  @override
  String get diagInternetUnavailable =>
      'এখন সংযোগ নেই — সংরক্ষিত সময়সূচী যথেষ্ট';

  @override
  String get diagTestAdhanTitle => 'আজান পরীক্ষা';

  @override
  String get diagTestAdhanBody =>
      'আপনি যদি এটি শুনতে পান, তবে সবকিছু ঠিকমতো কাজ করছে';

  @override
  String get diagStop => 'থামান';

  @override
  String get diagAgoJustNow => 'এইমাত্র';

  @override
  String diagAgoMinutes(Object m) {
    return '$m মিনিট আগে';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h ঘণ্টা আগে';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d দিন আগে';
  }

  @override
  String get zakatCalculatorTitle => 'যাকাত ক্যালকুলেটর';

  @override
  String get zakatCurrency => 'মুদ্রা';

  @override
  String get zakatTodayPricesGram => 'আজকের দর (প্রতি গ্রাম)';

  @override
  String get zakatRefresh => 'রিফ্রেশ';

  @override
  String get zakatEditManually => 'ম্যানুয়ালি সম্পাদনা করুন';

  @override
  String get zakatCouldNotLoadPrices =>
      'দর লোড করা যায়নি (অফলাইন)। প্রতি গ্রামের দর লিখতে ✏️-এ ট্যাপ করুন।';

  @override
  String get zakatGold24 => 'স্বর্ণ ২৪ ক্যারেট';

  @override
  String get zakatGold21 => 'স্বর্ণ ২১ ক্যারেট';

  @override
  String get zakatGold18 => 'স্বর্ণ ১৮ ক্যারেট';

  @override
  String get zakatSilver => 'রূপা';

  @override
  String get zakatGram => 'গ্রাম';

  @override
  String get zakatUsingManualPrices => '✏️ আপনার ম্যানুয়াল দর ব্যবহৃত হচ্ছে';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'বিশ্ববাজারের দর × বিনিময় হার — হালনাগাদ $date';
  }

  @override
  String get zakatPriceOld => ' (পুরনো)';

  @override
  String get zakatNisab => 'নিসাব';

  @override
  String get zakatGoldNisab => 'স্বর্ণ (৮৫ গ্রাম)';

  @override
  String get zakatSilverNisab => 'রূপা (৫৯৫ গ্রাম)';

  @override
  String get zakatNisabExplanation =>
      'আপনার নির্ভরযোগ্য আলেমদের মত অনুযায়ী নিসাব বেছে নিন। রূপার নিসাবের মূল্য কম হওয়ায় এর আওতায় বেশি মানুষ আসেন।';

  @override
  String get zakatYourWealth => 'আপনার সম্পদ';

  @override
  String get zakatCashSavings => 'নগদ টাকা, সঞ্চয় ও ব্যাংক হিসাব';

  @override
  String get zakatSharesInvestments => 'শেয়ার ও বিনিয়োগ';

  @override
  String get zakatTradeGoods => 'ব্যবসায়িক পণ্য (বাজারমূল্য)';

  @override
  String get zakatMoneyOwedToYou => 'অন্যের কাছে আপনার পাওনা (নিশ্চিত)';

  @override
  String get zakatDebtsDue => 'আপনার তাৎক্ষণিক ঋণ (বাদ যাবে)';

  @override
  String get zakatJewelleryNote =>
      'ব্যবহৃত অলংকারের যাকাত নিয়ে আলেমদের মধ্যে মতভেদ রয়েছে; এখানে এটি হিসাব করা হয়েছে — আপনি অন্য মত অনুসরণ করলে স্বর্ণের ঘরগুলো খালি রাখুন।';

  @override
  String get zakatTotalZakatableWealth => 'মোট যাকাতযোগ্য সম্পদ';

  @override
  String get zakatEnterPriceForNisab => 'নিসাব গণনা করতে স্বর্ণ/রূপার দর লিখুন';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'নিসাব: $amount $cur';
  }

  @override
  String get zakatDue25 => 'প্রদেয় যাকাত (২.৫%)';

  @override
  String get zakatHawlCondition =>
      'শর্ত হলো এর ওপর পূর্ণ এক চান্দ্র বছর (হাওল) অতিক্রান্ত হতে হবে।';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'নিসাবের নিচে ($amount $cur কম) — বর্তমানে যাকাত ফরজ নয়।';
  }

  @override
  String get zakatCopyResult => 'ফলাফল কপি করুন';

  @override
  String get zakatResultCopied => 'ফলাফল কপি হয়েছে';

  @override
  String get zakatYearlyReminder => 'বার্ষিক যাকাত রিমাইন্ডার';

  @override
  String get zakatReminderExplanation =>
      'আপনার সম্পদ যে তারিখে নিসাব পরিমাণ হয়েছে তা নির্বাচন করুন। প্রতি বছর (≈৩৫৪ দিন) চান্দ্র বছর পূর্ণ হওয়ার এক সপ্তাহ আগে এবং নির্ধারিত দিনে আমরা আপনাকে মনে করিয়ে দেব।';

  @override
  String get zakatSetDate => 'তারিখ নির্ধারণ করুন';

  @override
  String zakatNextDue(Object date) {
    return 'পরবর্তী যাকাত: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'দ্রষ্টব্য: এটি কেবল সাধারণ নির্দেশনা। বিশেষ ক্ষেত্রের জন্য (শেয়ার, কোম্পানি, ঋণ, ব্যবসায়িক সম্পত্তি…) একজন আলেমের পরামর্শ নিন।';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'স্থানীয় ম্যানুয়াল দর ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'আপনার স্থানীয় জুয়েলারির দর বিশ্ববাজারের দরের চেয়ে ভিন্ন হতে পারে। প্রতি গ্রামের নিজস্ব দর লিখুন, অথবা স্বয়ংক্রিয় দর ব্যবহার করতে খালি রাখুন।';

  @override
  String get zakatGold24PerGram => 'প্রতি গ্রাম ২৪ ক্যারেট স্বর্ণ';

  @override
  String get zakatSilverPerGram => 'প্রতি গ্রাম রূপা';

  @override
  String get zakatPickHawlHelp => 'যে তারিখে আপনার সম্পদ নিসাব পরিমাণ হয়েছে';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'যাকাত — বুশরা\nযাকাতযোগ্য সম্পদ: $total $cur\nনিসাব ($nisabType): $nisabVal $cur\nপ্রদেয় যাকাত (২.৫%): $due $cur';
  }

  @override
  String get trackerTitle => 'নামাজ ট্র্যাকার';

  @override
  String get trackerTimeNotStarted => 'এর ওয়াক্ত এখনো শুরু হয়নি 🌙';

  @override
  String get trackerLearningHabits => '🧠 আপনার অভ্যাস বিশ্লেষণ করা হচ্ছে';

  @override
  String get trackerLearningDesc =>
      'অন্তত ৫ দিন আপনার নামাজ রেকর্ড করুন, আমরা আপনাকে ব্যক্তিগত উন্নতির পরামর্শ দেব (শুধুমাত্র আপনার ডিভাইসে বিশ্লেষিত)।';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 ফজর বাদ পড়ছে: গত $days দিনের মধ্যে $missed দিন';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'আপনার তাড়াতাড়ি ঘুমানোর রিমাইন্ডার প্রতিদিন রাত $time-এ চালু আছে 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'ফজর বাদ পড়ার প্রধান কারণ সাধারণত দেরিতে ঘুমানো। তাড়াতাড়ি ঘুমানোর জন্য কি প্রতি রাতে রিমাইন্ডার চান?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'চালু করুন ($time)';
  }

  @override
  String get trackerNotNow => 'এখন নয়';

  @override
  String get trackerChangeTime => 'সময় পরিবর্তন করুন';

  @override
  String get trackerTurnOff => 'বন্ধ করুন';

  @override
  String get trackerPickAnotherTime => 'অন্য সময় বেছে নিন';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer সাধারণত ওয়াক্তের শেষ দিকে পড়া হয়';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return '$prayer-এর জন্য আপনার মৃদু রিমাইন্ডার এখন আরও আগে আসবে (শেষ সময়ের বদলে ওয়াক্তের মাঝামাঝি)।';
  }

  @override
  String get trackerGreatConsistency => '✨ চমৎকার ধারাবাহিকতা';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 আপনার সবচেয়ে দুর্বল নামাজ: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'কোনো নামাজই বারবার বাদ পড়ছে না। এভাবেই চালিয়ে যান!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'গত $days দিনে $missed বার বাদ পড়েছে। মৃদু রিমাইন্ডার সাহায্য করবে।';
  }

  @override
  String get trackerTurnOffNudge => 'মৃদু রিমাইন্ডার বন্ধ করুন';

  @override
  String get trackerTurnOnNudge => 'মৃদু রিমাইন্ডার চালু করুন';

  @override
  String get trackerStopLearning => 'আমার অভ্যাস বিশ্লেষণ বন্ধ করুন';

  @override
  String get trackerStartLearning => 'আমার অভ্যাস বিশ্লেষণ করুন';

  @override
  String get trackerStartStreakToday => 'আজ থেকেই আপনার ধারাবাহিকতা শুরু করুন';

  @override
  String trackerStreakDays(Object count) {
    return 'টানা $count দিন, পাঁচ ওয়াক্ত নামাজ';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'সর্বোচ্চ ধারাবাহিকতা: $best — এই সপ্তাহে: $pct%';
  }

  @override
  String get trackerToday => 'আজ';

  @override
  String get trackerYesterday => 'গতকাল';

  @override
  String get trackerYourGarden => 'আপনার বাগান 🌳';

  @override
  String get trackerGardenDesc =>
      'প্রতিটি নামাজের একটি গাছ আছে যা আপনি নিয়মিত আদায় করলে বড় হয়';

  @override
  String get trackerDayUnit => 'দিন';

  @override
  String get trackerTodayPrayers => 'আজকের নামাজসমূহ';

  @override
  String trackerPrayersOnDate(Object date) {
    return '$date-এর নামাজসমূহ';
  }

  @override
  String get trackerPrayedMark => 'পড়েছি ✓';

  @override
  String get trackerNotMarked => 'চিহ্নিত নয়';

  @override
  String get trackerThisWeek => 'এই সপ্তাহ';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'মোট রেকর্ডকৃত: $count ওয়াক্ত নামাজ';
  }

  @override
  String get gardenTitle => 'আমার বাগান';

  @override
  String get gardenHomeCardTitle => 'আপনার নামাজের বাগান 🌳';

  @override
  String get gardenEnterFull => 'আপনার সম্পূর্ণ বাগানে প্রবেশ করুন 🌿';

  @override
  String get gardenTooEarlySeed => 'এখনো সময় হয়নি… বীজটি অপেক্ষা করছে 🌱';

  @override
  String get gardenChooseMonth => 'মাস বেছে নিন';

  @override
  String get gardenOf => 'বাগান —';

  @override
  String get gardenHijriSuffix => 'হিজরি';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$countটি পূর্ণাঙ্গ দিন';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'সর্বোচ্চ ধারাবাহিকতা $count';
  }

  @override
  String get gardenBlessedForest => 'একটি বরকতময় উদ্যান';

  @override
  String gardenWeekNumber(Object num) {
    return 'সপ্তাহ $num';
  }

  @override
  String get gardenMsgFlourishing => 'মাশাআল্লাহ! একটি সমৃদ্ধ বাগান 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'একটি সুন্দর বাগান — চালিয়ে যান, এটি বিশাল উদ্যানে পরিণত হবে 🌿';

  @override
  String get gardenMsgWaterToday =>
      'প্রতিটি নামাজ একটি গাছে পানি দেয়। আজই শুরু করুন 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'বাগানটি অপেক্ষা করছে… আপনার প্রথম নামাজ প্রথম গাছটি রোপণ করবে 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'পড়েছি ✓ $time-এ';
  }

  @override
  String get plantStatusPrayed => 'পড়েছি ✓';

  @override
  String get plantStatusPending => 'ওয়াক্ত হয়েছে — এখনো রেকর্ড করা হয়নি 💧';

  @override
  String get plantStatusMissed => 'রেকর্ড করা হয়নি — গাছটির পানি প্রয়োজন';

  @override
  String get plantStatusUpcoming => 'এর ওয়াক্ত এখনো আসেনি 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'ফলবতী গাছ! $prayer-এ টানা $streak দিন 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$prayer-এ টানা $streak দিন 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return '$prayer-এ আপনার ধারাবাহিকতার $streakতম দিন';
  }

  @override
  String get plantWaterConsistency =>
      'প্রতিটি নামাজ গাছটিকে বড় করে — ধারাবাহিকতাই এর পানি 💧';

  @override
  String get plantUndo => 'পূর্বাবস্থায় ফিরুন';

  @override
  String get plantWaterAction => 'আমি নামাজ পড়েছি — গাছে পানি দিন 💧';

  @override
  String get plantStageSeed => 'বীজ';

  @override
  String get plantStageSprout => 'অঙ্কুর';

  @override
  String get plantStageSapling => 'চারাগাছ';

  @override
  String get plantStageYoungTree => 'তরুণ গাছ';

  @override
  String get plantStageTree => 'গাছ';

  @override
  String get plantStageFruitTree => 'ফলবতী গাছ';

  @override
  String get treeCherryBlossom => 'চেরি ফুল';

  @override
  String get treeDatePalm => 'খেজুর গাছ';

  @override
  String get treeOrangeTree => 'কমলা গাছ';

  @override
  String get treePomegranate => 'ডালিম গাছ';

  @override
  String get treeCypress => 'সাইপ্রেস গাছ';

  @override
  String get weeklySummaryTitle => 'সাপ্তাহিক সারসংক্ষেপ';

  @override
  String get weeklyShareAsImage => 'ছবি হিসেবে শেয়ার করুন';

  @override
  String get weeklyNoPrayersLogged =>
      'এই সপ্তাহে এখনো কোনো নামাজ রেকর্ড করা হয়নি। হোমের বাগান থেকে শুরু করুন 🌱';

  @override
  String get weeklyShareYourTree => 'আপনার সাপ্তাহিক গাছ শেয়ার করুন';

  @override
  String get weeklyNotificationHint =>
      'প্রতি শুক্রবার সন্ধ্যায় আপনি আপনার সাপ্তাহিক সারসংক্ষেপের নোটিফিকেশন পাবেন।';

  @override
  String get weeklyImageError => 'ছবি তৈরি করা যায়নি, আবার চেষ্টা করুন';

  @override
  String get weeklyCardTitle => 'আমার সাপ্তাহিক সারসংক্ষেপ';

  @override
  String get weeklyCardTreeSubtitle => 'এই সপ্তাহে আমার নামাজের গাছ 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return 'আমার নামাজের $pct% রেকর্ড করা হয়েছে';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'সবচেয়ে নিয়মিত: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'সবচেয়ে দুর্বল: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 টানা $count দিন, পাঁচ ওয়াক্ত নামাজ';
  }

  @override
  String get weeklyCardAppBranding => 'বুশরা — আজান, জিকির ও কুরআন';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'আপনি $max-এর মধ্যে $total ওয়াক্ত পড়েছেন';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'সবচেয়ে নিয়মিত: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'সবচেয়ে দুর্বল: $prayer';
  }

  @override
  String get amLabel => 'পূর্বাহ্ণ';

  @override
  String get pmLabel => 'অপরাহ্ণ';

  @override
  String get exactAlarmPermissionTitle => 'সঠিক সময়ের অ্যালার্ম';

  @override
  String get exactAlarmPermissionDesc =>
      'ডিভাইস নিষ্ক্রিয় বা স্ক্রিন লক থাকলেও ঠিক সেকেন্ডেই আজান বাজা নিশ্চিত করে';

  @override
  String get storagePermissionTitle => 'ডিভাইস স্টোরেজ';

  @override
  String get storagePermissionDesc =>
      'অফলাইনে শোনার জন্য ডাউনলোড করা কুরআন তিলাওয়াত সংরক্ষণ করতে';

  @override
  String get notificationsPermissionFullDesc =>
      'সময়মতো আজানের সতর্কতা, নামাজ-পূর্ব সতর্কতা এবং দৈনিক জিকিরের রিমাইন্ডার পাঠাতে';

  @override
  String get noCommercialTrackingDesc =>
      'বুশরা শতভাগ বিজ্ঞাপনমুক্ত; এতে কোনো বাণিজ্যিক ট্র্যাকার, লাভজনক অ্যানালিটিক্স বা ডেটা বিক্রি নেই; এটি সম্পূর্ণ সদকায়ে জারিয়া হিসেবে নিবেদিত।';

  @override
  String get quranRecitationsFeatureDesc =>
      'তাফসীর, আয়াত পুনরাবৃত্তি এবং অফলাইন ডাউনলোডসহ প্রখ্যাত কারীদের হৃদয়গ্রাহী তিলাওয়াত';

  @override
  String get islamicRadiosFeatureTitle => 'ইসলামিক রেডিও';

  @override
  String get islamicRadiosFeatureDesc =>
      '২৪/৭ ১৬৫টিরও বেশি কুরআন ও ইসলামিক রেডিও স্টেশনের লাইভ স্ট্রিমিং';

  @override
  String get prayerTimesFeatureDesc =>
      '৯ জন প্রখ্যাত মুয়াজ্জিনের কণ্ঠ, নামাজ-পূর্ব সতর্কতা এবং বন্ধযোগ্য ব্যানারসহ সঠিক নামাজের সময়সূচী';

  @override
  String get smartTasbeehFeatureTitle => 'স্মার্ট তাসবিহ';

  @override
  String get smartTasbeehFeatureDesc =>
      'হ্যাপটিক ফিডব্যাক, প্রিসেট এবং ইতিহাস সংরক্ষণসহ ইন্টারেক্টিভ ডিজিটাল তাসবিহ কাউন্টার';

  @override
  String get visitWebsite => 'আমাদের ওয়েবসাইট দেখুন';

  @override
  String get visitWebsiteDesc =>
      'ফিচারগুলো জানুন, তিলাওয়াত ডাউনলোড করুন এবং আরও অনেক কিছু';

  @override
  String get viewMoreOnWebsite => 'আমাদের ওয়েবসাইটে আরও দেখুন';

  @override
  String get pressBackAgainToExit => 'বের হতে আবার ব্যাক চাপুন';

  @override
  String get quickZakat => 'যাকাত';

  @override
  String get quickMemorise => 'হিফজ';

  @override
  String get quickGratitude => 'শুকরিয়া';

  @override
  String get quickTheMoon => 'চাঁদ';

  @override
  String get discoverTitle => 'অন্বেষণ';

  @override
  String get prophetsCampaignsTitle => 'রাসূল ﷺ-এর গাযওয়াহসমূহ';

  @override
  String get todaysFunTitle => 'আজকের চ্যালেঞ্জ';

  @override
  String get guessCompanionTitle => 'সাহাবী চিনুন';

  @override
  String get todaysQuestionReady => 'আজকের প্রশ্ন';

  @override
  String missedQuestionsCount(String count) {
    return '$countটি মিস হয়েছে';
  }

  @override
  String get doneCheck => 'সম্পন্ন ✓';

  @override
  String get nameOfTheDayTitle => 'দিনের আসমাউল হুসনা';

  @override
  String get fridayChestTitle => 'জুমার সিন্দুক';

  @override
  String get readyToOpen => 'খোলার জন্য প্রস্তুত!';

  @override
  String get closedStatus => 'বন্ধ';

  @override
  String get myQuranMarksTitle => 'আমার কুরআন চিহ্নসমূহ';

  @override
  String get viewAll => 'সব দেখুন';

  @override
  String get prayerModeIqamaTitle => 'নামাজ মোড ও ইকামত';

  @override
  String get prayerModeIqamaSub =>
      'আজানের পর স্বয়ংক্রিয় নীরবতা + আজানের নির্দিষ্ট মিনিট পর সতর্কতা';

  @override
  String get vibrationLightAlertsTitle => 'ভাইব্রেশন ও লাইট সতর্কতা';

  @override
  String get vibrationLightAlertsSub =>
      'ঐচ্ছিক — যারা শব্দের ওপর নির্ভর করতে চান না তাদের জন্য';

  @override
  String get willAdhanRingTitle => 'আজান কি বাজবে?';

  @override
  String get willAdhanRingSub =>
      'আজান নীরব করতে পারে এমন সবকিছুর সবুজ/লাল পরীক্ষা, এক ট্যাপেই সমাধান';

  @override
  String get smartTasbihTitle => 'স্মার্ট তাসবিহ';

  @override
  String get smartTasbihSub =>
      'হ্যাপটিকসহ বাস্তব দানা • নামাজের পরের তাসবিহ • দৈনিক লক্ষ্য ও পরিসংখ্যান';

  @override
  String get zakatCalcTitle => 'যাকাত ক্যালকুলেটর';

  @override
  String get zakatCalcSub =>
      'আপনার মুদ্রায় স্বর্ণ ও রূপার লাইভ দর + বার্ষিক রিমাইন্ডার';

  @override
  String get prayerTrackerTitle => 'নামাজ ট্র্যাকার';

  @override
  String get prayerTrackerSub => 'আপনার নামাজ রেকর্ড করুন এবং গাছ বড় করুন';

  @override
  String get myGardenTitle => 'আমার বাগান';

  @override
  String get myGardenSub =>
      'মাসিক হিজরি বাগান — প্রতিদিন প্রতিটি নামাজের জন্য একটি গাছ';

  @override
  String get weeklySummarySub =>
      'এই সপ্তাহে আপনার নামাজ + শেয়ার করার জন্য আপনার গাছ';

  @override
  String get shukranLillahTitle => 'শুকরান লিল্লাহ';

  @override
  String get shukranLillahSub =>
      'প্রতি রাতের একটি প্রশ্ন: আজ কোন নিয়ামতটি আপনার চোখে পড়েছে?';

  @override
  String get letterToMyselfTitle => 'নিজের কাছে চিঠি';

  @override
  String get letterToMyselfSub =>
      'আপনার নির্বাচিত হিজরি তারিখ পর্যন্ত সিলমোহর করা';

  @override
  String get hijriDayStoryTitle => 'হিজরি দিনের ইতিহাস';

  @override
  String get hijriDayStorySub =>
      'প্রতিটি দিনের জন্য একটি ঐতিহাসিক ঘটনা বা উপকারিতা';

  @override
  String get campaignsBetaTitle => 'রাসূল ﷺ-এর গাযওয়াহসমূহ';

  @override
  String get campaignsBetaSub =>
      'অ্যানিমেটেড মানচিত্রের দৃশ্য — বদর দিয়ে শুরু';

  @override
  String get hijrahRoadBetaTitle => 'হিজরতের পথে (বেটা)';

  @override
  String get hijrahRoadBetaSub => 'কাল্পনিক সিমুলেশন: সাওর গুহার পথে যাত্রা';

  @override
  String get theMoonTitle => 'চাঁদ';

  @override
  String get theMoonSub => 'চাঁদের কলা এবং চাঁদ দেখার রাত';

  @override
  String get qiblaShadowTitle => 'কিবলার ছায়া';

  @override
  String get qiblaShadowSub => 'যেদিন সূর্য ঠিক কাবার মাথার ওপর থাকে';

  @override
  String get ongoingCharityTitle => 'সদকায়ে জারিয়া';

  @override
  String get ongoingCharitySub =>
      'আপনার আমন্ত্রণ কোড দিয়ে অ্যাপটি শেয়ার করুন';

  @override
  String get seasonThemeTitle => 'বর্তমান মাসের আবহ';

  @override
  String get seasonThemeSub =>
      'রজব মাসে: জোছনাভেজা হোম আকাশ, রজব → রমজান কার্ড এবং স্নিগ্ধ রঙ।';

  @override
  String get openRajabJourney => 'রজবের যাত্রা খুলুন';

  @override
  String get replayRajabIntro => '“রজবের চাঁদ” দৃশ্যটি আবার দেখুন';

  @override
  String get livingThemeTitle => 'জীবন্ত থিম';

  @override
  String get livingThemeSub =>
      'ভোর, সূর্যোদয়, দুপুর, সূর্যাস্ত… আপনার শহরের আকাশে সূর্য ও চাঁদের বাস্তব অবস্থান।';

  @override
  String get azkarSearchHint => 'জিকির খুঁজুন (যেমন: সফর, বৃষ্টি)...';

  @override
  String get azkarNoResults => 'কোনো ফলাফল পাওয়া যায়নি';

  @override
  String get azkarEmptyCategory => 'এই বিভাগে কোনো জিকির পাওয়া যায়নি।';

  @override
  String get storageAppData => 'অ্যাপ ডেটা';

  @override
  String get storageBoshraLimit => 'বুশরা স্টোরেজ সীমা';

  @override
  String get radioLiveBadge => 'লাইভ';

  @override
  String get tafsirUnavailableNow => 'দুঃখিত, এই মুহূর্তে তাফসীর উপলব্ধ নয়।';

  @override
  String get privacyStatusActive => 'সক্রিয়';

  @override
  String get privacyStatusOff => 'বন্ধ';

  @override
  String get privacyHeroTitle => 'আপনার গোপনীয়তা আমাদের পবিত্র আমানত';

  @override
  String get privacyHeroBody =>
      'বুশরা আল্লাহর সন্তুষ্টির জন্য শতভাগ বিনামূল্যে তৈরি; এতে কোনো বিজ্ঞাপন, ট্র্যাকিং বা ব্যক্তিগত ডেটা সংগ্রহ নেই। আপনি ঐচ্ছিক ‘বুশরা ডাক’ চালু না করলে সবকিছুই আপনার ডিভাইসে থাকে।';

  @override
  String get privacyBadgeNoAccount => 'অ্যাকাউন্ট নেই';

  @override
  String get privacyBadgeLocalDefault => 'ডিফল্টরূপে স্থানীয়';

  @override
  String get privacyBadgeZeroAds => 'বিজ্ঞাপনমুক্ত';

  @override
  String get termsOfficialDoc => 'অফিশিয়াল ব্যবহারের শর্তাবলী';

  @override
  String get termsUpdatedDec2026 => 'বুশরা • হালনাগাদ: ডিসেম্বর ২০২৬';

  @override
  String get termsKeyPrinciples => 'মূল নীতিমালার সারসংক্ষেপ:';

  @override
  String get termsPillFree => '১০০% বিনামূল্যে ওয়াকফ';

  @override
  String get termsPillNoAds => 'কখনোই বিজ্ঞাপন নেই';

  @override
  String get termsPillPrivacy => 'সম্পূর্ণ গোপনীয়তা';

  @override
  String get termsPillVerified => 'যাচাইকৃত কন্টেন্ট';

  @override
  String get termsPillPost => 'ঐচ্ছিক বুশরা ডাক';

  @override
  String get termsPillVoice => 'ঐচ্ছিক ভয়েস সার্চ';

  @override
  String get termsPostRulesSub => 'ব্যবহার ও নিরাপদ কন্টেন্ট নির্দেশিকা';

  @override
  String get termsPostAutoModeration =>
      'অশালীন ভাষা, ব্যক্তিগত তথ্য, লিংক এবং নাম আটকাতে চিঠিগুলো স্বয়ংক্রিয়ভাবে যাচাই করা হয়। প্রাপকরা যেকোনো চিঠি রিপোর্ট করলে তাৎক্ষণিক মুছে ফেলা হয়; পুনরাবৃত্তি করলে ব্লক করা হয়।';

  @override
  String get tafsirCachedOffline => 'অফলাইনে সংরক্ষিত';

  @override
  String get tafsirTypeExegesis => 'তাফসীর';

  @override
  String get tafsirTypeTranslation => 'অর্থানুবাদ';

  @override
  String tafsirSourceLabel(String source) {
    return 'উৎস: $source';
  }

  @override
  String get tafsirLoadError =>
      'তাফসীর লোড করা যায়নি। আপনার ইন্টারনেট সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get tafsirRetry => 'আবার চেষ্টা করুন';

  @override
  String get qiblaUnsupportedTitle => 'কম্পাস সেন্সর উপলব্ধ নয়';

  @override
  String get qiblaUnsupportedDesc =>
      'আপনার ডিভাইসে ম্যাগনেটোমিটার সেন্সর নেই। তবুও আপনি নিচের প্রকৃত উত্তর (True North) থেকে সঠিক কোণ ব্যবহার করে কিবলামুখী হতে পারেন।';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return 'প্রকৃত উত্তর থেকে $degrees°';
  }

  @override
  String get qiblaUsingCachedLocation =>
      'সর্বশেষ সংরক্ষিত অবস্থান ব্যবহৃত হচ্ছে';

  @override
  String get radioSleepTitle => 'স্লিপ টাইমার';

  @override
  String get radioSleepSubtitle =>
      'আপনার নির্বাচিত সময়ের পর রেডিও স্বয়ংক্রিয়ভাবে বন্ধ হয়ে যাবে';

  @override
  String get radioSleepFade => 'ধীরে ধীরে শব্দ কমানো';

  @override
  String get radioSleepFadeSub => 'বন্ধ হওয়ার আগে শব্দ মৃদুভাবে কমে আসবে';

  @override
  String get radioSleepCancel => 'টাইমার বাতিল করুন';

  @override
  String get radioSleepAdd15 => '+১৫ মিনিট';

  @override
  String radioSleepLeft(String time) {
    return '$time পর বন্ধ হবে';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count মিনিট';
  }

  @override
  String get radioSleepOneHour => '১ ঘণ্টা';

  @override
  String get radioSleepTwoHours => '২ ঘণ্টা';

  @override
  String radioSleepHours(String count) {
    return '$count ঘণ্টা';
  }

  @override
  String get radioAdhanPause => 'আজানের সময় রেডিও বিরতি দিন';

  @override
  String get radioAdhanPauseSub =>
      'সাময়িকভাবে থামবে এবং আজানের পর আবার চালু হবে';

  @override
  String get radioAdhanPaused => 'আজানের জন্য বিরতিতে আছে';

  @override
  String get radioLiveStream => 'লাইভ স্ট্রিম';

  @override
  String get radioStationsTitle => 'স্টেশনসমূহ';

  @override
  String get radioSearchHint => 'কারী বা স্টেশন খুঁজুন…';

  @override
  String get radioFilterAll => 'সব';

  @override
  String get radioFilterFavorites => 'পছন্দের';

  @override
  String get radioFilterRecent => 'সাম্প্রতিক';

  @override
  String get radioNoResults => 'কোনো ফলাফল নেই';

  @override
  String get radioNoFavorites => 'পছন্দের তালিকায় যোগ করতে ♥-এ ট্যাপ করুন';

  @override
  String get radioNoRecent => 'আপনি এখনো কোনো স্টেশন শোনেননি';

  @override
  String get radioAddFavorite => 'পছন্দের তালিকায় যোগ করুন';

  @override
  String get radioRemoveFavorite => 'পছন্দের তালিকা থেকে সরান';

  @override
  String get radioRiwayaLabel => 'কিরাত';

  @override
  String get radioReconnecting => 'পুনরায় সংযুক্ত হচ্ছে…';

  @override
  String get radioPlaybackFailed => 'এই মুহূর্তে এই স্টেশনটি চালানো যায়নি';

  @override
  String get radioContinueListening => 'শোনা চালিয়ে যান';

  @override
  String get radioTapToPlay => 'চালাতে ট্যাপ করুন';

  @override
  String get radioKindQuran => 'কুরআন';

  @override
  String get radioKindTafsir => 'তাফসীর';

  @override
  String get radioKindLectures => 'সীরাত ও বয়ান';

  @override
  String get radioKindHadith => 'হাদিস ও ফিকহ';

  @override
  String get radioKindDhikr => 'জিকির ও রুকইয়াহ';

  @override
  String get radioKindTranslation => 'অনুবাদ';

  @override
  String get radioKindNasheed => 'নাশিদ';

  @override
  String get radioRiwayaWarsh => 'ওয়ারশ';

  @override
  String get radioRiwayaQalun => 'কালূন';

  @override
  String get radioRiwayaDuri => 'আদ-দূরী';

  @override
  String get radioRiwayaSusi => 'আস-সূসী';

  @override
  String get radioRiwayaShuba => 'শু\'বাহ';

  @override
  String get radioRiwayaBazzi => 'আল-বাযযী';

  @override
  String get radioRiwayaQunbul => 'কুনবুল';

  @override
  String get homeRamadanLetterChip => '✉️ রমজানের চিঠি';

  @override
  String get homeAtYourAgeChip => '🎂 আপনার বয়সে';

  @override
  String get homeDuaJarChip => '🫙 দোয়ার পাত্র';

  @override
  String get homeDailyBlessingsChip => '🌴 প্রতিদিনের নিয়ামত';

  @override
  String get khatmaAcceptedTitle => 'আল্লাহ আপনার খতম কবুল করুন 🎉';

  @override
  String get khatmaStartTitle => 'আপনার খতম শুরু করুন';

  @override
  String get khatmaStartSub =>
      'আপনার সময়ের সাথে মানানসই দৈনিক অজিফা — আমরা আপনার অগ্রগতি হিসাব রাখব।';

  @override
  String get khatmaTodayWirdTitle => 'আজকের কুরআন অজিফা';

  @override
  String khatmaStartsOn(String date) {
    return 'শুরু $date';
  }

  @override
  String get khatmaTodayDone => 'আজকের অজিফা সম্পন্ন ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count পৃষ্ঠা বাকি';
  }

  @override
  String get khatmaContinueBtn => 'পড়ুন';

  @override
  String marksViewAllCount(String count) {
    return 'সব চিহ্ন দেখুন ($count)';
  }

  @override
  String get marksEmptyTitle => 'আপনার পছন্দের আয়াত সংরক্ষণ করুন';

  @override
  String get marksEmptyDesc =>
      'পড়ার সময় যেকোনো আয়াতে ট্যাপ করে বুকমার্ক, হাইলাইট বা নোট যোগ করুন এবং এখানে দ্রুত খুঁজে পান।';

  @override
  String get ayahLabel => 'আয়াত';

  @override
  String get unknownLabel => 'অজানা';

  @override
  String get termsQuestionsPrompt => 'এই শর্তাবলী নিয়ে কোনো প্রশ্ন আছে?';

  @override
  String get emailAction => 'ইমেইল';

  @override
  String get sadaqaTitle => 'সদকায়ে জারিয়া';

  @override
  String get sadaqaNarratedMuslim => 'সহীহ মুসলিম';

  @override
  String get sadaqaYourInviteCode => 'আপনার আমন্ত্রণ কোড';

  @override
  String get sadaqaCodeCopied => 'কোড কপি হয়েছে';

  @override
  String get sadaqaShareApp => 'অ্যাপটি শেয়ার করুন';

  @override
  String get sadaqaShareWhatsApp => 'হোয়াটসঅ্যাপে শেয়ার করুন';

  @override
  String get sadaqaFirstSharePrompt => 'আপনার প্রথম শেয়ার করুন 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'আপনি $count বার শেয়ার করেছেন — আল্লাহ কবুল করুন';
  }

  @override
  String get sadaqaFriendCodePrompt => 'বন্ধুর আমন্ত্রণ কোড আছে?';

  @override
  String get sadaqaInvalidCode => 'ভুল কোড (যেমন: BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'এটি আপনার নিজের কোড';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'আমন্ত্রণ কোড $code সংরক্ষিত হয়েছে — আল্লাহ তাকে উত্তম প্রতিদান দিন';
  }

  @override
  String get gratitudeTitle => 'শুকরান লিল্লাহ';

  @override
  String get gratitudePrompt => 'আজ কোন নিয়ামতটি আপনার চোখে পড়েছে? 🤍';

  @override
  String get gratitudeHint => 'যেমন: এক কাপ শান্তির চা, মায়ের ফোন কল…';

  @override
  String get gratitudeSavedLabel => 'সংরক্ষিত ✓ — আলহামদুলিল্লাহ';

  @override
  String get gratitudeNightlyTitle => 'প্রতি রাতে একটি প্রশ্ন';

  @override
  String get gratitudeNightlySub =>
      'এশার এক ঘণ্টা পর একটি শান্ত নোটিফিকেশন (আজ ইতিমধ্যে লিখে থাকলে পাঠানো হবে না)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'শুকরিয়া কার্ড — $month $year হিজরি';
  }

  @override
  String get gratitudeMonthEmpty =>
      'এই মাসে এখনো কোনো নিয়ামত লেখা হয়নি। আজ রাতের প্রথম লাইনটি দিয়ে কার্ড শুরু করুন 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return 'এই মাসে $countটি নিয়ামত — মাসের শেষে আপনার কার্ডটি শেয়ার করার জন্য প্রস্তুত হবে।';
  }

  @override
  String get gratitudeShareCard => 'মাসের কার্ড শেয়ার করুন';

  @override
  String get gratitudeHistoryTitle => 'আপনার নিয়ামতসমূহ';

  @override
  String get gratitudeDeviceOnlyNote =>
      'আপনি যা লেখেন তা শুধুমাত্র আপনার ডিভাইসেই থাকে।';

  @override
  String get gratitudeImageError => 'ছবি তৈরি করা যায়নি';

  @override
  String gratitudeCardHeader(String month, String year) {
    return '$month $year হিজরির নিয়ামতসমূহ';
  }

  @override
  String get gratitudeCardSubtitle =>
      'তিনি যা দান করেছেন তার জন্য আলহামদুলিল্লাহ 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'এবং আরও $countটি…';
  }

  @override
  String get gratitudeCardFooter => 'বুশরা অ্যাপ';

  @override
  String get treasureTitle => 'জুমার সিন্দুক';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ আমার সংগ্রহ ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'আপনার জুমার সিন্দুক প্রস্তুত!';

  @override
  String get treasureClosedTitle => 'সিন্দুকটি বন্ধ আছে';

  @override
  String get treasureReadySub =>
      'ভেতরে একটি চমক: একটি দুর্লভ দোয়া, তথ্য বা ছোট গল্প';

  @override
  String treasureNextInDays(String days) {
    return 'পরবর্তী সিন্দুক $days দিন পর';
  }

  @override
  String get treasureOpenBtn => 'সিন্দুক খুলুন';

  @override
  String get treasureLocked => 'তালাবদ্ধ';

  @override
  String get treasureKindDua => '🤲 দোয়া';

  @override
  String get treasureKindFact => '💡 তথ্য';

  @override
  String get treasureKindStory => '📖 গল্প';

  @override
  String get treasureRarityRare => 'দুর্লভ ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'বিশেষ ⭐⭐';

  @override
  String get treasureRarityCommon => 'সাধারণ ⭐';

  @override
  String get treasureNewBanner => '🎉 নতুন রত্ন!';

  @override
  String get namesOfAllahTitle => 'আল্লাহর ৯৯টি নাম';

  @override
  String get namesTestYourself => 'নিজেকে যাচাই করুন';

  @override
  String namesMemorizedProgress(String done, String total) {
    return '$total-এর মধ্যে $doneটি মুখস্থ হয়েছে';
  }

  @override
  String get namesFilterMemorized => 'মুখস্থ হয়েছে';

  @override
  String get namesFilterRemaining => 'বাকি আছে';

  @override
  String get namesMemorizedCheck => 'মুখস্থ ✓';

  @override
  String get namesMarkMemorized => 'আমি মুখস্থ করেছি';

  @override
  String get namesLearnMore => 'আরও জানুন';

  @override
  String namesPracticeScore(String score, String total) {
    return 'আপনার স্কোর: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'আল্লাহর কোন নামের অর্থ:';

  @override
  String get copiedToClipboard => 'কপি হয়েছে';

  @override
  String get copy => 'কপি';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get back => 'পেছনে';

  @override
  String get adhanChooseMuadhin => 'মুয়াজ্জিন বেছে নিন';

  @override
  String get adhanMuadhinDesc =>
      'নামাজের সময় হলে নির্বাচিত মুয়াজ্জিনের আজান বাজবে।';

  @override
  String get defaultLabel => 'ডিফল্ট';

  @override
  String get placeSearchHint => 'শহর, এলাকা বা ঠিকানা খুঁজুন…';

  @override
  String get placeLocateFailed =>
      'স্থানটি খুঁজে পাওয়া যায়নি, অন্যটি চেষ্টা করুন';

  @override
  String placeNoResults(String query) {
    return '\"$query\"-এর জন্য কোনো ফলাফল নেই';
  }

  @override
  String get mapCurrentLocFailed => 'আপনার বর্তমান অবস্থান পাওয়া যায়নি';

  @override
  String get mapPrayerLocationLabel => 'নামাজের সময়সূচীর অবস্থান';

  @override
  String get mapFindingName => 'নাম খোঁজা হচ্ছে…';

  @override
  String get mapPointOnMap => 'মানচিত্রে চিহ্নিত করুন';

  @override
  String get mapConfirmLocation => 'এই অবস্থানটি নিশ্চিত করুন';

  @override
  String get locHelpServiceOff => 'অবস্থান সেবা (GPS) বন্ধ আছে';

  @override
  String get locHelpPermissionDenied => 'অবস্থানের অনুমতি দেওয়া হয়নি';

  @override
  String get locHelpMockLocation => 'ফোনটি মক লোকেশন ব্যবহার করছে';

  @override
  String get locHelpTzMismatch => 'অবস্থানটি ডিভাইসের টাইম জোনের সাথে মিলছে না';

  @override
  String get locHelpInaccurate => 'ফোনটি সঠিক অবস্থান নির্ণয় করতে পারেনি';

  @override
  String get locHelpIntro =>
      'ক্রমানুসারে এই ধাপগুলো চেষ্টা করুন (~৯৫% সমস্যার সমাধান হয়):';

  @override
  String get locHelpStepCommon =>
      'কুইক সেটিংস থেকে লোকেশন চালু আছে কি না নিশ্চিত করুন।';

  @override
  String get locHelpStepGoogleAccuracy =>
      'সেটিংস → লোকেশন → Google Location Accuracy চালু করুন।';

  @override
  String get locHelpStepAppPerm =>
      'সেটিংস → অ্যাপস → বুশরা → অনুমতিসমূহ → লোকেশন: ব্যবহারের সময় + সঠিক অবস্থান।';

  @override
  String get locHelpStepBattery =>
      'সেটিংস → ব্যাটারি → বুশরা → অবাধ ব্যাকগ্রাউন্ড কার্যক্রমের অনুমতি দিন।';

  @override
  String get locHelpStepSamsungAccuracy =>
      'সেটিংস → লোকেশন → লোকেশন সার্ভিস → সঠিকতা উন্নত করুন: Wi-Fi ও Bluetooth স্ক্যানিং চালু করুন।';

  @override
  String get locHelpStepPowerSaving =>
      'সাময়িকভাবে পাওয়ার সেভিং বন্ধ করুন, এরপর পুনরায় চেষ্টা করুন-এ ট্যাপ করে জানালার পাশে ~২০ সেকেন্ড অপেক্ষা করুন।';

  @override
  String get locHelpStepMockOff =>
      'ডেভেলপার অপশনে কোনো মক লোকেশন অ্যাপ চালু থাকলে তা বন্ধ করুন।';

  @override
  String get locHelpStepHuawei =>
      'চালু করুন: সেটিংস → লোকেশন → অ্যাডভান্সড → লোকেশন অ্যাকুরেসি উন্নত করুন।';

  @override
  String get locHelpOpenAccuracy => 'লোকেশন অ্যাকুরেসি সেটিংস খুলুন';

  @override
  String get locHelpOpenAppSettings => 'অ্যাপ সেটিংস (অনুমতিসমূহ)';

  @override
  String get locHelpChooseCity => 'ম্যানুয়ালি শহর বেছে নিন (১০০% নির্ভরযোগ্য)';

  @override
  String get ayahSajdaNote => 'এই আয়াতটি সিজদায়ে তিলাওয়াতের স্থান।';

  @override
  String get ayahPlayFromHere => 'এখান থেকে চালান (অনুসরণ করুন)';

  @override
  String get ayahMarkHighlightNote => 'বুকমার্ক · হাইলাইট · নোট';

  @override
  String get surahInfoFetchFailed => 'দুঃখিত, এই সূরার তথ্য আনা যায়নি।';

  @override
  String get surahInfoServerError =>
      'সার্ভারের সাথে সংযোগ করতে একটি ত্রুটি ঘটেছে।';

  @override
  String get storageOf3Gb => '৩ জিবির মধ্যে';

  @override
  String get prayerLocUpdatedPrecisely => 'অবস্থান সঠিকভাবে হালনাগাদ হয়েছে ✓';

  @override
  String get prayerLocManual => 'ম্যানুয়ালি নির্বাচিত';

  @override
  String get prayerLocDefault => 'ডিফল্ট অবস্থান (সঠিক নয়)';

  @override
  String get prayerLocNetwork =>
      'আনুমানিক (নেটওয়ার্ক) — অনুগ্রহ করে আপনার শহর নিশ্চিত করুন';

  @override
  String get prayerLocCached => 'সর্বশেষ সংরক্ষিত অবস্থান';

  @override
  String get prayerLocAutoGps => 'স্বয়ংক্রিয় (GPS)';

  @override
  String get prayerAlertTypeTitle => 'প্রতিটি নামাজের সতর্কতার ধরন';

  @override
  String get prayerAlertTypeSub =>
      'পূর্ণ আজান / সংক্ষিপ্ত সতর্কতা / নীরব — লাইভ প্রিভিউসহ';

  @override
  String get openAction => 'খুলুন';

  @override
  String get checkNowAction => 'এখনই পরীক্ষা করুন';

  @override
  String get willAdhanWorkSub =>
      'অনুমতি, ব্যাটারি, অবস্থান এবং সর্বশেষ সময়সূচী পরীক্ষা করুন';

  @override
  String get chooseYourCityAction => 'আপনার শহর বেছে নিন';

  @override
  String get updateMyLocationAction => 'আমার অবস্থান হালনাগাদ করুন';

  @override
  String get showOnMapAction => 'মানচিত্রে দেখুন';

  @override
  String get changeCityAction => 'শহর পরিবর্তন করুন';

  @override
  String get wrongLocationAction => 'ভুল অবস্থান?';

  @override
  String get fridayRemindersTitle => 'জুমার রিমাইন্ডার';

  @override
  String get fridayRemindersSub =>
      '৫টি সতর্কতা: রাসূল ﷺ-এর ওপর দরুদ ও সূরা কাহফ (বৃহস্পতিবার রাত → আসর)';

  @override
  String get fridayRemindersTimes =>
      'বৃহঃ এশার পর · ফজরের আগে · সূর্যোদয় · যোহরের পর · আসরের পর';

  @override
  String get aboutTitle => 'বুশরা সম্পর্কে';

  @override
  String get aboutTagline =>
      'আপনার দৈনন্দিন ইসলামিক সঙ্গী • ১০০% বিনামূল্যে ও বিজ্ঞাপনমুক্ত';

  @override
  String get aboutMissionTitle => 'আমাদের লক্ষ্য';

  @override
  String get aboutMissionBody =>
      'বুশরা তৈরি করা হয়েছে আপনার শান্তিপূর্ণ আধ্যাত্মিক আশ্রয় হিসেবে; যেখানে রয়েছে সঠিক নামাজের সময়সূচী ও আজান, কুরআন পাঠ ও তাদাব্বুর, নামাজের বাগান ও বুশরা পাখির মাধ্যমে নামাজের অভ্যাস গঠন, পাশাপাশি সাহাবী কুইজ ও আল্লাহর ৯৯ নামের মাধ্যমে ইসলামিক জ্ঞানার্জন — সবকিছুই সম্পূর্ণ বিজ্ঞাপনমুক্ত ও মনোযোগ-বান্ধব পরিবেশে।';

  @override
  String get aboutCoreFeatures => 'মূল ফিচারসমূহ';

  @override
  String get aboutFeatQuranTitle => 'পবিত্র কুরআন ও তাফসীর';

  @override
  String get aboutFeatQuranSub =>
      'উসমানী লিপি, সহজ তাফসীর, সূরা সূচী এবং ব্যক্তিগত খতম পরিকল্পনা।';

  @override
  String get aboutFeatAudioTitle => 'কুরআন অডিও ও অফলাইন ডাউনলোড';

  @override
  String get aboutFeatAudioSub =>
      'সম্পূর্ণ অফলাইন সূরা ডাউনলোডসহ প্রখ্যাত কারীদের হৃদয়গ্রাহী তিলাওয়াত।';

  @override
  String get aboutFeatPrayerTitle => 'সঠিক নামাজের সময়সূচী ও আজান';

  @override
  String get aboutFeatPrayerSub =>
      'নিখুঁত গণনা, ৯ জন প্রখ্যাত মুয়াজ্জিনের কণ্ঠ, বন্ধযোগ্য আজান ব্যানার এবং নামাজ-পূর্ব সতর্কতা।';

  @override
  String get aboutFeatBirdTitle => 'সঙ্গী পাখি বুশরা';

  @override
  String get aboutFeatBirdSub =>
      'একটি ইন্টারেক্টিভ সঙ্গী যে আপনার নামাজে শরিক হয়, মসজিদে যায় এবং নবীজীর উপহার নিয়ে আসে।';

  @override
  String get aboutFeatGardenTitle => 'নামাজের বাগান ও ধারাবাহিকতা';

  @override
  String get aboutFeatGardenSub =>
      'প্রতিটি নামাজের জন্য আলাদা গাছসহ একটি ক্রমবর্ধমান আধ্যাত্মিক বাগান, যা আপনার দৈনিক ধারাবাহিকতায় বিকশিত হয়।';

  @override
  String get aboutFeatQuizTitle => 'সাহাবী কুইজ (৩৬৫ দিন)';

  @override
  String get aboutFeatQuizSub =>
      'কঠিনতার স্তর, পয়েন্ট এবং সম্মানসূচক পদকসহ সীরাত থেকে প্রতিদিন একটি প্রশ্ন।';

  @override
  String get aboutFeatNamesTitle => 'আল্লাহর ৯৯টি নাম';

  @override
  String get aboutFeatNamesSub =>
      'মহান আল্লাহর ৯৯টি পবিত্র নামের অর্থ, ব্যাখ্যা ও আধ্যাত্মিক ভাবনা অন্বেষণ করুন।';

  @override
  String get aboutFeatChestTitle => 'জুমার সিন্দুক ও সাপ্তাহিক রত্ন';

  @override
  String get aboutFeatChestSub =>
      'প্রতি শুক্রবারের উপহার, নববী সুন্নাহ এবং জুমার দিনের আধ্যাত্মিক রিমাইন্ডার।';

  @override
  String get aboutFeatTasbihTitle => 'স্মার্ট তাসবিহ ও জিকির';

  @override
  String get aboutFeatTasbihSub =>
      'সকাল-সন্ধ্যার জিকির, হিসনুল মুসলিম এবং হ্যাপটিকযুক্ত ডিজিটাল তাসবিহ।';

  @override
  String get aboutFeatQiblaTitle => 'নিখুঁত কিবলা কম্পাস';

  @override
  String get aboutFeatQiblaSub =>
      'রিয়েল-টাইম কম্পাস যা সঠিকভাবে পবিত্র কাবার দিক নির্দেশ করে।';

  @override
  String get aboutFeatRadioTitle => '১৬৫+ লাইভ ইসলামিক রেডিও';

  @override
  String get aboutFeatRadioSub =>
      'আন্তর্জাতিক কুরআন স্টেশন, তাফসীর ও ইসলামিক সম্প্রচারের ২৪/৭ লাইভ স্ট্রিমিং।';

  @override
  String get aboutFeatBattlesTitle => 'ইন্টারেক্টিভ যুদ্ধ সিমুলেটর';

  @override
  String get aboutFeatBattlesSub =>
      'ইসলামের প্রাথমিক যুদ্ধগুলোর ইন্টারেক্টিভ অ্যানিমেটেড মানচিত্র ও কৌশলগত ঐতিহাসিক বিবরণ।';

  @override
  String get aboutFeatThemeTitle => 'জীবন্ত আকাশ থিম';

  @override
  String get aboutFeatThemeSub =>
      'ডায়নামিক সৌন্দর্য যা বাস্তব সময়ের সৌর পর্যায় ও আকাশের আবহের সাথে পরিবর্তিত হয়।';

  @override
  String get aboutConnectSection => 'যোগাযোগ ও সহায়তা';

  @override
  String get aboutRateTitle => 'গুগল প্লে-তে বুশরাকে রেটিং দিন';

  @override
  String get aboutRateSub =>
      'আপনার ৫-তারকা রিভিউ আরও মুসলিমদের বুশরা খুঁজে পেতে সাহায্য করে';

  @override
  String get aboutShareTitle => 'প্রিয়জনদের সাথে বুশরা শেয়ার করুন';

  @override
  String get aboutShareSub =>
      'পরিবার ও বন্ধুদের মাঝে অ্যাপটি ছড়িয়ে দিয়ে সওয়াবের অংশীদার হোন';

  @override
  String get aboutShareMessage =>
      'বুশরা: কুরআন, আজান, জিকির এবং ইবাদতের অভ্যাস গঠনের আপনার দৈনন্দিন ইসলামিক সঙ্গী — ১০০% বিনামূল্যে ও বিজ্ঞাপনমুক্ত:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'হোয়াটসঅ্যাপ সহায়তা';

  @override
  String get aboutWhatsappSub =>
      'নতুন ফিচারের পরামর্শ দিন বা সরাসরি যেকোনো মতামত জানান';

  @override
  String get aboutEmailTitle => 'ডেভেলপারকে ইমেইল করুন';

  @override
  String get aboutLicensesTitle => 'ওপেন সোর্স লাইসেন্স';

  @override
  String get aboutLicensesSub =>
      'তৃতীয় পক্ষের ওপেন সোর্স লাইব্রেরি যা বুশরাকে সম্ভব করেছে';

  @override
  String get aboutLegalese =>
      'বুশরা আল্লাহর সন্তুষ্টির জন্য একটি বিনামূল্যের ওয়াকফ • উম্মাহর জন্য নিবেদিত';

  @override
  String get aboutDevelopedBy => 'ডেভেলপার';

  @override
  String get aboutDeveloperName => 'ইঞ্জি. মাহমুদ আশরাফ';

  @override
  String get aboutDedicationBadge => 'সদকায়ে জারিয়া • স্নেহময় স্মরণে';

  @override
  String get aboutDedicationPerson =>
      'অনুগ্রহ করে মরহুমা:\nবুশরা মোহাম্মদের মাগফিরাত ও রহমতের জন্য দোয়া করবেন';

  @override
  String get aboutDedicationDua =>
      '“হে আল্লাহ, তাঁকে আপনার অসীম রহমত ও ক্ষমা দান করুন, তাঁর কবরকে আলোকিত করুন এবং বিনা হিসাবে তাঁকে জান্নাতুল ফিরদাউসে প্রবেশ করান।”';

  @override
  String get aboutClosingDua =>
      '“হে আল্লাহ, এই কাজটিকে কেবল আপনার মহিমাময় সন্তুষ্টির জন্য কবুল করুন এবং এটিকে আমার, আমার পিতা-মাতার এবং এর উন্নয়ন ও প্রসারে অবদান রাখা প্রত্যেকের পক্ষ থেকে সদকায়ে জারিয়া হিসেবে কবুল করুন।”';

  @override
  String aboutVersionLine(String build, String version) {
    return 'সংস্করণ $version (বিল্ড $build)';
  }

  @override
  String get aboutFooterLove =>
      'উম্মাহর জন্য ভালোবাসা ও নিষ্ঠার সাথে নির্মিত 🤍';

  @override
  String get privacyPermsSectionTitle => 'অনুমতিসমূহ এবং কেন সেগুলো প্রয়োজন';

  @override
  String get privacyPermsSectionSub =>
      'সঠিক ধর্মীয় ফিচার প্রদানের জন্য কেবল অপরিহার্য অনুমতিগুলোই আমরা চেয়ে থাকি:';

  @override
  String get privacyPermLocationTitle => 'অবস্থান অ্যাক্সেস (ঐচ্ছিক)';

  @override
  String get privacyPermLocationReason =>
      'ঐচ্ছিক — সঠিক নামাজের সময়সূচী, কিবলার দিক (স্থানীয়ভাবে) এবং নিকটবর্তী মসজিদ নির্ণয়ে ব্যবহৃত হয়। অনলাইনে থাকলে স্থানাঙ্ক কেবল প্রয়োজনীয় বাহ্যিক সেবায় পাঠানো হয় (AlAdhan, Open-Meteo, এবং কেবল মানচিত্র বা নিকটবর্তী মসজিদ খুললে Google Maps/Places বা OpenStreetMap)। আপনি অনুমতি প্রত্যাখ্যান করে ম্যানুয়ালি যেকোনো শহর বেছে নিতে পারেন।';

  @override
  String get privacyPermLocationStatus => 'ঐচ্ছিক • ম্যানুয়াল শহর সমর্থিত';

  @override
  String get privacyPermNotifTitle => 'নোটিফিকেশন অনুমতি';

  @override
  String get privacyPermNotifReason =>
      'নামাজের সময় আজান শোনানো, নামাজ-পূর্ব সতর্কতা, দৈনিক সকাল-সন্ধ্যার জিকির এবং (চালু থাকলে) বুশরা ডাক থেকে চিঠি এলে জানানোর জন্য।';

  @override
  String get privacyPermNotifStatus => 'আজানের সতর্কতা';

  @override
  String get privacyPermAlarmTitle => 'সঠিক সময়ের অ্যালার্ম অনুমতি';

  @override
  String get privacyPermAlarmReason =>
      'ডিভাইস ঘুমন্ত অবস্থাতেও ঠিক সেকেন্ডে আজান বাজাতে অ্যান্ড্রয়েডে এটি প্রয়োজন।';

  @override
  String get privacyPermAlarmStatus => 'সঠিক সময়ানুবর্তিতা';

  @override
  String get privacyPermStorageTitle => 'স্টোরেজ অ্যাক্সেস';

  @override
  String get privacyPermStorageReason =>
      'ইন্টারনেট ছাড়াই অফলাইনে শোনার জন্য ডাউনলোড করা কুরআন তিলাওয়াত সংরক্ষণ করতে।';

  @override
  String get privacyPermStorageStatus => 'অফলাইন অডিও';

  @override
  String get privacyPermMicTitle => 'মাইক্রোফোন ও ভয়েস সার্চ';

  @override
  String get privacyPermMicReason =>
      'কুরআনের আয়াত খুঁজতে আপনি যখন ভয়েস সার্চে ট্যাপ করেন, কেবল তখনই ঐচ্ছিকভাবে ব্যবহৃত হয়। আপনার কণ্ঠ কখনোই রেকর্ড, সংরক্ষণ বা আমাদের সার্ভারে পাঠানো হয় না।';

  @override
  String get privacyPermMicStatus => 'ঐচ্ছিক • শুধু অনুসন্ধানের জন্য';

  @override
  String get privacyPermBatteryTitle => 'ব্যাটারি সেভার থেকে অব্যাহতি';

  @override
  String get privacyPermBatteryReason =>
      'অ্যান্ড্রয়েডের পাওয়ার ম্যানেজমেন্ট যেন ব্যাকগ্রাউন্ডের আজান অ্যালার্ম বন্ধ বা বিলম্বিত না করে।';

  @override
  String get privacyPermBatteryStatus => 'ব্যাকগ্রাউন্ড সচল রাখা';

  @override
  String get privacyGuaranteesTitle => 'ডেটা ও গোপনীয়তার নিশ্চয়তা';

  @override
  String get privacyGuaranteesSub => 'যে নীতিগুলোতে আমরা কখনোই আপস করি না:';

  @override
  String get privacyGuarLocalTitle => 'আপনার ডেটা আপনার ডিভাইসেই থাকে';

  @override
  String get privacyGuarLocalDesc =>
      'আপনার নামাজ, বাগানের অগ্রগতি, সাহাবী কুইজের পয়েন্ট, খতম পরিকল্পনা এবং তাসবিহ গণনা সম্পূর্ণভাবে আপনার স্থানীয় ডিভাইসে সংরক্ষিত থাকে। একমাত্র ব্যতিক্রম হলো ঐচ্ছিক ‘বুশরা ডাক’, যা নিচে ব্যাখ্যা করা হয়েছে।';

  @override
  String get privacyGuarNoAdsTitle => '১০০% অবাণিজ্যিক ও বিজ্ঞাপনমুক্ত';

  @override
  String get privacyGuarNoAdsDesc =>
      'কোনো বিজ্ঞাপন নেটওয়ার্ক, বাণিজ্যিক ট্র্যাকিং SDK বা মুনাফা অর্জন নেই। আল্লাহর সন্তুষ্টির জন্য একটি বিশুদ্ধ ওয়াকফ।';

  @override
  String get privacyGuarRadioTitle => 'উন্মুক্ত ও অনুমোদিত সম্প্রচার';

  @override
  String get privacyGuarRadioDesc =>
      'লাইভ ইসলামিক রেডিও এবং কুরআন অডিও সরাসরি বিশ্বস্ত ও সর্বজনীন ইসলামিক সম্প্রচার থেকে স্ট্রিম করা হয়।';

  @override
  String get privacyGuarExternalTitle => 'বাহ্যিক সেবা এবং GPS বনাম IP';

  @override
  String get privacyGuarExternalDesc =>
      'বুশরা আপনার অবস্থান সংরক্ষণ করে এমন কোনো সার্ভার চালায় না। প্রয়োজনে স্থানাঙ্ক সরাসরি AlAdhan (নামাজের সময়সূচী), Open-Meteo (আবহাওয়া ও টাইম জোন) এবং Google Maps/Places বা OpenStreetMap-এ (কেবল মানচিত্র বা নিকটবর্তী মসজিদ খুললে) পাঠানো হয়। GPS প্রত্যাখ্যান করলে আনুমানিক শহর জানতে শুধু IP ব্যবহৃত হতে পারে। যাকাতের ধাতু ও মুদ্রার দর কেবল খোলার সময় পাবলিক API থেকে আনা হয়।';

  @override
  String get privacyZeroServerTitle => 'সম্মতির আগে শূন্য সার্ভার সংযোগ';

  @override
  String get privacyZeroServerDesc =>
      'আপনি স্পষ্টভাবে বুশরা ডাকে সম্মতি না দেওয়া পর্যন্ত Firebase, অ্যানোনিমাস সাইন-ইন এবং পুশ নোটিফিকেশন টোকেন কখনোই চালু বা পাঠানো হয় না।';

  @override
  String get privacyManageTitle => 'অনুমতি পরিচালনা';

  @override
  String get privacyOpenAppPermsTitle => 'অ্যাপের অনুমতি সেটিংস খুলুন';

  @override
  String get privacyOpenAppPermsSub =>
      'সিস্টেম সেটিংসে অবস্থান, মাইক্রোফোন, স্টোরেজ এবং নোটিফিকেশন অনুমতি পরিবর্তন করুন';

  @override
  String get privacySystemNotifTitle => 'সিস্টেম নোটিফিকেশন সেটিংস';

  @override
  String get privacySystemNotifSub =>
      'নোটিফিকেশন চ্যানেল, আজানের শব্দ এবং লক-স্ক্রিন ব্যানার কনফিগার করুন';

  @override
  String get privacyReadTermsTitle => 'সম্পূর্ণ শর্তাবলী পড়ুন';

  @override
  String get privacyReadTermsSub =>
      'অফিশিয়াল ব্যবহারের নির্দেশিকা ও ধর্মীয় কন্টেন্টের শর্তাবলী';

  @override
  String get privacyFooterNote =>
      'আমরা আপনার গোপনীয়তা ও নিরাপত্তাকে আমাদের নিজের মতোই গুরুত্ব দিই। আল্লাহ আমাদের সবার নেক আমল কবুল করুন।';

  @override
  String get tasbihTitle => 'স্মার্ট তাসবিহ';

  @override
  String tasbihGoalReached(String goal) {
    return 'মাশাআল্লাহ! দৈনিক $goal-এর লক্ষ্য পূর্ণ হয়েছে 🎯';
  }

  @override
  String get tasbihNewBadge => 'নতুন ব্যাজ';

  @override
  String get tasbihYourGift => 'আপনার উপহার';

  @override
  String get tasbihMayAllahAccept => 'আল্লাহ কবুল করুন 🤍';

  @override
  String get tasbihSeqComplete =>
      'তাসবিহ সম্পন্ন — আল্লাহ কবুল করুন।\n১০০ পূর্ণ করতে পড়ুন: “লা ইলাহা ইল্লাল্লাহু ওয়াহদাহু লা শারীকা লাহু, লাহুল মুলকু ওয়া লাহুল হামদু ওয়া হুয়া আলা কুল্লি শাইয়িন ক্বাদীর”';

  @override
  String get tasbihNextLabel => 'পরবর্তী';

  @override
  String get tasbihRestartTitle => 'শূন্য থেকে গণনা শুরু করবেন?';

  @override
  String get tasbihRestartBody =>
      'আপনার সর্বমোট গণনা পরিসংখ্যানে সংরক্ষিত থাকবে।';

  @override
  String get tasbihRestartAction => 'পুনরায় শুরু';

  @override
  String get tasbihSeqFixedToast =>
      'নামাজের পরের তাসবিহে চক্রের সংখ্যা নির্ধারিত থাকে';

  @override
  String get tasbihEyesFreeToast =>
      'চোখ-মুক্ত মোড — যেকোনো জায়গায় ট্যাপ করুন';

  @override
  String get tasbihEyesFreeTip => 'চোখ-মুক্ত মোড';

  @override
  String get tasbihStatsTip => 'পরিসংখ্যান';

  @override
  String get tasbihSugFriday =>
      'আজ শুক্রবার — রাসূল ﷺ-এর ওপর বেশি বেশি দরুদ পাঠ করুন';

  @override
  String get tasbihSugMorning =>
      'সকালের অজিফা: সুবহানাল্লাহি ওয়া বিহামদিহি ×১০০';

  @override
  String get tasbihSugEvening =>
      'সন্ধ্যার অজিফা: সুবহানাল্লাহি ওয়া বিহামদিহি ×১০০';

  @override
  String get tasbihSugNight => 'ইস্তিগফার দিয়ে আপনার দিন শেষ করুন';

  @override
  String get tasbihSugTahlil => 'শ্রেষ্ঠ জিকির: লা ইলাহা ইল্লাল্লাহ';

  @override
  String get tasbihEndSetTip => 'অজিফা শেষ করুন';

  @override
  String tasbihGoalRaised(String goal) {
    return 'দৈনিক লক্ষ্য $goal-এ উন্নীত হয়েছে 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$countটি চক্র সম্পন্ন';
  }

  @override
  String get tasbihUndoTip => 'একটি দানা কমান';

  @override
  String tasbihRoundPill(String count) {
    return 'চক্র: $count';
  }

  @override
  String get tasbihOpenCount => 'উন্মুক্ত গণনা';

  @override
  String get tasbihResetTip => 'পুনরায় শুরু';

  @override
  String get tasbihGestureHint =>
      'যেকোনো জায়গায় ট্যাপ করুন · অথবা দানা টানার মতো উপরে সোয়াইপ করুন';

  @override
  String get tasbihExitTip => 'বের হন';

  @override
  String get tasbihTodayWord => 'আজ';

  @override
  String get tasbihMyOwnDhikr => 'আমার নিজস্ব জিকির';

  @override
  String get tasbihTypeDhikrHint => 'আপনার জিকির বা দোয়া লিখুন';

  @override
  String get addAction => 'যোগ করুন';

  @override
  String get tasbihCustomCountTitle => 'কাস্টম সংখ্যা';

  @override
  String get tasbihCustomCountHint => 'যেমন: ৭০০';

  @override
  String get doneAction => 'সম্পন্ন';

  @override
  String get tasbihChooseDhikr => 'আপনার জিকির বেছে নিন';

  @override
  String get tasbihAfterPrayerSet => 'নামাজের পরের তাসবিহ';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'আজ $today · সর্বমোট $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'এই জিকিরটি মুছে ফেলবেন?';

  @override
  String get tasbihRoundSizeTitle => 'চক্রের সংখ্যা';

  @override
  String get tasbihOpenInfinity => 'উন্মুক্ত ∞';

  @override
  String get tasbihCustomLabel => 'কাস্টম';

  @override
  String get tasbihSettingsTitle => 'তাসবিহ সেটিংস';

  @override
  String get tasbihHapticsLabel => 'প্রতি দানায় হ্যাপটিক ভাইব্রেশন';

  @override
  String get tasbihHapticOff => 'বন্ধ';

  @override
  String get tasbihHapticSoft => 'মৃদু';

  @override
  String get tasbihHapticStrong => 'শক্তিশালী';

  @override
  String get tasbihClickSound => 'মৃদু ক্লিক শব্দ';

  @override
  String get tasbihDailyGoalLabel => 'দৈনিক লক্ষ্য';

  @override
  String get tasbihBeadMaterialLabel =>
      'দানার উপাদান — লক্ষ্য ও ব্যাজ অর্জনে আনলক হয়';

  @override
  String get tasbihNewTag => 'নতুন';

  @override
  String get tasbihBadgeEarned => 'অভিনন্দন — ব্যাজ অর্জিত হয়েছে ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'এই ব্যাজের উপহারসমূহ';

  @override
  String get tasbihUseItAction => 'ব্যবহার করুন';

  @override
  String get tasbihStatsTitle => 'তাসবিহ পরিসংখ্যান';

  @override
  String get tasbihLast7Days => 'গত ৭ দিন';

  @override
  String get tasbihLast12Weeks => 'গত ১২ সপ্তাহ';

  @override
  String get tasbihByDhikr => 'জিকির অনুযায়ী';

  @override
  String get tasbihYourBadges => 'আপনার ব্যাজসমূহ';

  @override
  String get tasbihAllTimeTitle => 'আপনার সর্বমোট তাসবিহ';

  @override
  String get tasbihTitlePrefix => 'উপাধি';

  @override
  String get tasbihAllMilestonesPassed =>
      'আপনি সব মাইলফলক অতিক্রম করেছেন — আল্লাহ আপনাকে বরকত দিন 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$target-এ পৌঁছাতে আরও $left বাকি';
  }

  @override
  String get tasbihThisWeek => 'এই সপ্তাহ';

  @override
  String get tasbihDayStreak => 'দিনের ধারাবাহিকতা';

  @override
  String get tasbihBestStreak => 'সর্বোচ্চ ধারাবাহিকতা';

  @override
  String get tasbihRoundsLabel => 'সম্পন্ন চক্র';

  @override
  String get tasbihBestDay => 'সেরা দিন';

  @override
  String get tasbihGoalsReached => 'অর্জিত লক্ষ্য';

  @override
  String get tasbihSalawatLabel => 'দরুদ';

  @override
  String get tasbihBadgesLabel => 'ব্যাজ';

  @override
  String get tasbihLessLabel => 'কম';

  @override
  String get tasbihMoreLabel => 'বেশি';

  @override
  String get tasbihEmptyStats =>
      'আপনার প্রথম তাসবিহ গণনা করুন, প্রতিটি জিকির এখানে দেখা যাবে 🌱';

  @override
  String get tasbihOtherAdhkar => 'অন্যান্য জিকির';

  @override
  String get tasbihNextReward => 'আপনার পরবর্তী পুরস্কার';

  @override
  String get tasbihLeftWord => 'বাকি';

  @override
  String get tasbihShareCardTitle => 'বুশরায় আমার তাসবিহ';

  @override
  String get tasbihShareTodaySub => 'আজকের তাসবিহ';

  @override
  String get deleteAction => 'মুছুন';

  @override
  String get settingsLabel => 'সেটিংস';

  @override
  String get todayLabel => 'আজ';

  @override
  String get shareAchievementTip => 'শেয়ার';

  @override
  String get loadingEllipsis => 'লোড হচ্ছে…';

  @override
  String get stopAction => 'থামান';

  @override
  String get readerFollowAlongTip => 'সাথে সাথে অনুসরণ করুন';

  @override
  String get readerRepeatTip => 'পুনরাবৃত্তি';

  @override
  String get readerRepeatEachAyah => 'প্রতিটি আয়াত পুনরাবৃত্তি করুন';

  @override
  String get readerRepeatEachSub => 'হিফজ ও পুনরাবৃত্তির জন্য দারুণ।';

  @override
  String get readerRepeatOff => 'বন্ধ';

  @override
  String get readerRepeatEndless => 'অবিরাম ∞';

  @override
  String get readerLoopSurah => 'সূরাটি পুনরাবৃত্তি করুন';

  @override
  String get readerAutoNextSurah => 'পরবর্তী সূরায় চালিয়ে যান';

  @override
  String get readerSleepChip => 'স্লিপ';

  @override
  String get readerEndOfSurah => 'সূরার শেষ';

  @override
  String get readerAtEndOfSurah => 'সূরার শেষে';

  @override
  String get readerBgLabel => 'পটভূমি';

  @override
  String get readerThemeAuto => 'স্বয়ংক্রিয়';

  @override
  String get readerThemePaper => 'উষ্ণ কাগজ';

  @override
  String get readerThemeWarmNight => 'স্নিগ্ধ রাত';

  @override
  String get readerThemeBlack => 'কালো';

  @override
  String get readerThemeSky => 'আকাশ অনুসরণ করুন';

  @override
  String get readerThemeSkyHint =>
      'আপনার অবস্থান অনুযায়ী মাগরিবের পর থেকে ফজর পর্যন্ত স্নিগ্ধ রাতের পৃষ্ঠায় পরিবর্তিত হয়।';

  @override
  String get readerFontLabel => 'ফন্ট';

  @override
  String get readerFontSizeLabel => 'ফন্টের আকার';

  @override
  String get readerLineSpacingLabel => 'লাইনের ব্যবধান';

  @override
  String get readerTajweedTitle => 'তাজবীদ রঙ';

  @override
  String get readerTajweedSub => 'রঙগুলো যাচাইকৃত তাজবীদ পাঠ্য থেকে নেওয়া।';

  @override
  String get readerTajweedMissingTitle => 'তাজবীদ ডেটা ইনস্টল করা নেই';

  @override
  String get readerTajweedMissingBody =>
      'তাজবীদ রঙের ডেটা এখনো যুক্ত করা হয়নি; বিশুদ্ধতা বজায় রাখতে নিয়মগুলো কখনোই স্বয়ংক্রিয়ভাবে অনুমান করা হয় না।';

  @override
  String get readerAutoScrollTitle => 'অটো-স্ক্রল';

  @override
  String get readerFocusModeTitle => 'ফোকাস মোড';

  @override
  String get readerFocusModeSub =>
      'উপরের ও নিচের বার লুকিয়ে রাখে। ফিরে আসতে চোখের বোতামে ট্যাপ করুন।';

  @override
  String get okAction => 'ঠিক আছে';

  @override
  String get marksScreenTitle => 'আমার চিহ্নসমূহ';

  @override
  String get marksNewCollection => 'নতুন সংগ্রহ';

  @override
  String get marksCollectionNameHint => 'নাম';

  @override
  String get marksCollectionLabel => 'সংগ্রহ';

  @override
  String get marksHighlightColorLabel => 'হাইলাইট রঙ';

  @override
  String get marksNoteOptionalLabel => 'নোট (ঐচ্ছিক)';

  @override
  String get marksDeleteCollectionTitle => 'সংগ্রহ মুছে ফেলবেন?';

  @override
  String get marksDeleteCollectionBody =>
      'এর চিহ্নগুলো “বুকমার্ক”-এ স্থানান্তরিত হবে।';

  @override
  String get marksEmptyScreenHint =>
      'এখনো কোনো চিহ্ন নেই।\nপড়ার সময় যেকোনো আয়াতে ট্যাপ করে “বুকমার্ক · হাইলাইট · নোট” বেছে নিন।';

  @override
  String get editAction => 'সম্পাদনা';

  @override
  String get marksListenAndFollow => 'শুনুন ও অনুসরণ করুন';

  @override
  String get moodAyahTitle => 'মনের অবস্থার আয়াত';

  @override
  String get moodHowDoYouFeel => 'আপনি এখন কেমন অনুভব করছেন?';

  @override
  String get moodChooseSub =>
      'বেছে নিন, আমরা আপনার অনুভূতির সাথে মানানসই আয়াত দেখাব।';

  @override
  String get moodWriteGratitude => 'আজকের শুকরিয়া লিখুন';

  @override
  String get moodShuffle => 'অন্যটি দেখুন';

  @override
  String get moodAudioError => 'অডিও চালানো যায়নি';

  @override
  String get readingStatsTitle => 'আমার পরিসংখ্যান';

  @override
  String get readingStatsTodayTime => 'আজ';

  @override
  String get readingStatsAyahsRead => 'পঠিত/শ্রুত আয়াত';

  @override
  String get readingStatsCalendar => 'পাঠের ক্যালেন্ডার';

  @override
  String readingStatsYourYear(String year) {
    return 'কুরআনের সাথে আপনার $year';
  }

  @override
  String get readingStatsShareSummary => 'আপনার সারসংক্ষেপ শেয়ার করুন';

  @override
  String get readingStatsShareFailed => 'শেয়ার করা যায়নি';

  @override
  String readingStatsMyYear(String year) {
    return 'কুরআনের সাথে আমার $year';
  }

  @override
  String get readingStatsWithQuran => 'কুরআনের সাথে';

  @override
  String get readingStatsAyahsWord => 'আয়াত';

  @override
  String get readingStatsActiveDays => 'সক্রিয় দিন';

  @override
  String get readingStatsMostVisited => 'সবচেয়ে বেশি পড়া সূরা';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'সম্পন্ন খতম: $count';
  }

  @override
  String get khatmaPlanTitle => 'খতম পরিকল্পনা';

  @override
  String get khatmaSetupHeadline => 'আপনার উপযোগী খতম শুরু করুন';

  @override
  String get khatmaSetupSub =>
      'আমরা মুসহাফ (৬০৪ পৃষ্ঠা) দিনগুলোতে ভাগ করে দিই এবং আপনার পড়ার অগ্রগতি হিসাব রাখি।';

  @override
  String get khatmaPreset30Days => '৩০ দিনের খতম';

  @override
  String get khatmaPresetRamadan => 'রমজানের খতম';

  @override
  String get khatmaPreset3Months => '৩ মাসের খতম';

  @override
  String get khatmaPresetCustom => 'কাস্টম সময়কাল';

  @override
  String khatmaDaysCount(String days) {
    return '$days দিন';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'আপনার দৈনিক অজিফা ≈ $pages পৃষ্ঠা';
  }

  @override
  String get khatmaStartDate => 'শুরুর তারিখ';

  @override
  String get khatmaStartFromLast => 'যেখান থেকে থেমেছিলাম সেখান থেকে শুরু করুন';

  @override
  String get khatmaStartFromLastSub => 'অন্যথায় আমরা শুরু থেকে আরম্ভ করব।';

  @override
  String get khatmaRemindAfterFajr => 'ফজরের পর আমাকে মনে করিয়ে দিন';

  @override
  String get khatmaAfterFajrBy => 'ফজরের পর';

  @override
  String get khatmaStartBtn => 'খতম শুরু করুন';

  @override
  String khatmaAheadBy(String pages) {
    return 'পরিকল্পনার চেয়ে $pages পৃষ্ঠা এগিয়ে';
  }

  @override
  String khatmaBehindBy(String pages) {
    return '$pages পৃষ্ঠা পিছিয়ে';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return '$total দিনের মধ্যে $dayতম দিন';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target পৃষ্ঠা';
  }

  @override
  String get khatmaTodayWirdShort => 'আজকের অজিফা';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'আপনার $behind পৃষ্ঠা বাদ পড়েছে। সমতা আনতে আজ $remaining পৃষ্ঠা পড়ুন, অথবা বাকি দিনগুলোতে ভাগ করে নিন (প্রতিদিন $perDay পৃষ্ঠা)।';
  }

  @override
  String get khatmaRespawnPlan => 'পরিকল্পনা পুনরায় বিন্যাস করুন';

  @override
  String get khatmaOverdueNotice =>
      'কিছু পৃষ্ঠা বাকি থাকতেই পরিকল্পনার সময় শেষ হয়েছে। নতুন ৭ দিনের পরিকল্পনায় চালিয়ে যাবেন?';

  @override
  String get yesAction => 'হ্যাঁ';

  @override
  String get khatmasWord => 'খতম';

  @override
  String get khatmaLast10NightsTitle => 'রমজানের শেষ দশ রাতের রিমাইন্ডার';

  @override
  String get khatmaLast10NightsSub =>
      'বিজোড় রাতগুলোকে গুরুত্ব দিয়ে প্রতি রাতে এশার পর একটি নোটিফিকেশন।';

  @override
  String get khatmaFinishedBtn => 'আমি শেষ করেছি';

  @override
  String get khatmaDeletePlan => 'পরিকল্পনা মুছুন';

  @override
  String get khatmaDeletePlanBody =>
      'এই পরিকল্পনায় আপনার অগ্রগতি মুছে ফেলা হবে।';

  @override
  String get khatmaDuaText =>
      'হে আল্লাহ, কুরআনের মাধ্যমে আমার ওপর রহম করুন এবং একে আমার জন্য পথনির্দেশক, নূর ও রহমত বানিয়ে দিন।';

  @override
  String get khatmaStartNewBtn => 'নতুন খতম শুরু করুন';

  @override
  String get quranSajdaToast =>
      '۩ সিজদার স্থান — এটি শুনলে সিজদা করা মুস্তাহাব।';

  @override
  String get quranCloseSurahTip => 'সূরা বন্ধ করুন';

  @override
  String get quranSearchTip => 'কুরআনে অনুসন্ধান করুন';

  @override
  String get quranSurahsListTip => 'সূরার তালিকা';

  @override
  String get quranShowBarsTip => 'বার দেখান';

  @override
  String get quranSearchBarPlaceholder =>
      'শব্দ, আয়াত, বিষয় বা ভয়েস দিয়ে খুঁজুন…';

  @override
  String get quranCardKhatmaSub => 'আপনার উপযোগী দৈনিক অজিফা';

  @override
  String get quranCardMarksSub => 'বুকমার্ক, হাইলাইট, নোট';

  @override
  String get quranCardMoodSub => 'আপনার অনুভূতির সাথে মানানসই আয়াত';

  @override
  String get quranCardStatsSub => 'কুরআনের সাথে আপনার বছর';

  @override
  String get recitationBgEnabled =>
      'ব্যাকগ্রাউন্ড প্লেব্যাক চালু আছে, আপনি এখন স্ক্রিন লক করতে পারেন';

  @override
  String get recitationCurrentAyah => 'বর্তমান আয়াত';

  @override
  String get recitationSelectReciter => 'কারী নির্বাচন করুন';

  @override
  String get searchRecitationFailed => 'তিলাওয়াত চালানো যায়নি';

  @override
  String get searchPickSecondCompare =>
      'দ্বিতীয় একটি আয়াত বেছে নিন এবং “তুলনা করুন”-এ ট্যাপ করুন';

  @override
  String get searchFilterResults => 'ফলাফল ফিল্টার করুন';

  @override
  String get searchSurahLabel => 'সূরা';

  @override
  String get searchAllSurahs => 'সকল সূরা';

  @override
  String get searchJuzLabel => 'পারা';

  @override
  String get searchAllJuz => 'সকল পারা';

  @override
  String get searchMakki => 'মাক্কী';

  @override
  String get searchMadani => 'মাদানী';

  @override
  String get clearAction => 'মুছুন';

  @override
  String get applyAction => 'প্রয়োগ করুন';

  @override
  String get searchBoxHint => 'খুঁজুন: শব্দ, আয়াত, সূরা, বিষয়…';

  @override
  String get searchVoiceTip => 'ভয়েস সার্চ';

  @override
  String get searchFilterTip => 'ফিল্টার';

  @override
  String get searchPreparingIndex => 'কুরআন সূচী প্রস্তুত করা হচ্ছে…';

  @override
  String get searchModeAnywhere => 'যেকোনো স্থানে';

  @override
  String get searchModeStartsWith => 'শুরু হয়';

  @override
  String get searchModeEndsWith => 'শেষ হয়';

  @override
  String get searchScopeWholeQuran => 'সম্পূর্ণ কুরআন';

  @override
  String get searchScopeSharedByMe => 'আমার শেয়ারকৃত';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return '$surah $ayah-এর সাথে তুলনা হচ্ছে — আরেকটি আয়াত বেছে নিন';
  }

  @override
  String get searchNoMarksYet => 'এখনো কোনো চিহ্ন নেই';

  @override
  String get searchNoSharedYet => 'আপনি এখনো কোনো আয়াত শেয়ার করেননি';

  @override
  String get searchScopeEmptySub =>
      'সেগুলো এখানে দেখাবে এবং আপনি তার ভেতরে অনুসন্ধান করতে পারবেন।';

  @override
  String searchVoiceClosest(String query) {
    return 'আপনার বলা কথার সবচেয়ে কাছাকাছি আয়াত: “$query”';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'আপনি কি এটি বোঝাতে চেয়েছেন: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'আপনার অনুভূতি যখন: $mood';
  }

  @override
  String get searchDirectResult => 'সরাসরি ফলাফল';

  @override
  String get searchFromMarksNotes => 'আপনার চিহ্ন ও নোট থেকে';

  @override
  String searchPartialResults(String count) {
    return 'কোনো আয়াতে সব শব্দ নেই — সবচেয়ে কাছাকাছি $countটি';
  }

  @override
  String searchResultsCount(String count) {
    return '$countটি ফলাফল';
  }

  @override
  String get searchNoResultsSub =>
      'ছোট শব্দ, হরকত ছাড়া, অথবা মোড/ফিল্টার শিথিল করে চেষ্টা করুন।';

  @override
  String searchShowMore(String count) {
    return 'আরও দেখুন ($count)';
  }

  @override
  String get searchSurahWordsTip => 'সূরার শব্দসমূহ';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$countটি নির্বাচিত আয়াত';
  }

  @override
  String get searchRecentTitle => 'সাম্প্রতিক অনুসন্ধান';

  @override
  String get searchTryTyping => 'লিখে চেষ্টা করুন…';

  @override
  String get searchByMoodTitle => 'আপনার অনুভূতি অনুযায়ী';

  @override
  String get searchTopicsTitle => 'বিষয়সমূহ';

  @override
  String get searchVoiceTileTitle => 'আয়াতের কোনো অংশ মনে আছে? তিলাওয়াত করুন';

  @override
  String get searchVoiceTileSub =>
      'আমরা সবচেয়ে কাছাকাছি আয়াতগুলো প্রস্তাব করব';

  @override
  String get micConsentTitle => 'কুরআনে ভয়েস সার্চ';

  @override
  String get micConsentSub =>
      'মনে থাকা আয়াতের অংশ তিলাওয়াত করুন এবং মুহূর্তেই খুঁজে পান';

  @override
  String get micPillNoRecord => 'রেকর্ডিং নেই';

  @override
  String get micPillInstant => 'তাৎক্ষণিক';

  @override
  String get micPillOptional => 'ঐচ্ছিক';

  @override
  String get micRow1Title => 'কেবল অনুসন্ধানের জন্য স্পিচ-টু-টেক্সট';

  @override
  String get micRow1Sub =>
      'আপনি ভয়েস সার্চে ট্যাপ করলেই কেবল মাইক্রোফোন সক্রিয় হয়।';

  @override
  String get micRow2Title => 'আপনার গোপনীয়তা সুরক্ষিত থাকে';

  @override
  String get micRow2Sub =>
      'আপনার কণ্ঠ কখনোই রেকর্ড, সংরক্ষণ বা বুশরার সার্ভারে পাঠানো হয় না।';

  @override
  String get micRow3Title => 'সর্বদা আপনার নিয়ন্ত্রণে';

  @override
  String get micRow3Sub =>
      'ডিভাইসের সেটিংস থেকে যেকোনো সময় মাইক্রোফোনের অনুমতি বাতিল করতে পারবেন।';

  @override
  String get micPermDeniedBanner =>
      'মাইক্রোফোনের অনুমতি পূর্বে প্রত্যাখ্যাত হয়েছিল। অ্যাপ সেটিংস থেকে এটি চালু করুন।';

  @override
  String get micDeniedOnceNote =>
      'অনুমতি দেওয়া হয়নি। আপনি আবার চেষ্টা করতে পারেন বা টেক্সট সার্চ ব্যবহার করতে পারেন।';

  @override
  String get micAllowBtn => 'ভয়েস সার্চের অনুমতি দিন';

  @override
  String get micOpenSettingsBtn => 'অ্যাপ সেটিংস খুলুন';

  @override
  String get notNowAction => 'এখন নয়';

  @override
  String get voiceUnavailableErr =>
      'স্পিচ রিকগনিশন উপলব্ধ নয় অথবা মাইক্রোফোনের অনুমতি প্রত্যাখ্যাত হয়েছে।';

  @override
  String get voiceRecitePrompt => 'মনে থাকা আয়াতটি তিলাওয়াত করুন';

  @override
  String get voiceListening => 'শুনছি…';

  @override
  String get searchContextTip => 'প্রসঙ্গ';

  @override
  String get searchSimilarAyahsTip => 'অনুরূপ আয়াতসমূহ';

  @override
  String get searchCompareAction => 'তুলনা করুন';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return '$surahsটি সূরার $ayahsটি আয়াতে মোট $occurrences বার এসেছে (সকল রূপসহ)';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'মাক্কী: $makki · মাদানী: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+আরও $countটি সূরা';
  }

  @override
  String get searchCompareTwoTitle => 'দুটি আয়াতের তুলনা';

  @override
  String get searchCompareDiffHint => 'ভিন্ন শব্দগুলো লাল রঙে চিহ্নিত';

  @override
  String get searchSimilarSheetTitle => 'এই আয়াতের অনুরূপ আয়াতসমূহ';

  @override
  String get searchNoSimilarFound => 'কাছাকাছি কোনো মিল পাওয়া যায়নি।';

  @override
  String searchTopWordsTitle(String surah) {
    return '$surah-এ সর্বাধিক পুনরাবৃত্ত শব্দসমূহ';
  }

  @override
  String get searchTopWordsSub =>
      'একই মূল থেকে উদ্ভূত শব্দগুলো একত্রিত · সূরার ভেতরে খুঁজতে শব্দে ট্যাপ করুন';

  @override
  String get hifzSystemBtn => 'হিফজ ব্যবস্থা';

  @override
  String get hifzSettingsTitle => 'হিফজ সেটিংস';

  @override
  String get hifzDailyTargets => 'দৈনিক লক্ষ্যমাত্রা';

  @override
  String get hifzTimeLabel => 'সময়';

  @override
  String hifzDailyNewLabel(String count) {
    return 'নতুন হিফজ (লক্ষ্য ছাড়া): প্রতিদিন $count আয়াত';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'প্রতি রিভিশন সেশনে অংশ: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'রিভিশনের মধ্যে সর্বোচ্চ ব্যবধান: $days দিন';
  }

  @override
  String get hifzWhileLearning => 'শেখার সময়';

  @override
  String hifzRepeatListen(String count) {
    return 'প্রতিটি আয়াত পুনরাবৃত্তির সংখ্যা: $count';
  }

  @override
  String get hifzHintInReviews => 'রিভিশনে ইঙ্গিত';

  @override
  String get hifzHintInReviewsSub =>
      'মুখস্থ পড়ার আগে অংশটির প্রথম কয়েকটি শব্দ দেখান।';

  @override
  String get hifzRemindersSection => 'রিমাইন্ডার ও উৎসাহ';

  @override
  String get hifzDailyNewReminder => 'দৈনিক নতুন অংশের রিমাইন্ডার';

  @override
  String get hifzReviewReminder => 'রিভিশন রিমাইন্ডার';

  @override
  String get hifzStreakProtection =>
      'ধারাবাহিকতা সুরক্ষা (অনুশীলন না করে থাকলে)';

  @override
  String get hifzComebackTitle => 'বিরতির পর “আমরা আপনাকে মিস করছি”';

  @override
  String get hifzComebackSub =>
      'রিভিশন ছাড়া ২, ৪, ৭, ১৪ দিন পর একটি মৃদু স্মরণবার্তা।';

  @override
  String get hifzReminderFootnote =>
      'প্রতিটি রিমাইন্ডারে উৎসাহমূলক হাদিস বা আয়াত থাকে এবং কাজটি সম্পন্ন হলেই তা স্বয়ংক্রিয়ভাবে বাতিল হয়ে যায়।';

  @override
  String get hifzStatsTitle => 'পরিসংখ্যান ও অর্জন';

  @override
  String get hifzAyahsMemorised => 'মুখস্থকৃত আয়াত';

  @override
  String get hifzStrengthLabel => 'দৃঢ়তা';

  @override
  String get hifzReviewsDone => 'সম্পন্ন রিভিশন';

  @override
  String get hifzNewThisWeek => 'এই সপ্তাহে নতুন আয়াত';

  @override
  String get hifzTotalTime => 'মোট সময়';

  @override
  String get hifzExamAverage => 'পরীক্ষার গড়';

  @override
  String get hifzLast30Days => 'গত ৩০ দিন';

  @override
  String get hifzLegendNew => 'নতুন';

  @override
  String get hifzLegendReview => 'রিভিশন';

  @override
  String get hifzExamsSection => 'পরীক্ষাসমূহ';

  @override
  String get hifzExamOral => 'মৌখিক';

  @override
  String get hifzExamQuiz => 'কুইজ';

  @override
  String get hifzAchievementsSection => 'অর্জনসমূহ';

  @override
  String get hifzSearchSurahHint => 'সূরা খুঁজুন…';

  @override
  String get hifzNewAchievementTitle => 'নতুন অর্জন!';

  @override
  String get alhamdulillahAction => 'আলহামদুলিল্লাহ';

  @override
  String get hifzToReviewLabel => 'রিভিশন বাকি';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'আজ: $newAyahsটি নতুন · $reviewsটি রিভিশন';
  }

  @override
  String get hifzBeginJourney =>
      'প্রথম অংশ দিয়ে আপনার হিফজ যাত্রা শুরু করুন 🌱';

  @override
  String get hifzReviewNowPrompt => 'ভুলে যাওয়ার আগেই এখন রিভিশন দিন';

  @override
  String get hifzReviewsDoneMsg => 'রিভিশন সম্পন্ন — বারাকাল্লাহু ফীক 🌟';

  @override
  String get hifzStartReview => 'রিভিশন শুরু করুন';

  @override
  String get hifzLearnNewBtn => 'নতুন শিখুন';

  @override
  String get hifzYourGoalSection => 'আপনার লক্ষ্য';

  @override
  String get hifzSetGoalTitle => 'একটি হিফজ লক্ষ্য নির্ধারণ করুন';

  @override
  String get hifzSetGoalSub =>
      'কী এবং কবে নাগাদ মুখস্থ করতে চান তা বেছে নিন — আমরা দৈনিক পরিমাণ হিসাব করে মনে করিয়ে দেব।';

  @override
  String get hifzToolsSection => 'টুলস';

  @override
  String get hifzQuizTitle => 'কুইজ';

  @override
  String get hifzQuizSub => 'নিজেকে যাচাই করুন';

  @override
  String get hifzOralSub => 'শিক্ষক / অভিভাবকের জন্য';

  @override
  String get hifzMyMapTitle => 'আমার হিফজ';

  @override
  String get hifzMyMapSub => 'সূরা ও পারা';

  @override
  String get hifzLast14Days => 'গত ১৪ দিন';

  @override
  String get hifzWeakestPortions => 'আপনার সবচেয়ে দুর্বল অংশসমূহ';

  @override
  String get hifzReviewThem => 'এগুলো রিভিশন দিন';

  @override
  String get hifzGoalComplete => 'লক্ষ্য পূর্ণ হয়েছে — আলহামদুলিল্লাহ 🎉';

  @override
  String get hifzGoalOverdue =>
      'সময়সীমা পার হয়েছে — লক্ষ্য সমন্বয় বা বর্ধিত করুন';

  @override
  String hifzGoalAhead(String amount) {
    return 'সঠিক পথে আছেন — $amount এগিয়ে';
  }

  @override
  String hifzGoalBehind(String amount) {
    return '$amount পিছিয়ে — গতি একটু বাড়ান';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$daysটি অনুশীলনের দিন বাকি';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'আপনার গতিতে $date';
  }

  @override
  String get hifzRestDayToday => 'আজ বিশ্রামের দিন 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'আজ: $perDay · সম্পন্ন $done';
  }

  @override
  String get hifzEditGoal => 'লক্ষ্য সম্পাদনা';

  @override
  String get hifzGoalScreenTitle => 'হিফজ লক্ষ্য';

  @override
  String get hifzWhatToMemorise => 'আপনি কী মুখস্থ করতে চান?';

  @override
  String get hifzRangeAmma => 'পারা আম্মা (৩০তম পারা)';

  @override
  String get hifzRangeJuz2930 => '২৯ ও ৩০তম পারা';

  @override
  String get hifzRangeWholeQuran => 'সম্পূর্ণ কুরআন';

  @override
  String get hifzRangeJuzRange => 'পারা পরিসর';

  @override
  String get hifzRangeSurahRange => 'সূরা পরিসর';

  @override
  String get hifzFromJuz => 'শুরুর পারা';

  @override
  String get hifzToJuz => 'শেষ পারা';

  @override
  String get hifzStartFromEnd => 'পরিসরের শেষ দিক থেকে শুরু করুন';

  @override
  String get hifzStartFromEndSub =>
      'নতুনদের জন্য প্রচলিত পথ: সূরা নাস থেকে সূরা নাবা পর্যন্ত (ছোট সূরা আগে)।';

  @override
  String get hifzTimeframeSection => 'আপনার সময়সীমা';

  @override
  String get hifzPickDateMode => 'আমি তারিখ বেছে নেব';

  @override
  String get hifzPickPaceMode => 'আমি দৈনিক গতি বেছে নেব';

  @override
  String get hifzFinishByLabel => 'আমি শেষ করতে চাই';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'আমার গতি: প্রতিদিন $amount';
  }

  @override
  String get hifzRestDaysLabel => 'বিশ্রামের দিন (নতুন হিফজ নেই)';

  @override
  String get hifzDaySat => 'শনি';

  @override
  String get hifzDaySun => 'রবি';

  @override
  String get hifzDayMon => 'সোম';

  @override
  String get hifzDayTue => 'মঙ্গল';

  @override
  String get hifzDayWed => 'বুধ';

  @override
  String get hifzDayThu => 'বৃহঃ';

  @override
  String get hifzDayFri => 'শুক্র';

  @override
  String get hifzYourPlanSection => 'আপনার পরিকল্পনা';

  @override
  String get hifzAlreadyMemorisedRange =>
      'আপনি ইতিমধ্যে এই সম্পূর্ণ পরিসর মুখস্থ করে ফেলেছেন 🎉 অন্যটি বেছে নিন।';

  @override
  String get hifzPlanTotalLabel => 'মোট';

  @override
  String get hifzPlanDoneLabel => 'সম্পন্ন';

  @override
  String get hifzPlanRemainingLabel => 'বাকি';

  @override
  String get hifzPlanNewEachDay => 'প্রতিদিন নতুন';

  @override
  String get hifzPageUnit => 'পৃষ্ঠা';

  @override
  String get hifzPlanFinishLabel => 'সমাপ্তি';

  @override
  String hifzStudyDaysCount(String days) {
    return '$daysটি অনুশীলনের দিন';
  }

  @override
  String get hifzDailyTimeLabel => 'দৈনিক সময়';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes মিনিট (আনুমানিক)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ এটি বেশ দ্রুত গতি — আমরা প্রতিদিন ১২ আয়াতের কম রাখার পরামর্শ দিই। আরও দীর্ঘ সময়সীমা বিবেচনা করুন।';

  @override
  String get hifzSetGoalBtn => 'লক্ষ্য নির্ধারণ করুন';

  @override
  String get hifzUpdateGoalBtn => 'লক্ষ্য হালনাগাদ করুন';

  @override
  String get hifzGoalSavedSnack =>
      'লক্ষ্য নির্ধারিত হয়েছে — আমরা প্রতিদিন মনে করিয়ে দেব 💚';

  @override
  String get hifzRemoveGoalBtn => 'লক্ষ্য সরান';

  @override
  String get hifzAlsoSection => 'আরও';

  @override
  String get hifzCurrentGoalLabel => 'আপনার বর্তমান লক্ষ্য';

  @override
  String get hifzCompleteTag => 'সম্পন্ন 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return '$amount এগিয়ে';
  }

  @override
  String hifzBehindByShort(String amount) {
    return '$amount পিছিয়ে';
  }

  @override
  String get hifzAddWhatIKnow => 'আমার মুখস্থ অংশ যোগ করুন';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juzটি পূর্ণ পারা  ·  $surahsটি পূর্ণ সূরা';
  }

  @override
  String get hifzJuzPlural => 'পারা';

  @override
  String get hifzSurahsPlural => 'সূরা';

  @override
  String get hifzTapSurahHint => 'একটি সূরায় ট্যাপ করুন';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total আয়াত মুখস্থ';
  }

  @override
  String get hifzNothingInSurahYet => 'এই সূরায় এখনো কিছু মুখস্থ করা হয়নি।';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'আয়াত $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'পরবর্তী';

  @override
  String get hifzNowLabel => 'এখন';

  @override
  String get hifzReviewAction => 'রিভিশন';

  @override
  String get hifzRemovePortionTitle => 'মুখস্থ তালিকা থেকে সরাবেন?';

  @override
  String get hifzRemovePortionBody => 'এই অংশটি রিভিশন ব্যবস্থা থেকে বাদ যাবে।';

  @override
  String get hifzImportTitle => 'আপনার পূর্বে মুখস্থ অংশ যোগ করুন';

  @override
  String get hifzImportSub =>
      'আমরা এটিকে ছোট অংশে ভাগ করে আগামী দিনগুলোতে প্রথম রিভিশন ছড়িয়ে দিই যাতে চাপ না জমে।';

  @override
  String hifzJuzNum(String num) {
    return 'পারা $num';
  }

  @override
  String get hifzFromPrefix => 'থেকে';

  @override
  String get hifzToPrefix => 'পর্যন্ত';

  @override
  String get hifzHowWellKnow => 'এটি কতটা ভালোভাবে মুখস্থ আছে?';

  @override
  String get hifzLevelWeak => 'দুর্বল';

  @override
  String get hifzLevelMedium => 'মাঝারি';

  @override
  String get hifzLevelStrong => 'দৃঢ়';

  @override
  String get hifzAlreadyAddedRange => 'এই পরিসরটি ইতিমধ্যে যোগ করা হয়েছে।';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$countটি অংশ আপনার রিভিশনে যোগ হয়েছে 💚';
  }

  @override
  String get hifzReviewTitle => 'রিভিশন';

  @override
  String get hifzAudioPlayError => 'অডিও চালানো যায়নি';

  @override
  String get hifzAudioConnError =>
      'অডিও চালানো যায়নি — আপনার সংযোগ পরীক্ষা করুন';

  @override
  String get hifzNothingToReview => 'আজ রিভিশন দেওয়ার কিছু নেই 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'আপনার হিফজ নিরাপদ আছে। নতুন কিছু শিখুন অথবা পরীক্ষা দিন।';

  @override
  String get hifzPracticeAgain => 'আবার অনুশীলন করুন';

  @override
  String get hifzReciteThenShow =>
      'সম্পূর্ণ অংশটি মুখস্থ পড়ুন, তারপর “দেখান”-এ ট্যাপ করুন';

  @override
  String get hifzHintLabel => 'ইঙ্গিত';

  @override
  String get hifzShowBtn => 'দেখান';

  @override
  String get hifzRepeatedNext => 'পুনরাবৃত্তি করেছি — পরবর্তী';

  @override
  String get hifzHowWellRecalled => 'কতটা ভালোভাবে মনে করতে পারলেন?';

  @override
  String get hifzGradeForgot => 'ভুলে গেছি';

  @override
  String get hifzGradeHard => 'কঠিন';

  @override
  String get hifzGradeGood => 'ভালো';

  @override
  String get hifzGradeEasy => 'সহজ';

  @override
  String get hifzSolidLabel => 'দৃঢ়';

  @override
  String get hifzSessionTime => 'সেশনের সময়';

  @override
  String hifzLeftKeepGoing(String count) {
    return '$countটি বাকি — চালিয়ে যান';
  }

  @override
  String get hifzLearnTitle => 'নতুন শিখুন';

  @override
  String get hifzLearnIntro =>
      'আমরা ধাপে ধাপে সাহায্য করি: শুনুন, পড়ুন, তারপর ক্রমশ কম ইঙ্গিত নিয়ে মুখস্থ বলুন।';

  @override
  String get hifzSuggestedToday => 'আজকের জন্য প্রস্তাবিত';

  @override
  String get hifzGoalShortLabel => 'লক্ষ্য';

  @override
  String get hifzDayUnit => 'দিন';

  @override
  String get hifzFromAyah => 'শুরুর আয়াত';

  @override
  String get hifzToAyah => 'শেষ আয়াত';

  @override
  String get hifzLongPortionWarn =>
      'এটি বেশ বড় — ১৫ আয়াত পর্যন্ত আয়ত্ত করা সহজ।';

  @override
  String get hifzOverlapWarn =>
      'এই পরিসরের কিছু অংশ ইতিমধ্যে মুখস্থ করা আছে। অন্য পরিসর বেছে নিন।';

  @override
  String get hifzStartMemorising => 'হিফজ শুরু করুন';

  @override
  String get hifzStep1Listen => '১) শুনুন';

  @override
  String hifzStep1Hint(String times) {
    return 'লেখা অনুসরণ করে মনোযোগ দিয়ে শুনুন। এটি $times বার পুনরাবৃত্তি হবে।';
  }

  @override
  String get hifzStep2Read => '২) সরবে পড়ুন';

  @override
  String get hifzStep2Hint =>
      'আয়াতটি ৩ বার সরবে পড়ুন এবং প্রতিবার “আমি পড়েছি”-এ ট্যাপ করুন।';

  @override
  String hifzStep3Recall(String level) {
    return '৩) স্মরণ করুন — স্তর ৪-এর মধ্যে $level';
  }

  @override
  String get hifzStep3FullHidden =>
      'সম্পূর্ণ লুকানো। মুখস্থ পড়ুন, তারপর যাচাই করুন।';

  @override
  String get hifzStep3PartialHidden =>
      'কিছু শব্দ লুকানো আছে। মুখস্থ আয়াতটি সম্পূর্ণ করুন, তারপর যাচাই করুন।';

  @override
  String get hifzStep4Chain => '৪) আয়াতগুলো যুক্ত করুন';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'আয়াত $from থেকে $to একটানা মুখস্থ পড়ুন, তারপর যাচাই করুন।';
  }

  @override
  String get hifzKnowItTestMe => 'এটা আমার জানা — আমাকে পরীক্ষা করুন';

  @override
  String get hifzPlayBtn => 'চালান';

  @override
  String get hifzIListenedNext => 'শুনেছি — পরবর্তী';

  @override
  String get hifzSkipAudio => 'অডিও এড়িয়ে যান';

  @override
  String hifzIReadItCount(String count) {
    return 'আমি পড়েছি ($count/৩)';
  }

  @override
  String get hifzGreatNext => 'দারুণ — পরবর্তী';

  @override
  String get hifzCheckBtn => 'যাচাই করুন';

  @override
  String get hifzTryAgainBtn => 'আবার চেষ্টা করুন';

  @override
  String get hifzGotItBtn => 'বুঝেছি';

  @override
  String get hifzOverlapSaveErr =>
      'সংরক্ষণ করা যায়নি: এটি ইতিমধ্যে মুখস্থ অংশের সাথে মিলে গেছে।';

  @override
  String get hifzMemorisedDoneTitle => 'মাশাআল্লাহ! আপনি মুখস্থ করে ফেলেছেন';

  @override
  String get hifzSrsReminderInfo =>
      'ইনশাআল্লাহ দৃঢ় না হওয়া পর্যন্ত আমরা আপনাকে আগামীকাল, তারপর ৩ দিন পর, এক সপ্তাহ পর… রিভিশন দিতে মনে করিয়ে দেব।';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'আজ: $todayNew · লক্ষ্যের অগ্রগতি $pct';
  }

  @override
  String get hifzLearnNextPortion => 'পরবর্তী অংশ শিখুন';

  @override
  String get hifzExamTitle => 'পরীক্ষা';

  @override
  String get hifzScopeMine => 'আমার হিফজ';

  @override
  String get hifzScopeWeakest => 'আমার দুর্বল অংশ';

  @override
  String get hifzExamTooLittle =>
      'উপকরণ খুবই কম। আরও মুখস্থ করুন অথবা একটি সূরা/পারা বেছে নিন।';

  @override
  String get hifzExamPrepError => 'এই পরিসরের জন্য প্রশ্ন তৈরি করা যায়নি।';

  @override
  String get hifzExamTestHeading => 'আপনার হিফজ যাচাই করুন';

  @override
  String get hifzOralExaminerTab => 'মৌখিক (পরীক্ষক)';

  @override
  String get hifzOralDesc =>
      'শিক্ষক বা অভিভাবকের জন্য: শিক্ষার্থী তিলাওয়াত করবে, পরীক্ষক মিলিয়ে ১০০-এর মধ্যে নম্বর দেবেন।';

  @override
  String get hifzQuizDesc =>
      'প্রকৃত মুখস্থ যাচাই করতে সচেতনভাবে কাছাকাছি বিকল্পসহ বিচিত্র প্রশ্ন।';

  @override
  String get hifzScopeSection => 'পরিসর';

  @override
  String get hifzNumPrompts => 'প্রশ্নের সংখ্যা';

  @override
  String get hifzNumQuestions => 'প্রশ্নের সংখ্যা';

  @override
  String get hifzOralAyahsPrompt => 'প্রতি প্রশ্নের পর পড়ার আয়াত সংখ্যা';

  @override
  String get hifzQuestionTypes => 'প্রশ্নের ধরন';

  @override
  String get hifzTimedLabel => 'সময়বদ্ধ (প্রতি প্রশ্নে ৩০ সেকেন্ড)';

  @override
  String get hifzStartExamBtn => 'পরীক্ষা শুরু করুন';

  @override
  String get hifzRecentExams => 'সাম্প্রতিক পরীক্ষাসমূহ';

  @override
  String get hifzPlayAgain => 'আবার খেলুন';

  @override
  String get hifzCorrectFeedback => 'সঠিক! ✓';

  @override
  String get hifzTimeUpFeedback => 'সময় শেষ ⏱';

  @override
  String get hifzRightAnswerLabel => 'সঠিক উত্তর:';

  @override
  String get hifzSeeResultBtn => 'ফলাফল দেখুন';

  @override
  String get hifzNextBtn => 'পরবর্তী';

  @override
  String get hifzReadToStudent => 'শিক্ষার্থীকে এই আয়াতটি পড়ে শোনান:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'শিক্ষার্থীকে মুখস্থ আয়াত $from থেকে $to পর্যন্ত চালিয়ে যেতে বলুন।';
  }

  @override
  String get hifzShowAnswerExaminer => 'পরীক্ষকের জন্য উত্তর দেখান';

  @override
  String get hifzScoreStudent => 'শিক্ষার্থীর তিলাওয়াতে নম্বর দিন:';

  @override
  String get hifzOralFlawless => 'নিখুঁত';

  @override
  String get hifzOralHesitant => 'দ্বিধান্বিত';

  @override
  String get hifzOralMistakes => 'ভুল হয়েছে';

  @override
  String get hifzOralFailed => 'অকৃতকার্য';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$total পয়েন্টের মধ্যে $score';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$total-এর মধ্যে $scoreটি সঠিক';
  }

  @override
  String get hifzResultExcellent => 'মাশাআল্লাহ, চমৎকার দৃঢ় হিফজ 🌟';

  @override
  String get hifzResultGood =>
      'ভালো — দুর্বল জায়গাগুলো রিভিশন দিয়ে পাকাপোক্ত করুন।';

  @override
  String get hifzResultNeedsWork =>
      'সমস্যা নেই — এই পরীক্ষা দেখিয়ে দিল কোথায় কাজ করতে হবে। এটি শীঘ্রই আবার আসবে।';

  @override
  String get hifzYourAverage => 'আপনার গড়';

  @override
  String hifzYourMistakesCount(String count) {
    return 'আপনার ভুলসমূহ ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'যে অংশগুলো ভুল হয়েছে তা স্বয়ংক্রিয়ভাবে আজকের রিভিশনে যোগ করা হয়েছে।';

  @override
  String get hifzSpotsToRevise => 'রিভিশন করার জায়গা';

  @override
  String get hifzNewExamBtn => 'নতুন পরীক্ষা';

  @override
  String hifzReviewNowCount(String count) {
    return 'এখনই রিভিশন দিন ($count)';
  }

  @override
  String get sahabaTitle => 'সাহাবী চিনুন';

  @override
  String get sahabaDiffEasy => 'সহজ';

  @override
  String get sahabaDiffMedium => 'মাঝারি';

  @override
  String get sahabaDiffHard => 'কঠিন';

  @override
  String sahabaTodayDate(String date) {
    return 'আজ • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'গতকাল • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return '২ দিন আগে • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days দিন আগে • $date';
  }

  @override
  String get sahabaGreetMorning => 'সুপ্রভাত';

  @override
  String get sahabaGreetAfternoon => 'শুভ অপরাহ্ণ';

  @override
  String get sahabaGreetEvening => 'শুভ সন্ধ্যা';

  @override
  String get sahabaJourneyBeginsTitle => 'আপনার যাত্রা এখনই শুরু';

  @override
  String get sahabaJourneyBeginsBody =>
      'আপনার প্রথম পদক অর্জন করতে আজকের প্রশ্নের উত্তর দিন।';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'আপনার $days দিনের ধারাবাহিকতা অপেক্ষা করছে';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'ধারাবাহিকতা ধরে রাখতে এবং +৫ বোনাস পয়েন্ট পেতে মধ্যরাতের আগে উত্তর দিন।';

  @override
  String get sahabaTodayReadyBody =>
      'আজকের প্রশ্ন প্রস্তুত। কয়েক মিনিটই বড় পার্থক্য গড়ে দেয়।';

  @override
  String get sahabaChestReadyTitle => 'আপনার সিন্দুক প্রস্তুত!';

  @override
  String get sahabaChestReadyBody =>
      'দৈনিক মিশন সম্পন্ন। বিনামূল্যে লাইফলাইন পেতে অ্যারেনায় সিন্দুক খুলুন।';

  @override
  String get sahabaAlmostRankTitle => 'নতুন পদমর্যাদার খুব কাছাকাছি';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return '“$rank”-এ পৌঁছাতে মাত্র $pts পয়েন্ট বাকি।';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'আপনার $countটি প্রশ্ন মিস হয়েছে';
  }

  @override
  String get sahabaMissedCountBody =>
      'পুরনো হলেও প্রতিটি সঠিক উত্তর নতুন পদক আনলক করে।';

  @override
  String get sahabaOutstandingTitle => 'অসাধারণ';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'এখন পর্যন্ত আপনার সঠিকতার হার $pct%। এভাবেই চালিয়ে যান!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'আজ চমৎকার করেছেন';

  @override
  String get sahabaWellDoneTodayBody =>
      'প্রতিটি প্রশ্ন আপনাকে সাহাবীদের জীবনী আরও কাছাকাছি নিয়ে যায়। ইনশাআল্লাহ আগামীকাল আবার দেখা হবে।';

  @override
  String get sahabaSeerahRanks => 'সীরাত পদমর্যাদা';

  @override
  String get sahabaSeerahRanksSub =>
      'প্রতিটি সঠিক উত্তর আপনাকে পরবর্তী পদমর্যাদার কাছাকাছি নিয়ে যায়';

  @override
  String get sahabaYourRankUpper => 'আপনার পদমর্যাদা';

  @override
  String get sahabaPointsUnit => 'পয়েন্ট';

  @override
  String get sahabaPtsShort => 'পয়েন্ট';

  @override
  String get sahabaHighestRankReached =>
      '👑 আপনি সর্বোচ্চ পদমর্যাদায় পৌঁছেছেন';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$rank-এ যেতে $pts পয়েন্ট বাকি';
  }

  @override
  String get sahabaStatAnswered => 'উত্তর দেওয়া';

  @override
  String get sahabaStatAccuracy => 'সঠিকতা';

  @override
  String get sahabaStatMedals => 'পদক';

  @override
  String get sahabaArenaTitle => 'চ্যালেঞ্জ অ্যারেনা';

  @override
  String get sahabaArenaDefaultSub => 'দৈনিক ১০ • সার্ভাইভাল • মিশন ও পুরস্কার';

  @override
  String get sahabaArenaChestSub => '🎁 আপনার সিন্দুক প্রস্তুত! এখনই খুলুন';

  @override
  String get sahabaArenaDailyWaiting => 'আপনার দৈনিক ১০ অপেক্ষা করছে';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'দৈনিক ১০ শেষ করুন • $leftটি বাকি';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'আপনার সার্ভাইভাল সেরা: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 দিনের প্রশ্ন';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts পয়েন্ট';
  }

  @override
  String get sahabaWellDone => 'চমৎকার!';

  @override
  String get sahabaNotThisTime => 'এবার হয়নি';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'উত্তর: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'আপনি কি জানতেন?';

  @override
  String get sahabaNiceTry => 'ভালো চেষ্টা! প্রতিটি দিনই নতুন সুযোগ 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'মিস হওয়া প্রশ্ন ($countটি বাকি)';
  }

  @override
  String get sahabaFinishedAll => '🎉 উপলব্ধ সবগুলো সম্পন্ন করেছেন';

  @override
  String get sahabaNewQuestionIn => 'নতুন প্রশ্ন আসবে ';

  @override
  String get sahabaAcedToday => 'আপনি আজকের চ্যালেঞ্জ জয় করেছেন!';

  @override
  String get sahabaAttemptDone => 'আজকের চেষ্টা সম্পন্ন';

  @override
  String get sahabaKeepStreakTomorrow =>
      'ধারাবাহিকতা ধরে রাখতে আগামীকাল আবার আসুন 🔥';

  @override
  String get sahabaTomorrowNewChance => 'ইনশাআল্লাহ আগামীকাল নতুন সুযোগ';

  @override
  String get sahabaTomorrowQuestionIn => 'আগামীকালের প্রশ্ন আসবে ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'মিস হওয়া প্রশ্নের উত্তর দিন ($count)';
  }

  @override
  String get sahabaYourJourney => 'আপনার যাত্রা';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'গত $days দিন • $okটি সঠিক';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 মিস হওয়া প্রশ্নসমূহ ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'যেকোনো সময় উত্তর দিয়ে অর্ধেক পয়েন্ট পান এবং পদক আনলক করুন';

  @override
  String get sahabaStartBtn => 'শুরু';

  @override
  String get sahabaShowMoreBtn => 'আরও দেখুন';

  @override
  String get sahabaMedalsTitle => '🏅 পদক ও উপহার';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 মাশাআল্লাহ, আপনি সব পদক সংগ্রহ করেছেন!';

  @override
  String get sahabaNextMedalHint => 'আরেকটি সঠিক উত্তরে পরবর্তী পদক আনলক হবে';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 এই পদক আনলক করতে আরও $countটি সঠিক উত্তর প্রয়োজন';
  }

  @override
  String get sahabaCorrectExcl => 'সঠিক!';

  @override
  String get sahabaNewMedal => 'নতুন পদক';

  @override
  String get sahabaNewRankUnlocked => 'নতুন পদমর্যাদা আনলক হয়েছে!';

  @override
  String get sahabaThanksBtn => 'ধন্যবাদ!';

  @override
  String get sahabaMedalWord => 'পদক';

  @override
  String get sahabaYouBadge => 'আপনি';

  @override
  String get sahabaStartingRank => 'প্রাথমিক পদমর্যাদা';

  @override
  String sahabaPointsToGo(String pts) {
    return 'আরও $pts পয়েন্ট বাকি';
  }

  @override
  String get sahabaGotItBadge => 'সঠিক হয়েছে';

  @override
  String get sahabaMissedBadge => 'মিস হয়েছে';

  @override
  String sahabaDiffUpToast(String level) {
    return 'কঠিনতা বেড়েছে: $level';
  }

  @override
  String get sahabaCombo5Toast => 'কম্বো! টানা ৫টি সঠিক';

  @override
  String get sahabaOnFire3Toast => 'দুর্দান্ত! টানা ৩টি সঠিক';

  @override
  String sahabaInARowToast(String count) {
    return 'টানা $countটি, অসাধারণ!';
  }

  @override
  String get sahabaLeaveTitle => 'চ্যালেঞ্জ ছেড়ে যাবেন?';

  @override
  String get sahabaLeaveDailyBody =>
      'বর্তমান প্রশ্নটি ভুল হিসেবে গণ্য হবে। বাকিগুলো আজ পরে চালিয়ে যেতে পারবেন। ঘড়ি চলতেই থাকবে।';

  @override
  String get sahabaLeaveSurvivalBody =>
      'আপনার বর্তমান রাউন্ড শেষ হবে; আপনার সেরা স্কোর ইতিমধ্যে সংরক্ষিত আছে। ঘড়ি চলতেই থাকবে।';

  @override
  String get sahabaKeepPlaying => 'খেলা চালিয়ে যান';

  @override
  String get sahabaLeaveBtn => 'ছেড়ে যান';

  @override
  String get sahabaArenaSubtitle =>
      'সময়ের চাপে সাহাবীদের সম্পর্কে আপনার জ্ঞান যাচাই করুন';

  @override
  String sahabaBestLabel(String best) {
    return 'সেরা $best';
  }

  @override
  String get sahabaSkipWord => 'এড়িয়ে যান';

  @override
  String get sahabaDaily10Title => 'দৈনিক ১০';

  @override
  String get sahabaDaily10Sub => 'সবার জন্য একই প্রশ্ন • একটি চেষ্টা';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'চালিয়ে যান • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'চ্যালেঞ্জ শুরু করুন';

  @override
  String get sahabaDaily10Rule =>
      'প্রতি প্রশ্নে ২০ সেকেন্ড। মাঝপথে ছেড়ে গেলে প্রশ্নটি ভুল বলে গণ্য হবে।';

  @override
  String get sahabaNextChallengeIn => 'পরবর্তী চ্যালেঞ্জ ';

  @override
  String get sahabaCopyChallengeFriends =>
      'ফলাফল কপি করে বন্ধুদের চ্যালেঞ্জ দিন';

  @override
  String get sahabaSurvivalTitle => 'সার্ভাইভাল';

  @override
  String get sahabaSurvivalDesc =>
      '৩টি প্রাণ এবং ক্রমশ কঠিন প্রশ্ন: সহজ, মাঝারি, তারপর কঠিন। আপনি কতদূর যেতে পারবেন?';

  @override
  String get sahabaStartSurvivalBtn => 'সার্ভাইভাল শুরু করুন';

  @override
  String get sahabaDailyQuestsTitle => 'দৈনিক মিশন';

  @override
  String get sahabaDailyQuestsSub => 'সিন্দুক খুলতে সবগুলো সম্পন্ন করুন';

  @override
  String get sahabaQuestAnswerToday => 'আজকের প্রশ্নের উত্তর দিন';

  @override
  String get sahabaQuestFinishDaily10 => 'দৈনিক ১০ শেষ করুন';

  @override
  String get sahabaQuest5InRow => 'টানা ৫টি সঠিক উত্তর';

  @override
  String get sahabaChestStreak => '🔥 সিন্দুকের ধারাবাহিকতা';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/৭ • ৭ম দিনে বড় সিন্দুক';
  }

  @override
  String get sahabaChestOpenedToday => 'আজ সিন্দুক খোলা হয়েছে';

  @override
  String get sahabaOpenChestBtn => 'সিন্দুক খুলুন (বিনামূল্যে লাইফলাইন)';

  @override
  String get sahabaFinishQuestsChest => 'সিন্দুক খুলতে মিশনগুলো সম্পন্ন করুন';

  @override
  String get sahabaGetReady => 'প্রস্তুত হোন…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec সে.';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return '$total-এর মধ্যে $num নং প্রশ্ন';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'প্রশ্ন $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'সময় শেষ!';

  @override
  String get sahabaWrongAnswer => 'ভুল উত্তর';

  @override
  String get sahabaResultsBtn => 'ফলাফল';

  @override
  String get sahabaGradePerfect => 'নিখুঁত!';

  @override
  String get sahabaGradeExcellent => 'চমৎকার!';

  @override
  String get sahabaGradeGood => 'ভালো করেছেন';

  @override
  String get sahabaGradeTomorrow => 'আগামীকাল আরও ভালো হবে';

  @override
  String get sahabaGradeNewRecord => 'নতুন রেকর্ড!';

  @override
  String get sahabaGradeChampion => 'সীরাত চ্যাম্পিয়ন';

  @override
  String get sahabaGradeWarrior => 'সাহসী যোদ্ধা';

  @override
  String get sahabaGradeGoodStart => 'ভালো শুরু';

  @override
  String get sahabaDaily10ResultTitle => 'দৈনিক ১০ ফলাফল';

  @override
  String get sahabaSurvivalOverTitle => 'সার্ভাইভাল রাউন্ড শেষ';

  @override
  String get sahabaPersonalBestBadge => 'ব্যক্তিগত সেরা';

  @override
  String get sahabaCombo5TodayBadge => 'আজকের কম্বো ×৫';

  @override
  String get sahabaStatCorrect => 'সঠিক';

  @override
  String get sahabaStatWrong => 'ভুল';

  @override
  String get sahabaStatYourBest => 'আপনার সেরা';

  @override
  String get sahabaStatTopStage => 'সর্বোচ্চ স্তর';

  @override
  String get sahabaPlayAgainBtn => 'আবার খেলুন';

  @override
  String get sahabaBackToArena => 'অ্যারেনায় ফিরে যান';

  @override
  String get sahabaGrandChest => 'মহাসিন্দুক!';

  @override
  String get sahabaChestOpened => 'সিন্দুক খোলা হয়েছে!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 সিন্দুকের ধারাবাহিকতা: $days দিন';
  }

  @override
  String get sahabaAwesomeBtn => 'দারুণ!';

  @override
  String get lifeUndoAction => 'পূর্বাবস্থায় ফিরুন';

  @override
  String get lifeRamadanTitle => 'রমজানের নিয়তসমূহ';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 মাশাআল্লাহ! আপনি আজকের নিয়তগুলো পূর্ণ করেছেন';

  @override
  String get lifeIntentionRemoved => 'নিয়ত মুছে ফেলা হয়েছে';

  @override
  String get lifeSealTitle => 'আপনার নিয়তগুলো সিলমোহর করুন 🔒';

  @override
  String get lifeSealBody =>
      'সিলমোহর করা নিয়তগুলো ১ রমজান পর্যন্ত লুকানো ও তালাবদ্ধ থাকবে, তারপর খুলবে যাতে আপনি প্রতিদিন অনুসরণ করতে পারেন। সিলমোহর করার পরও নতুন নিয়ত যোগ করা যাবে।';

  @override
  String get lifeNotYetBtn => 'এখনো নয়';

  @override
  String get lifeSealBtn => 'সিলমোহর করুন';

  @override
  String get lifeNextRamadanTitle => 'আগামী রমজান 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'আপনার ফলাফল ($pct%) ইতিহাসে সংরক্ষিত থাকবে। অসমাপ্ত $countটি নিয়ত কি পরবর্তী রমজানে নিয়ে যাবেন?';
  }

  @override
  String get lifeStartFreshBtn => 'নতুন করে শুরু';

  @override
  String get lifeCarryOverBtn => 'নিয়ে যান';

  @override
  String get lifeNewIntention => 'নতুন নিয়ত';

  @override
  String get lifeEditIntention => 'নিয়ত সম্পাদনা';

  @override
  String get lifeIntentionHint => 'যেমন: দুইবার কুরআন খতম করা';

  @override
  String get lifeTrackDailyTitle => 'রমজানের প্রতিদিন এটি অনুসরণ করুন';

  @override
  String get lifeTrackDailySub => '৩০টি ঘর, প্রতিদিন একটিতে টিক দিন';

  @override
  String get lifeOneTimeGoalSub => 'একবারের লক্ষ্য';

  @override
  String get lifeQuickIdeas => 'দ্রুত ধারণা';

  @override
  String get lifeWriteFirstIntention =>
      'আপনার প্রথম নিয়ত লিখুন।\nপ্রতিটিই আপনি অনুসরণ ও সম্পাদনা করতে পারবেন।';

  @override
  String get lifeAddOneTap => 'এক ট্যাপে যোগ করুন';

  @override
  String lifeUntilRamadan(String year) {
    return 'রমজান $year হিজরি পর্যন্ত বাকি';
  }

  @override
  String get lifeDaysWord => 'দিন';

  @override
  String get lifePrepareRamadanSub =>
      'এখন থেকেই প্রস্তুতি নিন; যে রমজানের পরিকল্পনা করে, সে পরিচ্ছন্ন হৃদয় ও স্পষ্ট নিয়ত নিয়ে রমজানকে বরণ করে।';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $countটি সিলমোহরকৃত নিয়ত ১ রমজানের অপেক্ষায়';
  }

  @override
  String get lifeSealWrittenBtn => 'লিখিত নিয়তগুলো সিলমোহর করুন';

  @override
  String get lifeRamadanKareem => 'রমজান কারীম 🌙';

  @override
  String lifeDayOf30(String day) {
    return '৩০ দিনের মধ্যে $dayতম দিন';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 শেষ দশক: চেষ্টা করুন এবং এর বিজোড় রাতগুলোতে লাইলাতুল কদর অন্বেষণ করুন।';

  @override
  String get lifeSmallDeedToday => 'আজকের ছোট নেক আমল';

  @override
  String get lifeEidMubarakHeading => '🌙 ঈদ মোবারক। কেমন কাটল আপনার রমজান?';

  @override
  String get lifeAfterMsgGreat =>
      'মাশাআল্লাহ! একটি ফলপ্রসূ রমজান। আল্লাহ এর পরও আপনাকে অবিচল রাখুন।';

  @override
  String get lifeAfterMsgGood =>
      'ভালো পদক্ষেপ। যা বাদ পড়েছে তা ধারাবাহিকতার মাধ্যমে পুষিয়ে নেওয়া যাবে।';

  @override
  String get lifeAfterMsgGentle =>
      'মন খারাপ করবেন না; আল্লাহ ছোট অথচ নিয়মিত আমল ভালোবাসেন। আগামী রমজানে আবার শুরু করুন।';

  @override
  String get lifeWriteNextRamadan => 'আগামী রমজানের জন্য লিখুন';

  @override
  String get lifeNoIntentionsThisYear =>
      'এই বছর কোনো নিয়ত ছিল না। আগামী রমজানের জন্য এখনই শুরু করুন।';

  @override
  String get lifePastRamadans => 'আপনার বিগত রমজানসমূহ';

  @override
  String lifeIntentionsCount(String count) {
    return '$countটি নিয়ত';
  }

  @override
  String get lifeSealedIntention => 'সিলমোহরকৃত নিয়ত';

  @override
  String get lifeDailyFreq => 'দৈনিক';

  @override
  String get lifeOnceFreq => 'একবার';

  @override
  String get lifeYourAgeTitle => 'আপনার বয়সে';

  @override
  String lifeGoalAtAge(String age) {
    return '$age বছর বয়সে আমার লক্ষ্য';
  }

  @override
  String get lifeGoalYearHint => 'এই বছর আপনি কী অর্জন করতে চান?';

  @override
  String get lifeChangeBirthDate => 'জন্মতারিখ পরিবর্তন করুন';

  @override
  String get lifeGridTitle => 'আপনার জীবনের ছক';

  @override
  String get lifeGridSub =>
      'প্রতিটি বৃত্ত একটি বছর। সোনালি বিন্দুযুক্ত বছরগুলোতে গল্প রয়েছে। যেকোনো বছরে ট্যাপ করুন।';

  @override
  String get lifeDuaFortyTitle => 'চল্লিশ বছরে পদার্পণের দোয়া';

  @override
  String get lifeHadithLifespan =>
      '“আমার উম্মতের আয়ুষ্কাল ষাট থেকে সত্তরের মাঝে, খুব কম মানুষই তা অতিক্রম করে।” — তিরমিযী';

  @override
  String get lifeAgesApproxNote =>
      'বয়সগুলো আনুমানিক; কিছু ক্ষেত্রে ঐতিহাসিকদের মধ্যে মতভেদ রয়েছে।';

  @override
  String get lifeAgeIntro => 'আপনার বয়সে সাহাবী ও আলেমরা কী করেছিলেন তা জানুন';

  @override
  String get lifePickBirthDate => 'আপনার জন্মতারিখ বেছে নিন';

  @override
  String get lifeChirp1 =>
      'প্রতিটি দিনই একটি সুযোগ। নিজেকে জিজ্ঞাসা করুন: এটি দিয়ে আমি কী করলাম?';

  @override
  String get lifeChirp2 =>
      'সাহাবীরাও আপনার মতোই মানুষ ছিলেন; তাঁরা কেবল তাড়াতাড়ি শুরু করেছিলেন।';

  @override
  String get lifeChirp3 => 'বার্ধক্যের আগে আপনার যৌবনকে কাজে লাগান।';

  @override
  String get lifeHappyBirthday => '🎂 শুভ জন্মদিন! নতুন বছর, নতুন লক্ষ্য';

  @override
  String get lifeYouAreLabel => 'আপনার বয়স';

  @override
  String get lifeYearsUnit => 'বছর';

  @override
  String get lifeDaysLived => 'দিন বেঁচে আছেন';

  @override
  String get lifePrayersPassed => 'ওয়াক্ত নামাজ পেরিয়েছে';

  @override
  String get lifeRamadansPassed => 'রমজান';

  @override
  String lifeDaysToBirthday(String days) {
    return 'আপনার জন্মদিনের $days দিন বাকি';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'দিনের আদর্শ · বয়স $age';
  }

  @override
  String get lifeSavedFilter => 'সংরক্ষিত';

  @override
  String get lifeSavedStoriesTitle => '⭐ আপনার সংরক্ষিত গল্পসমূহ';

  @override
  String lifeAtAgeHeading(String age) {
    return '$age বছর বয়সে';
  }

  @override
  String get lifeYourAgeTag => ' (আপনি)';

  @override
  String get lifeNothingSavedYet =>
      'এখনো কিছু সংরক্ষিত নেই। যেকোনো গল্পে ⭐ ট্যাপ করুন।';

  @override
  String get lifeNoStoryAtAge =>
      'এই বয়সে কোনো লিপিবদ্ধ গল্প নেই, তবে সবচেয়ে কাছাকাছিগুলো নিচে দেওয়া হলো:';

  @override
  String lifeAgeTagShort(String age) {
    return 'বয়স $age';
  }

  @override
  String get lifeWhatLiesAhead => 'সামনে কী অপেক্ষা করছে';

  @override
  String get lifeGoalThisYear => 'এই বছরের জন্য আমার লক্ষ্য';

  @override
  String get lifeWriteOneGoalHint =>
      'এই বয়সে আপনি অঙ্গীকারবদ্ধ এমন একটি লক্ষ্য লিখুন';

  @override
  String get lifeGoalYearPassed =>
      'এক বছর পেরিয়ে গেছে। আপনি কি পেরেছেন? নতুন লক্ষ্য লিখতে ট্যাপ করুন';

  @override
  String get lifeDuaJarTitle => 'দোয়ার পাত্র';

  @override
  String get lifeJarFullSnack =>
      '🫙 আজকের জন্য আপনার পাত্র পূর্ণ। আল্লাহ কবুল করুন';

  @override
  String get lifeWhoPrayFor => 'আপনি কার জন্য দোয়া করতে চান?';

  @override
  String get lifeNameOrDescHint => 'নাম বা পরিচয়';

  @override
  String get lifeAddToJarBtn => 'পাত্রে যোগ করুন';

  @override
  String get lifeRemovedFromJar => 'পাত্র থেকে সরানো হয়েছে';

  @override
  String get lifeAddSomeoneBtn => 'কাউকে যোগ করুন';

  @override
  String get lifeJarEmptyTitle => 'আপনার পাত্র খালি';

  @override
  String lifePrayedForCount(String done, String total) {
    return '$total জনের মধ্যে $done জনের জন্য দোয়া করেছেন';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'সর্বোচ্চ ধারাবাহিকতা: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'সবার জন্য দোয়া করেছি 🤲';

  @override
  String get lifeTodayJarComplete => '✨ আজকের পাত্র সম্পন্ন';

  @override
  String get lifeSuggestedDuaTap =>
      'প্রস্তাবিত দোয়া · অন্যটির জন্য ট্যাপ করুন';

  @override
  String get lifeJarEmptyBody =>
      'আপনার প্রিয় মানুষদের যোগ করুন এবং প্রতিদিন ফিরে এসে তাদের জন্য দোয়া করুন। কোনো মুসলিম তার ভাইয়ের অনুপস্থিতিতে দোয়া করলে তা কবুল হয় এবং ফেরেশতা বলেন: “আমীন, আর তোমার জন্যও অনুরূপ।”';

  @override
  String lifePrayedTimes(String count) {
    return '$count বার দোয়া করা হয়েছে';
  }

  @override
  String get lifeBlessingsTitle => 'প্রতিদিনের নিয়ামত';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 আলহামদুলিল্লাহ, আজকের ৩টি নিয়ামত সম্পন্ন';

  @override
  String get lifeNoOldBlessings =>
      'এখনো কোনো পুরনো নিয়ামত নেই। স্মৃতির জন্য আগামীকাল ফিরে আসুন।';

  @override
  String get lifeStageSeed => 'কৃতজ্ঞতার বীজ';

  @override
  String get lifeStageSprout => 'কৃতজ্ঞতার অঙ্কুর';

  @override
  String get lifeStageTree => 'কৃতজ্ঞতার বৃক্ষ';

  @override
  String get lifeStagePalm => 'কৃতজ্ঞতার খেজুর গাছ';

  @override
  String lifeBlessingsCounted(String count) {
    return '$countটি নিয়ামত গণনা করা হয়েছে';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'আজকের নিয়ামত ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '“যদি তোমরা আল্লাহর নিয়ামত গণনা করতে চাও, তবে তা গুনে শেষ করতে পারবে না।” (১৬:১৮)\nআমাদের ওপর আল্লাহর নিয়ামত অগণিত; আমরা কেবল হৃদয়কে স্মরণ করিয়ে দিতে ও তাঁর অনুগ্রহ অনুভব করতে প্রতিদিন তিনটিতে থামি।';

  @override
  String get lifeAlhamdulillahForHint => 'আলহামদুলিল্লাহ, কারণ…';

  @override
  String get lifeBlessingsDoneBanner =>
      'আলহামদুলিল্লাহ, আপনি আজ ৩টি নিয়ামত লিখেছেন — আর আল্লাহর নিয়ামতের কোনো শেষ নেই। আগামীকাল আবার কৃতজ্ঞ হৃদয় নিয়ে দেখা হবে।';

  @override
  String get lifeRemindOldBlessing =>
      '💌 আমাকে একটি পুরনো নিয়ামত মনে করিয়ে দিন';

  @override
  String get lifePreviousDays => 'বিগত দিনসমূহ';

  @override
  String get ghazawatTitle => 'রাসূল ﷺ-এর গাযওয়াহসমূহ';

  @override
  String get ghazawatExperimentalBadge => 'পরীক্ষামূলক';

  @override
  String get ghazawatSoonBadge => 'শীঘ্রই আসছে';

  @override
  String get ghazawatIntroBanner =>
      'পরীক্ষামূলক: অ্যানিমেটেড দৃশ্য যা মানচিত্রে প্রতিটি গাযওয়াহ উপস্থাপন করে। এটি একটি কাল্পনিক সিমুলেশন — রাসূল ﷺ, সাহাবীগণ এবং ফেরেশতাদের কখনোই চিত্রিত করা হয়নি।';

  @override
  String get ghazwaBadrName => 'বদরের যুদ্ধ';

  @override
  String get ghazwaUhudName => 'উহুদের যুদ্ধ';

  @override
  String get ghazwaKhandaqName => 'খন্দকের যুদ্ধ';

  @override
  String get ghazwaFathName => 'মক্কা বিজয়';

  @override
  String get ghazwaHunaynName => 'হুনাইনের যুদ্ধ';

  @override
  String get ghazwaMuslimsSide => 'মুসলিম বাহিনী';

  @override
  String get ghazwaQurayshSide => 'কুরাইশ';

  @override
  String get ghazwaConfederatesSide => 'সম্মিলিত বাহিনী (আহযাব)';

  @override
  String get ghazwaIdolsSide => 'মূর্তি';

  @override
  String get ghazwaMartyrsLabel => 'শহীদ';

  @override
  String get ghazwaSlainLabel => 'নিহত';

  @override
  String get ghazwaCaptivesLabel => 'বন্দি';

  @override
  String get ghazwaSlainKhandama => 'খান্দামায় নিহত';

  @override
  String ghazwaSceneNum(String num) {
    return 'দৃশ্য $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'একটি কাল্পনিক সিমুলেশন — রাসূল ﷺ, সাহাবীগণ এবং ফেরেশতাদের কখনোই চিত্রিত করা হয়নি: সৈন্যরা বিন্দু, আলো একটি প্রতীক।';

  @override
  String get ghazwaDisclaimer2 =>
      'একটি কাল্পনিক সিমুলেশন — রাসূল ﷺ, সাহাবীগণ এবং ফেরেশতাদের কখনোই চিত্রিত করা হয়নি: সৈন্যরা বিন্দু (প্রতিটি বিন্দু = দুজন যোদ্ধা), আলো একটি প্রতীক।';

  @override
  String get ghazwaBadrEndTitle => '১৭ রমজানের বিজয়';

  @override
  String get ghazwaBadrEndNote =>
      'উবাইদা ইবনে হারিস (রা.) চৌদ্দজন শহীদের অন্তর্ভুক্ত: তিনি যুদ্ধের পর ক্ষতের কারণে শাহাদাত বরণ করেন।';

  @override
  String get ghazwaUhudEndTitle => 'অবিস্মরণীয় এক শিক্ষা';

  @override
  String get ghazwaUhudArchersStat => 'তীরন্দাজ অবস্থান ছেড়েছিলেন';

  @override
  String get ghazwaUhudEndNote =>
      'নির্দেশ মেনে চলা বিজয় এনে দেয়; তা ত্যাগ করা — এমনকি গনিমতের জন্য হলেও — পরিস্থিতি পাল্টে দেয়। উহুদ ধৈর্য ও নিষ্ঠার চিরন্তন শিক্ষা হয়ে আছে।';

  @override
  String get ghazwaKhandaqEndTitle => 'ধৈর্য ও কৌশলের বিজয়';

  @override
  String get ghazwaKhandaqSiegeStat => 'রাতের অবরোধ';

  @override
  String get ghazwaKhandaqEndNote =>
      'তাঁদের খনন করা পরিখা, অবিচল ধৈর্য, জোট ভেঙে দেওয়া কৌশল এবং অবরোধের অবসান ঘটানো প্রবল ঝড়।';

  @override
  String get ghazwaFathEndTitle => 'সর্বশ্রেষ্ঠ বিজয়';

  @override
  String get ghazwaFathIdolsStat => 'মূর্তি অপসারণ করা হয়';

  @override
  String get ghazwaFathDaysStat => 'দিন মক্কায় অবস্থান';

  @override
  String get ghazwaFathEndNote =>
      'প্রায় বিনা যুদ্ধেই তাঁরা মক্কায় প্রবেশ করলেন — আর তিনি মক্কাবাসীকে বললেন: “যাও — তোমরা সবাই মুক্ত।”';

  @override
  String get weeklyShareTooltip => 'ছবি হিসেবে শেয়ার করুন';

  @override
  String get weeklyEmptyPrompt =>
      'এই সপ্তাহে এখনো কোনো নামাজ রেকর্ড করা হয়নি। হোমের বাগান থেকে শুরু করুন 🌱';

  @override
  String get weeklyShareTreeBtn => 'আপনার সাপ্তাহিক গাছ শেয়ার করুন';

  @override
  String get weeklyFridayNote =>
      'প্রতি শুক্রবার সন্ধ্যায় আপনি আপনার সাপ্তাহিক সারসংক্ষেপের নোটিফিকেশন পাবেন।';

  @override
  String get ornamentScreenTitle => 'মাসের নকশা';

  @override
  String ornamentShareHeader(String month, String year) {
    return '$month $year হিজরির নকশা';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'এই মাসে আপনি $possible ওয়াক্তের মধ্যে $prayed ওয়াক্ত নামাজ আলোকিত করেছেন';
  }

  @override
  String get ornamentDesc =>
      'প্রতিটি বলয় একটি নামাজ, প্রতিটি পাপড়ি একটি দিন। যত বেশি আদায় করবেন, এটি তত উজ্জ্বল হবে — আর প্রতি মাসে এর রূপ ভিন্ন হয়। শেয়ার করুন বা ফোনের ওয়ালপেপার হিসেবে সংরক্ষণ করুন।';

  @override
  String get ornamentShareSaveBtn => 'ছবি হিসেবে শেয়ার / সংরক্ষণ করুন';

  @override
  String get hijriEraSuffix => 'হিজরি';
}
