// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'बुशरा';

  @override
  String get onboarding1Title => 'बुशरा... अच्छाई के मार्ग पर आपका साथी';

  @override
  String get onboarding1Desc =>
      'सरल कदमों के साथ अपने दिन को अल्लाह के करीब लाएं।';

  @override
  String get onboarding2Title =>
      'आपकी इबादत के लिए जो कुछ भी चाहिए, एक ही स्थान पर';

  @override
  String get onboarding2Desc =>
      'कुरान, प्रार्थना का समय, अज़कार, क़िबला, और दुआएं।';

  @override
  String get onboarding3Title => 'हर दिन एक छोटा कदम... बड़ा प्रभाव डालता है';

  @override
  String get onboarding3Desc => 'अपनी आस्था की आदतें बनाएं।';

  @override
  String get startJourney => 'अपनी यात्रा शुरू करें';

  @override
  String get next => 'अगला';

  @override
  String get skip => 'छोड़ें';

  @override
  String get navHome => 'होम';

  @override
  String get navQuran => 'कुरान';

  @override
  String get navAzkar => 'अज़कार';

  @override
  String get navQibla => 'किबला';

  @override
  String get navRadio => 'रेडियो';

  @override
  String get navMore => 'अधिक';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return '$prayerName तक';
  }

  @override
  String get greeting => 'अस्सलामु अलैकुम👋';

  @override
  String get surahs => 'सूरह';

  @override
  String get juzs => 'पारे';

  @override
  String get prayerSettingsTitle => 'प्रार्थना और अज़ान सेटिंग्स';

  @override
  String get prePrayerAlertTitle => 'प्रार्थना से पहले अलर्ट';

  @override
  String minutesBeforeAdhan(int minutes) {
    return 'अज़ान से $minutes मिनट पहले';
  }

  @override
  String get enablePrayerAlertsTitle => 'प्रार्थना अलर्ट सक्षम करें';

  @override
  String get fajr => 'फ़ज्र';

  @override
  String get dhuhr => 'ज़ुहर';

  @override
  String get asr => 'अस्र';

  @override
  String get maghrib => 'मग़रिब';

  @override
  String get isha => 'ईशा';

  @override
  String get ayahOfTheDay => 'आज की आयत';

  @override
  String get listen => 'सुनें';

  @override
  String get tafseer => 'तफ़सीर';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • आयत $verseNumber';
  }

  @override
  String get dailyWird => 'अपना दैनिक विर्द पूरा करें';

  @override
  String get morningAzkar => 'सुबह के अज़कार';

  @override
  String get eveningAzkar => 'शाम के अज़कार';

  @override
  String get continueReading => 'जारी रखें';

  @override
  String get morningAzkarNotificationTitle => 'सुबह के अज़कार 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'अपने दिन की शुरुआत अल्लाह के ज़िक्र से करें';

  @override
  String get eveningAzkarNotificationTitle => 'शाम के अज़कार 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'अपने दिन का अंत अल्लाह के ज़िक्र से करें';

  @override
  String get quickAccess => 'त्वरित पहुँच';

  @override
  String get qibla => 'किबला';

  @override
  String get recitation => 'तिलावत';

  @override
  String get quran => 'क़ुरान';

  @override
  String get quranRadio => 'क़ुरान रेडियो';

  @override
  String get azkar => 'अज़कार';

  @override
  String get continueReadingCardTitle => 'पढ़ना जारी रखें';

  @override
  String surahName(String surahName) {
    return 'सूरह $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'आयत $number';
  }

  @override
  String get selectedRecitationTitle => 'चयनित कुरान पाठ';

  @override
  String get live => 'लाइव';

  @override
  String get quranScreenTitle => 'पवित्र कुरान';

  @override
  String get startQuranJourney => 'कुरान के साथ अपनी यात्रा शुरू करें';

  @override
  String get openSurahAndRead => 'एक सूरह खोलें और पढ़ना शुरू करें';

  @override
  String get browseSurahs => 'सूरह ब्राउज़ करें';

  @override
  String get searchSurah => 'सूरह खोजें...';

  @override
  String get tabSurahs => 'सूरह';

  @override
  String get tabJuzs => 'पारे';

  @override
  String get tabHizbs => 'हिज्ब';

  @override
  String get meccan => 'मक्की';

  @override
  String get medinan => 'मदनी';

  @override
  String ayahsCount(Object count) {
    return '$count आयतें';
  }

  @override
  String get tafsirOption => 'तफ़्सीर';

  @override
  String get recitationOption => 'तिलावत';

  @override
  String get downloadOption => 'डाउनलोड';

  @override
  String get shareOption => 'साझा करें';

  @override
  String get infoOption => 'जानकारी';

  @override
  String get copyOption => 'कॉपी';

  @override
  String get copiedSuccessfully => 'आयत क्लिपबोर्ड पर कॉपी हो गई';

  @override
  String get azkarScreenTitle => 'अज़कार';

  @override
  String get azkarScreenSubtitle => 'अल्लाह के क़रीब… हर पल';

  @override
  String get azkarCategoryMorning => 'सुबह के अज़कार';

  @override
  String get azkarCategoryMorningSub => 'सुबह के ज़िक्र';

  @override
  String get azkarCategoryEvening => 'शाम के अज़कार';

  @override
  String get azkarCategoryEveningSub => 'शाम के ज़िक्र';

  @override
  String get azkarCategoryPrayer => 'नमाज़ के बाद';

  @override
  String get azkarCategoryPrayerSub => 'नमाज़ के बाद के ज़िक्र';

  @override
  String get azkarCategorySleep => 'सोने के अज़कार';

  @override
  String get azkarCategorySleepSub => 'सोने से पहले के ज़िक्र';

  @override
  String get azkarCategoryProtection => 'सुरक्षा के अज़कार';

  @override
  String get azkarCategoryProtectionSub => 'सुरक्षा और सुकून के लिए';

  @override
  String get azkarCategoryDaily => 'दैनिक अज़कार';

  @override
  String get azkarCategoryDailySub => 'दिनभर के लिए विभिन्न ज़िक्र';

  @override
  String get azkarAllCategories => 'सभी श्रेणियाँ';

  @override
  String get quranMessageNotificationTitle => 'कुरान से संदेश 🌿';

  @override
  String get saveBookmark => 'बुकमार्क सहेजें';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'सूरह $surahName आयत $ayahNumber पर बुकमार्क सहेजा गया';
  }

  @override
  String get qiblaDirection => 'किबला की दिशा';

  @override
  String get qiblaAccurate => 'किबला सटीक है';

  @override
  String get youAreFacingQibla => 'अब आपका मुख किबला की ओर है';

  @override
  String get qiblaCalibration => 'किबला कैलिब्रेशन';

  @override
  String get qiblaCalibrationDesc =>
      'कंपास को कैलिब्रेट करने के लिए कृपया अपने फोन को 8 की आकृति में धीरे-धीरे घुमाएं।';

  @override
  String get findingLocation => 'स्थान खोजा जा रहा है...';

  @override
  String get locationPermissionError =>
      'स्थान तक पहुंचने में असमर्थ। कृपया GPS चालू करें।';

  @override
  String get locationPermissionTitle => 'लोकेशन एक्सेस की अनुमति दें';

  @override
  String get locationPermissionDesc =>
      'आपकी मौजूदा स्थिति से क़िब्ला की सही दिशा निकालने के लिए हमें आपकी लोकेशन चाहिए।';

  @override
  String get preciseQibla => 'सटीक क़िबला';

  @override
  String get exactLocation => 'आपका सटीक स्थान';

  @override
  String get alwaysUpToDate => 'हमेशा अपडेट';

  @override
  String get allowLocationBtn => 'अनुमति दें';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get startupLocationTitle => 'लोकेशन एक्सेस';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'सटीक नमाज़ के समय और क़िब्ला दिशा के लिए हमें आपकी लोकेशन चाहिए।\n\nअनुमति न देने पर हम आपकी आख़िरी सहेजी गई लोकेशन इस्तेमाल करेंगे: $locationName।';
  }

  @override
  String get startupLocationDescDefault =>
      'सटीक नमाज़ के समय और क़िब्ला दिशा के लिए हमें आपकी लोकेशन चाहिए।\n\nअनुमति न देने पर हम डिफ़ॉल्ट लोकेशन इस्तेमाल करेंगे: मक्का, सऊदी अरब।';

  @override
  String get moreScreenTitle => 'अधिक';

  @override
  String get generalSettings => 'सामान्य';

  @override
  String get appearance => 'दिखावट';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get appLanguage => 'ऐप की भाषा';

  @override
  String get alertsSettings => 'अलर्ट';

  @override
  String get notifications => 'सूचनाएं';

  @override
  String get adhanAndReminders => 'अज़ान और रिमाइंडर';

  @override
  String get dataAndStorage => 'डेटा और स्टोरेज';

  @override
  String get storage => 'स्टोरेज';

  @override
  String get storageDesc => 'डाउनलोड किए गए सूरह प्रबंधित करें';

  @override
  String get infoAndSupport => 'जानकारी और समर्थन';

  @override
  String get privacyAndPermissions => 'गोपनीयता और अनुमतियाँ';

  @override
  String get aboutBoshra => 'बुशरा के बारे में';

  @override
  String get downloadedOption => 'डाउनलोड किया गया';

  @override
  String get totalUsed => 'कुल उपयोग';

  @override
  String get systemApp => 'सिस्टम (ऐप)';

  @override
  String get downloadedSurahs => 'डाउनलोड किए गए सूरह';

  @override
  String get cache => 'कैश';

  @override
  String get manageDownloads => 'डाउनलोड प्रबंधित करें';

  @override
  String get clearCache => 'कैश साफ़ करें';

  @override
  String get clearAllDownloads => 'सभी डाउनलोड साफ़ करें';

  @override
  String get clearWarning => 'इससे सभी डाउनलोड की गई सामग्री हट जाएगी।';

  @override
  String get notEnoughSpace => 'पर्याप्त जगह नहीं है (3GB सीमा)।';

  @override
  String get clearCacheWarning =>
      'क्या आपको यकीन है? अस्थायी डेटा साफ़ हो जाएगा।';

  @override
  String get clearAllData => 'सभी डेटा साफ़ करें';

  @override
  String get clearDataWarning =>
      'क्या आपको यकीन है? ऐप प्रारंभिक स्थिति में वापस आ जाएगा।';

  @override
  String get yesClear => 'हाँ, साफ़ करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get yourPrivacyMatters => 'आपकी गोपनीयता हमारे लिए महत्वपूर्ण है।';

  @override
  String get privacyRequestsDesc =>
      'Boshra केवल उन्हीं अनुमतियों का अनुरोध करता है जो इसकी सुविधाएँ प्रदान करने के लिए आवश्यक हैं।';

  @override
  String get permissions => 'अनुमतियाँ';

  @override
  String get locationPermDesc =>
      'सटीक नमाज़ के समय निर्धारित करने और आपके स्थान के आधार पर क़िबला दिशा पहचानने के लिए उपयोग किया जाता है।';

  @override
  String get statusAllowed => 'अनुमति दी गई';

  @override
  String get statusDenied => 'अस्वीकृत';

  @override
  String get notificationsPermDesc =>
      'नमाज़ के समय, अज़ान अलर्ट और अज़कार रिमाइंडर भेजने के लिए उपयोग की जाती हैं।';

  @override
  String get yourData => 'आपका डेटा';

  @override
  String get yourDataDesc1 =>
      'Boshra के लिए किसी खाते या साइन-इन की आवश्यकता नहीं है।';

  @override
  String get yourDataDesc2 =>
      'आपकी पसंद, डाउनलोड की गई सामग्री और स्थानीय सेटिंग्स ऐप की सुविधाएँ प्रदान करने के लिए आपके डिवाइस पर स्थानीय रूप से संग्रहीत की जा सकती हैं।';

  @override
  String get privacy => 'गोपनीयता';

  @override
  String get privacyPolicyDesc =>
      'जानें कि Boshra जानकारी को कैसे एकत्र, उपयोग, संग्रहीत और सुरक्षित करता है।';

  @override
  String get termsAndConditions => 'नियम और शर्तें';

  @override
  String get termsDesc => 'Boshra के उपयोग से संबंधित नियम और शर्तें पढ़ें।';

  @override
  String get dataAndPrivacy => 'डेटा और गोपनीयता';

  @override
  String get dataPrivacyDesc =>
      'Boshra द्वारा संसाधित किए जाने वाले डेटा और आपके गोपनीयता विकल्पों के बारे में जानें।';

  @override
  String get permissionManagement => 'अनुमतियों का प्रबंधन';

  @override
  String get manageLocationPerm => 'स्थान अनुमति प्रबंधित करें';

  @override
  String get manageLocationDesc =>
      'स्थान तक पहुँच बदलने के लिए डिवाइस की सेटिंग्स खोलें।';

  @override
  String get manageNotificationsPerm => 'सूचना अनुमति प्रबंधित करें';

  @override
  String get manageNotificationsDesc =>
      'सूचनाओं तक पहुँच बदलने के लिए डिवाइस की सेटिंग्स खोलें।';

  @override
  String get localData => 'स्थानीय डेटा';

  @override
  String get clearLocalDataDesc =>
      'इस डिवाइस पर संग्रहीत Boshra का स्थानीय डेटा हटाएँ।';

  @override
  String get clearDownloadsDesc =>
      'डाउनलोड की गई क़ुरआन की तिलावत और अन्य ऑफ़लाइन सामग्री हटाएँ।';

  @override
  String get privacyNote => 'गोपनीयता नोट';

  @override
  String get privacyNoteDesc =>
      'Boshra स्थान की जानकारी का उपयोग केवल उन सुविधाओं के लिए करता है जिन्हें इसकी आवश्यकता होती है, जैसे नमाज़ के समय और क़िबला दिशा।';

  @override
  String get boshraTagline => 'क़ुरआन, नमाज़ और ज़िक्र के लिए आपका दैनिक साथी।';

  @override
  String get boshraAboutDesc =>
      'Boshra एक इस्लामिक ऐप है जिसे दैनिक इबादत को अधिक सरल, शांत और सुलभ बनाने के लिए डिज़ाइन किया गया है।';

  @override
  String get whatYouCanDo => 'Boshra के साथ आप क्या कर सकते हैं?';

  @override
  String get quranDesc => 'एक साफ़ और आरामदायक अनुभव के साथ क़ुरआन पढ़ें।';

  @override
  String get quranRecitation => 'क़ुरआन की तिलावत';

  @override
  String get quranRecitationDesc => 'अपने पसंदीदा क़ारी की तिलावत सुनें।';

  @override
  String get azkarDesc =>
      'अपने दैनिक अज़कार को व्यवस्थित और आसानी से जारी रखें।';

  @override
  String get prayerTimesDesc =>
      'अपने स्थान के आधार पर सटीक नमाज़ के समय प्राप्त करें।';

  @override
  String get qiblaDesc =>
      'अपने डिवाइस के स्थान और कम्पास का उपयोग करके काबा की दिशा खोजें।';

  @override
  String get reminders => 'रिमाइंडर';

  @override
  String get remindersDesc =>
      'दिनभर अपनी इबादत से जुड़े रहने के लिए समय पर रिमाइंडर प्राप्त करें।';

  @override
  String get appInfo => 'ऐप की जानकारी';

  @override
  String get version => 'वर्ज़न';

  @override
  String get buildNumber => 'बिल्ड';

  @override
  String get moreOptions => 'अधिक';

  @override
  String get rateBoshra => 'Boshra को रेट करें';

  @override
  String get rateBoshraDesc => 'अपनी समीक्षा देकर Boshra का समर्थन करें।';

  @override
  String get shareBoshra => 'Boshra साझा करें';

  @override
  String get shareBoshraDesc => 'Boshra को परिवार और दोस्तों के साथ साझा करें।';

  @override
  String get contactUs => 'हमसे संपर्क करें';

  @override
  String get contactUsDesc => 'Mahmoud Ashraf से संपर्क करें।';

  @override
  String get openSourceLicenses => 'ओपन-सोर्स लाइसेंस';

  @override
  String get openSourceDesc =>
      'Boshra में उपयोग किए गए तृतीय-पक्ष ओपन-सोर्स सॉफ़्टवेयर के लाइसेंस देखें।';

  @override
  String get madeWithCare =>
      'उन सभी लोगों के लिए ध्यान और प्रेम से बनाया गया है जो क़ुरआन और ज़िक्र से और करीब होना चाहते हैं।';

  @override
  String get locationText => 'स्थान';

  @override
  String get privacyPolicyText => 'गोपनीयता नीति';

  @override
  String get clearLocalDataText => 'स्थानीय डेटा साफ़ करें';

  @override
  String get prayerTimesText => 'प्रार्थना का समय';

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeLightDesc => 'साफ और हल्का इंटरफ़ेस';

  @override
  String get themeDark => 'गहरा';

  @override
  String get themeDarkDesc => 'गहरा और आरामदायक इंटरफ़ेस';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeSystemDesc => 'डिवाइस सेटिंग्स का पालन करें';

  @override
  String get soundType => 'सूचना का प्रकार';

  @override
  String get soundSilent => 'मौन (बिना आवाज़)';

  @override
  String get soundShort => 'छोटी बीप';

  @override
  String get soundAdhan => 'पूरी अज़ान';

  @override
  String get prePrayerAlertDesc => 'अज़ान से पहले मुझे सूचित करें';

  @override
  String prayerNotifTitle(String prayerName) {
    return '$prayerName की नमाज़ का समय हो गया';
  }

  @override
  String get prayerNotifBody => 'नमाज़ की तरफ़ आइए';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return '$prayerName की नमाज़ क़रीब है';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'अज़ान में $minutes मिनट बाक़ी हैं';
  }

  @override
  String get notifDisabledTitle => 'सूचनाएँ बंद हैं';

  @override
  String get notifDisabledDesc =>
      'सूचनाएँ चालू करें ताकि अज़ान और रिमाइंडर समय पर मिलें।';

  @override
  String get exactAlarmTitle => 'सटीक अलार्म बंद हैं';

  @override
  String get exactAlarmDesc =>
      '«अलार्म और रिमाइंडर» की अनुमति दें ताकि अज़ान ठीक समय पर आए।';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get retry => 'दोबारा कोशिश करें';

  @override
  String get errorGeneric => 'कुछ गड़बड़ हो गई। कृपया दोबारा कोशिश करें।';

  @override
  String get errorNoInternet =>
      'इंटरनेट कनेक्शन नहीं है। कनेक्शन जाँचकर दोबारा कोशिश करें।';

  @override
  String get errorLoadFailed => 'सामग्री लोड नहीं हो सकी।';

  @override
  String get downloadingProgress => 'डाउनलोड हो रहा है…';

  @override
  String get downloadSuccess => 'सफलतापूर्वक डाउनलोड हुआ';

  @override
  String get downloadFailed => 'डाउनलोड विफल रहा। दोबारा कोशिश करें।';

  @override
  String get shareFailed => 'छवि नहीं बन सकी। दोबारा कोशिश करें।';

  @override
  String get audioLoadFailed => 'ऑडियो नहीं चल सका। कनेक्शन जाँचें।';

  @override
  String get radioLoadFailed => 'स्टेशन लोड नहीं हो सके';

  @override
  String get continueReadingBtn => 'पढ़ना जारी रखें';

  @override
  String get permSetupTitle => 'कोई नमाज़ न छूटे';

  @override
  String get permSetupSubtitle =>
      'एक बार कुछ अनुमतियाँ दे दें ताकि अज़ान और रिमाइंडर हमेशा सही समय पर आएँ — ऐप बंद होने पर भी।';

  @override
  String get permNotifTitle => 'सूचनाएँ';

  @override
  String get permNotifDesc =>
      'अज़ान, नमाज़ के रिमाइंडर, अज़कार और क़ुरआन संदेश दिखाने के लिए।';

  @override
  String get permExactTitle => 'अलार्म और रिमाइंडर';

  @override
  String get permExactDesc =>
      'Android को ठीक उसी मिनट पर अज़ान देने की अनुमति देता है।';

  @override
  String get permBatteryTitle => 'बिना प्रतिबंध बैटरी';

  @override
  String get permBatteryDesc =>
      'सिस्टम को ऐप सुलाने और सूचनाएँ गिराने से रोकता है।';

  @override
  String get permAutostartTitle => 'ऑटो-स्टार्ट और बैकग्राउंड';

  @override
  String permAutostartDesc(String brand) {
    return 'आपका फ़ोन ($brand) बैकग्राउंड ऐप रोक सकता है। बशरा को ऑटो-स्टार्ट और बैकग्राउंड में चलने दें।';
  }

  @override
  String get permChannelsTitle => 'सूचना श्रेणियाँ और आवाज़';

  @override
  String get permChannelsDesc =>
      'कुछ सूचना श्रेणियाँ बंद हैं। अज़ान सुनने के लिए उन्हें चालू करें।';

  @override
  String get permAllowAll => 'सब की अनुमति दें';

  @override
  String get permAllow => 'अनुमति';

  @override
  String get permGranted => 'अनुमति मिली';

  @override
  String get permContinue => 'जारी रखें';

  @override
  String get permLater => 'बाद में';

  @override
  String get permAllSet => 'सब तैयार! सूचनाएँ भरोसेमंद तरीके से आएँगी।';

  @override
  String get permMissingNote =>
      'कुछ अनुमतियाँ अभी बंद हैं। सूचनाएँ देर से आ सकती हैं या नहीं आ सकतीं।';

  @override
  String get permFix => 'अभी ठीक करें';

  @override
  String get adhanStopAction => 'अज़ान रोकें';

  @override
  String get adhanBannerTitle => 'अज़ान बैनर';

  @override
  String get adhanBannerDesc =>
      'अज़ान के समय स्क्रीन के ऊपर और लॉक स्क्रीन पर दिखता है, अज़ान रोकने के बटन के साथ।';

  @override
  String get adhanBannerPreview => 'बैनर पूर्वावलोकन';

  @override
  String get adhanBannerVerse =>
      'निःसंदेह नमाज़ ईमान वालों पर निश्चित समयों में फ़र्ज़ की गई है।';

  @override
  String get notifSettingsTitle => 'सूचनाएँ और अज़ान';

  @override
  String get modeSilent => 'मौन';

  @override
  String get modeShort => 'छोटा अलर्ट';

  @override
  String get modeAdhan => 'पूरी अज़ान';

  @override
  String get modeSilentDesc => 'बिना आवाज़ की सूचना';

  @override
  String get modeShortDesc => 'सामान्य सूचना ध्वनि';

  @override
  String get modeAdhanDesc => 'पूरी अज़ान, रोकने के बटन के साथ';

  @override
  String minutesShort(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get remindersSection => 'दैनिक अनुस्मारक';

  @override
  String afterFajrDesc(int minutes) {
    return 'फ़ज्र के $minutes मिनट बाद';
  }

  @override
  String afterAsrDesc(int minutes) {
    return 'अस्र के $minutes मिनट बाद (सूर्यास्त से पहले)';
  }

  @override
  String get ayahReminderTitle => 'आज की आयत';

  @override
  String get ayahReminderDesc => 'हर दिन आपके चुने समय पर एक नई आयत';

  @override
  String get reminderTime => 'समय';

  @override
  String get muadhinTitle => 'मुअज़्ज़िन';

  @override
  String get atAdhanTime => 'अज़ान के समय';

  @override
  String get advancedSection => 'सटीकता और गणना';

  @override
  String get calcMethodTitle => 'गणना विधि';

  @override
  String get calcMethodAuto => 'स्वचालित (आपके स्थान के अनुसार)';

  @override
  String get asrSchoolTitle => 'अस्र की गणना';

  @override
  String get asrStandard => 'मानक (शाफ़ई, मालिकी, हंबली)';

  @override
  String get asrHanafi => 'हनफ़ी';

  @override
  String get adjustTimesTitle => 'समय का सूक्ष्म समायोजन (मिनट)';

  @override
  String get testAdhanButton => 'अभी अज़ान आज़माएँ';

  @override
  String get locationFallbackWarning =>
      'आपका स्थान उपलब्ध नहीं है, इसलिए समय मक्का के लिए गणना किए गए हैं। सटीक समय के लिए लोकेशन चालू करें।';

  @override
  String get sadaqaJariyaTitle => 'सदक़ा-ए-जारिया (जारी सदक़ा)';

  @override
  String get sadaqaHadith =>
      '«जो किसी को भलाई की राह दिखाता है, उसे भलाई करने वाले जितना ही सवाब मिलता है»';

  @override
  String get narratedByMuslim => 'हदीस: सहीह मुस्लिम';

  @override
  String get yourInviteCode => 'आपका इनवाइट कोड';

  @override
  String get codeCopied => 'कोड कॉपी हो गया';

  @override
  String get shareAppButton => 'ऐप शेयर करें';

  @override
  String get shareViaWhatsApp => 'व्हाट्सएप पर शेयर करें';

  @override
  String get startFirstShare => 'अपनी पहली शेयरिंग शुरू करें 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'आपने $count बार शेयर किया — अल्लाह क़बूल फ़रमाए';
  }

  @override
  String get haveFriendCode => 'क्या आपके पास दोस्त का इनवाइट कोड है?';

  @override
  String recordedInviteFrom(Object code) {
    return 'इनवाइट $code दर्ज हो गया — जज़ाकल्लाहु खैरा';
  }

  @override
  String get invalidInviteCode => 'अमान्य कोड (उदा: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'यह आपका अपना कोड है 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'मैं अज़ान, क़ुरआन और अज़कार के लिए «बुशरा» ऐप इस्तेमाल करता हूँ — इसे ज़रूर आज़माएँ 🌙\nइसे सदक़ा-ए-जारिया समझकर शेयर करें — «जो किसी को भलाई की राह दिखाता है, उसे भलाई करने वाले जितना ही सवाब मिलता है»\n\n$link\nइनवाइट कोड: $code';
  }

  @override
  String get diagTitle => 'क्या अज़ान बजेगी?';

  @override
  String get diagAllGood => 'सब ठीक है — इंशाअल्लाह अज़ान समय पर बजेगी';

  @override
  String diagCanImprove(Object count) {
    return 'अज़ान बजनी चाहिए, लेकिन $count चीज़ों को ठीक किया जा सकता है';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count दिक्कतें अज़ान रोक सकती हैं — नीचे दिए गए बटनों से ठीक करें';
  }

  @override
  String get diagFix => 'ठीक करें';

  @override
  String get diagTestAdhanNow => 'अभी अज़ान टेस्ट करें';

  @override
  String get diagReschedule => 'फिर से शेड्यूल करें';

  @override
  String get diagRecentEvents => 'हालिया घटनाएं';

  @override
  String get diagNoEvents => 'अभी तक कोई गतिविधि नहीं';

  @override
  String get diagCopyReport => 'सपोर्ट के लिए रिपोर्ट कॉपी करें';

  @override
  String get diagReportCopied => 'सपोर्ट रिपोर्ट कॉपी हो गई';

  @override
  String get diagNotifications => 'नोटिफिकेशन्स';

  @override
  String get diagNotifEnabled => 'चालू हैं';

  @override
  String get diagNotifBlocked => 'बंद हैं — अज़ान स्क्रीन पर नहीं आएगी';

  @override
  String get diagEnable => 'चालू करें';

  @override
  String get diagChannels => 'नोटिफिकेशन चैनल्स';

  @override
  String get diagChannelsAllEnabled => 'सभी चालू हैं';

  @override
  String get diagChannelMuted => 'फ़ोन सेटिंग्स में एक चैनल म्यूट है';

  @override
  String get diagOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get diagExactAlarms => 'सटीक अलार्म';

  @override
  String get diagExactAlarmsAllowed =>
      'अनुमति है — अज़ान बिल्कुल सही सेकंड पर बजेगी';

  @override
  String get diagExactAlarmsNotAllowed =>
      'अनुमति नहीं है — अज़ान देर से हो सकती है';

  @override
  String get diagAllow => 'अनुमति दें';

  @override
  String get diagBattery => 'बैटरी ऑप्टिमाइज़ेशन';

  @override
  String get diagBatteryExempt => 'ऐप छूट प्राप्त है';

  @override
  String get diagBatteryMayKill => 'सिस्टम बैकग्राउंड में ऐप को बंद कर सकता है';

  @override
  String get diagExempt => 'छूट दें';

  @override
  String get diagPrayerMode => 'नमाज़ मोड';

  @override
  String get diagPrayerModeFullSilence =>
      'पूरा साइलेंट तैयार है (DND अनुमति मिली हुई है)';

  @override
  String get diagPrayerModeVibrateOnly =>
      '«DND» अनुमति के बिना केवल वाइब्रेशन ही हो पाएगा';

  @override
  String get diagGrantPermission => 'अनुमति दें';

  @override
  String get diagAutostart => 'ऑटो-स्टार्ट';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'सेट हो गया ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return '$brand डिवाइस बैकग्राउंड ऐप्स बंद करता है — ऑटो-स्टार्ट चालू करें';
  }

  @override
  String get diagOpen => 'खोलें';

  @override
  String get diagLocation => 'स्थान (लोकेशन)';

  @override
  String diagLocationManual(Object city) {
    return 'मैन्युअल चुना गया शहर: $city';
  }

  @override
  String get diagLocationApprox => 'अनुमानित';

  @override
  String get diagLocationUnknown => 'अज्ञात — डिफ़ॉल्ट शहर इस्तेमाल हो रहा है';

  @override
  String get diagLocationGpsOff => 'लोकेशन सेवा (GPS) बंद है';

  @override
  String get diagLocationDenied => 'लोकेशन अनुमति अस्वीकृत है';

  @override
  String get diagLocationPermanentlyDenied =>
      'अनुमति स्थायी रूप से अस्वीकृत — सेटिंग्स खोलें';

  @override
  String get diagLocationNoFix => 'डिवाइस स्थान तय नहीं कर सका (कमज़ोर सिग्नल)';

  @override
  String get diagLocationMock => 'नकली लोकेशन चालू है — अनदेखा किया गया';

  @override
  String get diagLocationTzMismatch => 'लोकेशन टाइमज़ोन से मेल नहीं खाती';

  @override
  String get diagFixLocation => 'लोकेशन सही करें';

  @override
  String get diagSetLocation => 'तय करें';

  @override
  String get diagLastScheduling => 'पिछला शेड्यूल';

  @override
  String get diagNeverScheduled => 'अभी तक शेड्यूल नहीं हुआ';

  @override
  String get diagScheduleNow => 'अभी शेड्यूल करें';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count अलर्ट्स';
  }

  @override
  String get diagScheduleIncomplete => 'अधूरा (ऑफ़लाइन गणना)';

  @override
  String get diagScheduleError => 'त्रुटि हुई';

  @override
  String get diagNextAdhan => 'अगली अज़ान';

  @override
  String get diagAllPrayersSilent =>
      'सभी नमाज़ें शॉर्ट/साइलेंट पर सेट हैं (पूरी अज़ान नहीं)';

  @override
  String diagArmedAdhansCount(Object count) {
    return 'सिस्टम में $count अज़ानें शेड्यूल हैं';
  }

  @override
  String get diagNoAdhanArmed =>
      'अलार्म में कोई अज़ान शेड्यूल नहीं है! शेड्यूल दबाएँ';

  @override
  String get diagOfflineMode => 'ऑफ़लाइन मोड';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count महीने सेव हैं — बिना इंटरनेट काम करेगा';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'केवल $count महीना सेव है (इंटरनेट आने पर पूरा होगा)';
  }

  @override
  String get diagInternet => 'इंटरनेट';

  @override
  String get diagInternetConnected => 'नमाज़ समय सर्वर से जुड़ा है';

  @override
  String get diagInternetUnavailable =>
      'अभी उपलब्ध नहीं — सेव किए गए समय काफ़ी हैं';

  @override
  String get diagTestAdhanTitle => 'अज़ान टेस्ट';

  @override
  String get diagTestAdhanBody => 'अगर आपको आवाज़ आ रही है तो सब ठीक है';

  @override
  String get diagStop => 'रोकें';

  @override
  String get diagAgoJustNow => 'अभी';

  @override
  String diagAgoMinutes(Object m) {
    return '$m मिनट पहले';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h घंटे पहले';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d दिन पहले';
  }

  @override
  String get zakatCalculatorTitle => 'ज़कात कैलकुलेटर';

  @override
  String get zakatCurrency => 'मुद्रा (करेंसी)';

  @override
  String get zakatTodayPricesGram => 'आज के भाव (प्रति ग्राम)';

  @override
  String get zakatRefresh => 'रिफ्रेश';

  @override
  String get zakatEditManually => 'खुद बदलें';

  @override
  String get zakatCouldNotLoadPrices =>
      'भाव लोड नहीं हो सके (ऑफ़लाइन)। प्रति ग्राम भाव डालने के लिए ✏️ पर टैप करें।';

  @override
  String get zakatGold24 => '24 कैरेट सोना';

  @override
  String get zakatGold21 => '21 कैरेट सोना';

  @override
  String get zakatGold18 => '18 कैरेट सोना';

  @override
  String get zakatSilver => 'चांदी';

  @override
  String get zakatGram => 'ग्राम';

  @override
  String get zakatUsingManualPrices =>
      '✏️ आपके दर्ज किए भाव इस्तेमाल हो रहे हैं';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'वैश्विक भाव × विनिमय दर — अपडेट: $date';
  }

  @override
  String get zakatPriceOld => ' (पुराना)';

  @override
  String get zakatNisab => 'निसाब';

  @override
  String get zakatGoldNisab => 'सोना (85 ग्राम)';

  @override
  String get zakatSilverNisab => 'चांदी (595 ग्राम)';

  @override
  String get zakatNisabExplanation =>
      'अपने विश्वस्त उलेमा या दारुल इफ़्ता के अनुसार निसाब चुनें। चांदी का निसाब कम मूल्य का होता है, जिससे अधिक लोग शामिल होते हैं।';

  @override
  String get zakatYourWealth => 'आपकी संपत्ति';

  @override
  String get zakatCashSavings => 'नकद, बचत और बैंक खाते';

  @override
  String get zakatSharesInvestments => 'शेयर और निवेश';

  @override
  String get zakatTradeGoods => 'व्यापार का माल (बाज़ार भाव)';

  @override
  String get zakatMoneyOwedToYou => 'दूसरों पर आपका सुरक्षित क़र्ज़';

  @override
  String get zakatDebtsDue => 'तुरंत चुकाने वाले क़र्ज़ (घटाए जाएंगे)';

  @override
  String get zakatJewelleryNote =>
      'इस्तेमाल के ज़ेवरात पर ज़कात में मतभेद है; अगर आपकी मान्यता में ज़कात नहीं है तो सोने का कॉलम खाली छोड़ दें।';

  @override
  String get zakatTotalZakatableWealth => 'कुल ज़कात योग्य संपत्ति';

  @override
  String get zakatEnterPriceForNisab =>
      'निसाब निकालने के लिए सोने/चांदी का भाव डालें';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'निसाब: $amount $cur';
  }

  @override
  String get zakatDue25 => 'वाजिब ज़कात (2.5%)';

  @override
  String get zakatHawlCondition =>
      'शर्त यह है कि इस माल पर पूरा एक हिजरी साल बीत चुका हो।';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'आपकी संपत्ति निसाब तक नहीं पहुँची ($amount $cur कम है) — अभी ज़कात फ़र्ज़ नहीं है।';
  }

  @override
  String get zakatCopyResult => 'परिणाम कॉपी करें';

  @override
  String get zakatResultCopied => 'परिणाम कॉपी हो गया';

  @override
  String get zakatYearlyReminder => 'सालाना ज़कात रिमाइंडर';

  @override
  String get zakatReminderExplanation =>
      'वह तारीख चुनें जब आपकी संपत्ति निसाब तक पहुँची थी। हम साल पूरा होने से एक हफ़्ते पहले और उस दिन याद दिलाएँगे।';

  @override
  String get zakatSetDate => 'तारीख चुनें';

  @override
  String zakatNextDue(Object date) {
    return 'अगला वर्ष: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'नोट: यह केवल सामान्य मार्गदर्शन के लिए है। विशेष मामलों के लिए अपने स्थानीय उलेमा से संपर्क करें।';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'स्थानीय मैन्युअल भाव ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'आपके स्थानीय सराफ़ा बाज़ार का भाव अलग हो सकता है। अपना प्रति ग्राम भाव डालें या खाली छोड़ दें।';

  @override
  String get zakatGold24PerGram => '24 कैरेट सोना प्रति ग्राम';

  @override
  String get zakatSilverPerGram => 'चांदी प्रति ग्राम';

  @override
  String get zakatPickHawlHelp => 'वह तारीख जब संपत्ति निसाब तक पहुँची';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'ज़कात — बुशरा ऐप\nकुल ज़कात योग्य संपत्ति: $total $cur\nनिसाब ($nisabType): $nisabVal $cur\nवाजिब ज़कात (2.5%): $due $cur';
  }

  @override
  String get trackerTitle => 'नमाज़ ट्रैकर';

  @override
  String get trackerTimeNotStarted => 'अभी इस नमाज़ का वक़्त शुरू नहीं हुआ 🌙';

  @override
  String get trackerLearningHabits => '🧠 आपकी आदतों का विश्लेषण';

  @override
  String get trackerLearningDesc =>
      'कम से कम 5 दिन तक अपनी नमाज़ें दर्ज करें, हम आपके अनुकूल सुझाव देंगे (विश्लेषण केवल आपके फ़ोन पर होगा)।';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 फ़ज्र छूट रही है: पिछले $days दिनों में $missed बार';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'जल्दी सोने का रिमाइंडर हर रात $time बजे चालू है 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'फ़ज्र छूटने की मुख्य वजह देर से सोना है। क्या आप हर रात जल्दी सोने का रिमाइंडर चाहते हैं?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'चालू करें ($time)';
  }

  @override
  String get trackerNotNow => 'अभी नहीं';

  @override
  String get trackerChangeTime => 'समय बदलें';

  @override
  String get trackerTurnOff => 'बंद करें';

  @override
  String get trackerPickAnotherTime => 'दूसरा समय चुनें';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer अक्सर अंतिम समय में पढ़ी जा रही है';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'हमने $prayer का रिमाइंडर पहले (मध्य समय में) कर दिया है ताकि नमाज़ समय पर हो।';
  }

  @override
  String get trackerGreatConsistency => '✨ आपकी पाबंदी बहुत अच्छी है';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 जिस नमाज़ पर ध्यान चाहिए: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'कोई भी नमाज़ बार-बार नहीं छूट रही। बहुत बढ़िया, जारी रखें!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'पिछले $days दिनों में $missed बार छूटी। जेंटल रिमाइंडर आपकी मदद करेगा।';
  }

  @override
  String get trackerTurnOffNudge => 'जेंटल रिमाइंडर बंद करें';

  @override
  String get trackerTurnOnNudge => 'जेंटल रिमाइंडर चालू करें';

  @override
  String get trackerStopLearning => 'मेरी आदतों का विश्लेषण रोकें';

  @override
  String get trackerStartLearning => 'मेरी आदतों का विश्लेषण चालू करें';

  @override
  String get trackerStartStreakToday => 'आज से अपनी लड़ी शुरू करें';

  @override
  String trackerStreakDays(Object count) {
    return 'लगातार $count दिन, सभी पाँचों नमाज़ें';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'सर्वश्रेष्ठ स्ट्रीक: $best — इस सप्ताह: $pct%';
  }

  @override
  String get trackerToday => 'आज';

  @override
  String get trackerYesterday => 'कल (बीता हुआ)';

  @override
  String get trackerYourGarden => 'आपका बाग़ीचा 🌳';

  @override
  String get trackerGardenDesc =>
      'हर नमाज़ का एक पेड़ है जो आपकी पाबंदी के साथ बड़ा होता है';

  @override
  String get trackerDayUnit => 'दिन';

  @override
  String get trackerTodayPrayers => 'आज की नमाज़ें';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'नमाज़ें $date';
  }

  @override
  String get trackerPrayedMark => 'अदा की ✓';

  @override
  String get trackerNotMarked => 'दर्ज नहीं';

  @override
  String get trackerThisWeek => 'इस सप्ताह के आंकड़े';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'कुल दर्ज नमाज़ें: $count';
  }

  @override
  String get gardenTitle => 'मेरा बाग़';

  @override
  String get gardenHomeCardTitle => 'आपका नमाज़ बाग़ीचा 🌳';

  @override
  String get gardenEnterFull => 'अपने पूरे बाग़ीचे में जाएँ 🌿';

  @override
  String get gardenTooEarlySeed => 'अभी समय है… बीज इंतज़ार कर रहा है 🌱';

  @override
  String get gardenChooseMonth => 'महीना चुनें';

  @override
  String get gardenOf => 'बाग़:';

  @override
  String get gardenHijriSuffix => 'हिजरी';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count संपूर्ण दिन';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'सर्वश्रेष्ठ लड़ी $count';
  }

  @override
  String get gardenBlessedForest => 'एक बरकत भरा बाग़';

  @override
  String gardenWeekNumber(Object num) {
    return 'सप्ताह $num';
  }

  @override
  String get gardenMsgFlourishing =>
      'माशाअल्लाह! एक हरा-भरा और सुंदर बाग़ 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'सुंदर बाग़ीचा — ऐसे ही जारी रखें, यह घना बाग़ बनेगा 🌿';

  @override
  String get gardenMsgWaterToday =>
      'हर नमाज़ पेड़ को सींचती है। आज से ही शुरू करें 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'बाग़ीचा इंतज़ार कर रहा है… पहली नमाज़ पहला पौधा रोपेगी 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'अदा की ✓ समय $time';
  }

  @override
  String get plantStatusPrayed => 'अदा की ✓';

  @override
  String get plantStatusPending => 'वक़्त हो चुका है — अभी दर्ज नहीं किया 💧';

  @override
  String get plantStatusMissed => 'दर्ज नहीं — पौधे को पानी की ज़रूरत है';

  @override
  String get plantStatusUpcoming => 'अभी वक़्त नहीं हुआ 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'फलदार पेड़! $prayer पर लगातार $streak दिन 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$prayer पर लगातार $streak दिन 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return '$prayer की स्ट्रीक का $streakवां दिन';
  }

  @override
  String get plantWaterConsistency =>
      'हर नमाज़ पौधे को बड़ा करती है — आपकी पाबंदी ही इसका पानी है 💧';

  @override
  String get plantUndo => 'वापस लें';

  @override
  String get plantWaterAction => 'मैंने नमाज़ पढ़ी — पौधे को सींचें 💧';

  @override
  String get plantStageSeed => 'बीज';

  @override
  String get plantStageSprout => 'अंकुर';

  @override
  String get plantStageSapling => 'पौधा';

  @override
  String get plantStageYoungTree => 'छोटा पेड़';

  @override
  String get plantStageTree => 'पेड़';

  @override
  String get plantStageFruitTree => 'फलदार पेड़';

  @override
  String get treeCherryBlossom => 'चेरी ब्लॉसम';

  @override
  String get treeDatePalm => 'खजूर का पेड़';

  @override
  String get treeOrangeTree => 'संतरे का पेड़';

  @override
  String get treePomegranate => 'अनार का पेड़';

  @override
  String get treeCypress => 'सनोबर का पेड़';

  @override
  String get weeklySummaryTitle => 'साप्ताहिक सारांश';

  @override
  String get weeklyShareAsImage => 'फ़ोटो के रूप में शेयर करें';

  @override
  String get weeklyNoPrayersLogged =>
      'इस हफ़्ते अभी तक कोई नमाज़ दर्ज नहीं हुई। होम स्क्रीन के बाग़ीचे से शुरुआत करें 🌱';

  @override
  String get weeklyShareYourTree => 'अपने हफ़्ते का पेड़ शेयर करें';

  @override
  String get weeklyNotificationHint =>
      'हर जुमा ईशा के बाद आपको अपने हफ़्ते का सारांश मिलता है।';

  @override
  String get weeklyImageError =>
      'फ़ोटो तैयार नहीं हो सकी, कृपया दोबारा प्रयास करें';

  @override
  String get weeklyCardTitle => 'मेरा साप्ताहिक सारांश';

  @override
  String get weeklyCardTreeSubtitle => 'इस सप्ताह मेरा नमाज़ का पेड़ 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return 'इंशाअल्लाह मेरी $pct% नमाज़ें समय पर अदा हुईं';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'सबसे पाबंद नमाज़: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'कमज़ोर पाबंदी: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 लगातार $count दिन, सभी पाँचों नमाज़ें';
  }

  @override
  String get weeklyCardAppBranding => 'बुशरा ऐप — अज़ान, अज़कार और क़ुरआन';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'आपने $max में से $total नमाज़ें पढ़ीं';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'आपकी सबसे नियमित नमाज़: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'और सबसे कमज़ोर: $prayer';
  }

  @override
  String get amLabel => 'AM';

  @override
  String get pmLabel => 'PM';

  @override
  String get exactAlarmPermissionTitle => 'सटीक अलार्म';

  @override
  String get exactAlarmPermissionDesc =>
      'यह सुनिश्चित करता है कि स्क्रीन लॉक होने पर भी अज़ान बिल्कुल सटीक सेकंड पर शुरू हो';

  @override
  String get storagePermissionTitle => 'डिवाइस स्टोरेज';

  @override
  String get storagePermissionDesc =>
      'ऑफ़लाइन सुनने के लिए डाउनलोड की गई सूरह की तिलावतों को सुरक्षित रखने के लिए';

  @override
  String get notificationsPermissionFullDesc =>
      'समय पर अज़ान, नमाज़ से पहले के अलर्ट और दैनिक अज़कार भेजने के लिए';

  @override
  String get noCommercialTrackingDesc =>
      'बुशरा पूरी तरह विज्ञापनों और व्यावसायिक ट्रैकर्स से मुक्त है; इसे सदक़ा-ए-जारिया के रूप में पेश किया गया है।';

  @override
  String get quranRecitationsFeatureDesc =>
      'प्रमुख क़ारियों की भावपूर्ण तिलावतें, तफ़सीर और ऑफ़लाइन डाउनलोड के साथ';

  @override
  String get islamicRadiosFeatureTitle => 'इस्लामिक रेडियो';

  @override
  String get islamicRadiosFeatureDesc =>
      '165+ क़ुरआनी और इस्लामिक रेडियो स्टेशनों का 24/7 लाइव प्रसारण';

  @override
  String get prayerTimesFeatureDesc =>
      '9 मुअज़्ज़िन, नमाज़ पूर्व अलर्ट और अज़ान रोकने के बैनر के साथ सटीक नमाज़ समय';

  @override
  String get smartTasbeehFeatureTitle => 'स्मार्ट तस्बीह';

  @override
  String get smartTasbeehFeatureDesc =>
      'हैप्टिक फीडबैक और गिनती सहेजने के साथ इंटरैक्टिव डिजिटल तस्बीह';

  @override
  String get visitWebsite => 'हमारी वेबसाइट पर जाएं';

  @override
  String get visitWebsiteDesc => 'सुविधाएं देखें, तिलावत डाउनलोड करें और अधिक';

  @override
  String get viewMoreOnWebsite => 'वेबसाइट पर अधिक देखें';

  @override
  String get pressBackAgainToExit => 'बाहर निकलने के लिए फिर से बैक दबाएँ';

  @override
  String get quickZakat => 'ज़कात';

  @override
  String get quickMemorise => 'क़ुरआन हिफ़्ज़';

  @override
  String get quickGratitude => 'शुक्रगुज़ारी';

  @override
  String get quickTheMoon => 'चाँद की स्थिति';

  @override
  String get discoverTitle => 'खोजें';

  @override
  String get prophetsCampaignsTitle => 'नबी ﷺ के ग़ज़वात';

  @override
  String get todaysFunTitle => 'आज की चुनौतियाँ';

  @override
  String get guessCompanionTitle => 'सहाबी को पहचानें';

  @override
  String get todaysQuestionReady => 'आज का सवाल तैयार है';

  @override
  String missedQuestionsCount(String count) {
    return '$count छूटे हुए';
  }

  @override
  String get doneCheck => 'पूर्ण ✓';

  @override
  String get nameOfTheDayTitle => 'आज का नाम';

  @override
  String get fridayChestTitle => 'जुमा का ख़ज़ाना';

  @override
  String get readyToOpen => 'खोलने के लिए तैयार!';

  @override
  String get closedStatus => 'अभी बंद है';

  @override
  String get myQuranMarksTitle => 'मेरे क़ुरआन बुकमार्क';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get prayerModeIqamaTitle => 'नमाज़ मोड और इक़ामत';

  @override
  String get prayerModeIqamaSub => 'अज़ान के बाद ऑटो-साइलेंट + इक़ामत अलर्ट';

  @override
  String get vibrationLightAlertsTitle => 'वाइब्रेशन और लाइट अलर्ट';

  @override
  String get vibrationLightAlertsSub =>
      'वैकल्पिक — उनके लिए जो आवाज़ पर निर्भर नहीं रहना चाहते';

  @override
  String get willAdhanRingTitle => 'क्या अज़ान बजेगी?';

  @override
  String get willAdhanRingSub =>
      'अज़ान को रोकने वाली हर चीज़ की जाँच, एक-टैप समाधान के साथ';

  @override
  String get smartTasbihTitle => 'स्मार्ट तस्बीह';

  @override
  String get smartTasbihSub =>
      'स्पर्श मोती • नमाज़ के बाद के अज़कार • दैनिक लक्ष्य और आँकड़े';

  @override
  String get zakatCalcTitle => 'ज़कात कैलकुलेटर';

  @override
  String get zakatCalcSub =>
      'आपकी मुद्रा में सोने-चाँदी के भाव और वार्षिक रिमाइंडर के साथ';

  @override
  String get prayerTrackerTitle => 'नमाज़ ट्रैकर';

  @override
  String get prayerTrackerSub => 'अपनी नमाज़ें दर्ज करें और अपना बाग़ बढ़ाएँ';

  @override
  String get myGardenTitle => 'मेरा बाग़';

  @override
  String get myGardenSub => 'मासिक हिजरी बाग़ — हर दिन हर नमाज़ के लिए एक पेड़';

  @override
  String get weeklySummarySub =>
      'इस सप्ताह की नमाज़ें और साझा करने के लिए आपका पेड़';

  @override
  String get shukranLillahTitle => 'शुक्रन लिल्लाह';

  @override
  String get shukranLillahSub =>
      'हर रात का सवाल: आज आपने कौन-सी नेमत महसूस की?';

  @override
  String get letterToMyselfTitle => 'खुद को एक पत्र';

  @override
  String get letterToMyselfSub => 'आपकी चुनी हुई हिजरी तारीख़ तक सुरक्षित';

  @override
  String get hijriDayStoryTitle => 'हिजरी दिन की कहानी';

  @override
  String get hijriDayStorySub => 'हर दिन के लिए एक ऐतिहासिक घटना या सीख';

  @override
  String get campaignsBetaTitle => 'नबी ﷺ के ग़ज़वात';

  @override
  String get campaignsBetaSub => 'नक्शे पर एनिमेटेड दृश्य — बद्र से शुरुआत';

  @override
  String get hijrahRoadBetaTitle => 'हिजरत की राह पर (बीटा)';

  @override
  String get hijrahRoadBetaSub => 'इंटरैक्टिव अनुभव: ग़ार-ए-सौर की ओर यात्रा';

  @override
  String get theMoonTitle => 'चाँद और हिलाल';

  @override
  String get theMoonSub => 'चाँद की कलाएँ और चाँद देखने की रात';

  @override
  String get qiblaShadowTitle => 'क़िबला छाया';

  @override
  String get qiblaShadowSub => 'वह दिन जब सूरज ठीक काबा के ऊपर होता है';

  @override
  String get ongoingCharityTitle => 'सदक़ा-ए-जारिया';

  @override
  String get ongoingCharitySub => 'अपने आमंत्रण कोड के साथ ऐप साझा करें';

  @override
  String get seasonThemeTitle => 'महीने का माहौल';

  @override
  String get seasonThemeSub =>
      'रजब में: चाँदनी आसमान, रजब से रमज़ान कार्ड और शांत रंग।';

  @override
  String get openRajabJourney => 'रजब की यात्रा खोलें';

  @override
  String get replayRajabIntro => 'रजब के चाँद का दृश्य फिर देखें';

  @override
  String get livingThemeTitle => 'जीवंत थीम';

  @override
  String get livingThemeSub =>
      'फ़ज्र, सूर्योदय, दोपहर, सूर्यास्त… आपके शहर के अनुसार सूरज और चाँद।';

  @override
  String get azkarSearchHint => 'अज़कार खोजें (जैसे: सफ़र, बारिश)...';

  @override
  String get azkarNoResults => 'कोई परिणाम नहीं मिला';

  @override
  String get azkarEmptyCategory => 'इस श्रेणी में कोई ज़िक्र नहीं मिला।';

  @override
  String get storageAppData => 'ऐप डेटा';

  @override
  String get storageBoshraLimit => 'Boshra स्टोरेज सीमा';

  @override
  String get radioLiveBadge => 'लाइव';

  @override
  String get tafsirUnavailableNow => 'क्षमा करें, तफ़सीर अभी उपलब्ध नहीं है।';

  @override
  String get privacyStatusActive => 'सक्रिय';

  @override
  String get privacyStatusOff => 'बंद';

  @override
  String get privacyHeroTitle => 'आपकी निजता हमारी ज़िम्मेदारी है';

  @override
  String get privacyHeroBody =>
      'Boshra पूरी तरह मुफ़्त, विज्ञापन-रहित और ट्रैकिंग-रहित है। आपका डेटा आपके डिवाइस पर ही रहता है, वैकल्पिक Boshra पोस्ट को छोड़कर।';

  @override
  String get privacyBadgeNoAccount => 'कोई खाता नहीं';

  @override
  String get privacyBadgeLocalDefault => 'डिफ़ॉल्ट रूप से स्थानीय';

  @override
  String get privacyBadgeZeroAds => 'कोई विज्ञापन नहीं';

  @override
  String get termsOfficialDoc => 'आधिकारिक उपयोग की शर्तें';

  @override
  String get termsUpdatedDec2026 => 'Boshra • अपडेट: दिसंबर 2026';

  @override
  String get termsKeyPrinciples => 'मुख्य सिद्धांतों का सारांश:';

  @override
  String get termsPillFree => '100% मुफ़्त वक़्फ़';

  @override
  String get termsPillNoAds => 'कभी विज्ञापन नहीं';

  @override
  String get termsPillPrivacy => 'पूर्ण निजता';

  @override
  String get termsPillVerified => 'सत्यापित सामग्री';

  @override
  String get termsPillPost => 'वैकल्पिक Boshra पोस्ट';

  @override
  String get termsPillVoice => 'वैकल्पिक वॉइस सर्च';

  @override
  String get termsPostRulesSub => 'उपयोग और सुरक्षित सामग्री के नियम';

  @override
  String get termsPostAutoModeration =>
      'पत्रों की स्वतः जाँच की जाती है ताकि आपत्तिजनक भाषा, निजी जानकारी, लिंक और नाम रोके जा सकें। प्राप्तकर्ता तुरंत हटाने के लिए रिपोर्ट कर सकता है।';

  @override
  String get tafsirCachedOffline => 'ऑफ़लाइन सहेजा गया';

  @override
  String get tafsirTypeExegesis => 'तफ़सीर';

  @override
  String get tafsirTypeTranslation => 'अर्थ का अनुवाद';

  @override
  String tafsirSourceLabel(String source) {
    return 'स्रोत: $source';
  }

  @override
  String get tafsirLoadError =>
      'तफ़सीर लोड नहीं हो सकी। इंटरनेट कनेक्शन जाँचें और फिर प्रयास करें।';

  @override
  String get tafsirRetry => 'पुनः प्रयास करें';

  @override
  String get qiblaUnsupportedTitle => 'कम्पास सेंसर उपलब्ध नहीं है';

  @override
  String get qiblaUnsupportedDesc =>
      'आपके डिवाइस में मैग्नेटोमीटर सेंसर नहीं है। आप नीचे दिए गए सही उत्तर से कोण का उपयोग करके क़िबला की दिशा जान सकते हैं।';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return 'सही उत्तर से $degrees°';
  }

  @override
  String get qiblaUsingCachedLocation => 'अंतिम सहेजे गए स्थान का उपयोग';

  @override
  String get radioSleepTitle => 'स्लीप टाइमर';

  @override
  String get radioSleepSubtitle =>
      'आपके चुने गए समय के बाद रेडियो अपने-आप बंद हो जाएगा';

  @override
  String get radioSleepFade => 'धीरे-धीरे आवाज़ कम होना';

  @override
  String get radioSleepFadeSub => 'बंद होने से पहले आवाज़ धीरे-धीरे कम होती है';

  @override
  String get radioSleepCancel => 'टाइमर रद्द करें';

  @override
  String get radioSleepAdd15 => '+15 मिनट';

  @override
  String radioSleepLeft(String time) {
    return '$time में बंद होगा';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count मिनट';
  }

  @override
  String get radioSleepOneHour => '1 घंटा';

  @override
  String get radioSleepTwoHours => '2 घंटे';

  @override
  String radioSleepHours(String count) {
    return '$count घंटे';
  }

  @override
  String get radioAdhanPause => 'अज़ान के समय रेडियो रोकें';

  @override
  String get radioAdhanPauseSub =>
      'अस्थायी रूप से रुकता है और अज़ान के बाद फिर शुरू होता है';

  @override
  String get radioAdhanPaused => 'अज़ान के लिए रुका हुआ है';

  @override
  String get radioLiveStream => 'लाइव स्ट्रीम';

  @override
  String get radioStationsTitle => 'स्टेशन';

  @override
  String get radioSearchHint => 'क़ारी या स्टेशन खोजें…';

  @override
  String get radioFilterAll => 'सभी';

  @override
  String get radioFilterFavorites => 'पसंदीदा';

  @override
  String get radioFilterRecent => 'हाल ही के';

  @override
  String get radioNoResults => 'कोई परिणाम नहीं';

  @override
  String get radioNoFavorites => 'पसंदीदा में जोड़ने के लिए ♥ पर टैप करें';

  @override
  String get radioNoRecent => 'आपने अभी तक कोई स्टेशन नहीं सुना है';

  @override
  String get radioAddFavorite => 'पसंदीदा में जोड़ें';

  @override
  String get radioRemoveFavorite => 'पसंदीदा से हटाएँ';

  @override
  String get radioRiwayaLabel => 'रिवायत';

  @override
  String get radioReconnecting => 'पुनः कनेक्ट हो रहा है…';

  @override
  String get radioPlaybackFailed => 'अभी यह स्टेशन चलाया नहीं जा सका';

  @override
  String get radioContinueListening => 'सुनना जारी रखें';

  @override
  String get radioTapToPlay => 'चलाने के लिए टैप करें';

  @override
  String get radioKindQuran => 'क़ुरआन';

  @override
  String get radioKindTafsir => 'तफ़सीर';

  @override
  String get radioKindLectures => 'सीरत और व्याख्यान';

  @override
  String get radioKindHadith => 'हदीस और फ़िक़्ह';

  @override
  String get radioKindDhikr => 'ज़िक्र और रुक़्या';

  @override
  String get radioKindTranslation => 'अनुवाद';

  @override
  String get radioKindNasheed => 'नशीद';

  @override
  String get radioRiwayaWarsh => 'वर्श';

  @override
  String get radioRiwayaQalun => 'क़ालून';

  @override
  String get radioRiwayaDuri => 'अद-दूरी';

  @override
  String get radioRiwayaSusi => 'अस-सूसी';

  @override
  String get radioRiwayaShuba => 'शुअबा';

  @override
  String get radioRiwayaBazzi => 'अल-बज़्ज़ी';

  @override
  String get radioRiwayaQunbul => 'क़ुन्बुल';

  @override
  String get homeRamadanLetterChip => '✉️ रमज़ान को पत्र';

  @override
  String get homeAtYourAgeChip => '🎂 आपकी उम्र में';

  @override
  String get homeDuaJarChip => '🫙 दुआ का जार';

  @override
  String get homeDailyBlessingsChip => '🌴 आज की नेमतें';

  @override
  String get khatmaAcceptedTitle => 'अल्लाह आपका ख़त्म-ए-क़ुरआन क़बूल करे 🎉';

  @override
  String get khatmaStartTitle => 'अपना ख़त्म-ए-क़ुरआन शुरू करें';

  @override
  String get khatmaStartSub =>
      'आपके समय के अनुसार दैनिक विर्द — हम आपकी प्रगति ट्रैक करते हैं।';

  @override
  String get khatmaTodayWirdTitle => 'आज का क़ुरआन विर्द';

  @override
  String khatmaStartsOn(String date) {
    return '$date को शुरू होगा';
  }

  @override
  String get khatmaTodayDone => 'आज का विर्द पूरा हुआ ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count पृष्ठ शेष';
  }

  @override
  String get khatmaContinueBtn => 'पढ़ें';

  @override
  String marksViewAllCount(String count) {
    return 'सभी निशान देखें ($count)';
  }

  @override
  String get marksEmptyTitle => 'अपनी पसंदीदा आयतें सहेजें';

  @override
  String get marksEmptyDesc =>
      'पढ़ते समय किसी भी आयत पर टैप करके बुकमार्क, हाइलाइट या नोट जोड़ें और यहाँ से तुरंत खोलें।';

  @override
  String get ayahLabel => 'आयत';

  @override
  String get unknownLabel => 'अज्ञात';

  @override
  String get termsQuestionsPrompt => 'इन शर्तों के बारे में कोई प्रश्न है?';

  @override
  String get emailAction => 'ईमेल';

  @override
  String get sadaqaTitle => 'सदक़ा-ए-जारिया';

  @override
  String get sadaqaNarratedMuslim => 'सहीह मुस्लिम द्वारा वर्णित';

  @override
  String get sadaqaYourInviteCode => 'आपका आमंत्रण कोड';

  @override
  String get sadaqaCodeCopied => 'कोड कॉपी हो गया';

  @override
  String get sadaqaShareApp => 'ऐप साझा करें';

  @override
  String get sadaqaShareWhatsApp => 'व्हाट्सएप पर साझा करें';

  @override
  String get sadaqaFirstSharePrompt => 'अपना पहला साझाकरण करें 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'आपने $count बार साझा किया — अल्लाह इसे क़बूल करे';
  }

  @override
  String get sadaqaFriendCodePrompt => 'क्या आपके पास किसी मित्र का कोड है?';

  @override
  String get sadaqaInvalidCode => 'अमान्य कोड (उदा. BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'यह आपका अपना कोड है';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'आमंत्रण $code दर्ज किया गया — अल्लाह उन्हें जज़ा दे';
  }

  @override
  String get gratitudeTitle => 'अल्लाह का शुक्र';

  @override
  String get gratitudePrompt => 'आज आपने कौन-सी नेमत महसूस की? 🤍';

  @override
  String get gratitudeHint => 'जैसे: सुकून से एक कप चाय, या माँ का फ़ोन…';

  @override
  String get gratitudeSavedLabel => 'सहेजा गया ✓ — अल्हम्दुलिल्लाह';

  @override
  String get gratitudeNightlyTitle => 'हर रात एक सवाल';

  @override
  String get gratitudeNightlySub =>
      'ईशा के एक घंटे बाद शांत सूचना (यदि आज लिख दिया है तो नहीं आएगी)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'कृतज्ञता कार्ड — $month $year हि.';
  }

  @override
  String get gratitudeMonthEmpty =>
      'इस महीने अभी तक कोई नेमत नहीं लिखी गई। आज की पहली पंक्ति कार्ड शुरू करेगी 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return 'इस महीने $count नेमतें — महीने के अंत में आपका कार्ड साझा करने के लिए तैयार होगा।';
  }

  @override
  String get gratitudeShareCard => 'माह का कार्ड साझा करें';

  @override
  String get gratitudeHistoryTitle => 'आपकी नेमतें';

  @override
  String get gratitudeDeviceOnlyNote =>
      'आप जो कुछ भी लिखते हैं वह केवल आपके डिवाइस पर रहता है।';

  @override
  String get gratitudeImageError => 'छवि नहीं बनाई जा सकी';

  @override
  String gratitudeCardHeader(String month, String year) {
    return '$month $year हि. की नेमतें';
  }

  @override
  String get gratitudeCardSubtitle => 'उसकी नेमतों के लिए अल्हम्दुलिल्लाह 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'और $count अन्य…';
  }

  @override
  String get gratitudeCardFooter => 'ब़ुशरा ऐप';

  @override
  String get treasureTitle => 'ख़ज़ाने का संदूक';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ मेरा संग्रह ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'आपका जुमे का संदूक तैयार है!';

  @override
  String get treasureClosedTitle => 'संदूक बंद है';

  @override
  String get treasureReadySub =>
      'अंदर एक सरप्राइज़ है: एक दुर्लभ दुआ, तथ्य या लघु कथा';

  @override
  String treasureNextInDays(String days) {
    return 'अगला संदूक $days दिन बाद';
  }

  @override
  String get treasureOpenBtn => 'संदूक खोलें';

  @override
  String get treasureLocked => 'बंद है';

  @override
  String get treasureKindDua => '🤲 दुआ';

  @override
  String get treasureKindFact => '💡 तथ्य';

  @override
  String get treasureKindStory => '📖 कहानी';

  @override
  String get treasureRarityRare => 'दुर्लभ ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'विशेष ⭐⭐';

  @override
  String get treasureRarityCommon => 'सामान्य ⭐';

  @override
  String get treasureNewBanner => '🎉 नया ख़ज़ाना!';

  @override
  String get namesOfAllahTitle => 'अल्लाह के नाम';

  @override
  String get namesTestYourself => 'स्वयं की जाँच करें';

  @override
  String namesMemorizedProgress(String done, String total) {
    return '$total में से $done याद किए';
  }

  @override
  String get namesFilterMemorized => 'याद किए हुए';

  @override
  String get namesFilterRemaining => 'शेष';

  @override
  String get namesMemorizedCheck => 'याद हो गया ✓';

  @override
  String get namesMarkMemorized => 'मैंने याद कर लिया';

  @override
  String get namesLearnMore => 'और जानें';

  @override
  String namesPracticeScore(String score, String total) {
    return 'आपका स्कोर: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'अल्लाह के किस नाम का अर्थ है:';

  @override
  String get copiedToClipboard => 'कॉपी हो गया';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get save => 'सहेजें';

  @override
  String get back => 'वापस';

  @override
  String get adhanChooseMuadhin => 'मुअज़्ज़िन चुनें';

  @override
  String get adhanMuadhinDesc =>
      'नमाज़ का समय होने पर चयनित मुअज़्ज़िन की अज़ान बजेगी।';

  @override
  String get defaultLabel => 'डिफ़ॉल्ट';

  @override
  String get placeSearchHint => 'शहर, इलाका या पता खोजें…';

  @override
  String get placeLocateFailed => 'यह स्थान नहीं मिल सका, दूसरा आज़माएँ';

  @override
  String placeNoResults(String query) {
    return '“$query” के लिए कोई परिणाम नहीं';
  }

  @override
  String get mapCurrentLocFailed => 'आपका वर्तमान स्थान प्राप्त नहीं हो सका';

  @override
  String get mapPrayerLocationLabel => 'नमाज़ के समय का स्थान';

  @override
  String get mapFindingName => 'नाम खोजा जा रहा है…';

  @override
  String get mapPointOnMap => 'मानचित्र पर बिंदु';

  @override
  String get mapConfirmLocation => 'इस स्थान की पुष्टि करें';

  @override
  String get locHelpServiceOff => 'लोकेशन सेवा (GPS) बंद है';

  @override
  String get locHelpPermissionDenied => 'लोकेशन की अनुमति नहीं दी गई है';

  @override
  String get locHelpMockLocation => 'फ़ोन नकली (मॉक) लोकेशन का उपयोग कर रहा है';

  @override
  String get locHelpTzMismatch =>
      'स्थान डिवाइस के समय क्षेत्र से मेल नहीं खाता';

  @override
  String get locHelpInaccurate => 'फ़ोन सटीक स्थान प्राप्त नहीं कर सका';

  @override
  String get locHelpIntro =>
      'इन चरणों को क्रम से आज़माएँ (~95% समस्याएँ हल हो जाती हैं):';

  @override
  String get locHelpStepCommon =>
      'सुनिश्चित करें कि क्विक सेटिंग्स में लोकेशन चालू है।';

  @override
  String get locHelpStepGoogleAccuracy =>
      'सेटिंग्स → लोकेशन → Google लोकेशन सटीकता चालू करें।';

  @override
  String get locHelpStepAppPerm =>
      'सेटिंग्स → ऐप्स → ब़ुशरा → अनुमतियाँ → लोकेशन: उपयोग के दौरान + सटीक स्थान।';

  @override
  String get locHelpStepBattery =>
      'सेटिंग्स → बैटरी → ब़ुशरा → बिना किसी प्रतिबंध के बैकग्राउंड गतिविधि की अनुमति दें।';

  @override
  String get locHelpStepSamsungAccuracy =>
      'सेटिंग्स → लोकेशन → लोकेशन सेवाएँ → सटीकता सुधारें: Wi-Fi और ब्लूटूथ स्कैनिंग चालू करें।';

  @override
  String get locHelpStepPowerSaving =>
      'पावर सेविंग अस्थायी रूप से बंद करें, फिर पुनः प्रयास दबाएँ और खिड़की के पास ~20 सेकंड प्रतीक्षा करें।';

  @override
  String get locHelpStepMockOff =>
      'यदि डेवलपर विकल्पों में मॉक लोकेशन चालू है, तो उसे बंद कर दें।';

  @override
  String get locHelpStepHuawei =>
      'चालू करें: सेटिंग्स → लोकेशन → उन्नत → लोकेशन सटीकता सुधारें।';

  @override
  String get locHelpOpenAccuracy => 'लोकेशन सटीकता सेटिंग्स खोलें';

  @override
  String get locHelpOpenAppSettings => 'ऐप सेटिंग्स (अनुमतियाँ)';

  @override
  String get locHelpChooseCity => 'शहर मैन्युअल रूप से चुनें (100% विश्वसनीय)';

  @override
  String get ayahSajdaNote => 'यह आयत सज्दा-ए-तिलावत का स्थान है।';

  @override
  String get ayahPlayFromHere => 'यहाँ से चलाएँ (तिलावत के साथ चलें)';

  @override
  String get ayahMarkHighlightNote => 'बुकमार्क · हाइलाइट · नोट';

  @override
  String get surahInfoFetchFailed =>
      'क्षमा करें, इस सूरह की जानकारी प्राप्त नहीं की जा सकी।';

  @override
  String get surahInfoServerError => 'सर्वर से कनेक्ट करते समय एक त्रुटि हुई।';

  @override
  String get storageOf3Gb => '3 GB में से';

  @override
  String get prayerLocUpdatedPrecisely =>
      'आपका स्थान सटीक रूप से अपडेट हो गया ✓';

  @override
  String get prayerLocManual => 'मैन्युअल रूप से चुना गया';

  @override
  String get prayerLocDefault => 'डिफ़ॉल्ट स्थान (सटीक नहीं)';

  @override
  String get prayerLocNetwork => 'अनुमानित (नेटवर्क) — कृपया अपना शहर चुनें';

  @override
  String get prayerLocCached => 'अंतिम सहेजा गया स्थान';

  @override
  String get prayerLocAutoGps => 'स्वचालित (GPS)';

  @override
  String get prayerAlertTypeTitle => 'प्रत्येक नमाज़ के लिए अलर्ट प्रकार';

  @override
  String get prayerAlertTypeSub =>
      'पूर्ण अज़ान / छोटा अलर्ट / साइलेंट — लाइव प्रीव्यू के साथ';

  @override
  String get openAction => 'खोलें';

  @override
  String get checkNowAction => 'अभी जाँचें';

  @override
  String get willAdhanWorkSub =>
      'अनुमतियाँ, बैटरी, स्थान और अंतिम शेड्यूल जाँचें';

  @override
  String get chooseYourCityAction => 'अपना शहर चुनें';

  @override
  String get updateMyLocationAction => 'मेरा स्थान अपडेट करें';

  @override
  String get showOnMapAction => 'मानचित्र पर दिखाएँ';

  @override
  String get changeCityAction => 'शहर बदलें';

  @override
  String get wrongLocationAction => 'स्थान गलत है?';

  @override
  String get fridayRemindersTitle => 'जुमे के रिमाइंडर';

  @override
  String get fridayRemindersSub =>
      '5 अलर्ट: नबी ﷺ पर दुरूद और सूरह अल-कहफ़ (गुरुवार रात → अस्र)';

  @override
  String get fridayRemindersTimes =>
      'गुरुवार ईशा के बाद · फ़ज्र से पहले · सूर्योदय · ज़ुहर के बाद · अस्र के बाद';

  @override
  String get aboutTitle => 'ब़ुशरा के बारे में';

  @override
  String get aboutTagline =>
      'आपका दैनिक इस्लामी साथी • 100% मुफ़्त और विज्ञापन-मुक्त';

  @override
  String get aboutMissionTitle => 'हमारा उद्देश्य';

  @override
  String get aboutMissionBody =>
      'ब़ुशरा को आपके शांत आध्यात्मिक साथी के रूप में बनाया गया है; सटीक नमाज़ समय और अज़ान, क़ुरआन पाठ और चिंतन, आपके प्रार्थना उद्यान और ब़ुशरा पक्षी के माध्यम से नमाज़ की आदत, साथ ही सहाबा क्विज़ और अल्लाह के 99 नाम — पूरी तरह विज्ञापन-मुक्त वातावरण में।';

  @override
  String get aboutCoreFeatures => 'मुख्य विशेषताएँ';

  @override
  String get aboutFeatQuranTitle => 'पवित्र क़ुरआन और तफ़सीर';

  @override
  String get aboutFeatQuranSub =>
      'उस्मानी लिपि, सरल तफ़सीर, सूरह सूची और व्यक्तिगत ख़त्म योजनाएँ।';

  @override
  String get aboutFeatAudioTitle => 'क़ुरआन ऑडियो और ऑफ़लाइन डाउनलोड';

  @override
  String get aboutFeatAudioSub =>
      'प्रसिद्ध क़ारियों की मधुर तिलावत और बिना इंटरनेट सुनने के लिए पूर्ण सूरह डाउनलोड।';

  @override
  String get aboutFeatPrayerTitle =>
      'सटीक नमाज़ समय और 9 मुअज़्ज़िनों की अज़ान';

  @override
  String get aboutFeatPrayerSub =>
      'सटीक गणना, 9 प्रसिद्ध मुअज़्ज़िन आवाज़ें, स्मार्ट अज़ान बैनर और पूर्व-सूचनाएँ।';

  @override
  String get aboutFeatBirdTitle => 'ब़ुशरा साथी पक्षी';

  @override
  String get aboutFeatBirdSub =>
      'एक इंटरैक्टिव साथी जो आपकी नमाज़ों में साथ रहता है, मस्जिद जाता है और हदीसें लाता है।';

  @override
  String get aboutFeatGardenTitle => 'प्रार्थना उद्यान और निरंतरता';

  @override
  String get aboutFeatGardenSub =>
      'प्रत्येक नमाज़ के लिए एक पेड़ जो आपकी दैनिक नियमितता के साथ बढ़ता और खिलता है।';

  @override
  String get aboutFeatQuizTitle => 'सहाबा क्विज़ (365 दिन)';

  @override
  String get aboutFeatQuizSub =>
      'सीरत से दैनिक प्रश्न, कठिनाई स्तर, अंक और सम्मान पदकों के साथ।';

  @override
  String get aboutFeatNamesTitle => 'अल्लाह के 99 नाम';

  @override
  String get aboutFeatNamesSub =>
      'अल्लाह के 99 पवित्र नामों के अर्थ, व्याख्या और आध्यात्मिक चिंतन जानें।';

  @override
  String get aboutFeatChestTitle => 'जुमे का संदूक और साप्ताहिक ख़ज़ाने';

  @override
  String get aboutFeatChestSub =>
      'जुमे के लिए साप्ताहिक उपहार, नबवी सुन्नतें और आध्यात्मिक अनुस्मारक।';

  @override
  String get aboutFeatTasbihTitle => 'स्मार्ट तस्बीह और अज़कार';

  @override
  String get aboutFeatTasbihSub =>
      'सुबह-शाम के अज़कार, हिसनुल मुस्लिम और वाइब्रेशन के साथ डिजिटल तस्बीह।';

  @override
  String get aboutFeatQiblaTitle => 'सटीक क़िबला कम्पास';

  @override
  String get aboutFeatQiblaSub =>
      'आपके डिवाइस के सेंसर से पवित्र काबा की सटीक दिशा दिखाने वाला कम्पास।';

  @override
  String get aboutFeatRadioTitle => '165+ लाइव इस्लामी रेडियो';

  @override
  String get aboutFeatRadioSub =>
      'क़ुरआन, तफ़सीर और इस्लामी स्टेशनों की 24/7 लाइव स्ट्रीमिंग।';

  @override
  String get aboutFeatBattlesTitle => 'इंटरैक्टिव ग़ज़वात सिम्युलेटर';

  @override
  String get aboutFeatBattlesSub =>
      'इस्लाम के आरंभिक इतिहास के प्रमुख युद्धों का इंटरैक्टिव और ऐतिहासिक विवरण।';

  @override
  String get aboutFeatThemeTitle => 'जीवंत आकाश थीम';

  @override
  String get aboutFeatThemeSub =>
      'सूर्योदय, सूर्यास्त और आपके शहर के आकाश के अनुसार बदलने वाले रंग।';

  @override
  String get aboutConnectSection => 'जुड़ें और सहयोग करें';

  @override
  String get aboutRateTitle => 'Google Play पर ब़ुशरा को रेट करें';

  @override
  String get aboutRateSub =>
      'आपकी 5-स्टार समीक्षा अधिक लोगों तक ब़ुशरा पहुँचाने में मदद करती है';

  @override
  String get aboutShareTitle => 'प्रियजनों के साथ ब़ुशरा साझा करें';

  @override
  String get aboutShareSub =>
      'परिवार और मित्रों के साथ ऐप साझा कर पुण्य के भागी बनें';

  @override
  String get aboutShareMessage =>
      'ब़ुशरा: क़ुरआन, अज़ान और अज़कार के साथ आपका दैनिक इस्लामी साथी — 100% मुफ़्त और विज्ञापन-मुक्त:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'व्हाट्सएप सहायता';

  @override
  String get aboutWhatsappSub =>
      'नई सुविधाएँ सुझाएँ या कोई भी प्रतिक्रिया भेजें';

  @override
  String get aboutEmailTitle => 'डेवलपर को ईमेल करें';

  @override
  String get aboutLicensesTitle => 'ओपन सोर्स लाइसेंस';

  @override
  String get aboutLicensesSub => 'ब़ुशरा में प्रयुक्त ओपन-सोर्स लाइब्रेरीज़';

  @override
  String get aboutLegalese =>
      'ब़ुशरा अल्लाह की राह में एक निःशुल्क वक़्फ़ है • उम्मत को समर्पित';

  @override
  String get aboutDevelopedBy => 'निर्माता एवं डेवलपर';

  @override
  String get aboutDeveloperName => 'इंजी. महमूद अशरफ़';

  @override
  String get aboutDedicationBadge => 'सदक़ा-ए-जारिया • स्नेहिल स्मृति में';

  @override
  String get aboutDedicationPerson =>
      'कृपया मरहूमा के लिए रहमत और मग़फ़िरत की दुआ करें:\nब़ुशरा मोहम्मद';

  @override
  String get aboutDedicationDua =>
      '“अल्लाह उन्हें अपनी असीम रहमत और मग़फ़िरत अता करे, उनकी क़ब्र को जन्नत का बाग़ बनाए और उन्हें बिना हिसाब जन्नतुल फ़िरदौस में स्थान दे।”';

  @override
  String get aboutClosingDua =>
      '“ऐ अल्लाह, इस कार्य को केवल तेरी प्रसन्नता के लिए बना और इसे मेरे, मेरे माता-पिता तथा इसे फैलाने वाले सभी लोगों के लिए सदक़ा-ए-जारिया बना।”';

  @override
  String aboutVersionLine(String build, String version) {
    return 'संस्करण $version (बिल्ड $build)';
  }

  @override
  String get aboutFooterLove => 'उम्मत की सेवा में समर्पण के साथ निर्मित 🤍';

  @override
  String get privacyPermsSectionTitle => 'अनुमतियाँ और उनकी आवश्यकता';

  @override
  String get privacyPermsSectionSub =>
      'हम केवल धार्मिक सुविधाओं के सटीक संचालन हेतु आवश्यक अनुमतियाँ मांगते हैं:';

  @override
  String get privacyPermLocationTitle => 'स्थान अनुमति (वैकल्पिक)';

  @override
  String get privacyPermLocationReason =>
      'वैकल्पिक — सटीक नमाज़ समय, क़िबला दिशा और निकटतम मस्जिद के लिए उपयोग किया जाता है। आप कभी भी इसे अस्वीकार कर अपना शहर मैन्युअल रूप से चुन सकते हैं।';

  @override
  String get privacyPermLocationStatus => 'वैकल्पिक • मैन्युअल शहर';

  @override
  String get privacyPermNotifTitle => 'सूचना अनुमति';

  @override
  String get privacyPermNotifReason =>
      'अज़ान बजाने, पूर्व-सूचनाओं, दैनिक अज़कार और ब़ुशरा पोस्ट के संदेशों (यदि सक्षम हो) की सूचना देने के लिए।';

  @override
  String get privacyPermNotifStatus => 'अज़ान अलर्ट';

  @override
  String get privacyPermAlarmTitle => 'सटीक अलार्म अनुमति';

  @override
  String get privacyPermAlarmReason =>
      'Android पर फ़ोन स्लीप मोड में होने पर भी ठीक समय पर अज़ान बजाने के लिए आवश्यक।';

  @override
  String get privacyPermAlarmStatus => 'सटीक समय';

  @override
  String get privacyPermStorageTitle => 'स्टोरेज अनुमति';

  @override
  String get privacyPermStorageReason =>
      'बिना इंटरनेट सुनने के लिए डाउनलोड की गई क़ुरआन तिलावतें सहेजने हेतु।';

  @override
  String get privacyPermStorageStatus => 'ऑफ़लाइन ऑडियो';

  @override
  String get privacyPermMicTitle => 'माइक्रोफ़ोन और वॉइस खोज';

  @override
  String get privacyPermMicReason =>
      'वैकल्पिक, केवल क़ुरआन आयतों की वॉइस खोज के समय उपयोग होता है। आपकी आवाज़ कभी रिकॉर्ड या सहेजी नहीं जाती।';

  @override
  String get privacyPermMicStatus => 'वैकल्पिक • केवल खोज';

  @override
  String get privacyPermBatteryTitle => 'बैटरी सेवर से छूट';

  @override
  String get privacyPermBatteryReason =>
      'Android बैटरी प्रबंधन को बैकग्राउंड अज़ान अलार्म रोकने या विलंब करने से रोकता है।';

  @override
  String get privacyPermBatteryStatus => 'बैकग्राउंड सेवा';

  @override
  String get privacyGuaranteesTitle => 'डेटा और गोपनीयता की गारंटी';

  @override
  String get privacyGuaranteesSub => 'सिद्धांत जिनसे हम कभी समझौता नहीं करते:';

  @override
  String get privacyGuarLocalTitle => 'आपका डेटा केवल आपके डिवाइस पर रहता है';

  @override
  String get privacyGuarLocalDesc =>
      'आपकी नमाज़ें, उद्यान, क्विज़ अंक, ख़त्म योजना और तस्बीह केवल आपके डिवाइस पर रहते हैं। एकमात्र अपवाद वैकल्पिक ब़ुशरा पोस्ट है।';

  @override
  String get privacyGuarNoAdsTitle => '100% गैर-व्यावसायिक और विज्ञापन-मुक्त';

  @override
  String get privacyGuarNoAdsDesc =>
      'कोई विज्ञापन नेटवर्क नहीं, कोई ट्रैकिंग SDK नहीं, कोई मुद्रीकरण नहीं। अल्लाह की राह में शुद्ध वक़्फ़।';

  @override
  String get privacyGuarRadioTitle => 'सार्वजनिक और अधिकृत स्ट्रीम';

  @override
  String get privacyGuarRadioDesc =>
      'लाइव इस्लामी रेडियो और क़ुरआन ऑडियो विश्वसनीय सार्वजनिक इस्लामी स्रोतों से स्ट्रीम किए जाते हैं।';

  @override
  String get privacyGuarExternalTitle => 'बाहरी सेवाएँ और GPS बनाम IP';

  @override
  String get privacyGuarExternalDesc =>
      'ब़ुशरा आपका स्थान किसी सर्वर पर सहेजता नहीं है। आवश्यकता पड़ने पर निर्देशांक केवल AlAdhan, Open-Meteo या Google Maps/OpenStreetMap को भेजे जाते हैं।';

  @override
  String get privacyZeroServerTitle =>
      'आपकी सहमति से पहले सर्वर से कोई संपर्क नहीं';

  @override
  String get privacyZeroServerDesc =>
      'जब तक आप ब़ुशरा पोस्ट में स्पष्ट सहमति न दें, Firebase या नोटिफ़िकेशन टोकन कभी सक्रिय या भेजे नहीं जाते।';

  @override
  String get privacyManageTitle => 'अनुमतियाँ प्रबंधित करें';

  @override
  String get privacyOpenAppPermsTitle => 'ऐप अनुमति सेटिंग्स खोलें';

  @override
  String get privacyOpenAppPermsSub =>
      'सिस्टम सेटिंग्स में स्थान, माइक्रोफ़ोन, स्टोरेज और सूचना अनुमतियाँ बदलें';

  @override
  String get privacySystemNotifTitle => 'सिस्टम सूचना सेटिंग्स';

  @override
  String get privacySystemNotifSub =>
      'नोटिफ़िकेशन चैनल, अज़ान ध्वनि और लॉक-स्क्रीन बैनर कॉन्फ़िगर करें';

  @override
  String get privacyReadTermsTitle => 'पूर्ण नियम और शर्तें पढ़ें';

  @override
  String get privacyReadTermsSub =>
      'आधिकारिक उपयोग दिशानिर्देश और धार्मिक सामग्री की शर्तें';

  @override
  String get privacyFooterNote =>
      'हम आपकी गोपनीयता और सुरक्षा को अपनी गोपनीयता की तरह महत्व देते हैं। अल्लाह हमारे नेक आमाल क़बूल करे।';

  @override
  String get tasbihTitle => 'स्मार्ट तस्बीह';

  @override
  String tasbihGoalReached(String goal) {
    return 'माशाअल्लाह! आज का $goal का लक्ष्य पूरा हुआ 🎯';
  }

  @override
  String get tasbihNewBadge => 'नया बैज';

  @override
  String get tasbihYourGift => 'आपका उपहार';

  @override
  String get tasbihMayAllahAccept => 'अल्लाह इसे क़बूल करे 🤍';

  @override
  String get tasbihSeqComplete =>
      'विर्द पूरा हुआ — अल्लाह क़बूल करे।\n100 पूरा करने के लिए: “ला इलाहा इल्लल्लाह वहदहू ला शरीका लह, लहुल-मुल्कु व लहुल-हम्दु व हुवा अला कुल्लि शैइन क़दीर”';

  @override
  String get tasbihNextLabel => 'अगला';

  @override
  String get tasbihRestartTitle => 'क्या गिनती शून्य से शुरू करें?';

  @override
  String get tasbihRestartBody => 'आपकी कुल गिनती आँकड़ों में सुरक्षित रहेगी।';

  @override
  String get tasbihRestartAction => 'पुनः आरंभ';

  @override
  String get tasbihSeqFixedToast =>
      'नमाज़ के बाद के विर्द में चक्र संख्या निश्चित रहती है';

  @override
  String get tasbihEyesFreeToast => 'बिना देखे गिनती मोड — कहीं भी टैप करें';

  @override
  String get tasbihEyesFreeTip => 'बिना देखे गिनती';

  @override
  String get tasbihStatsTip => 'आँकड़े';

  @override
  String get tasbihSugFriday => 'आज जुमा है — नबी ﷺ पर अधिक दुरूद भेजें';

  @override
  String get tasbihSugMorning => 'सुबह का विर्द: सुब्हानल्लाह व बिहम्दिहि ×100';

  @override
  String get tasbihSugEvening => 'शाम का विर्द: सुब्हानल्लाह व बिहम्दिहि ×100';

  @override
  String get tasbihSugNight => 'अपने दिन का समापन इस्तिग़फ़ार से करें';

  @override
  String get tasbihSugTahlil => 'सर्वश्रेष्ठ ज़िक्र: ला इलाहा इल्लल्लाह';

  @override
  String get tasbihEndSetTip => 'विर्द समाप्त करें';

  @override
  String tasbihGoalRaised(String goal) {
    return 'दैनिक लक्ष्य $goal तक बढ़ाया गया 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count चक्र पूर्ण';
  }

  @override
  String get tasbihUndoTip => 'एक दाना वापस करें';

  @override
  String tasbihRoundPill(String count) {
    return 'चक्र: $count';
  }

  @override
  String get tasbihOpenCount => 'खुली गिनती';

  @override
  String get tasbihResetTip => 'रीसेट';

  @override
  String get tasbihGestureHint =>
      'कहीं भी टैप करें · या दाना खींचने के लिए ऊपर स्वाइप करें';

  @override
  String get tasbihExitTip => 'बाहर निकलें';

  @override
  String get tasbihTodayWord => 'आज';

  @override
  String get tasbihMyOwnDhikr => 'मेरा अपना ज़िक्र';

  @override
  String get tasbihTypeDhikrHint => 'अपना ज़िक्र या दुआ लिखें';

  @override
  String get addAction => 'जोड़ें';

  @override
  String get tasbihCustomCountTitle => 'कस्टम गिनती';

  @override
  String get tasbihCustomCountHint => 'उदा. 700';

  @override
  String get doneAction => 'हो गया';

  @override
  String get tasbihChooseDhikr => 'अपना ज़िक्र चुनें';

  @override
  String get tasbihAfterPrayerSet => 'नमाज़ के बाद का विर्द';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'आज $today · कुल $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'यह ज़िक्र हटाएँ?';

  @override
  String get tasbihRoundSizeTitle => 'चक्र का आकार';

  @override
  String get tasbihOpenInfinity => 'खुला ∞';

  @override
  String get tasbihCustomLabel => 'कस्टम';

  @override
  String get tasbihSettingsTitle => 'तस्बीह सेटिंग्स';

  @override
  String get tasbihHapticsLabel => 'प्रत्येक दाने पर कंपन';

  @override
  String get tasbihHapticOff => 'बंद';

  @override
  String get tasbihHapticSoft => 'हल्का';

  @override
  String get tasbihHapticStrong => 'तेज़';

  @override
  String get tasbihClickSound => 'हल्की क्लिक ध्वनि';

  @override
  String get tasbihDailyGoalLabel => 'दैनिक लक्ष्य';

  @override
  String get tasbihBeadMaterialLabel =>
      'दानों की सामग्री — लक्ष्यों और बैज से अनलॉक होती है';

  @override
  String get tasbihNewTag => 'नया';

  @override
  String get tasbihBadgeEarned => 'बधाई हो — बैज प्राप्त हुआ ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'इस बैज के उपहार';

  @override
  String get tasbihUseItAction => 'उपयोग करें';

  @override
  String get tasbihStatsTitle => 'तस्बीह के आँकड़े';

  @override
  String get tasbihLast7Days => 'पिछले 7 दिन';

  @override
  String get tasbihLast12Weeks => 'पिछले 12 सप्ताह';

  @override
  String get tasbihByDhikr => 'ज़िक्र के अनुसार';

  @override
  String get tasbihYourBadges => 'आपके बैज';

  @override
  String get tasbihAllTimeTitle => 'आपकी कुल तस्बीह';

  @override
  String get tasbihTitlePrefix => 'उपाधि';

  @override
  String get tasbihAllMilestonesPassed =>
      'आपने हर मील का पत्थर पार कर लिया — अल्लाह बरकत दे 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$target तक पहुँचने के लिए $left शेष';
  }

  @override
  String get tasbihThisWeek => 'इस सप्ताह';

  @override
  String get tasbihDayStreak => 'लगातार दिन';

  @override
  String get tasbihBestStreak => 'सर्वश्रेष्ठ श्रृंखला';

  @override
  String get tasbihRoundsLabel => 'पूर्ण चक्र';

  @override
  String get tasbihBestDay => 'सर्वश्रेष्ठ दिन';

  @override
  String get tasbihGoalsReached => 'पूर्ण लक्ष्य';

  @override
  String get tasbihSalawatLabel => 'दुरूद';

  @override
  String get tasbihBadgesLabel => 'बैज';

  @override
  String get tasbihLessLabel => 'कम';

  @override
  String get tasbihMoreLabel => 'अधिक';

  @override
  String get tasbihEmptyStats =>
      'अपनी पहली तस्बीह गिनें और हर ज़िक्र यहाँ दिखाई देगा 🌱';

  @override
  String get tasbihOtherAdhkar => 'अन्य अज़कार';

  @override
  String get tasbihNextReward => 'आपका अगला पुरस्कार';

  @override
  String get tasbihLeftWord => 'शेष';

  @override
  String get tasbihShareCardTitle => 'ब़ुशरा पर मेरी तस्बीह';

  @override
  String get tasbihShareTodaySub => 'आज की तस्बीह';

  @override
  String get deleteAction => 'हटाएँ';

  @override
  String get settingsLabel => 'सेटिंग्स';

  @override
  String get todayLabel => 'आज';

  @override
  String get shareAchievementTip => 'साझा करें';

  @override
  String get loadingEllipsis => 'लोड हो रहा है…';

  @override
  String get stopAction => 'रोकें';

  @override
  String get readerFollowAlongTip => 'तिलावत के साथ चलें';

  @override
  String get readerRepeatTip => 'दोहराएँ';

  @override
  String get readerRepeatEachAyah => 'प्रत्येक आयत दोहराएँ';

  @override
  String get readerRepeatEachSub => 'याद करने और दोहराने के लिए बहुत उपयोगी।';

  @override
  String get readerRepeatOff => 'बंद';

  @override
  String get readerRepeatEndless => 'निरंतर ∞';

  @override
  String get readerLoopSurah => 'सूरह दोहराएँ';

  @override
  String get readerAutoNextSurah => 'अगली सूरह पर अपने-आप जाएँ';

  @override
  String get readerSleepChip => 'नींद';

  @override
  String get readerEndOfSurah => 'सूरह के अंत में';

  @override
  String get readerAtEndOfSurah => 'सूरह समाप्त होने पर';

  @override
  String get readerBgLabel => 'पृष्ठभूमि';

  @override
  String get readerThemeAuto => 'ऑटो';

  @override
  String get readerThemePaper => 'गर्म कागज़';

  @override
  String get readerThemeWarmNight => 'गर्म रात';

  @override
  String get readerThemeBlack => 'काला';

  @override
  String get readerThemeSky => 'आकाश के अनुसार';

  @override
  String get readerThemeSkyHint =>
      'आपके स्थान के अनुसार मग़रिब से फ़ज्र तक अपने-आप गर्म रात्रि पृष्ठभूमि में बदल जाता है।';

  @override
  String get readerFontLabel => 'फ़ॉन्ट';

  @override
  String get readerFontSizeLabel => 'फ़ॉन्ट आकार';

  @override
  String get readerLineSpacingLabel => 'पंक्ति दूरी';

  @override
  String get readerTajweedTitle => 'तजवीद रंग';

  @override
  String get readerTajweedSub => 'रंग प्रमाणित तजवीद पाठ से लिए गए हैं।';

  @override
  String get readerTajweedMissingTitle => 'तजवीद डेटा उपलब्ध नहीं है';

  @override
  String get readerTajweedMissingBody =>
      'सटीकता बनाए रखने के लिए तजवीद रंग डेटा अभी शामिल नहीं है।';

  @override
  String get readerAutoScrollTitle => 'ऑटो-स्क्रॉल';

  @override
  String get readerFocusModeTitle => 'फ़ोकस मोड';

  @override
  String get readerFocusModeSub =>
      'ऊपरी और निचली पट्टी छिपाता है। वापस आने के लिए आँख के बटन पर टैप करें।';

  @override
  String get okAction => 'ठीक है';

  @override
  String get marksScreenTitle => 'मेरे निशान';

  @override
  String get marksNewCollection => 'नया संग्रह';

  @override
  String get marksCollectionNameHint => 'नाम';

  @override
  String get marksCollectionLabel => 'संग्रह';

  @override
  String get marksHighlightColorLabel => 'हाइलाइट रंग';

  @override
  String get marksNoteOptionalLabel => 'नोट (वैकल्पिक)';

  @override
  String get marksDeleteCollectionTitle => 'संग्रह हटाएँ?';

  @override
  String get marksDeleteCollectionBody =>
      'इसके निशान “बुकमार्क्स” में चले जाएँगे।';

  @override
  String get marksEmptyScreenHint =>
      'अभी कोई निशान नहीं है।\nपढ़ते समय किसी भी आयत पर टैप करें और “बुकमार्क · हाइलाइट · नोट” चुनें।';

  @override
  String get editAction => 'संपादित करें';

  @override
  String get marksListenAndFollow => 'सुनें और साथ चलें';

  @override
  String get moodAyahTitle => 'आपके मन के लिए आयत';

  @override
  String get moodHowDoYouFeel => 'अभी आप कैसा महसूस कर रहे हैं?';

  @override
  String get moodChooseSub => 'चुनें, और हम आपके अनुकूल आयतें दिखाएँगे।';

  @override
  String get moodWriteGratitude => 'आज का शुक्र लिखें';

  @override
  String get moodShuffle => 'क्रम बदलें';

  @override
  String get moodAudioError => 'ऑडियो नहीं चल सका';

  @override
  String get readingStatsTitle => 'मेरे आँकड़े';

  @override
  String get readingStatsTodayTime => 'आज का समय';

  @override
  String get readingStatsAyahsRead => 'पढ़ी/सुनी आयतें';

  @override
  String get readingStatsCalendar => 'पठन कैलेंडर';

  @override
  String readingStatsYourYear(String year) {
    return 'क़ुरआन के साथ आपका $year';
  }

  @override
  String get readingStatsShareSummary => 'अपना सारांश साझा करें';

  @override
  String get readingStatsShareFailed => 'साझा करना विफल रहा';

  @override
  String readingStatsMyYear(String year) {
    return 'क़ुरआन के साथ मेरा $year';
  }

  @override
  String get readingStatsWithQuran => 'क़ुरआन के साथ';

  @override
  String get readingStatsAyahsWord => 'आयतें';

  @override
  String get readingStatsActiveDays => 'सक्रिय दिन';

  @override
  String get readingStatsMostVisited => 'सबसे अधिक पढ़ी सूरह';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'पूर्ण ख़त्म: $count';
  }

  @override
  String get khatmaPlanTitle => 'ख़त्म योजना';

  @override
  String get khatmaSetupHeadline => 'अपने अनुसार ख़त्म-ए-क़ुरआन शुरू करें';

  @override
  String get khatmaSetupSub =>
      'हम मुसहफ़ (604 पृष्ठ) को दिनों में बाँटते हैं और पढ़ते समय प्रगति ट्रैक करते हैं।';

  @override
  String get khatmaPreset30Days => '30-दिवसीय ख़त्म';

  @override
  String get khatmaPresetRamadan => 'रमज़ान ख़त्म';

  @override
  String get khatmaPreset3Months => '3-माह का ख़त्म';

  @override
  String get khatmaPresetCustom => 'कस्टम अवधि';

  @override
  String khatmaDaysCount(String days) {
    return '$days दिन';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'आपका दैनिक विर्द ≈ $pages पृष्ठ';
  }

  @override
  String get khatmaStartDate => 'प्रारंभ तिथि';

  @override
  String get khatmaStartFromLast => 'जहाँ रुके थे वहीं से शुरू करें';

  @override
  String get khatmaStartFromLastSub => 'अन्यथा शुरुआत से आरंभ होगा।';

  @override
  String get khatmaRemindAfterFajr => 'फ़ज्र के बाद याद दिलाएँ';

  @override
  String get khatmaAfterFajrBy => 'फ़ज्र के बाद';

  @override
  String get khatmaStartBtn => 'ख़त्म शुरू करें';

  @override
  String khatmaAheadBy(String pages) {
    return 'योजना से $pages पृष्ठ आगे';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'योजना से $pages पृष्ठ पीछे';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return '$total में से दिन $day';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target पृष्ठ';
  }

  @override
  String get khatmaTodayWirdShort => 'आज का विर्द';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'आपके $behind पृष्ठ छूट गए। आज $remaining पढ़ें या शेष दिनों में बाँटें ($perDay पृष्ठ प्रतिदिन)।';
  }

  @override
  String get khatmaRespawnPlan => 'योजना पुनः बाँटें';

  @override
  String get khatmaOverdueNotice =>
      'योजना की अवधि समाप्त हो गई और पृष्ठ शेष हैं। 7 दिन की नई योजना से जारी रखें?';

  @override
  String get yesAction => 'हाँ';

  @override
  String get khatmasWord => 'ख़त्म';

  @override
  String get khatmaLast10NightsTitle => 'रमज़ान की अंतिम 10 रातों का रिमाइंडर';

  @override
  String get khatmaLast10NightsSub =>
      'हर रात ईशा के बाद सूचना, विषम रातों को विशेष रूप से दर्शाते हुए।';

  @override
  String get khatmaFinishedBtn => 'मैंने पूरा किया';

  @override
  String get khatmaDeletePlan => 'योजना हटाएँ';

  @override
  String get khatmaDeletePlanBody => 'इस योजना में आपकी प्रगति हटा दी जाएगी।';

  @override
  String get khatmaDuaText =>
      'ऐ अल्लाह, क़ुरआन के ज़रिए मुझ पर रहम फ़रमा और इसे मेरे लिए मार्गदर्शक, नूर और रहमत बना।';

  @override
  String get khatmaStartNewBtn => 'नया ख़त्म शुरू करें';

  @override
  String get quranSajdaToast =>
      '۩ सज्दा-ए-तिलावत का स्थान — इसे सुनने पर सज्दा करना मुस्तहब है।';

  @override
  String get quranCloseSurahTip => 'सूरह बंद करें';

  @override
  String get quranSearchTip => 'क़ुरआन में खोजें';

  @override
  String get quranSurahsListTip => 'सूरह सूची';

  @override
  String get quranShowBarsTip => 'पट्टियाँ दिखाएँ';

  @override
  String get quranSearchBarPlaceholder => 'शब्द, आयत, विषय या आवाज़ से खोजें…';

  @override
  String get quranCardKhatmaSub => 'आपके अनुसार दैनिक विर्द';

  @override
  String get quranCardMarksSub => 'बुकमार्क, हाइलाइट और नोट्स';

  @override
  String get quranCardMoodSub => 'आपकी भावना के अनुसार आयतें';

  @override
  String get quranCardStatsSub => 'क़ुरआन के साथ आपका वर्ष';

  @override
  String get recitationBgEnabled =>
      'बैकग्राउंड प्लेबैक चालू है, अब आप स्क्रीन लॉक कर सकते हैं';

  @override
  String get recitationCurrentAyah => 'वर्तमान आयत';

  @override
  String get recitationSelectReciter => 'क़ारी चुनें';

  @override
  String get searchRecitationFailed => 'तिलावत नहीं चलाई जा सकी';

  @override
  String get searchPickSecondCompare => 'दूसरी आयत चुनें और “तुलना करें” दबाएँ';

  @override
  String get searchFilterResults => 'परिणाम फ़िल्टर करें';

  @override
  String get searchSurahLabel => 'सूरह';

  @override
  String get searchAllSurahs => 'सभी सूरह';

  @override
  String get searchJuzLabel => 'पारा (जुज़)';

  @override
  String get searchAllJuz => 'सभी पारे';

  @override
  String get searchMakki => 'मक्की';

  @override
  String get searchMadani => 'मदनी';

  @override
  String get clearAction => 'साफ़ करें';

  @override
  String get applyAction => 'लागू करें';

  @override
  String get searchBoxHint => 'खोजें: शब्द, आयत, सूरह, विषय…';

  @override
  String get searchVoiceTip => 'वॉइस खोज';

  @override
  String get searchFilterTip => 'फ़िल्टर';

  @override
  String get searchPreparingIndex => 'क़ुरआन सूचकांक तैयार हो रहा है…';

  @override
  String get searchModeAnywhere => 'कहीं भी';

  @override
  String get searchModeStartsWith => 'आयत की शुरुआत';

  @override
  String get searchModeEndsWith => 'आयत के अंत में';

  @override
  String get searchScopeWholeQuran => 'संपूर्ण क़ुरआन';

  @override
  String get searchScopeSharedByMe => 'मेरे द्वारा साझा';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return '$surah $ayah से तुलना — दूसरी आयत चुनें';
  }

  @override
  String get searchNoMarksYet => 'अभी कोई निशान नहीं';

  @override
  String get searchNoSharedYet => 'आपने अभी तक कोई आयत साझा नहीं की है';

  @override
  String get searchScopeEmptySub =>
      'वे यहाँ दिखाई देंगी और आप उनमें खोज सकेंगे।';

  @override
  String searchVoiceClosest(String query) {
    return 'आपके कहे गए शब्दों के निकटतम आयतें: “$query”';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'क्या आपका आशय है: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'जब आप महसूस करें: $mood';
  }

  @override
  String get searchDirectResult => 'सीधा परिणाम';

  @override
  String get searchFromMarksNotes => 'आपके निशानों और नोट्स से';

  @override
  String searchPartialResults(String count) {
    return 'किसी आयत में सभी शब्द नहीं हैं — निकटतम $count परिणाम';
  }

  @override
  String searchResultsCount(String count) {
    return '$count परिणाम';
  }

  @override
  String get searchNoResultsSub =>
      'छोटा शब्द आज़माएँ, बिना ज़ेर-ज़बर लिखें या फ़िल्टर बदलें।';

  @override
  String searchShowMore(String count) {
    return 'और दिखाएँ ($count)';
  }

  @override
  String get searchSurahWordsTip => 'सूरह के शब्द';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count चुनिंदा आयतें';
  }

  @override
  String get searchRecentTitle => 'हाल की खोजें';

  @override
  String get searchTryTyping => 'लिखकर देखें…';

  @override
  String get searchByMoodTitle => 'अपनी भावना के अनुसार';

  @override
  String get searchTopicsTitle => 'विषय';

  @override
  String get searchVoiceTileTitle => 'आयत का कुछ हिस्सा याद है? बोलकर खोजें';

  @override
  String get searchVoiceTileSub => 'हम निकटतम आयतें सुझाएँगे';

  @override
  String get micConsentTitle => 'क़ुरआन में वॉइस खोज';

  @override
  String get micConsentSub =>
      'जो आयत याद है उसका हिस्सा पढ़ें और उसे तुरंत खोजें';

  @override
  String get micPillNoRecord => 'कोई रिकॉर्डिंग नहीं';

  @override
  String get micPillInstant => 'तुरंत खोज';

  @override
  String get micPillOptional => '100% वैकल्पिक';

  @override
  String get micRow1Title => 'केवल खोज के लिए आवाज़ से पाठ';

  @override
  String get micRow1Sub =>
      'माइक्रोफ़ोन केवल वॉइस खोज बटन दबाने पर ही सक्रिय होता है।';

  @override
  String get micRow2Title => 'आपकी गोपनीयता पूरी तरह सुरक्षित है';

  @override
  String get micRow2Sub =>
      'आपकी आवाज़ कभी रिकॉर्ड, सहेजी या ब़ुशरा सर्वर पर नहीं भेजी जाती।';

  @override
  String get micRow3Title => 'हमेशा आपके नियंत्रण में';

  @override
  String get micRow3Sub =>
      'आप डिवाइस सेटिंग्स से कभी भी माइक्रोफ़ोन अनुमति हटा सकते हैं।';

  @override
  String get micPermDeniedBanner =>
      'माइक्रोफ़ोन अनुमति पहले अस्वीकार की गई थी। इसे ऐप सेटिंग्स से चालू करें।';

  @override
  String get micDeniedOnceNote =>
      'अनुमति नहीं मिली। आप पुनः प्रयास कर सकते हैं या लिखकर खोज सकते हैं।';

  @override
  String get micAllowBtn => 'वॉइस खोज की अनुमति दें';

  @override
  String get micOpenSettingsBtn => 'ऐप सेटिंग्स खोलें';

  @override
  String get notNowAction => 'अभी नहीं';

  @override
  String get voiceUnavailableErr =>
      'स्पीच रिकग्निशन उपलब्ध नहीं है या माइक्रोफ़ोन अनुमति अस्वीकृत है।';

  @override
  String get voiceRecitePrompt => 'जो आयत याद है उसे पढ़ें';

  @override
  String get voiceListening => 'सुन रहा हूँ…';

  @override
  String get searchContextTip => 'संदर्भ';

  @override
  String get searchSimilarAyahsTip => 'समान आयतें';

  @override
  String get searchCompareAction => 'तुलना करें';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'सभी रूपों में $surahs सूरह की $ayahs आयतों में $occurrences बार आया है';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'मक्की: $makki · मदनी: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count अन्य सूरह';
  }

  @override
  String get searchCompareTwoTitle => 'दो आयतों की तुलना';

  @override
  String get searchCompareDiffHint =>
      'भिन्न शब्द लाल रंग में हाइलाइट किए गए हैं';

  @override
  String get searchSimilarSheetTitle => 'इस आयत से मिलती-जुलती आयतें';

  @override
  String get searchNoSimilarFound => 'कोई निकट समान आयत नहीं मिली।';

  @override
  String searchTopWordsTitle(String surah) {
    return '$surah में सबसे अधिक दोहराए गए शब्द';
  }

  @override
  String get searchTopWordsSub =>
      'व्युत्पन्न रूप समूहित हैं · सूरह में खोजने के लिए किसी शब्द पर टैप करें';

  @override
  String get hifzSystemBtn => 'हिफ़्ज़ प्रणाली';

  @override
  String get hifzSettingsTitle => 'हिफ़्ज़ सेटिंग्स';

  @override
  String get hifzDailyTargets => 'दैनिक लक्ष्य';

  @override
  String get hifzTimeLabel => 'समय';

  @override
  String hifzDailyNewLabel(String count) {
    return 'नया हिफ़्ज़ (बिना लक्ष्य): $count आयतें/दिन';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'प्रति पुनरावृत्ति सत्र अंश: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'दो पुनरावृत्तियों के बीच अधिकतम अंतराल: $days दिन';
  }

  @override
  String get hifzWhileLearning => 'सीखने के दौरान';

  @override
  String hifzRepeatListen(String count) {
    return 'प्रत्येक आयत की पुनरावृत्ति: $count बार';
  }

  @override
  String get hifzHintInReviews => 'पुनरावृत्ति में संकेत';

  @override
  String get hifzHintInReviewsSub =>
      'सुनाने से पहले अंश के शुरुआती शब्द दिखाएँ।';

  @override
  String get hifzRemindersSection => 'रिमाइंडर और प्रोत्साहन';

  @override
  String get hifzDailyNewReminder => 'दैनिक नए पाठ का रिमाइंडर';

  @override
  String get hifzReviewReminder => 'पुनरावृत्ति रिमाइंडर';

  @override
  String get hifzStreakProtection => 'श्रृंखला सुरक्षा (यदि अभ्यास नहीं किया)';

  @override
  String get hifzComebackTitle => 'विराम के बाद “आपकी याद आई” संदेश';

  @override
  String get hifzComebackSub =>
      '2, 4, 7, 14 दिन बिना अभ्यास के बाद सौम्य अनुस्मारक।';

  @override
  String get hifzReminderFootnote =>
      'प्रत्येक रिमाइंडर में प्रेरक हदीस या आयत होती है और कार्य पूरा होने पर स्वतः रद्द हो जाता है।';

  @override
  String get hifzStatsTitle => 'आँकड़े और उपलब्धियाँ';

  @override
  String get hifzAyahsMemorised => 'याद की गई आयतें';

  @override
  String get hifzStrengthLabel => 'मज़बूती';

  @override
  String get hifzReviewsDone => 'पूर्ण पुनरावृत्तियाँ';

  @override
  String get hifzNewThisWeek => 'इस सप्ताह नई आयतें';

  @override
  String get hifzTotalTime => 'कुल समय';

  @override
  String get hifzExamAverage => 'परीक्षा औसत';

  @override
  String get hifzLast30Days => 'पिछले 30 दिन';

  @override
  String get hifzLegendNew => 'नया';

  @override
  String get hifzLegendReview => 'पुनरावृत्ति';

  @override
  String get hifzExamsSection => 'परीक्षाएँ';

  @override
  String get hifzExamOral => 'मौखिक';

  @override
  String get hifzExamQuiz => 'क्विज़';

  @override
  String get hifzAchievementsSection => 'उपलब्धियाँ';

  @override
  String get hifzSearchSurahHint => 'सूरह खोजें…';

  @override
  String get hifzNewAchievementTitle => 'नई उपलब्धि!';

  @override
  String get alhamdulillahAction => 'अल्हम्दुलिल्लाह';

  @override
  String get hifzToReviewLabel => 'दोहराने को';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'आज: $newAyahs नई · $reviews दोहराई';
  }

  @override
  String get hifzBeginJourney => 'पहले हिस्से के साथ अपनी यात्रा शुरू करें 🌱';

  @override
  String get hifzReviewNowPrompt => 'भूलने से पहले अभी दोहरा लें';

  @override
  String get hifzReviewsDoneMsg => 'दोहराई पूरी हुई — बारकल्लाहु फ़ीक 🌟';

  @override
  String get hifzStartReview => 'दोहराई शुरू करें';

  @override
  String get hifzLearnNewBtn => 'नया याद करें';

  @override
  String get hifzYourGoalSection => 'आपका लक्ष्य';

  @override
  String get hifzSetGoalTitle => 'हिफ़्ज़ का लक्ष्य तय करें';

  @override
  String get hifzSetGoalSub =>
      'चुनें कि क्या और कब तक याद करना है — हम दैनिक हिस्सा तय कर याद दिलाएँगे।';

  @override
  String get hifzToolsSection => 'उपकरण';

  @override
  String get hifzQuizTitle => 'क्विज़';

  @override
  String get hifzQuizSub => 'खुद को परखें';

  @override
  String get hifzOralSub => 'शिक्षक या अभिभावक के लिए';

  @override
  String get hifzMyMapTitle => 'मेरा हिफ़्ज़';

  @override
  String get hifzMyMapSub => 'सूरह और पारे';

  @override
  String get hifzLast14Days => 'पिछले 14 दिन';

  @override
  String get hifzWeakestPortions => 'आपके सबसे कमज़ोर हिस्से';

  @override
  String get hifzReviewThem => 'इन्हें दोहराएँ';

  @override
  String get hifzGoalComplete => 'लक्ष्य पूरा हुआ — अल्हम्दुलिल्लाह 🎉';

  @override
  String get hifzGoalOverdue => 'समय-सीमा बीत गई — लक्ष्य बदलें या बढ़ाएँ';

  @override
  String hifzGoalAhead(String amount) {
    return 'सही राह पर — $amount आगे';
  }

  @override
  String hifzGoalBehind(String amount) {
    return '$amount पीछे — गति थोड़ी बढ़ाएँ';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days अध्ययन दिन शेष';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'आपकी गति से $date';
  }

  @override
  String get hifzRestDayToday => 'आज विश्राम का दिन है 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'आज: $perDay · पूरा $done';
  }

  @override
  String get hifzEditGoal => 'लक्ष्य बदलें';

  @override
  String get hifzGoalScreenTitle => 'हिफ़्ज़ का लक्ष्य';

  @override
  String get hifzWhatToMemorise => 'आप क्या याद करना चाहते हैं?';

  @override
  String get hifzRangeAmma => 'पारा अम्मा';

  @override
  String get hifzRangeJuz2930 => 'पारा 29 और 30';

  @override
  String get hifzRangeWholeQuran => 'पूरा क़ुरआन';

  @override
  String get hifzRangeJuzRange => 'पारा सीमा';

  @override
  String get hifzRangeSurahRange => 'सूरह सीमा';

  @override
  String get hifzFromJuz => 'पारा से';

  @override
  String get hifzToJuz => 'पारा तक';

  @override
  String get hifzStartFromEnd => 'सीमा के अंत से शुरू करें';

  @override
  String get hifzStartFromEndSub =>
      'शुरुआत के लिए सामान्य तरीका: अन-नास से अन-नबा तक (छोटी सूरह पहले)।';

  @override
  String get hifzTimeframeSection => 'आपकी समय-सीमा';

  @override
  String get hifzPickDateMode => 'मैं तारीख़ चुनूँगा';

  @override
  String get hifzPickPaceMode => 'मैं दैनिक गति चुनूँगा';

  @override
  String get hifzFinishByLabel => 'मैं तब तक पूरा करना चाहता हूँ';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'मेरी गति: $amount प्रतिदिन';
  }

  @override
  String get hifzRestDaysLabel => 'विश्राम के दिन (नया हिफ़्ज़ नहीं)';

  @override
  String get hifzDaySat => 'शनि';

  @override
  String get hifzDaySun => 'रवि';

  @override
  String get hifzDayMon => 'सोम';

  @override
  String get hifzDayTue => 'मंगल';

  @override
  String get hifzDayWed => 'बुध';

  @override
  String get hifzDayThu => 'गुरु';

  @override
  String get hifzDayFri => 'शुक्र';

  @override
  String get hifzYourPlanSection => 'आपकी योजना';

  @override
  String get hifzAlreadyMemorisedRange =>
      'आप यह पूरा हिस्सा पहले ही याद कर चुके हैं 🎉 कोई और चुनें।';

  @override
  String get hifzPlanTotalLabel => 'कुल';

  @override
  String get hifzPlanDoneLabel => 'याद';

  @override
  String get hifzPlanRemainingLabel => 'शेष';

  @override
  String get hifzPlanNewEachDay => 'प्रतिदिन नया';

  @override
  String get hifzPageUnit => 'पृष्ठ';

  @override
  String get hifzPlanFinishLabel => 'समाप्ति';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days अध्ययन दिन';
  }

  @override
  String get hifzDailyTimeLabel => 'दैनिक समय';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes मिनट (अनुमानित)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ यह गति अधिक है — मज़बूत हिफ़्ज़ के लिए रोज़ 12 आयतों से कम की सलाह है। अवधि थोड़ी बढ़ाएँ।';

  @override
  String get hifzSetGoalBtn => 'लक्ष्य तय करें';

  @override
  String get hifzUpdateGoalBtn => 'लक्ष्य अपडेट करें';

  @override
  String get hifzGoalSavedSnack =>
      'लक्ष्य सहेजा गया — हम आपको रोज़ याद दिलाएँगे 💚';

  @override
  String get hifzRemoveGoalBtn => 'लक्ष्य हटाएँ';

  @override
  String get hifzAlsoSection => 'इसके अलावा';

  @override
  String get hifzCurrentGoalLabel => 'आपका वर्तमान लक्ष्य';

  @override
  String get hifzCompleteTag => 'पूर्ण 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return '$amount आगे';
  }

  @override
  String hifzBehindByShort(String amount) {
    return '$amount पीछे';
  }

  @override
  String get hifzAddWhatIKnow => 'जो याद है जोड़ें';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz पूर्ण पारे  ·  $surahs पूर्ण सूरह';
  }

  @override
  String get hifzJuzPlural => 'पारे';

  @override
  String get hifzSurahsPlural => 'सूरह';

  @override
  String get hifzTapSurahHint => 'विवरण के लिए सूरह पर टैप करें';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total आयतें याद';
  }

  @override
  String get hifzNothingInSurahYet => 'इस सूरह में अभी कुछ याद नहीं किया गया।';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'आयतें $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'अगला';

  @override
  String get hifzNowLabel => 'अभी';

  @override
  String get hifzReviewAction => 'दोहराएँ';

  @override
  String get hifzRemovePortionTitle => 'याद किए गए से हटाएँ?';

  @override
  String get hifzRemovePortionBody => 'यह हिस्सा दोहराई प्रणाली से हट जाएगा।';

  @override
  String get hifzImportTitle => 'जो पहले से याद है जोड़ें';

  @override
  String get hifzImportSub =>
      'हम इसे हिस्सों में बाँटकर आने वाले दिनों में दोहराई फैला देंगे ताकि बोझ न बने।';

  @override
  String hifzJuzNum(String num) {
    return 'पारा $num';
  }

  @override
  String get hifzFromPrefix => 'से';

  @override
  String get hifzToPrefix => 'तक';

  @override
  String get hifzHowWellKnow => 'आपको यह कितना याद है?';

  @override
  String get hifzLevelWeak => 'कमज़ोर';

  @override
  String get hifzLevelMedium => 'मध्यम';

  @override
  String get hifzLevelStrong => 'मज़बूत';

  @override
  String get hifzAlreadyAddedRange => 'यह सीमा पहले ही जोड़ी जा चुकी है।';

  @override
  String hifzPortionsAddedSnack(String count) {
    return 'आपकी दोहराई में $count हिस्से जोड़े गए 💚';
  }

  @override
  String get hifzReviewTitle => 'दोहराई';

  @override
  String get hifzAudioPlayError => 'ऑडियो नहीं चल सका';

  @override
  String get hifzAudioConnError => 'ऑडियो नहीं चल सका — कनेक्शन जाँचें';

  @override
  String get hifzNothingToReview => 'आज दोहराने को कुछ नहीं 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'आपका हिफ़्ज़ सुरक्षित है। नया हिस्सा याद करें या परीक्षा दें।';

  @override
  String get hifzPracticeAgain => 'फिर अभ्यास';

  @override
  String get hifzReciteThenShow =>
      'पूरा हिस्सा ज़बानी पढ़ें, फिर “दिखाएँ” टैप करें';

  @override
  String get hifzHintLabel => 'संकेत';

  @override
  String get hifzShowBtn => 'दिखाएँ';

  @override
  String get hifzRepeatedNext => 'दोहराया — अगला';

  @override
  String get hifzHowWellRecalled => 'आपको कितना अच्छे से याद आया?';

  @override
  String get hifzGradeForgot => 'भूल गया';

  @override
  String get hifzGradeHard => 'कठिन';

  @override
  String get hifzGradeGood => 'अच्छा';

  @override
  String get hifzGradeEasy => 'आसान';

  @override
  String get hifzSolidLabel => 'पक्का';

  @override
  String get hifzSessionTime => 'सत्र समय';

  @override
  String hifzLeftKeepGoing(String count) {
    return '$count शेष — जारी रखें';
  }

  @override
  String get hifzLearnTitle => 'नया हिफ़्ज़';

  @override
  String get hifzLearnIntro =>
      'हम कदम-दर-कदम साथ चलेंगे: सुनें, पढ़ें, फिर कम संकेतों के साथ ज़बानी दोहराएँ।';

  @override
  String get hifzSuggestedToday => 'आज का सुझाव';

  @override
  String get hifzGoalShortLabel => 'लक्ष्य';

  @override
  String get hifzDayUnit => 'दिन';

  @override
  String get hifzFromAyah => 'आयत से';

  @override
  String get hifzToAyah => 'आयत तक';

  @override
  String get hifzLongPortionWarn =>
      'यह हिस्सा लंबा है — 15 आयतों तक याद करना आसान होता है।';

  @override
  String get hifzOverlapWarn =>
      'इस सीमा का कुछ हिस्सा पहले से याद है। दूसरी सीमा चुनें।';

  @override
  String get hifzStartMemorising => 'हिफ़्ज़ शुरू करें';

  @override
  String get hifzStep1Listen => '1) सुनें';

  @override
  String hifzStep1Hint(String times) {
    return 'पाठ देखते हुए ध्यान से सुनें। यह $times बार दोहराया जाएगा।';
  }

  @override
  String get hifzStep2Read => '2) ज़ोर से पढ़ें';

  @override
  String get hifzStep2Hint =>
      'आयत को 3 बार ज़ोर से पढ़ें और हर बार “मैंने पढ़ा” टैप करें।';

  @override
  String hifzStep3Recall(String level) {
    return '3) ज़बानी — स्तर $level / 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'पूरी तरह छिपा है। ज़बानी पढ़ें, फिर जाँचें।';

  @override
  String get hifzStep3PartialHidden =>
      'कुछ शब्द छिपे हैं। ज़बानी आयत पूरी करें, फिर जाँचें।';

  @override
  String get hifzStep4Chain => '4) आयतों को जोड़ें';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'आयत $from से $to तक लगातार ज़बानी पढ़ें, फिर जाँचें।';
  }

  @override
  String get hifzKnowItTestMe => 'मुझे याद है — परीक्षा लें';

  @override
  String get hifzPlayBtn => 'चलाएँ';

  @override
  String get hifzIListenedNext => 'सुन लिया — अगला';

  @override
  String get hifzSkipAudio => 'ऑडियो छोड़ें';

  @override
  String hifzIReadItCount(String count) {
    return 'मैंने पढ़ा ($count/3)';
  }

  @override
  String get hifzGreatNext => 'बढ़िया — अगला';

  @override
  String get hifzCheckBtn => 'जाँचें';

  @override
  String get hifzTryAgainBtn => 'फिर प्रयास करें';

  @override
  String get hifzGotItBtn => 'सही रहा';

  @override
  String get hifzOverlapSaveErr =>
      'सहेजा नहीं जा सका: यह पहले से याद हिस्से से मिलता है।';

  @override
  String get hifzMemorisedDoneTitle => 'माशाअल्लाह! आपने याद कर लिया';

  @override
  String get hifzSrsReminderInfo =>
      'हम कल, फिर 3 दिन बाद, फिर एक सप्ताह बाद याद दिलाएँगे ताकि इंशाअल्लाह पक्का हो जाए।';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'आज: $todayNew · लक्ष्य प्रगति $pct';
  }

  @override
  String get hifzLearnNextPortion => 'अगला हिस्सा याद करें';

  @override
  String get hifzExamTitle => 'परीक्षा';

  @override
  String get hifzScopeMine => 'मेरा हिफ़्ज़';

  @override
  String get hifzScopeWeakest => 'सबसे कमज़ोर';

  @override
  String get hifzExamTooLittle =>
      'सामग्री बहुत कम है। और याद करें या कोई सूरह/पारा चुनें।';

  @override
  String get hifzExamPrepError => 'इस सीमा के लिए प्रश्न तैयार नहीं हो सके।';

  @override
  String get hifzExamTestHeading => 'अपना हिफ़्ज़ परखें';

  @override
  String get hifzOralExaminerTab => 'मौखिक (परीक्षक)';

  @override
  String get hifzOralDesc =>
      'शिक्षक या अभिभावक के लिए: छात्र पढ़ता है और परीक्षक 100 में से अंक देता है।';

  @override
  String get hifzQuizDesc =>
      'असली हिफ़्ज़ परखने के लिए मिलते-जुलते विकल्पों वाले विविध प्रश्न।';

  @override
  String get hifzScopeSection => 'दायरा';

  @override
  String get hifzNumPrompts => 'हिस्सों की संख्या';

  @override
  String get hifzNumQuestions => 'प्रश्नों की संख्या';

  @override
  String get hifzOralAyahsPrompt => 'हर संकेत के बाद कितनी आयतें पढ़नी हैं';

  @override
  String get hifzQuestionTypes => 'प्रश्नों के प्रकार';

  @override
  String get hifzTimedLabel => 'समयबद्ध (प्रति प्रश्न 30 सेकंड)';

  @override
  String get hifzStartExamBtn => 'परीक्षा शुरू करें';

  @override
  String get hifzRecentExams => 'हाल की परीक्षाएँ';

  @override
  String get hifzPlayAgain => 'फिर सुनें';

  @override
  String get hifzCorrectFeedback => 'सही जवाब! ✓';

  @override
  String get hifzTimeUpFeedback => 'समय समाप्त ⏱';

  @override
  String get hifzRightAnswerLabel => 'सही उत्तर:';

  @override
  String get hifzSeeResultBtn => 'परिणाम देखें';

  @override
  String get hifzNextBtn => 'अगला';

  @override
  String get hifzReadToStudent => 'यह आयत छात्र को पढ़कर सुनाएँ:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'छात्र से आयत $from से $to तक ज़बानी आगे पढ़ने को कहें।';
  }

  @override
  String get hifzShowAnswerExaminer => 'परीक्षक को उत्तर दिखाएँ';

  @override
  String get hifzScoreStudent => 'छात्र के पाठ को अंक दें:';

  @override
  String get hifzOralFlawless => 'बेदाग़';

  @override
  String get hifzOralHesitant => 'हिचकिचाहट';

  @override
  String get hifzOralMistakes => 'ग़लतियाँ';

  @override
  String get hifzOralFailed => 'नहीं आया';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$total में से $score अंक';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$total में से $score सही';
  }

  @override
  String get hifzResultExcellent => 'माशाअल्लाह, मज़बूत हिफ़्ज़ 🌟';

  @override
  String get hifzResultGood =>
      'अच्छा — कमज़ोर हिस्सों को पक्का करने के लिए दोहराएँ।';

  @override
  String get hifzResultNeedsWork =>
      'कोई बात नहीं — यह परीक्षा दिखाती है कि क्या दोहराना है। यह जल्द फिर आएगा।';

  @override
  String get hifzYourAverage => 'आपका औसत';

  @override
  String hifzYourMistakesCount(String count) {
    return 'आपकी ग़लतियाँ ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'जो हिस्से छूटे वे अपने आप आज की दोहराई में जुड़ गए।';

  @override
  String get hifzSpotsToRevise => 'दोहराने योग्य स्थान';

  @override
  String get hifzNewExamBtn => 'नई परीक्षा';

  @override
  String hifzReviewNowCount(String count) {
    return 'अभी दोहराएँ ($count)';
  }

  @override
  String get sahabaTitle => 'सहाबी को पहचानें';

  @override
  String get sahabaDiffEasy => 'आसान';

  @override
  String get sahabaDiffMedium => 'मध्यम';

  @override
  String get sahabaDiffHard => 'कठिन';

  @override
  String sahabaTodayDate(String date) {
    return 'आज • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'कल • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return '2 दिन पहले • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days दिन पहले • $date';
  }

  @override
  String get sahabaGreetMorning => 'सुप्रभात';

  @override
  String get sahabaGreetAfternoon => 'शुभ दोपहर';

  @override
  String get sahabaGreetEvening => 'शुभ संध्या';

  @override
  String get sahabaJourneyBeginsTitle => 'आपकी यात्रा अब शुरू होती है';

  @override
  String get sahabaJourneyBeginsBody =>
      'अपना पहला पदक पाने के लिए आज के प्रश्न का उत्तर दें।';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'आपकी $days दिन की शृंखला इंतज़ार कर रही है';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'इसे बनाए रखने और +5 बोनस अंक पाने के लिए आधी रात से पहले उत्तर दें।';

  @override
  String get sahabaTodayReadyBody =>
      'आज का प्रश्न तैयार है। कुछ मिनट बड़ा फ़र्क़ डालते हैं।';

  @override
  String get sahabaChestReadyTitle => 'आपका संदूक तैयार है!';

  @override
  String get sahabaChestReadyBody =>
      'दैनिक कार्य पूरे हुए। मुफ़्त मदद के लिए अखाड़े में संदूक खोलें।';

  @override
  String get sahabaAlmostRankTitle => 'नई रैंक के क़रीब';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return '“$rank” तक पहुँचने के लिए केवल $pts अंक शेष।';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'आपके $count छूटे हुए प्रश्न हैं';
  }

  @override
  String get sahabaMissedCountBody =>
      'हर सही उत्तर, पुराना भी, नया पदक खोलता है।';

  @override
  String get sahabaOutstandingTitle => 'उत्कृष्ट प्रदर्शन';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'अब तक आपकी सटीकता $pct% है। जारी रखें!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'आज बढ़िया किया';

  @override
  String get sahabaWellDoneTodayBody =>
      'हर प्रश्न आपको सहाबा की जीवनी के करीब लाता है। कल मिलते हैं, इंशाअल्लाह।';

  @override
  String get sahabaSeerahRanks => 'सीरत रैंक';

  @override
  String get sahabaSeerahRanksSub =>
      'हर सही उत्तर आपको अगली रैंक के क़रीब लाता है';

  @override
  String get sahabaYourRankUpper => 'आपकी रैंक';

  @override
  String get sahabaPointsUnit => 'अंक';

  @override
  String get sahabaPtsShort => 'अंक';

  @override
  String get sahabaHighestRankReached => '👑 आप सर्वोच्च रैंक पर पहुँच गए';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$rank तक $pts अंक';
  }

  @override
  String get sahabaStatAnswered => 'उत्तरित';

  @override
  String get sahabaStatAccuracy => 'सटीकता';

  @override
  String get sahabaStatMedals => 'पदक';

  @override
  String get sahabaArenaTitle => 'चुनौती अखाड़ा';

  @override
  String get sahabaArenaDefaultSub => 'दैनिक 10 • सर्वाइवल • कार्य और पुरस्कार';

  @override
  String get sahabaArenaChestSub => '🎁 आपका संदूक तैयार है! अभी खोलें';

  @override
  String get sahabaArenaDailyWaiting => 'आपका दैनिक 10 इंतज़ार कर रहा है';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'दैनिक 10 पूरा करें • $left शेष';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'आपका सर्वाइवल रिकॉर्ड: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 आज का प्रश्न';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts अंक';
  }

  @override
  String get sahabaWellDone => 'शाबाश!';

  @override
  String get sahabaNotThisTime => 'इस बार नहीं';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'उत्तर: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'क्या आप जानते हैं?';

  @override
  String get sahabaNiceTry => 'अच्छा प्रयास! हर दिन एक नया अवसर है 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'छूटा प्रश्न ($count शेष)';
  }

  @override
  String get sahabaFinishedAll => '🎉 आपने सभी उपलब्ध प्रश्न पूरे कर लिए';

  @override
  String get sahabaNewQuestionIn => 'नया प्रश्न ';

  @override
  String get sahabaAcedToday => 'आपने आज की चुनौती जीत ली!';

  @override
  String get sahabaAttemptDone => 'आज का प्रयास पूरा हुआ';

  @override
  String get sahabaKeepStreakTomorrow =>
      'अपनी शृंखला बनाए रखने के लिए कल फिर आएँ 🔥';

  @override
  String get sahabaTomorrowNewChance => 'कल एक नया अवसर है, इंशाअल्लाह';

  @override
  String get sahabaTomorrowQuestionIn => 'कल का प्रश्न ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'छूटे प्रश्न का उत्तर दें ($count)';
  }

  @override
  String get sahabaYourJourney => 'आपकी यात्रा';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'पिछले $days दिन • $ok सही';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 छूटे हुए प्रश्न ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'कभी भी आधे अंकों के लिए उत्तर दें और पदक खोलें';

  @override
  String get sahabaStartBtn => 'शुरू करें';

  @override
  String get sahabaShowMoreBtn => 'और दिखाएँ';

  @override
  String get sahabaMedalsTitle => '🏅 पदक और उपहार';

  @override
  String get sahabaAllMedalsCollected => '👑 आपने सभी पदक जीत लिए, माशाअल्लाह!';

  @override
  String get sahabaNextMedalHint => 'एक सही उत्तर अगला पदक खोलता है';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 यह पदक खोलने के लिए $count और सही उत्तर चाहिए';
  }

  @override
  String get sahabaCorrectExcl => 'सही उत्तर!';

  @override
  String get sahabaNewMedal => 'नया पदक';

  @override
  String get sahabaNewRankUnlocked => 'नई रैंक खुली!';

  @override
  String get sahabaThanksBtn => 'धन्यवाद!';

  @override
  String get sahabaMedalWord => 'पदक';

  @override
  String get sahabaYouBadge => 'आप';

  @override
  String get sahabaStartingRank => 'शुरुआती रैंक';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts अंक शेष';
  }

  @override
  String get sahabaGotItBadge => 'सही था';

  @override
  String get sahabaMissedBadge => 'चूक गए';

  @override
  String sahabaDiffUpToast(String level) {
    return 'कठिनाई बढ़ी: $level';
  }

  @override
  String get sahabaCombo5Toast => 'कॉम्बो! लगातार 5 सही';

  @override
  String get sahabaOnFire3Toast => 'ज़बरदस्त! लगातार 3';

  @override
  String sahabaInARowToast(String count) {
    return 'लगातार $count, शानदार!';
  }

  @override
  String get sahabaLeaveTitle => 'चुनौती छोड़ें?';

  @override
  String get sahabaLeaveDailyBody =>
      'वर्तमान प्रश्न ग़लत गिना जाएगा। बाकी आप आज बाद में जारी रख सकते हैं। घड़ी चलती रहती है।';

  @override
  String get sahabaLeaveSurvivalBody =>
      'आपका वर्तमान प्रयास समाप्त होगा; आपका सर्वश्रेष्ठ स्कोर सहेजा जा चुका है।';

  @override
  String get sahabaKeepPlaying => 'खेल जारी रखें';

  @override
  String get sahabaLeaveBtn => 'बाहर निकलें';

  @override
  String get sahabaArenaSubtitle =>
      'दबाव में सहाबा के बारे में अपना ज्ञान परखें';

  @override
  String sahabaBestLabel(String best) {
    return 'सर्वश्रेष्ठ $best';
  }

  @override
  String get sahabaSkipWord => 'छोड़ें';

  @override
  String get sahabaDaily10Title => 'दैनिक 10';

  @override
  String get sahabaDaily10Sub => 'सभी के लिए समान प्रश्न • एक प्रयास';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'जारी रखें • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'चुनौती शुरू करें';

  @override
  String get sahabaDaily10Rule =>
      'प्रति प्रश्न 20 सेकंड। बीच में छोड़ने पर ग़लत गिना जाएगा।';

  @override
  String get sahabaNextChallengeIn => 'अगली चुनौती ';

  @override
  String get sahabaCopyChallengeFriends =>
      'परिणाम कॉपी करें और दोस्तों को चुनौती दें';

  @override
  String get sahabaSurvivalTitle => 'सर्वाइवल';

  @override
  String get sahabaSurvivalDesc =>
      '3 जीवन और आसान से कठिन होते प्रश्न। आप कितनी दूर जा सकते हैं?';

  @override
  String get sahabaStartSurvivalBtn => 'सर्वाइवल शुरू करें';

  @override
  String get sahabaDailyQuestsTitle => 'दैनिक कार्य';

  @override
  String get sahabaDailyQuestsSub => 'संदूक खोलने के लिए सभी पूरे करें';

  @override
  String get sahabaQuestAnswerToday => 'आज के प्रश्न का उत्तर दें';

  @override
  String get sahabaQuestFinishDaily10 => 'दैनिक 10 पूरा करें';

  @override
  String get sahabaQuest5InRow => 'लगातार 5 सही उत्तर';

  @override
  String get sahabaChestStreak => '🔥 संदूक शृंखला';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • 7वें दिन बड़ा संदूक';
  }

  @override
  String get sahabaChestOpenedToday => 'आज का संदूक खुल गया';

  @override
  String get sahabaOpenChestBtn => 'संदूक खोलें (मुफ़्त मदद)';

  @override
  String get sahabaFinishQuestsChest => 'संदूक खोलने के लिए कार्य पूरे करें';

  @override
  String get sahabaGetReady => 'तैयार हो जाएँ…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec से';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'प्रश्न $num / $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'प्रश्न $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'समय समाप्त!';

  @override
  String get sahabaWrongAnswer => 'ग़लत उत्तर';

  @override
  String get sahabaResultsBtn => 'परिणाम';

  @override
  String get sahabaGradePerfect => 'उत्तम!';

  @override
  String get sahabaGradeExcellent => 'शानदार!';

  @override
  String get sahabaGradeGood => 'अच्छा प्रयास';

  @override
  String get sahabaGradeTomorrow => 'कल और बेहतर होगा';

  @override
  String get sahabaGradeNewRecord => 'नया रिकॉर्ड!';

  @override
  String get sahabaGradeChampion => 'सीरत चैंपियन';

  @override
  String get sahabaGradeWarrior => 'साहसी योद्धा';

  @override
  String get sahabaGradeGoodStart => 'अच्छी शुरुआत';

  @override
  String get sahabaDaily10ResultTitle => 'दैनिक 10 परिणाम';

  @override
  String get sahabaSurvivalOverTitle => 'सर्वाइवल समाप्त';

  @override
  String get sahabaPersonalBestBadge => 'व्यक्तिगत रिकॉर्ड';

  @override
  String get sahabaCombo5TodayBadge => 'आज कॉम्बो ×5';

  @override
  String get sahabaStatCorrect => 'सही';

  @override
  String get sahabaStatWrong => 'ग़लत';

  @override
  String get sahabaStatYourBest => 'आपका रिकॉर्ड';

  @override
  String get sahabaStatTopStage => 'शीर्ष स्तर';

  @override
  String get sahabaPlayAgainBtn => 'फिर खेलें';

  @override
  String get sahabaBackToArena => 'अखाड़े पर वापस जाएँ';

  @override
  String get sahabaGrandChest => 'महा संदूक!';

  @override
  String get sahabaChestOpened => 'संदूक खुल गया!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 संदूक शृंखला: $days दिन';
  }

  @override
  String get sahabaAwesomeBtn => 'शानदार!';

  @override
  String get lifeUndoAction => 'पूर्ववत करें';

  @override
  String get lifeRamadanTitle => 'रमज़ान की नीयतें';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 माशाअल्लाह! आज की नीयतें पूरी हुईं';

  @override
  String get lifeIntentionRemoved => 'नीयत हटाई गई';

  @override
  String get lifeSealTitle => 'अपनी नीयतें सील करें 🔒';

  @override
  String get lifeSealBody =>
      'सील की गई नीयतें 1 रमज़ान तक छिपी और लॉक रहती हैं, फिर रोज़ाना ट्रैक करने के लिए खुलती हैं। बाद में भी नई जोड़ सकते हैं।';

  @override
  String get lifeNotYetBtn => 'अभी नहीं';

  @override
  String get lifeSealBtn => 'सील करें';

  @override
  String get lifeNextRamadanTitle => 'अगला रमज़ान 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'आपका परिणाम ($pct%) इतिहास में सहेजा जाएगा। क्या $count अधूरी नीयतें अगले साल ले जाएँ?';
  }

  @override
  String get lifeStartFreshBtn => 'नए सिरे से शुरू';

  @override
  String get lifeCarryOverBtn => 'आगे ले जाएँ';

  @override
  String get lifeNewIntention => 'नई नीयत';

  @override
  String get lifeEditIntention => 'नीयत संपादित करें';

  @override
  String get lifeIntentionHint => 'जैसे: दो बार क़ुरआन ख़त्म करना';

  @override
  String get lifeTrackDailyTitle => 'रमज़ान के हर दिन ट्रैक करें';

  @override
  String get lifeTrackDailySub => '30 खाने, हर दिन एक निशान लगाएँ';

  @override
  String get lifeOneTimeGoalSub => 'एक बार का लक्ष्य';

  @override
  String get lifeQuickIdeas => 'त्वरित विचार';

  @override
  String get lifeWriteFirstIntention =>
      'अपनी पहली नीयत लिखें।\nहर नीयत को आप ट्रैक और संपादित कर सकते हैं।';

  @override
  String get lifeAddOneTap => 'एक टैप में जोड़ें';

  @override
  String lifeUntilRamadan(String year) {
    return 'रमज़ान $year हिजरी में शेष';
  }

  @override
  String get lifeDaysWord => 'दिन';

  @override
  String get lifePrepareRamadanSub =>
      'अभी तैयारी करें; जो रमज़ान की योजना बनाता है वह साफ़ दिल और स्पष्ट नीयत से उसका स्वागत करता है।';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count सील नीयतें 1 रमज़ान की प्रतीक्षा में हैं';
  }

  @override
  String get lifeSealWrittenBtn => 'लिखी नीयतें सील करें';

  @override
  String get lifeRamadanKareem => 'रमज़ान करीम 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'दिन $day / 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 आख़िरी दस रातें: मेहनत करें और विषम रातों में शब-ए-क़द्र तलाशें।';

  @override
  String get lifeSmallDeedToday => 'आज का छोटा नेक काम';

  @override
  String get lifeEidMubarakHeading => '🌙 ईद मुबारक। कैसा रहा?';

  @override
  String get lifeAfterMsgGreat =>
      'माशाअल्लाह! बरकत वाला रमज़ान। अल्लाह आपको इसके बाद भी कायम रखे।';

  @override
  String get lifeAfterMsgGood =>
      'अच्छे कदम। जो छूट गया वह रमज़ान के बाद निरंतरता से पूरा होगा।';

  @override
  String get lifeAfterMsgGentle =>
      'उदास न हों; अल्लाह छोटे पर नियमित अमल पसंद करता है। अगले रमज़ान में फिर शुरू करें।';

  @override
  String get lifeWriteNextRamadan => 'अगले रमज़ान के लिए लिखें';

  @override
  String get lifeNoIntentionsThisYear =>
      'इस साल कोई नीयत नहीं थी। अगले रमज़ान के लिए अभी शुरू करें।';

  @override
  String get lifePastRamadans => 'आपके पिछले रमज़ान';

  @override
  String lifeIntentionsCount(String count) {
    return '$count नीयतें';
  }

  @override
  String get lifeSealedIntention => 'सील की गई नीयत';

  @override
  String get lifeDailyFreq => 'दैनिक';

  @override
  String get lifeOnceFreq => 'एक बार';

  @override
  String get lifeYourAgeTitle => 'आपकी उम्र में';

  @override
  String lifeGoalAtAge(String age) {
    return '$age की उम्र में मेरा लक्ष्य';
  }

  @override
  String get lifeGoalYearHint => 'इस साल आप क्या हासिल करना चाहते हैं?';

  @override
  String get lifeChangeBirthDate => 'जन्म तिथि बदलें';

  @override
  String get lifeGridTitle => 'आपके जीवन का ग्रिड';

  @override
  String get lifeGridSub =>
      'हर गोला एक वर्ष है। सुनहरे वर्षों में कहानियाँ हैं। किसी भी वर्ष पर टैप करें।';

  @override
  String get lifeDuaFortyTitle => 'चालीस की उम्र की दुआ';

  @override
  String get lifeHadithLifespan =>
      '“मेरी उम्मत की उम्र साठ से सत्तर के बीच है, और कम ही इससे आगे जाते हैं।” — तिर्मिज़ी';

  @override
  String get lifeAgesApproxNote =>
      'उम्र लगभग है; कुछ पर इतिहासकारों में मतभेद है।';

  @override
  String get lifeAgeIntro => 'जानें सहाबा और उलमा ने आपकी उम्र में क्या किया';

  @override
  String get lifePickBirthDate => 'अपनी जन्म तिथि चुनें';

  @override
  String get lifeChirp1 => 'हर दिन एक अवसर है। पूछें: मैंने इसमें क्या किया?';

  @override
  String get lifeChirp2 =>
      'सहाबा भी आप जैसे इंसान थे; बस उन्होंने जल्दी शुरुआत की।';

  @override
  String get lifeChirp3 => 'बुढ़ापे से पहले अपनी जवानी की क़द्र करें।';

  @override
  String get lifeHappyBirthday => '🎂 जन्मदिन मुबारक! नया साल, नया लक्ष्य';

  @override
  String get lifeYouAreLabel => 'आपकी उम्र';

  @override
  String get lifeYearsUnit => 'वर्ष';

  @override
  String get lifeDaysLived => 'दिन जिए';

  @override
  String get lifePrayersPassed => 'नमाज़ें बीतीं';

  @override
  String get lifeRamadansPassed => 'रमज़ान';

  @override
  String lifeDaysToBirthday(String days) {
    return 'आपके जन्मदिन में $days दिन शेष';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'आज के आदर्श · उम्र $age';
  }

  @override
  String get lifeSavedFilter => 'सहेजे गए';

  @override
  String get lifeSavedStoriesTitle => '⭐ आपकी सहेजी कहानियाँ';

  @override
  String lifeAtAgeHeading(String age) {
    return 'उम्र $age में';
  }

  @override
  String get lifeYourAgeTag => ' (आप)';

  @override
  String get lifeNothingSavedYet =>
      'अभी कुछ सहेजा नहीं गया। किसी कहानी पर ⭐ टैप करें।';

  @override
  String get lifeNoStoryAtAge =>
      'इस उम्र की कोई कहानी दर्ज नहीं है, पर सबसे क़रीबी यहाँ हैं:';

  @override
  String lifeAgeTagShort(String age) {
    return 'उम्र $age';
  }

  @override
  String get lifeWhatLiesAhead => 'आगे क्या है';

  @override
  String get lifeGoalThisYear => 'इस साल मेरा लक्ष्य';

  @override
  String get lifeWriteOneGoalHint =>
      'एक लक्ष्य लिखें जिसे आप इस उम्र में पूरा करने का संकल्प लें';

  @override
  String get lifeGoalYearPassed =>
      'एक साल बीत गया। क्या पूरा हुआ? नया लक्ष्य लिखने के लिए टैप करें';

  @override
  String get lifeDuaJarTitle => 'दुआ का घड़ा';

  @override
  String get lifeJarFullSnack => '🫙 आज आपका घड़ा भर गया। अल्लाह क़ुबूल करे';

  @override
  String get lifeWhoPrayFor => 'आप किसके लिए दुआ करना चाहते हैं?';

  @override
  String get lifeNameOrDescHint => 'नाम या विवरण';

  @override
  String get lifeAddToJarBtn => 'घड़े में जोड़ें';

  @override
  String get lifeRemovedFromJar => 'घड़े से हटाया गया';

  @override
  String get lifeAddSomeoneBtn => 'किसी को जोड़ें';

  @override
  String get lifeJarEmptyTitle => 'आपका घड़ा खाली है';

  @override
  String lifePrayedForCount(String done, String total) {
    return '$total में से $done के लिए दुआ की';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'सर्वश्रेष्ठ शृंखला: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'सबके लिए दुआ की 🤲';

  @override
  String get lifeTodayJarComplete => '✨ आज का घड़ा पूरा हुआ';

  @override
  String get lifeSuggestedDuaTap => 'सुझाई गई दुआ · दूसरी के लिए टैप करें';

  @override
  String get lifeJarEmptyBody =>
      'प्रियजनों को जोड़ें और रोज़ उनके लिए दुआ करें। ग़ैर-मौजूदगी में भाई के लिए दुआ क़ुबूल होती है और फ़रिश्ता कहता है: “आमीन, तुम्हें भी वैसा ही मिले।”';

  @override
  String lifePrayedTimes(String count) {
    return '$count बार दुआ की';
  }

  @override
  String get lifeBlessingsTitle => 'दैनिक नेमतें';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 अल्हम्दुलिल्लाह, आज की 3 नेमतें पूरी हुईं';

  @override
  String get lifeNoOldBlessings =>
      'अभी पुरानी नेमतें नहीं हैं। यादों के लिए कल फिर आएँ।';

  @override
  String get lifeStageSeed => 'कृतज्ञता का बीज';

  @override
  String get lifeStageSprout => 'कृतज्ञता का अंकुर';

  @override
  String get lifeStageTree => 'कृतज्ञता का वृक्ष';

  @override
  String get lifeStagePalm => 'कृतज्ञता का खजूर वृक्ष';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count नेमतें गिनी गईं';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'आज की नेमतें ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '“यदि तुम अल्लाह की नेमतें गिनो तो गिन न सकोगे।” (16:18)\nअल्लाह की नेमतें अनगिनत हैं; हम रोज़ केवल तीन इसलिए लिखते हैं ताकि दिल को उसकी कृपा याद रहे।';

  @override
  String get lifeAlhamdulillahForHint => 'अल्हम्दुलिल्लाह इसके लिए…';

  @override
  String get lifeBlessingsDoneBanner =>
      'अल्हम्दुलिल्लाह, आपने आज 3 नेमतें लिखीं — और अल्लाह की नेमतें कभी समाप्त नहीं होतीं। कल फिर मिलते हैं।';

  @override
  String get lifeRemindOldBlessing => '💌 पुरानी नेमत याद दिलाएँ';

  @override
  String get lifePreviousDays => 'पिछले दिन';

  @override
  String get ghazawatTitle => 'पैग़ंबर ﷺ के ग़ज़वात';

  @override
  String get ghazawatExperimentalBadge => 'प्रयोगात्मक';

  @override
  String get ghazawatSoonBadge => 'जल्द';

  @override
  String get ghazawatIntroBanner =>
      'प्रयोगात्मक: मानचित्र पर एनिमेटेड दृश्य। काल्पनिक सिमुलेशन — पैग़ंबर ﷺ, सहाबा या फ़रिश्तों को कभी चित्रित नहीं किया जाता।';

  @override
  String get ghazwaBadrName => 'बद्र की लड़ाई';

  @override
  String get ghazwaUhudName => 'उहुद की लड़ाई';

  @override
  String get ghazwaKhandaqName => 'ख़ंदक़ की लड़ाई';

  @override
  String get ghazwaFathName => 'मक्का की विजय';

  @override
  String get ghazwaHunaynName => 'हुनैन की लड़ाई';

  @override
  String get ghazwaMuslimsSide => 'मुसलमान';

  @override
  String get ghazwaQurayshSide => 'क़ुरैश';

  @override
  String get ghazwaConfederatesSide => 'अहज़ाब';

  @override
  String get ghazwaIdolsSide => 'मूर्तियाँ';

  @override
  String get ghazwaMartyrsLabel => 'शहीद';

  @override
  String get ghazwaSlainLabel => 'मारे गए';

  @override
  String get ghazwaCaptivesLabel => 'क़ैदी';

  @override
  String get ghazwaSlainKhandama => 'ख़ंदमा में मारे गए';

  @override
  String ghazwaSceneNum(String num) {
    return 'दृश्य $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'काल्पनिक सिमुलेशन — पैग़ंबर ﷺ, सहाबा और फ़रिश्तों को कभी चित्रित नहीं किया जाता; सैनिक बिंदु हैं और प्रकाश प्रतीक।';

  @override
  String get ghazwaDisclaimer2 =>
      'काल्पनिक सिमुलेशन — सैनिक बिंदु हैं (प्रत्येक बिंदु = दो योद्धा) और प्रकाश प्रतीक है।';

  @override
  String get ghazwaBadrEndTitle => '17 रमज़ान की विजय';

  @override
  String get ghazwaBadrEndNote =>
      'उबैदा इब्न अल-हारिस चौदह शहीदों में शामिल हैं, जो युद्ध के बाद घावों से शहीद हुए।';

  @override
  String get ghazwaUhudEndTitle => 'न भूलने वाला सबक़';

  @override
  String get ghazwaUhudArchersStat => 'तीरंदाज़ जिन्होंने स्थान छोड़ा';

  @override
  String get ghazwaUhudEndNote =>
      'आदेशों का पालन जीत दिलाता है; उन्हें छोड़ना — चाहे ग़नीमत के लिए — पासा पलट देता है। उहुद धैर्य और समर्पण का सबक़ है।';

  @override
  String get ghazwaKhandaqEndTitle => 'धैर्य और रणनीति से विजय';

  @override
  String get ghazwaKhandaqSiegeStat => 'घेराबंदी की रातें';

  @override
  String get ghazwaKhandaqEndNote =>
      'एक खाई जो उन्होंने खोदी, धैर्य जिसने उन्हें थामे रखा, रणनीति जिसने गठबंधन तोड़ा और हवा जिसने घेराबंदी ख़त्म की।';

  @override
  String get ghazwaFathEndTitle => 'महान विजय';

  @override
  String get ghazwaFathIdolsStat => 'मूर्तियाँ गिराई गईं';

  @override
  String get ghazwaFathDaysStat => 'मक्का में दिन';

  @override
  String get ghazwaFathEndNote =>
      'वे लगभग बिना युद्ध के मक्का में दाख़िल हुए और उन्होंने लोगों से कहा: “जाओ, तुम आज़ाद हो।”';

  @override
  String get weeklyShareTooltip => 'छवि के रूप में साझा करें';

  @override
  String get weeklyEmptyPrompt =>
      'इस सप्ताह अभी कोई नमाज़ दर्ज नहीं। होम पर अपने बगीचे से शुरू करें 🌱';

  @override
  String get weeklyShareTreeBtn => 'अपना साप्ताहिक वृक्ष साझा करें';

  @override
  String get weeklyFridayNote =>
      'हर शुक्रवार शाम आपको अपने साप्ताहिक सारांश की सूचना मिलती है।';

  @override
  String get ornamentScreenTitle => 'माह का अलंकरण';

  @override
  String ornamentShareHeader(String month, String year) {
    return '$month $year हिजरी का अलंकरण';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'आपने इस माह $possible में से $prayed नमाज़ें रोशन कीं';
  }

  @override
  String get ornamentDesc =>
      'हर घेरा एक नमाज़ है, हर पंखुड़ी एक दिन। जितनी पाबंदी, उतनी चमक — हर माह नया रूप। साझा करें या वॉलपेपर बनाएँ।';

  @override
  String get ornamentShareSaveBtn => 'साझा करें / छवि सहेजें';

  @override
  String get hijriEraSuffix => 'हि.';
}
