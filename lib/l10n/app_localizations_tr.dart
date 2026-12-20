// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Boshra';

  @override
  String get onboarding1Title => 'Boshra... İyilik yolundaki yol arkadaşınız';

  @override
  String get onboarding1Desc =>
      'Her an yanınızda olan basit adımlar ve ibadetlerle gününüzü Allah\'a daha yakın kılın.';

  @override
  String get onboarding2Title =>
      'İbadetleriniz için ihtiyacınız olan her şey tek yerde';

  @override
  String get onboarding2Desc =>
      'Kur\'an-ı Kerim, namaz vakitleri, zikirler, kıble ve dualar... sade bir deneyimde.';

  @override
  String get onboarding3Title =>
      'Her gün küçük bir adım... büyük bir etki oluşturur';

  @override
  String get onboarding3Desc =>
      'İman alışkanlıklarınızı geliştirin ve gününüzün anlarını değerlendirin.';

  @override
  String get startJourney => 'Yolculuğunuza başlayın';

  @override
  String get next => 'İleri';

  @override
  String get skip => 'Atla';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navQuran => 'Kur\'an';

  @override
  String get navAzkar => 'Zikirler';

  @override
  String get navQibla => 'Kıble';

  @override
  String get navRadio => 'Radyo';

  @override
  String get navMore => 'Daha Fazla';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return '$prayerName vaktine kalan';
  }

  @override
  String get greeting => 'Esselamü Aleyküm👋';

  @override
  String get surahs => 'Sureler';

  @override
  String get juzs => 'Cüzler';

  @override
  String get prayerSettingsTitle => 'Namaz ve Ezan Ayarları';

  @override
  String get prePrayerAlertTitle => 'Namaz Öncesi Uyarı (Ezandan Önce)';

  @override
  String minutesBeforeAdhan(int minutes) {
    return 'Ezandan $minutes dakika önce';
  }

  @override
  String get enablePrayerAlertsTitle => 'Namaz Uyarılarını Etkinleştir';

  @override
  String get fajr => 'Sabah';

  @override
  String get dhuhr => 'Öğle';

  @override
  String get asr => 'İkindi';

  @override
  String get maghrib => 'Akşam';

  @override
  String get isha => 'Yatsı';

  @override
  String get ayahOfTheDay => 'Günün Ayeti';

  @override
  String get listen => 'Dinle';

  @override
  String get tafseer => 'Tefsir';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • $verseNumber. Ayet';
  }

  @override
  String get dailyWird => 'Günlük Virdinizi Tamamlayın';

  @override
  String get morningAzkar => 'Sabah Zikirleri';

  @override
  String get eveningAzkar => 'Akşam Zikirleri';

  @override
  String get continueReading => 'Devam Et';

  @override
  String get morningAzkarNotificationTitle => 'Sabah Zikirleri 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'Güne Allah\'ı zikrederek başlayın';

  @override
  String get eveningAzkarNotificationTitle => 'Akşam Zikirleri 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'Günü Allah\'ı zikrederek tamamlayın';

  @override
  String get quickAccess => 'Hızlı Erişim';

  @override
  String get qibla => 'Kıble';

  @override
  String get recitation => 'Tilavet';

  @override
  String get quran => 'Kur\'an';

  @override
  String get quranRadio => 'Kur\'an Radyosu';

  @override
  String get azkar => 'Zikirler';

  @override
  String get continueReadingCardTitle => 'Okumaya Devam Et';

  @override
  String surahName(String surahName) {
    return '$surahName Suresi';
  }

  @override
  String ayahNumber(String number) {
    return '$number. Ayet';
  }

  @override
  String get selectedRecitationTitle => 'Seçilen Tilavet';

  @override
  String get live => 'Canlı';

  @override
  String get quranScreenTitle => 'Kur\'an-ı Kerim';

  @override
  String get startQuranJourney => 'Kur\'an yolculuğunuza başlayın';

  @override
  String get openSurahAndRead => 'Bir sure açın ve okumaya başlayın';

  @override
  String get browseSurahs => 'Surelere Göz At';

  @override
  String get searchSurah => 'Sure ara...';

  @override
  String get tabSurahs => 'Sureler';

  @override
  String get tabJuzs => 'Cüzler';

  @override
  String get tabHizbs => 'Hizipler';

  @override
  String get meccan => 'Mekki';

  @override
  String get medinan => 'Medeni';

  @override
  String ayahsCount(Object count) {
    return '$count Ayet';
  }

  @override
  String get tafsirOption => 'Tefsir';

  @override
  String get recitationOption => 'Tilavet';

  @override
  String get downloadOption => 'İndir';

  @override
  String get shareOption => 'Paylaş';

  @override
  String get infoOption => 'Bilgi';

  @override
  String get copyOption => 'Kopyala';

  @override
  String get copiedSuccessfully => 'Ayet panoya kopyalandı';

  @override
  String get azkarScreenTitle => 'Zikirler';

  @override
  String get azkarScreenSubtitle => 'Her an... Allah\'a yakın';

  @override
  String get azkarCategoryMorning => 'Sabah Zikirleri';

  @override
  String get azkarCategoryMorningSub => 'Sabah okunacak zikirler';

  @override
  String get azkarCategoryEvening => 'Akşam Zikirleri';

  @override
  String get azkarCategoryEveningSub => 'Akşam okunacak zikirler';

  @override
  String get azkarCategoryPrayer => 'Namaz Sonrası';

  @override
  String get azkarCategoryPrayerSub => 'Namazdan sonra okunacak zikirler';

  @override
  String get azkarCategorySleep => 'Uyku Zikirleri';

  @override
  String get azkarCategorySleepSub => 'Uyumadan önce okunacak zikirler';

  @override
  String get azkarCategoryProtection => 'Korunma Zikirleri';

  @override
  String get azkarCategoryProtectionSub => 'Korunma ve huzur için';

  @override
  String get azkarCategoryDaily => 'Günlük Zikirler';

  @override
  String get azkarCategoryDailySub => 'Gün içi çeşitli zikirler';

  @override
  String get azkarAllCategories => 'Tüm Kategoriler';

  @override
  String get quranMessageNotificationTitle => 'Kur\'an\'dan Mesaj 🌿';

  @override
  String get saveBookmark => 'Yer İmi Kaydet';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'Yer imi $surahName Suresi $ayahNumber. ayete kaydedildi';
  }

  @override
  String get qiblaDirection => 'Kıble Yönü';

  @override
  String get qiblaAccurate => 'Kıble Doğru';

  @override
  String get youAreFacingQibla => 'Şu an Kıbleye dönüksünüz';

  @override
  String get qiblaCalibration => 'Kıble Kalibrasyonu';

  @override
  String get qiblaCalibrationDesc =>
      'Pusula kalibre olana kadar telefonunuzu yavaşça 8 rakamı çizecek şekilde hareket ettirin.';

  @override
  String get findingLocation => 'Konum bulunuyor...';

  @override
  String get locationPermissionError =>
      'Konuma erişilemiyor. Lütfen GPS\'i etkinleştirin.';

  @override
  String get locationPermissionTitle => 'Konum Erişimine İzin Ver';

  @override
  String get locationPermissionDesc =>
      'Mevcut konumunuza göre Kıble yönünü doğru hesaplamak için konumunuza ihtiyacımız var.';

  @override
  String get preciseQibla => 'Hassas Kıble';

  @override
  String get exactLocation => 'Tam Konumunuz';

  @override
  String get alwaysUpToDate => 'Her Zaman Güncel';

  @override
  String get allowLocationBtn => 'Konum Erişimine İzin Ver';

  @override
  String get notNow => 'Şimdi Değil';

  @override
  String get startupLocationTitle => 'Konum Erişimi';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'Doğru namaz vakitleri ve Kıble yönü için konumunuza ihtiyacımız var.\n\nİzin vermezseniz son kaydedilen konumunuz kullanılacaktır: $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'Doğru namaz vakitleri ve Kıble yönü için konumunuza ihtiyacımız var.\n\nİzin vermezseniz varsayılan konum kullanılacaktır: Mekke, Suudi Arabistan.';

  @override
  String get moreScreenTitle => 'Daha Fazla';

  @override
  String get generalSettings => 'Genel';

  @override
  String get appearance => 'Görünüm';

  @override
  String get systemDefault => 'Sistem Varsayılanı';

  @override
  String get appLanguage => 'Uygulama Dili';

  @override
  String get alertsSettings => 'Uyarılar';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get adhanAndReminders => 'Ezan ve namaz hatırlatıcıları';

  @override
  String get dataAndStorage => 'Veri ve Depolama';

  @override
  String get storage => 'Depolama';

  @override
  String get storageDesc => 'İndirilen sureleri yönet';

  @override
  String get infoAndSupport => 'Bilgi ve Destek';

  @override
  String get privacyAndPermissions => 'Gizlilik ve İzinler';

  @override
  String get aboutBoshra => 'Boshra Hakkında';

  @override
  String get downloadedOption => 'İndirildi';

  @override
  String get totalUsed => 'Toplam Kullanılan';

  @override
  String get systemApp => 'Sistem (Uygulama Boyutu)';

  @override
  String get downloadedSurahs => 'İndirilen Sureler';

  @override
  String get cache => 'Önbellek';

  @override
  String get manageDownloads => 'İndirmeleri Yönet';

  @override
  String get clearCache => 'Önbelleği Temizle';

  @override
  String get clearAllDownloads => 'Tüm İndirmeleri Sil';

  @override
  String get clearWarning =>
      'Bu işlem indirilen tüm içerikleri kaldırır ve geri alınamaz.';

  @override
  String get notEnoughSpace =>
      'Yeterli depolama alanı yok (3 GB sınırı doldu).';

  @override
  String get clearCacheWarning =>
      'Emin misiniz? Bu işlem kayıtlı konumunuz gibi bazı geçici verileri silecektir.';

  @override
  String get clearAllData => 'Tüm Verileri Temizle';

  @override
  String get clearDataWarning =>
      'Emin misiniz? Bu işlem tüm verilerinizi, ayarlarınızı ve indirmelerinizi silecektir. Uygulama ilk haline dönecektir.';

  @override
  String get yesClear => 'Evet, Temizle';

  @override
  String get cancel => 'İptal';

  @override
  String get yourPrivacyMatters => 'Gizliliğiniz bizim için önemlidir.';

  @override
  String get privacyRequestsDesc =>
      'Boshra yalnızca özelliklerini sunmak için gerekli izinleri ister.';

  @override
  String get permissions => 'İzinler';

  @override
  String get locationPermDesc =>
      'Konumunuza göre doğru namaz vakitlerini hesaplamak ve Kıble yönünü belirlemek için kullanılır.';

  @override
  String get statusAllowed => 'İzin Verildi';

  @override
  String get statusDenied => 'Reddedildi';

  @override
  String get notificationsPermDesc =>
      'Namaz vakitleri, ezan uyarıları ve zikir hatırlatıcıları göndermek için kullanılır.';

  @override
  String get yourData => 'Verileriniz';

  @override
  String get yourDataDesc1 => 'Boshra hesap veya oturum açma gerektirmez.';

  @override
  String get yourDataDesc2 =>
      'Tercihleriniz, indirilen içerikler ve yerel uygulama ayarları, uygulamanın özelliklerini sunmak için cihazınızda saklanabilir.';

  @override
  String get privacy => 'Gizlilik';

  @override
  String get privacyPolicyDesc =>
      'Boshra\'nın bilgileri nasıl topladığını, kullandığını, sakladığını ve koruduğunu öğrenin.';

  @override
  String get termsAndConditions => 'Kullanım Koşulları';

  @override
  String get termsDesc => 'Boshra kullanımınızı düzenleyen koşulları okuyun.';

  @override
  String get dataAndPrivacy => 'Veri ve Gizlilik';

  @override
  String get dataPrivacyDesc =>
      'Boshra tarafından işlenen bilgiler ve gizlilik tercihleriniz hakkında bilgi edinin.';

  @override
  String get permissionManagement => 'İzin Yönetimi';

  @override
  String get manageLocationPerm => 'Konum İznini Yönet';

  @override
  String get manageLocationDesc =>
      'Konum erişimini değiştirmek için cihaz ayarlarınızı açın.';

  @override
  String get manageNotificationsPerm => 'Bildirim İznini Yönet';

  @override
  String get manageNotificationsDesc =>
      'Bildirim erişimini değiştirmek için cihaz ayarlarınızı açın.';

  @override
  String get localData => 'Yerel Veriler';

  @override
  String get clearLocalDataDesc =>
      'Bu cihazda yerel olarak saklanan Boshra verilerini kaldırın.';

  @override
  String get clearDownloadsDesc =>
      'İndirilen Kur\'an ses dosyalarını ve diğer çevrimdışı içerikleri kaldırın.';

  @override
  String get privacyNote => 'Gizlilik Notu';

  @override
  String get privacyNoteDesc =>
      'Boshra konumu yalnızca namaz vakitleri ve Kıble yönü gibi konum gerektiren özellikler için kullanır.';

  @override
  String get boshraTagline =>
      'Kur\'an, namaz ve zikir için günlük yol arkadaşınız.';

  @override
  String get boshraAboutDesc =>
      'Boshra, günlük ibadetleri daha kolay, huzurlu ve erişilebilir kılmak için tasarlanmış bir İslami yol arkadaşıdır.';

  @override
  String get whatYouCanDo => 'Boshra ile neler yapabilirsiniz';

  @override
  String get quranDesc =>
      'Sade ve rahat bir okuma deneyimiyle Kur\'an-ı Kerim okuyun.';

  @override
  String get quranRecitation => 'Kur\'an Tilaveti';

  @override
  String get quranRecitationDesc =>
      'Tercih ettiğiniz hafızdan Kur\'an tilavetlerini dinleyin.';

  @override
  String get azkarDesc =>
      'Düzenli ve kolay kullanımlı zikirlerle günlük zikrinizi her an yanınızda tutun.';

  @override
  String get prayerTimesDesc =>
      'Konumunuza göre doğru namaz vakitlerini öğrenin.';

  @override
  String get qiblaDesc =>
      'Cihazınızın konumu ve pusulasını kullanarak Kâbe yönünü bulun.';

  @override
  String get reminders => 'Hatırlatıcılar';

  @override
  String get remindersDesc =>
      'Gün boyunca bağlı kalmanıza yardımcı olacak zamanında hatırlatıcılar alın.';

  @override
  String get appInfo => 'Uygulama Bilgisi';

  @override
  String get version => 'Sürüm';

  @override
  String get buildNumber => 'Derleme';

  @override
  String get moreOptions => 'Daha Fazla';

  @override
  String get rateBoshra => 'Boshra\'yı Değerlendir';

  @override
  String get rateBoshraDesc => 'Yorum yazarak Boshra\'ya destek olun.';

  @override
  String get shareBoshra => 'Boshra\'yı Paylaş';

  @override
  String get shareBoshraDesc =>
      'Boshra\'yı aileniz ve arkadaşlarınızla paylaşın.';

  @override
  String get contactUs => 'Bize Ulaşın';

  @override
  String get contactUsDesc => 'Mahmoud Ashraf ile iletişime geçin.';

  @override
  String get openSourceLicenses => 'Açık Kaynak Lisansları';

  @override
  String get openSourceDesc =>
      'Boshra tarafından kullanılan üçüncü taraf açık kaynak yazılımların lisanslarını görüntüleyin.';

  @override
  String get madeWithCare =>
      'Kur\'an ve zikirle daha yakın bir bağ kurmak isteyen herkes için özenle hazırlandı.';

  @override
  String get locationText => 'Konum';

  @override
  String get privacyPolicyText => 'Gizlilik Politikası';

  @override
  String get clearLocalDataText => 'Yerel Verileri Temizle';

  @override
  String get prayerTimesText => 'Namaz Vakitleri';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeLightDesc => 'Sade sıcak krem arayüz';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeDarkDesc => 'Derin zeytin yeşili koyu arayüz';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeSystemDesc => 'Cihaz ayarlarını takip et';

  @override
  String get soundType => 'Bildirim Türü';

  @override
  String get soundSilent => 'Sessiz (Ses yok)';

  @override
  String get soundShort => 'Kısa Uyarı Sesi';

  @override
  String get soundAdhan => 'Tam Ezan';

  @override
  String get prePrayerAlertDesc => 'Ezandan şu kadar önce uyar';

  @override
  String prayerNotifTitle(String prayerName) {
    return '$prayerName namazı vakti girdi';
  }

  @override
  String get prayerNotifBody => 'Haydi namaza';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return '$prayerName namazı yaklaşıyor';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'Ezana $minutes dakika kaldı';
  }

  @override
  String get notifDisabledTitle => 'Bildirimler kapalı';

  @override
  String get notifDisabledDesc =>
      'Ezan ve hatırlatıcıların size zamanında ulaşması için bildirimleri açın.';

  @override
  String get exactAlarmTitle => 'Tam zamanlı alarmlar kapalı';

  @override
  String get exactAlarmDesc =>
      'Ezanın tam vaktinde çalması için “Alarmlar ve hatırlatıcılar” iznini verin.';

  @override
  String get openSettings => 'Ayarları Aç';

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get errorGeneric => 'Bir şeyler ters gitti. Lütfen tekrar deneyin.';

  @override
  String get errorNoInternet =>
      'İnternet bağlantısı yok. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get errorLoadFailed => 'İçerik yüklenemedi.';

  @override
  String get downloadingProgress => 'İndiriliyor…';

  @override
  String get downloadSuccess => 'Başarıyla indirildi';

  @override
  String get downloadFailed => 'İndirme başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get shareFailed => 'Görsel oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get audioLoadFailed => 'Ses oynatılamadı. Bağlantınızı kontrol edin.';

  @override
  String get radioLoadFailed => 'Radyo istasyonları yüklenemedi';

  @override
  String get continueReadingBtn => 'Okumaya Devam Et';

  @override
  String get permSetupTitle => 'Hiçbir namazı kaçırmayın';

  @override
  String get permSetupSubtitle =>
      'Uygulama kapalıyken bile ezan ve hatırlatıcıların her zaman vaktinde gelmesi için birkaç izne tek seferliğine izin verin.';

  @override
  String get permNotifTitle => 'Bildirimler';

  @override
  String get permNotifDesc =>
      'Ezan, namaz hatırlatıcıları, zikirler ve Kur\'an mesajlarını göstermek için.';

  @override
  String get permExactTitle => 'Alarmlar ve hatırlatıcılar';

  @override
  String get permExactDesc =>
      'Android\'in ezanı tam dakikasında iletmesini sağlar.';

  @override
  String get permBatteryTitle => 'Kısıtlamasız pil';

  @override
  String get permBatteryDesc =>
      'Sistemin uygulamayı uykuya almasını ve bildirimleri engellemesini önler.';

  @override
  String get permAutostartTitle => 'Otomatik başlatma ve arka plan';

  @override
  String permAutostartDesc(String brand) {
    return 'Telefon markanız ($brand) arka plan uygulamalarını engelleyebilir. Boshra\'nın otomatik başlamasına ve arka planda çalışmasına izin verin.';
  }

  @override
  String get permChannelsTitle => 'Bildirim kategorileri ve ses';

  @override
  String get permChannelsDesc =>
      'Bazı bildirim kategorileri kapalı. Ezanı duymak için bunları açın.';

  @override
  String get permAllowAll => 'Tümüne izin ver';

  @override
  String get permAllow => 'İzin ver';

  @override
  String get permGranted => 'İzin verildi';

  @override
  String get permContinue => 'Devam et';

  @override
  String get permLater => 'Daha sonra';

  @override
  String get permAllSet =>
      'Her şey hazır! Bildirimler güvenilir şekilde ulaşacak.';

  @override
  String get permMissingNote =>
      'Bazı izinler hâlâ kapalı. Bildirimler gecikebilir veya gelmeyebilir.';

  @override
  String get permFix => 'Şimdi düzelt';

  @override
  String get adhanStopAction => 'Ezanı Durdur';

  @override
  String get adhanBannerTitle => 'Ezan başlığı';

  @override
  String get adhanBannerDesc =>
      'Ezan vaktinde ekranın üstünde ve kilit ekranında durdurma düğmesiyle birlikte görünür.';

  @override
  String get adhanBannerPreview => 'Başlık önizlemesi';

  @override
  String get adhanBannerVerse =>
      'Şüphesiz namaz, müminler üzerine vakitleri belirlenmiş bir farzdır.';

  @override
  String get notifSettingsTitle => 'Bildirimler ve Ezan';

  @override
  String get modeSilent => 'Sessiz';

  @override
  String get modeShort => 'Kısa uyarı';

  @override
  String get modeAdhan => 'Tam Ezan';

  @override
  String get modeSilentDesc => 'Sessiz bildirim';

  @override
  String get modeShortDesc => 'Standart bildirim sesi';

  @override
  String get modeAdhanDesc => 'Durdur düğmeli tam ezan';

  @override
  String minutesShort(int minutes) {
    return '$minutes dk';
  }

  @override
  String get remindersSection => 'Günlük hatırlatıcılar';

  @override
  String afterFajrDesc(int minutes) {
    return 'Sabahtan $minutes dk sonra';
  }

  @override
  String afterAsrDesc(int minutes) {
    return 'İkindiden $minutes dk sonra (gün batımından önce)';
  }

  @override
  String get ayahReminderTitle => 'Günün ayeti';

  @override
  String get ayahReminderDesc => 'Seçtiğiniz saatte her gün yeni bir ayet';

  @override
  String get reminderTime => 'Saat';

  @override
  String get muadhinTitle => 'Müezzin';

  @override
  String get atAdhanTime => 'Ezan vaktinde';

  @override
  String get advancedSection => 'Doğruluk ve hesaplama';

  @override
  String get calcMethodTitle => 'Hesaplama yöntemi';

  @override
  String get calcMethodAuto => 'Otomatik (konumunuza göre)';

  @override
  String get asrSchoolTitle => 'İkindi hesaplaması';

  @override
  String get asrStandard => 'Cumhur (Şâfiî, Mâlikî, Hanbelî)';

  @override
  String get asrHanafi => 'Hanefî';

  @override
  String get adjustTimesTitle => 'Vakitleri ince ayarla (dakika)';

  @override
  String get testAdhanButton => 'Ezanı şimdi test et';

  @override
  String get locationFallbackWarning =>
      'Konumunuz alınamadığı için vakitler Mekke\'ye göre hesaplandı. Doğru vakitler için konumu açın.';

  @override
  String get sadaqaJariyaTitle => 'Sadaka-i Cariye';

  @override
  String get sadaqaHadith =>
      '“Kim bir hayra vesile olursa, ona o hayrı yapanın sevabı kadar sevap vardır.”';

  @override
  String get narratedByMuslim => 'Müslim rivayet etmiştir';

  @override
  String get yourInviteCode => 'Davet kodunuz';

  @override
  String get codeCopied => 'Kod kopyalandı';

  @override
  String get shareAppButton => 'Uygulamayı paylaş';

  @override
  String get shareViaWhatsApp => 'WhatsApp ile paylaş';

  @override
  String get startFirstShare => 'İlk paylaşımınızı yapın 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'Uygulamayı $count kez paylaştınız — Allah kabul etsin';
  }

  @override
  String get haveFriendCode => 'Bir arkadaşınızın davet kodu var mı?';

  @override
  String recordedInviteFrom(Object code) {
    return '$code daveti kaydedildi — Allah hayırla mükâfatlandırsın';
  }

  @override
  String get invalidInviteCode => 'Geçersiz kod (örn. BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'Bu sizin kendi kodunuz 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'Ezan, Kur\'an ve Zikir için \"Boshra\" kullanıyorum — tavsiye ederim 🌙\nSadaka-i cariye olarak paylaşın — “Kim bir hayra vesile olursa, ona o hayrı yapanın sevabı kadar sevap vardır.”\n\n$link\nDavet kodu: $code';
  }

  @override
  String get diagTitle => 'Ezan çalacak mı?';

  @override
  String get diagAllGood => 'Her şey yolunda — ezan inşallah vaktinde çalacak';

  @override
  String diagCanImprove(Object count) {
    return 'Ezan çalacaktır, ancak $count öğe iyileştirilebilir';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count sorun ezanı engelleyebilir — aşağıdaki düğmelerle düzeltin';
  }

  @override
  String get diagFix => 'Düzelt';

  @override
  String get diagTestAdhanNow => 'Ezanı şimdi test et';

  @override
  String get diagReschedule => 'Yeniden planla';

  @override
  String get diagRecentEvents => 'Son olaylar';

  @override
  String get diagNoEvents => 'Henüz olay yok';

  @override
  String get diagCopyReport => 'Destek için raporu kopyala';

  @override
  String get diagReportCopied => 'Destek raporu kopyalandı';

  @override
  String get diagNotifications => 'Bildirimler';

  @override
  String get diagNotifEnabled => 'Etkin';

  @override
  String get diagNotifBlocked => 'Engellendi — ezan gösterilemez';

  @override
  String get diagEnable => 'Etkinleştir';

  @override
  String get diagChannels => 'Bildirim kanalları';

  @override
  String get diagChannelsAllEnabled => 'Tümü etkin';

  @override
  String get diagChannelMuted => 'Sistem ayarlarında bir kanal sessize alınmış';

  @override
  String get diagOpenSettings => 'Ayarları aç';

  @override
  String get diagExactAlarms => 'Tam zamanlı alarmlar';

  @override
  String get diagExactAlarmsAllowed =>
      'İzin verildi — ezan tam saniyesinde çalar';

  @override
  String get diagExactAlarmsNotAllowed => 'İzin verilmedi — ezan gecikebilir';

  @override
  String get diagAllow => 'İzin ver';

  @override
  String get diagBattery => 'Pil optimizasyonu';

  @override
  String get diagBatteryExempt => 'Uygulama muaf';

  @override
  String get diagBatteryMayKill => 'Sistem uygulamayı arka planda kapatabilir';

  @override
  String get diagExempt => 'Muaf tut';

  @override
  String get diagPrayerMode => 'Namaz modu';

  @override
  String get diagPrayerModeFullSilence =>
      'Tam sessizlik hazır (Rahatsız Etmeyin izni verildi)';

  @override
  String get diagPrayerModeVibrateOnly =>
      '\"Rahatsız Etmeyin erişimi\" olmadan yalnızca titreşime geçilebilir';

  @override
  String get diagGrantPermission => 'Erişim izni ver';

  @override
  String get diagAutostart => 'Otomatik başlatma';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'Yapılandırıldı ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return '$brand arka plan uygulamalarını kapatır — otomatik başlatmayı etkinleştirin';
  }

  @override
  String get diagOpen => 'Aç';

  @override
  String get diagLocation => 'Konum';

  @override
  String diagLocationManual(Object city) {
    return 'Manuel şehir: $city';
  }

  @override
  String get diagLocationApprox => 'Yaklaşık';

  @override
  String get diagLocationUnknown =>
      'Bilinmiyor — varsayılan şehir kullanılıyor';

  @override
  String get diagLocationGpsOff => 'Konum servisi (GPS) kapalı';

  @override
  String get diagLocationDenied => 'Konum izni reddedildi';

  @override
  String get diagLocationPermanentlyDenied =>
      'İzin kalıcı olarak reddedildi — ayarları açın';

  @override
  String get diagLocationNoFix =>
      'Cihaz konum alamadı (zayıf sinyal / Konum doğruluğu kapalı)';

  @override
  String get diagLocationMock => 'Cihazda sahte konum etkin — yoksayıldı';

  @override
  String get diagLocationTzMismatch =>
      'Konum, cihaz saat dilimiyle çelişiyor (sahte konum?)';

  @override
  String get diagFixLocation => 'Konumu düzelt';

  @override
  String get diagSetLocation => 'Ayarla';

  @override
  String get diagLastScheduling => 'Son planlama';

  @override
  String get diagNeverScheduled => 'Henüz hiç planlanmadı';

  @override
  String get diagScheduleNow => 'Şimdi planla';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count uyarı';
  }

  @override
  String get diagScheduleIncomplete => 'eksik (çevrimdışı hesaplama)';

  @override
  String get diagScheduleError => 'hata';

  @override
  String get diagNextAdhan => 'Sonraki Ezan';

  @override
  String get diagAllPrayersSilent =>
      'Tüm namazlar kısa/sessiz olarak ayarlı (tam ezan yok)';

  @override
  String diagArmedAdhansCount(Object count) {
    return 'Sistemde $count ezan kurulu';
  }

  @override
  String get diagNoAdhanArmed =>
      'Alarm sisteminde kurulu ezan yok! Planla\'ya dokunun';

  @override
  String get diagOfflineMode => 'Çevrimdışı mod';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count ay önbelleğe alındı — internetsiz çalışır';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'Yalnızca $count ay önbelleğe alındı (çevrimiçi otomatik tamamlanır)';
  }

  @override
  String get diagInternet => 'İnternet';

  @override
  String get diagInternetConnected => 'Namaz vakitleri sunucusuna erişiliyor';

  @override
  String get diagInternetUnavailable =>
      'Şu an erişilemiyor — önbellekteki vakitler yeterli';

  @override
  String get diagTestAdhanTitle => 'Ezan testi';

  @override
  String get diagTestAdhanBody =>
      'Bunu duyuyorsanız her şey çalışıyor demektir';

  @override
  String get diagStop => 'Durdur';

  @override
  String get diagAgoJustNow => 'az önce';

  @override
  String diagAgoMinutes(Object m) {
    return '$m dk önce';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h sa önce';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d g önce';
  }

  @override
  String get zakatCalculatorTitle => 'Zekât Hesaplayıcı';

  @override
  String get zakatCurrency => 'Para Birimi';

  @override
  String get zakatTodayPricesGram => 'Bugünkü fiyatlar (gram başına)';

  @override
  String get zakatRefresh => 'Yenile';

  @override
  String get zakatEditManually => 'Manuel düzenle';

  @override
  String get zakatCouldNotLoadPrices =>
      'Fiyatlar yüklenemedi (çevrimdışı). Gram fiyatını girmek için ✏️ simgesine dokunun.';

  @override
  String get zakatGold24 => '24 Ayar Altın';

  @override
  String get zakatGold21 => '21 Ayar Altın';

  @override
  String get zakatGold18 => '18 Ayar Altın';

  @override
  String get zakatSilver => 'Gümüş';

  @override
  String get zakatGram => 'g';

  @override
  String get zakatUsingManualPrices => '✏️ Manuel fiyatlarınız kullanılıyor';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'Dünya fiyatı × döviz kuru — güncelleme: $date';
  }

  @override
  String get zakatPriceOld => ' (eski)';

  @override
  String get zakatNisab => 'Nisap';

  @override
  String get zakatGoldNisab => 'Altın (85 g)';

  @override
  String get zakatSilverNisab => 'Gümüş (595 g)';

  @override
  String get zakatNisabExplanation =>
      'Güvendiğiniz fıkıh otoritesinin esas aldığı nisabı kullanın. Gümüş nisabı değerce daha düşüktür, bu nedenle daha fazla kişiyi kapsar.';

  @override
  String get zakatYourWealth => 'Mal varlığınız';

  @override
  String get zakatCashSavings => 'Nakit, birikimler ve banka hesapları';

  @override
  String get zakatSharesInvestments => 'Hisse senetleri ve yatırımlar';

  @override
  String get zakatTradeGoods => 'Ticaret malları (piyasa değeri)';

  @override
  String get zakatMoneyOwedToYou => 'Alacaklarınız (tahsil edilebilir)';

  @override
  String get zakatDebtsDue => 'Vadesi gelmiş borçlarınız (düşülür)';

  @override
  String get zakatJewelleryNote =>
      'Âlimler kullanılan ziynet eşyalarının zekâtında ihtilaf etmiştir; burada dahil edilmiştir — diğer görüşü benimsiyorsanız altın alanlarını boş bırakın.';

  @override
  String get zakatTotalZakatableWealth => 'Zekâta tabi toplam mal varlığı';

  @override
  String get zakatEnterPriceForNisab =>
      'Nisabı hesaplamak için altın/gümüş fiyatını girin';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'Nisap: $amount $cur';
  }

  @override
  String get zakatDue25 => 'Ödenecek zekât (%2,5)';

  @override
  String get zakatHawlCondition =>
      'Üzerinden tam bir kamerî yıl geçmiş olması şartıyla.';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'Nisap miktarının altında ($amount $cur eksik) — şu an zekât gerekmiyor.';
  }

  @override
  String get zakatCopyResult => 'Sonucu kopyala';

  @override
  String get zakatResultCopied => 'Sonuç kopyalandı';

  @override
  String get zakatYearlyReminder => 'Yıllık zekât hatırlatıcısı';

  @override
  String get zakatReminderExplanation =>
      'Mal varlığınızın nisaba ulaştığı tarihi seçin. Her kamerî yıl (≈354 gün) dolmadan bir hafta önce ve tam gününde size hatırlatırız.';

  @override
  String get zakatSetDate => 'Tarih seç';

  @override
  String zakatNextDue(Object date) {
    return 'Sonraki tarih: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'Not: Yalnızca genel rehberlik amaçlıdır. Özel durumlar (hisse senetleri, şirketler, borçlar, ticari mülkler…) için bir ilim ehline danışın.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'Manuel yerel fiyatlar ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'Yerel kuyumcu fiyatı dünya fiyatından farklı olabilir. Kendi gram fiyatınızı girin veya otomatik fiyatı kullanmak için boş bırakın.';

  @override
  String get zakatGold24PerGram => '24 ayar altın gram fiyatı';

  @override
  String get zakatSilverPerGram => 'Gümüş gram fiyatı';

  @override
  String get zakatPickHawlHelp => 'Mal varlığınızın nisaba ulaştığı tarih';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'Zekât — Boshra\nZekâta tabi mal: $total $cur\nNisap ($nisabType): $nisabVal $cur\nÖdenecek zekât (%2,5): $due $cur';
  }

  @override
  String get trackerTitle => 'Namaz takibi';

  @override
  String get trackerTimeNotStarted => 'Vakti henüz girmedi 🌙';

  @override
  String get trackerLearningHabits => '🧠 Alışkanlıklarınız öğreniliyor';

  @override
  String get trackerLearningDesc =>
      'Namazlarınızı en az 5 gün boyunca kaydedin; size özel iyileştirme önerileri sunalım (yalnızca cihazınızda analiz edilir).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 Sabah namazı kaçıyor: son $days günün $missed gününde';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'Erken uyuma hatırlatıcınız her gece $time saatinde açık 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'Sabah namazını kaçırmak genellikle geç uyumaktan kaynaklanır. Erken uyumak için her gece hatırlatıcı ister misiniz?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'Aç ($time)';
  }

  @override
  String get trackerNotNow => 'Şimdi değil';

  @override
  String get trackerChangeTime => 'Saati değiştir';

  @override
  String get trackerTurnOff => 'Kapat';

  @override
  String get trackerPickAnotherTime => 'Başka bir saat seç';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer namazı genellikle vaktinin sonuna kalıyor';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return '$prayer için nazik hatırlatıcınız artık daha erken (vaktin sonuna yakın yerine ortasında) gelecek.';
  }

  @override
  String get trackerGreatConsistency => '✨ Harika bir istikrar';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 En çok aksayan namazınız: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'Hiçbir namazınız düzenli olarak aksamıyor. Böyle devam edin!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'Son $days günde $missed kez kaçırıldı. Nazik hatırlatıcı yardımcı olur.';
  }

  @override
  String get trackerTurnOffNudge => 'Nazik hatırlatıcıyı kapat';

  @override
  String get trackerTurnOnNudge => 'Nazik hatırlatıcıyı aç';

  @override
  String get trackerStopLearning => 'Alışkanlıklarımı öğrenmeyi durdur';

  @override
  String get trackerStartLearning => 'Alışkanlıklarımı öğren';

  @override
  String get trackerStartStreakToday => 'Serinize bugün başlayın';

  @override
  String trackerStreakDays(Object count) {
    return '$count günlük seri, beş vakit namaz';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'En iyi seri: $best — bu hafta: %$pct';
  }

  @override
  String get trackerToday => 'Bugün';

  @override
  String get trackerYesterday => 'Dün';

  @override
  String get trackerYourGarden => 'Bahçeniz 🌳';

  @override
  String get trackerGardenDesc =>
      'Her namazın, kıldığınız her gün büyüyen bir ağacı vardır';

  @override
  String get trackerDayUnit => 'g';

  @override
  String get trackerTodayPrayers => 'Bugünün namazları';

  @override
  String trackerPrayersOnDate(Object date) {
    return '$date namazları';
  }

  @override
  String get trackerPrayedMark => 'Kılındı ✓';

  @override
  String get trackerNotMarked => 'İşaretlenmedi';

  @override
  String get trackerThisWeek => 'Bu hafta';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'Toplam kayıtlı: $count namaz';
  }

  @override
  String get gardenTitle => 'Bahçem';

  @override
  String get gardenHomeCardTitle => 'Namaz bahçeniz 🌳';

  @override
  String get gardenEnterFull => 'Bahçenizin tamamına girin 🌿';

  @override
  String get gardenTooEarlySeed => 'Henüz çok erken… tohum bekliyor 🌱';

  @override
  String get gardenChooseMonth => 'Ay seçin';

  @override
  String get gardenOf => 'Bahçesi:';

  @override
  String get gardenHijriSuffix => 'H.';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count tam gün';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'En iyi seri $count';
  }

  @override
  String get gardenBlessedForest => 'Bereketli bir orman';

  @override
  String gardenWeekNumber(Object num) {
    return '$num. Hafta';
  }

  @override
  String get gardenMsgFlourishing => 'Maşallah! Yemyeşil bir bahçe 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'Güzel bir bahçe — devam edin, bir ormana dönüşsün 🌿';

  @override
  String get gardenMsgWaterToday =>
      'Her namaz bir ağacı sular. Bugün başlayın 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'Bahçe bekliyor… ilk namazınız ilk ağacı diker 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return '$time saatinde kılındı ✓';
  }

  @override
  String get plantStatusPrayed => 'Kılındı ✓';

  @override
  String get plantStatusPending => 'Vakti girdi — henüz işaretlenmedi 💧';

  @override
  String get plantStatusMissed => 'İşaretlenmedi — ağacın suya ihtiyacı var';

  @override
  String get plantStatusUpcoming => 'Vakti henüz girmedi 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'Meyve veren bir ağaç! $prayer namazında üst üste $streak gün 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$prayer namazında üst üste $streak gün 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return '$prayer namazı serinizin $streak. günü';
  }

  @override
  String get plantWaterConsistency =>
      'Her namaz ağacı büyütür — istikrar onun suyudur 💧';

  @override
  String get plantUndo => 'Geri al';

  @override
  String get plantWaterAction => 'Kıldım — ağacı sula 💧';

  @override
  String get plantStageSeed => 'Tohum';

  @override
  String get plantStageSprout => 'Filiz';

  @override
  String get plantStageSapling => 'Fidan';

  @override
  String get plantStageYoungTree => 'Genç ağaç';

  @override
  String get plantStageTree => 'Ağaç';

  @override
  String get plantStageFruitTree => 'Meyve ağacı';

  @override
  String get treeCherryBlossom => 'Kiraz çiçeği';

  @override
  String get treeDatePalm => 'Hurma ağacı';

  @override
  String get treeOrangeTree => 'Portakal ağacı';

  @override
  String get treePomegranate => 'Nar ağacı';

  @override
  String get treeCypress => 'Selvi';

  @override
  String get weeklySummaryTitle => 'Haftalık özet';

  @override
  String get weeklyShareAsImage => 'Görsel olarak paylaş';

  @override
  String get weeklyNoPrayersLogged =>
      'Bu hafta henüz kayıtlı namaz yok. Ana Sayfa\'daki bahçenizden başlayın 🌱';

  @override
  String get weeklyShareYourTree => 'Haftalık ağacınızı paylaşın';

  @override
  String get weeklyNotificationHint =>
      'Her cuma akşamı haftalık özetinizi içeren bir bildirim alırsınız.';

  @override
  String get weeklyImageError => 'Görsel oluşturulamadı, tekrar deneyin';

  @override
  String get weeklyCardTitle => 'Haftalık özetim';

  @override
  String get weeklyCardTreeSubtitle => 'Bu haftaki namaz ağacım 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return 'Namazlarımın %$pct kadarı kaydedildi';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'En güçlü: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'En zayıf: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 $count günlük seri, beş vakit namaz';
  }

  @override
  String get weeklyCardAppBranding => 'Boshra — Ezan, Zikir ve Kur\'an';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return '$max namazdan $total tanesini kıldınız';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'en güçlü: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'en zayıf: $prayer';
  }

  @override
  String get amLabel => 'ÖÖ';

  @override
  String get pmLabel => 'ÖS';

  @override
  String get exactAlarmPermissionTitle => 'Tam Zamanlı Alarmlar';

  @override
  String get exactAlarmPermissionDesc =>
      'Cihaz boşta veya ekran kilitli olsa bile ezanın tam saniyesinde çalmasını sağlar';

  @override
  String get storagePermissionTitle => 'Cihaz Depolama Alanı';

  @override
  String get storagePermissionDesc =>
      'İndirilen Kur\'an tilavetlerini çevrimdışı dinlemek için yerel olarak saklar';

  @override
  String get notificationsPermissionFullDesc =>
      'Zamanında ezan uyarıları, namaz öncesi uyarılar ve günlük zikir hatırlatıcıları göndermek için';

  @override
  String get noCommercialTrackingDesc =>
      'Boshra %100 reklamsızdır; hiçbir ticari izleyici, kâr amaçlı analiz veya veri satışı içermez; tamamen sadaka-i cariye olarak sunulur.';

  @override
  String get quranRecitationsFeatureDesc =>
      'Ünlü hafızlardan gönüllere dokunan tilavetler; tefsir, ayet tekrarı ve çevrimdışı indirme desteğiyle';

  @override
  String get islamicRadiosFeatureTitle => 'İslami Radyolar';

  @override
  String get islamicRadiosFeatureDesc =>
      '7/24 canlı yayın yapan 165\'ten fazla Kur\'an ve İslami radyo istasyonu';

  @override
  String get prayerTimesFeatureDesc =>
      '9 ünlü müezzin sesi, namaz öncesi uyarılar ve kapatılabilir bildirim başlıklarıyla doğru namaz vakitleri';

  @override
  String get smartTasbeehFeatureTitle => 'Akıllı Tesbih';

  @override
  String get smartTasbeehFeatureDesc =>
      'Dokunsal geri bildirim, hazır zikirler ve geçmiş takibiyle etkileşimli dijital tesbih';

  @override
  String get visitWebsite => 'Web Sitemizi Ziyaret Edin';

  @override
  String get visitWebsiteDesc =>
      'Özellikleri keşfedin, tilavet indirin ve daha fazlası';

  @override
  String get viewMoreOnWebsite => 'Web sitemizde daha fazlasını görün';

  @override
  String get pressBackAgainToExit => 'Çıkmak için tekrar geri tuşuna basın';

  @override
  String get quickZakat => 'Zekât';

  @override
  String get quickMemorise => 'Ezber';

  @override
  String get quickGratitude => 'Şükür';

  @override
  String get quickTheMoon => 'Ay';

  @override
  String get discoverTitle => 'Keşfet';

  @override
  String get prophetsCampaignsTitle => 'Peygamberimizin Gazveleri ﷺ';

  @override
  String get todaysFunTitle => 'Günün Meydan Okumaları';

  @override
  String get guessCompanionTitle => 'Sahabeyi Tahmin Et';

  @override
  String get todaysQuestionReady => 'Günün sorusu';

  @override
  String missedQuestionsCount(String count) {
    return '$count kaçırılan';
  }

  @override
  String get doneCheck => 'Tamamlandı ✓';

  @override
  String get nameOfTheDayTitle => 'Günün Esması';

  @override
  String get fridayChestTitle => 'Cuma Sandığı';

  @override
  String get readyToOpen => 'Açılmaya hazır!';

  @override
  String get closedStatus => 'Kapalı';

  @override
  String get myQuranMarksTitle => 'Kur\'an İşaretlerim';

  @override
  String get viewAll => 'Tümünü gör';

  @override
  String get prayerModeIqamaTitle => 'Namaz modu ve Kâmet';

  @override
  String get prayerModeIqamaSub =>
      'Ezandan sonra otomatik sessize alma + ezandan X dakika sonra uyarı';

  @override
  String get vibrationLightAlertsTitle => 'Titreşim ve Işık Uyarıları';

  @override
  String get vibrationLightAlertsSub =>
      'İsteğe bağlı — sese bağlı kalmak istemeyenler için';

  @override
  String get willAdhanRingTitle => 'Ezan çalacak mı?';

  @override
  String get willAdhanRingSub =>
      'Ezanı susturabilecek her şeyin yeşil/kırmızı kontrolü ve tek dokunuşla düzeltme';

  @override
  String get smartTasbihTitle => 'Akıllı Tesbih';

  @override
  String get smartTasbihSub =>
      'Titreşimli gerçek taneler • namaz sonrası tesbihatı • günlük hedef ve istatistikler';

  @override
  String get zakatCalcTitle => 'Zekât Hesaplayıcı';

  @override
  String get zakatCalcSub =>
      'Para biriminizde canlı altın ve gümüş fiyatları + yıllık hatırlatıcı';

  @override
  String get prayerTrackerTitle => 'Namaz Takibi';

  @override
  String get prayerTrackerSub =>
      'Namazlarınızı kaydedin ve ağaçlarınızı büyütün';

  @override
  String get myGardenTitle => 'Bahçem';

  @override
  String get myGardenSub =>
      'Aylık Hicri bahçe — her gün her namaz için bir ağaç';

  @override
  String get weeklySummarySub =>
      'Bu haftaki namazlarınız + paylaşabileceğiniz ağacınız';

  @override
  String get shukranLillahTitle => 'Şükran Lillah';

  @override
  String get shukranLillahSub =>
      'Her gece bir soru: bugün hangi nimeti fark ettin?';

  @override
  String get letterToMyselfTitle => 'Kendime Mektup';

  @override
  String get letterToMyselfSub => 'Seçtiğiniz Hicri tarihe kadar mühürlü kalır';

  @override
  String get hijriDayStoryTitle => 'Hicri Günün Hikâyesi';

  @override
  String get hijriDayStorySub =>
      'Her gün için tarihi bir olay veya faydalı bir bilgi';

  @override
  String get campaignsBetaTitle => 'Peygamberimizin Gazveleri ﷺ';

  @override
  String get campaignsBetaSub =>
      'Hareketli harita sahneleri — Bedir ile başlıyor';

  @override
  String get hijrahRoadBetaTitle => 'Hicret Yolunda (beta)';

  @override
  String get hijrahRoadBetaSub =>
      'Temsili canlandırma: Sevr Mağarası\'na yolculuk';

  @override
  String get theMoonTitle => 'Ay';

  @override
  String get theMoonSub => 'Ayın evreleri ve hilal gözetleme gecesi';

  @override
  String get qiblaShadowTitle => 'Kıble Gölgesi';

  @override
  String get qiblaShadowSub => 'Güneşin tam Kâbe\'nin üzerinde olduğu gün';

  @override
  String get ongoingCharityTitle => 'Sadaka-i Cariye';

  @override
  String get ongoingCharitySub => 'Uygulamayı davet kodunuzla paylaşın';

  @override
  String get seasonThemeTitle => 'İçinde Bulunduğumuz Ay';

  @override
  String get seasonThemeSub =>
      'Recep ayında: ay ışıklı ana sayfa gökyüzü, Recep → Ramazan kartı ve daha sakin renkler.';

  @override
  String get openRajabJourney => 'Recep yolculuğunu aç';

  @override
  String get replayRajabIntro => '“Recep hilali” sahnesini tekrar oynat';

  @override
  String get livingThemeTitle => 'Canlı Tema';

  @override
  String get livingThemeSub =>
      'Fecir, gün doğumu, öğle, gün batımı… şehrinizdeki gerçek konumlarıyla güneş ve ay.';

  @override
  String get azkarSearchHint => 'Zikir ara (örn. Yolculuk, Yağmur)...';

  @override
  String get azkarNoResults => 'Sonuç bulunamadı';

  @override
  String get azkarEmptyCategory => 'Bu kategoride zikir bulunamadı.';

  @override
  String get storageAppData => 'Uygulama Verileri';

  @override
  String get storageBoshraLimit => 'Boshra Depolama Sınırı';

  @override
  String get radioLiveBadge => 'Canlı';

  @override
  String get tafsirUnavailableNow => 'Üzgünüz, tefsir şu an kullanılamıyor.';

  @override
  String get privacyStatusActive => 'Etkin';

  @override
  String get privacyStatusOff => 'Kapalı';

  @override
  String get privacyHeroTitle => 'Gizliliğiniz Bizim İçin Emanettir';

  @override
  String get privacyHeroBody =>
      'Boshra Allah rızası için %100 ücretsizdir; sıfır reklam, sıfır takip ve kişisel veri toplamama ilkesiyle tasarlanmıştır. İsteğe bağlı Boshra Postası\'nı açmadığınız sürece her şey cihazınızda kalır.';

  @override
  String get privacyBadgeNoAccount => 'Hesap Yok';

  @override
  String get privacyBadgeLocalDefault => 'Varsayılan Olarak Yerel';

  @override
  String get privacyBadgeZeroAds => 'Sıfır Reklam';

  @override
  String get termsOfficialDoc => 'Resmi Kullanım Koşulları';

  @override
  String get termsUpdatedDec2026 => 'Boshra • Güncelleme: Aralık 2026';

  @override
  String get termsKeyPrinciples => 'Temel İlkeler Özeti:';

  @override
  String get termsPillFree => '%100 Ücretsiz Vakıf';

  @override
  String get termsPillNoAds => 'Asla Reklam Yok';

  @override
  String get termsPillPrivacy => 'Tam Gizlilik';

  @override
  String get termsPillVerified => 'Doğrulanmış İçerik';

  @override
  String get termsPillPost => 'İsteğe Bağlı Boshra Postası';

  @override
  String get termsPillVoice => 'İsteğe Bağlı Sesli Arama';

  @override
  String get termsPostRulesSub => 'Kullanım ve Güvenli İçerik Kuralları';

  @override
  String get termsPostAutoModeration =>
      'Mektuplar; kırıcı dil, kişisel bilgi, bağlantı ve isimleri engellemek için otomatik olarak denetlenir. Alıcılar herhangi bir mektubu anında kaldırılması için bildirebilir; tekrarı halinde gönderen engellenir.';

  @override
  String get tafsirCachedOffline => 'Çevrimdışı kaydedildi';

  @override
  String get tafsirTypeExegesis => 'Tefsir';

  @override
  String get tafsirTypeTranslation => 'Meal';

  @override
  String tafsirSourceLabel(String source) {
    return 'Kaynak: $source';
  }

  @override
  String get tafsirLoadError =>
      'Tefsir yüklenemedi. İnternet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get tafsirRetry => 'Tekrar Dene';

  @override
  String get qiblaUnsupportedTitle => 'Pusula Sensörü Kullanılamıyor';

  @override
  String get qiblaUnsupportedDesc =>
      'Cihazınız manyetometre verisi sağlamıyor. Aşağıdaki gerçek kuzeye göre tam açıyı kullanarak yine de Kıbleye dönebilirsiniz.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return 'Gerçek Kuzeyden $degrees°';
  }

  @override
  String get qiblaUsingCachedLocation => 'Son kaydedilen konum kullanılıyor';

  @override
  String get radioSleepTitle => 'Uyku zamanlayıcısı';

  @override
  String get radioSleepSubtitle =>
      'Radyo seçtiğiniz süreden sonra otomatik olarak durur';

  @override
  String get radioSleepFade => 'Kademeli ses kısma';

  @override
  String get radioSleepFadeSub => 'Durmadan önce ses yavaşça azalır';

  @override
  String get radioSleepCancel => 'Zamanlayıcıyı iptal et';

  @override
  String get radioSleepAdd15 => '+15 dk';

  @override
  String radioSleepLeft(String time) {
    return '$time sonra duracak';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count dk';
  }

  @override
  String get radioSleepOneHour => '1 sa';

  @override
  String get radioSleepTwoHours => '2 sa';

  @override
  String radioSleepHours(String count) {
    return '$count sa';
  }

  @override
  String get radioAdhanPause => 'Ezanda radyoyu duraklat';

  @override
  String get radioAdhanPauseSub =>
      'Geçici olarak duraklatır ve ezandan sonra devam eder';

  @override
  String get radioAdhanPaused => 'Ezan için duraklatıldı';

  @override
  String get radioLiveStream => 'Canlı yayın';

  @override
  String get radioStationsTitle => 'İstasyonlar';

  @override
  String get radioSearchHint => 'Hafız veya istasyon ara…';

  @override
  String get radioFilterAll => 'Tümü';

  @override
  String get radioFilterFavorites => 'Favoriler';

  @override
  String get radioFilterRecent => 'Son Dinlenenler';

  @override
  String get radioNoResults => 'Sonuç yok';

  @override
  String get radioNoFavorites =>
      'Bir istasyonu favorilerinize eklemek için ♥ simgesine dokunun';

  @override
  String get radioNoRecent => 'Henüz bir istasyon dinlemediniz';

  @override
  String get radioAddFavorite => 'Favorilere ekle';

  @override
  String get radioRemoveFavorite => 'Favorilerden çıkar';

  @override
  String get radioRiwayaLabel => 'Kıraat';

  @override
  String get radioReconnecting => 'Yeniden bağlanıyor…';

  @override
  String get radioPlaybackFailed => 'Bu istasyon şu an çalınamadı';

  @override
  String get radioContinueListening => 'Dinlemeye devam et';

  @override
  String get radioTapToPlay => 'Oynatmak için dokunun';

  @override
  String get radioKindQuran => 'Kur\'an';

  @override
  String get radioKindTafsir => 'Tefsir';

  @override
  String get radioKindLectures => 'Siyer ve sohbetler';

  @override
  String get radioKindHadith => 'Hadis ve fıkıh';

  @override
  String get radioKindDhikr => 'Zikir ve rukye';

  @override
  String get radioKindTranslation => 'Mealler';

  @override
  String get radioKindNasheed => 'İlahiler';

  @override
  String get radioRiwayaWarsh => 'Verş';

  @override
  String get radioRiwayaQalun => 'Kâlûn';

  @override
  String get radioRiwayaDuri => 'Ed-Dûrî';

  @override
  String get radioRiwayaSusi => 'Es-Sûsî';

  @override
  String get radioRiwayaShuba => 'Şu\'be';

  @override
  String get radioRiwayaBazzi => 'El-Bezzî';

  @override
  String get radioRiwayaQunbul => 'Kunbül';

  @override
  String get homeRamadanLetterChip => '✉️ Ramazan mektubu';

  @override
  String get homeAtYourAgeChip => '🎂 Senin yaşında';

  @override
  String get homeDuaJarChip => '🫙 Dua kavanozu';

  @override
  String get homeDailyBlessingsChip => '🌴 Günlük nimetler';

  @override
  String get khatmaAcceptedTitle => 'Allah hatminizi kabul etsin 🎉';

  @override
  String get khatmaStartTitle => 'Hatminize başlayın';

  @override
  String get khatmaStartSub =>
      'Vaktinize uygun günlük bir vird — ilerlemenizi biz takip ederiz.';

  @override
  String get khatmaTodayWirdTitle => 'Bugünün Kur\'an virdi';

  @override
  String khatmaStartsOn(String date) {
    return 'Başlangıç: $date';
  }

  @override
  String get khatmaTodayDone => 'Bugünün virdi tamamlandı ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count sayfa kaldı';
  }

  @override
  String get khatmaContinueBtn => 'Oku';

  @override
  String marksViewAllCount(String count) {
    return 'Tüm işaretleri gör ($count)';
  }

  @override
  String get marksEmptyTitle => 'Favori ayetlerinizi kaydedin';

  @override
  String get marksEmptyDesc =>
      'Okurken yer imi, vurgu veya not eklemek için herhangi bir ayete dokunun ve buradan hızlıca ulaşın.';

  @override
  String get ayahLabel => 'Ayet';

  @override
  String get unknownLabel => 'Bilinmiyor';

  @override
  String get termsQuestionsPrompt => 'Bu koşullar hakkında sorularınız mı var?';

  @override
  String get emailAction => 'E-posta';

  @override
  String get sadaqaTitle => 'Sadaka-i cariye';

  @override
  String get sadaqaNarratedMuslim => 'Müslim rivayet etmiştir';

  @override
  String get sadaqaYourInviteCode => 'Davet kodunuz';

  @override
  String get sadaqaCodeCopied => 'Kod kopyalandı';

  @override
  String get sadaqaShareApp => 'Uygulamayı paylaş';

  @override
  String get sadaqaShareWhatsApp => 'WhatsApp ile paylaş';

  @override
  String get sadaqaFirstSharePrompt => 'İlk paylaşımınızı yapın 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return '$count kez paylaştınız — Allah kabul etsin';
  }

  @override
  String get sadaqaFriendCodePrompt => 'Bir arkadaşınızın davet kodu var mı?';

  @override
  String get sadaqaInvalidCode => 'Geçersiz kod (örn. BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'Bu sizin kendi kodunuz';

  @override
  String sadaqaRecordedInvite(String code) {
    return '$code daveti kaydedildi — Allah hayırla mükâfatlandırsın';
  }

  @override
  String get gratitudeTitle => 'Şükran lillah';

  @override
  String get gratitudePrompt => 'Bugün hangi nimeti fark ettiniz? 🤍';

  @override
  String get gratitudeHint =>
      'örn. huzurlu bir fincan çay, annemden gelen bir telefon…';

  @override
  String get gratitudeSavedLabel => 'Kaydedildi ✓ — Elhamdülillah';

  @override
  String get gratitudeNightlyTitle => 'Her gece bir soru';

  @override
  String get gratitudeNightlySub =>
      'Yatsıdan bir saat sonra sakin bir bildirim (bugün zaten yazdıysanız gönderilmez)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'Şükür kartı — $month $year H.';
  }

  @override
  String get gratitudeMonthEmpty =>
      'Bu ay henüz nimet yazılmadı. Bu geceki ilk satır kartı başlatır 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return 'Bu ay $count nimet — ay sonunda kartınız paylaşıma hazır olacak.';
  }

  @override
  String get gratitudeShareCard => 'Ay kartını paylaş';

  @override
  String get gratitudeHistoryTitle => 'Nimetleriniz';

  @override
  String get gratitudeDeviceOnlyNote =>
      'Yazdığınız her şey yalnızca cihazınızda saklanır.';

  @override
  String get gratitudeImageError => 'Görsel oluşturulamadı';

  @override
  String gratitudeCardHeader(String month, String year) {
    return '$month $year H. Nimetleri';
  }

  @override
  String get gratitudeCardSubtitle => 'Verdiği nimetler için Elhamdülillah 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 've $count tane daha…';
  }

  @override
  String get gratitudeCardFooter => 'Boshra uygulaması';

  @override
  String get treasureTitle => 'Hazine Sandığı';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ Koleksiyonum ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'Cuma sandığınız hazır!';

  @override
  String get treasureClosedTitle => 'Sandık kapalı';

  @override
  String get treasureReadySub =>
      'İçinde bir sürpriz var: nadir bir dua, bir bilgi veya kısa bir kıssa';

  @override
  String treasureNextInDays(String days) {
    return 'Sonraki sandık $days gün sonra';
  }

  @override
  String get treasureOpenBtn => 'Sandığı aç';

  @override
  String get treasureLocked => 'Kilitli';

  @override
  String get treasureKindDua => '🤲 Dua';

  @override
  String get treasureKindFact => '💡 Bilgi';

  @override
  String get treasureKindStory => '📖 Kıssa';

  @override
  String get treasureRarityRare => 'Nadir ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'Özel ⭐⭐';

  @override
  String get treasureRarityCommon => 'Yaygın ⭐';

  @override
  String get treasureNewBanner => '🎉 Yeni hazine!';

  @override
  String get namesOfAllahTitle => 'Esmaü\'l-Hüsna';

  @override
  String get namesTestYourself => 'Kendini test et';

  @override
  String namesMemorizedProgress(String done, String total) {
    return '$total esmadan $done tanesi ezberlendi';
  }

  @override
  String get namesFilterMemorized => 'Ezberlenenler';

  @override
  String get namesFilterRemaining => 'Kalanlar';

  @override
  String get namesMemorizedCheck => 'Ezberlendi ✓';

  @override
  String get namesMarkMemorized => 'Ezberledim';

  @override
  String get namesLearnMore => 'Daha fazla bilgi';

  @override
  String namesPracticeScore(String score, String total) {
    return 'Puanınız: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'Hangi Esmaü\'l-Hüsna şu anlama gelir:';

  @override
  String get copiedToClipboard => 'Kopyalandı';

  @override
  String get copy => 'Kopyala';

  @override
  String get save => 'Kaydet';

  @override
  String get back => 'Geri';

  @override
  String get adhanChooseMuadhin => 'Müezzin Seçin';

  @override
  String get adhanMuadhinDesc =>
      'Namaz vakti girdiğinde seçilen müezzinin sesi çalar.';

  @override
  String get defaultLabel => 'Varsayılan';

  @override
  String get placeSearchHint => 'Şehir, mahalle veya adres ara…';

  @override
  String get placeLocateFailed => 'Bu yer bulunamadı, başka bir yer deneyin';

  @override
  String placeNoResults(String query) {
    return '\"$query\" için sonuç bulunamadı';
  }

  @override
  String get mapCurrentLocFailed => 'Mevcut konumunuz alınamadı';

  @override
  String get mapPrayerLocationLabel => 'Namaz vakitleri konumu';

  @override
  String get mapFindingName => 'İsim bulunuyor…';

  @override
  String get mapPointOnMap => 'Haritada işaretleyin';

  @override
  String get mapConfirmLocation => 'Bu konumu onayla';

  @override
  String get locHelpServiceOff => 'Konum servisi (GPS) kapalı';

  @override
  String get locHelpPermissionDenied => 'Konum izni verilmedi';

  @override
  String get locHelpMockLocation => 'Telefon sahte konum kullanıyor';

  @override
  String get locHelpTzMismatch => 'Konum cihaz saat dilimiyle çelişiyor';

  @override
  String get locHelpInaccurate => 'Telefon doğru konum alamadı';

  @override
  String get locHelpIntro =>
      'Bu adımları sırayla deneyin (durumların ~%95\'ini çözer):';

  @override
  String get locHelpStepCommon =>
      'Hızlı ayarlardan Konum\'un AÇIK olduğundan emin olun.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'Ayarlar → Konum → Google Konum Doğruluğu\'nu açın.';

  @override
  String get locHelpStepAppPerm =>
      'Ayarlar → Uygulamalar → Boshra → İzinler → Konum: Kullanırken + Tam konum.';

  @override
  String get locHelpStepBattery =>
      'Ayarlar → Pil → Boshra → kısıtlamasız arka plan etkinliğine izin verin.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'Ayarlar → Konum → Konum servisleri → Doğruluğu artır: Wi-Fi ve Bluetooth taramasını açın.';

  @override
  String get locHelpStepPowerSaving =>
      'Güç tasarrufunu geçici olarak kapatın, ardından Tekrar Dene\'ye dokunup pencere kenarında ~20 sn bekleyin.';

  @override
  String get locHelpStepMockOff =>
      'Geliştirici seçeneklerinde Sahte konum uygulaması etkinse kapatın.';

  @override
  String get locHelpStepHuawei =>
      'Etkinleştirin: Ayarlar → Konum → Gelişmiş → Konum doğruluğunu artır.';

  @override
  String get locHelpOpenAccuracy => 'Konum doğruluğu ayarlarını aç';

  @override
  String get locHelpOpenAppSettings => 'Uygulama ayarları (izinler)';

  @override
  String get locHelpChooseCity => 'Şehri manuel seç (%100 güvenilir)';

  @override
  String get ayahSajdaNote => 'Bu ayet tilavet secdesi ayetidir.';

  @override
  String get ayahPlayFromHere => 'Buradan oynat (takip et)';

  @override
  String get ayahMarkHighlightNote => 'Yer imi · vurgu · not';

  @override
  String get surahInfoFetchFailed =>
      'Üzgünüz, bu sure hakkında bilgi alınamadı.';

  @override
  String get surahInfoServerError => 'Sunucuya bağlanırken bir hata oluştu.';

  @override
  String get storageOf3Gb => '/ 3 GB';

  @override
  String get prayerLocUpdatedPrecisely => 'Konum hassas biçimde güncellendi ✓';

  @override
  String get prayerLocManual => 'Manuel seçildi';

  @override
  String get prayerLocDefault => 'Varsayılan konum (doğru değil)';

  @override
  String get prayerLocNetwork => 'Yaklaşık (ağ) — lütfen şehrinizi doğrulayın';

  @override
  String get prayerLocCached => 'Son kaydedilen konum';

  @override
  String get prayerLocAutoGps => 'Otomatik (GPS)';

  @override
  String get prayerAlertTypeTitle => 'Namaz başına uyarı türü';

  @override
  String get prayerAlertTypeSub =>
      'Tam ezan / kısa uyarı / sessiz — canlı önizleme ile';

  @override
  String get openAction => 'Aç';

  @override
  String get checkNowAction => 'Şimdi kontrol et';

  @override
  String get willAdhanWorkSub =>
      'İzinleri, pili, konumu ve son planlamayı kontrol et';

  @override
  String get chooseYourCityAction => 'Şehrinizi seçin';

  @override
  String get updateMyLocationAction => 'Konumumu güncelle';

  @override
  String get showOnMapAction => 'Haritada göster';

  @override
  String get changeCityAction => 'Şehri değiştir';

  @override
  String get wrongLocationAction => 'Yanlış konum mu?';

  @override
  String get fridayRemindersTitle => 'Cuma hatırlatıcıları';

  @override
  String get fridayRemindersSub =>
      '5 uyarı: Peygamberimize ﷺ salavat ve Kehf Suresi (Perşembe gecesi → İkindi)';

  @override
  String get fridayRemindersTimes =>
      'Per yatsıdan sonra · sabahtan önce · gün doğumu · öğleden sonra · ikindiden sonra';

  @override
  String get aboutTitle => 'Boshra Hakkında';

  @override
  String get aboutTagline =>
      'Günlük İslami Yol Arkadaşınız • %100 Ücretsiz ve Reklamsız';

  @override
  String get aboutMissionTitle => 'Misyonumuz';

  @override
  String get aboutMissionBody =>
      'Boshra huzurlu manevi sığınağınız olmak için tasarlandı; doğru namaz vakitleri ve ezan, Kur\'an okuma ve tefekkür, namaz bahçeniz ve Boshra kuşu ile namaz alışkanlığı takibi, Sahabe bilgi yarışması ve 99 Esmaü\'l-Hüsna ile İslami ilim — hepsi reklamsız ve dikkat dağıtmayan bir ortamda.';

  @override
  String get aboutCoreFeatures => 'Temel Özellikler';

  @override
  String get aboutFeatQuranTitle => 'Kur\'an-ı Kerim ve Tefsir';

  @override
  String get aboutFeatQuranSub =>
      'Osmanî hat, kolay tefsir, sure fihristi ve kişiselleştirilmiş hatim planları.';

  @override
  String get aboutFeatAudioTitle => 'Sesli Kur\'an ve Çevrimdışı İndirme';

  @override
  String get aboutFeatAudioSub =>
      'Ünlü hafızlardan gönüllere dokunan tilavetler ve tam çevrimdışı sure indirmeleri.';

  @override
  String get aboutFeatPrayerTitle => 'Doğru Namaz Vakitleri ve Ezan';

  @override
  String get aboutFeatPrayerSub =>
      'Hassas hesaplama, 9 seçkin müezzin sesi, kapatılabilir ezan başlığı ve namaz öncesi uyarılar.';

  @override
  String get aboutFeatBirdTitle => 'Boshra Yol Arkadaşı Kuş';

  @override
  String get aboutFeatBirdSub =>
      'Namazlarınıza eşlik eden, mescidi ziyaret eden ve nebevi hediyeler getiren etkileşimli yol arkadaşı.';

  @override
  String get aboutFeatGardenTitle => 'Namaz Bahçesi ve Seriler';

  @override
  String get aboutFeatGardenSub =>
      'Her namaz için ayrı ağaç türleriyle günlük serinizle birlikte gelişen manevi bir bahçe.';

  @override
  String get aboutFeatQuizTitle => 'Sahabe Bilgi Yarışması (365 Gün)';

  @override
  String get aboutFeatQuizSub =>
      'Zorluk seviyeleri, puanlar ve onur madalyalarıyla Siyerden her gün bir soru.';

  @override
  String get aboutFeatNamesTitle => '99 Esmaü\'l-Hüsna';

  @override
  String get aboutFeatNamesSub =>
      'Allah\'ın 99 güzel isminin anlamlarını, açıklamalarını ve manevi tefekkürlerini keşfedin.';

  @override
  String get aboutFeatChestTitle => 'Cuma Sandığı ve Haftalık Hazineler';

  @override
  String get aboutFeatChestSub =>
      'Haftalık cuma hediyeleri, nebevi sünnetler ve cuma gününe özel manevi hatırlatmalar.';

  @override
  String get aboutFeatTasbihTitle => 'Akıllı Tesbih ve Zikirler';

  @override
  String get aboutFeatTasbihSub =>
      'Sabah/akşam zikirleri, Hısnü\'l-Müslim ve titreşim destekli dijital tesbih.';

  @override
  String get aboutFeatQiblaTitle => 'Hassas Kıble Pusulası';

  @override
  String get aboutFeatQiblaSub =>
      'Kâbe-i Muazzama yönünü doğru gösteren gerçek zamanlı pusula.';

  @override
  String get aboutFeatRadioTitle => '165+ Canlı İslami Radyo';

  @override
  String get aboutFeatRadioSub =>
      'Uluslararası Kur\'an istasyonları, tefsir ve İslami yayınlar için 7/24 canlı akış.';

  @override
  String get aboutFeatBattlesTitle => 'Etkileşimli Gazve Canlandırmaları';

  @override
  String get aboutFeatBattlesSub =>
      'Erken dönem İslam gazvelerinin etkileşimli hareketli harita ve stratejik tarihi özeti.';

  @override
  String get aboutFeatThemeTitle => 'Canlı Gökyüzü Teması';

  @override
  String get aboutFeatThemeSub =>
      'Gerçek zamanlı güneş evreleri ve gökyüzü atmosferiyle nefes alan dinamik estetik.';

  @override
  String get aboutConnectSection => 'İletişim ve Destek';

  @override
  String get aboutRateTitle => 'Boshra\'yı Google Play\'de Değerlendir';

  @override
  String get aboutRateSub =>
      '5 yıldızlı değerlendirmeniz daha fazla Müslümanın Boshra\'yı keşfetmesine yardımcı olur';

  @override
  String get aboutShareTitle => 'Boshra\'yı Sevdiklerinizle Paylaşın';

  @override
  String get aboutShareSub =>
      'Uygulamayı aileniz ve arkadaşlarınızla paylaşarak sevaba ortak olun';

  @override
  String get aboutShareMessage =>
      'Boshra: Kur\'an, Ezan, Zikir ve ibadet takibi için günlük İslami yol arkadaşınız — %100 ücretsiz ve reklamsız:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'WhatsApp Destek';

  @override
  String get aboutWhatsappSub =>
      'Yeni özellikler önerin veya geri bildirimlerinizi doğrudan iletin';

  @override
  String get aboutEmailTitle => 'Geliştiriciye E-posta Gönder';

  @override
  String get aboutLicensesTitle => 'Açık Kaynak Lisansları';

  @override
  String get aboutLicensesSub =>
      'Boshra\'yı mümkün kılan üçüncü taraf açık kaynak kütüphaneler';

  @override
  String get aboutLegalese =>
      'Boshra Allah rızası için ücretsiz bir vakıftır • Ümmete ithaf edilmiştir';

  @override
  String get aboutDevelopedBy => 'Geliştirici';

  @override
  String get aboutDeveloperName => 'Müh. Mahmoud Ashraf';

  @override
  String get aboutDedicationBadge => 'Sadaka-i Cariye • Rahmetle Anıyoruz';

  @override
  String get aboutDedicationPerson =>
      'Lütfen merhume için rahmet ve mağfiret duası edin:\nBoshra Mohamed';

  @override
  String get aboutDedicationDua =>
      '“Allah\'ım ona engin rahmetin ve mağfiretinle muamele eyle, kabrini nurlandır ve onu hesapsız olarak Firdevs Cennetine kabul eyle.”';

  @override
  String get aboutClosingDua =>
      '“Allah\'ım, bu çalışmayı yalnızca Senin rızan için halis kıl; kendim, anne babam ve geliştirilmesine ve yayılmasına katkıda bulunan herkes için sadaka-i cariye eyle.”';

  @override
  String aboutVersionLine(String build, String version) {
    return 'Sürüm $version (Derleme $build)';
  }

  @override
  String get aboutFooterLove => 'Ümmet için gönülden hazırlandı 🤍';

  @override
  String get privacyPermsSectionTitle => 'İzinler ve Neden Gereklidir';

  @override
  String get privacyPermsSectionSub =>
      'Yalnızca doğru dini özellikler için gerekli izinleri isteriz:';

  @override
  String get privacyPermLocationTitle => 'Konum Erişimi (İsteğe Bağlı)';

  @override
  String get privacyPermLocationReason =>
      'İsteğe bağlı — doğru namaz vakitlerini, Kıble yönünü (yerel olarak) ve yakındaki camileri hesaplamak için kullanılır. Çevrimiçiyken koordinatlar yalnızca gereken dış servise gönderilir (AlAdhan, Open-Meteo ve yalnızca harita veya en yakın cami açıldığında Google Maps/Places ya da OpenStreetMap). İzni reddedip herhangi bir şehri manuel seçebilirsiniz.';

  @override
  String get privacyPermLocationStatus =>
      'İsteğe Bağlı • Manuel Şehir Desteklenir';

  @override
  String get privacyPermNotifTitle => 'Bildirim İzni';

  @override
  String get privacyPermNotifReason =>
      'Namaz vakitlerinde ezanı çalmak, namaz öncesi uyarılar, günlük sabah/akşam zikirleri ve (etkinse) Boshra Postası\'ndan mektup geldiğinde bildirim vermek için.';

  @override
  String get privacyPermNotifStatus => 'Ezan Uyarıları';

  @override
  String get privacyPermAlarmTitle => 'Tam Zamanlı Alarm İzni';

  @override
  String get privacyPermAlarmReason =>
      'Android\'de cihaz uykuda olsa bile ezanın tam saniyesinde çalması için gereklidir.';

  @override
  String get privacyPermAlarmStatus => 'Tam Zamanlama';

  @override
  String get privacyPermStorageTitle => 'Depolama Erişimi';

  @override
  String get privacyPermStorageReason =>
      'İndirilen Kur\'an tilavetlerini internet olmadan çevrimdışı dinlemek için kaydetmek amacıyla.';

  @override
  String get privacyPermStorageStatus => 'Çevrimdışı Ses';

  @override
  String get privacyPermMicTitle => 'Mikrofon ve Sesli Arama';

  @override
  String get privacyPermMicReason =>
      'Yalnızca Kur\'an ayetlerinde sesli aramaya dokunduğunuzda isteğe bağlı olarak kullanılır. Sesiniz asla kaydedilmez, saklanmaz veya sunucularımıza gönderilmez.';

  @override
  String get privacyPermMicStatus => 'İsteğe Bağlı • Yalnızca Arama';

  @override
  String get privacyPermBatteryTitle => 'Pil Tasarrufu İstisnası';

  @override
  String get privacyPermBatteryReason =>
      'Android güç yönetiminin arka plandaki ezan alarmlarını kapatmasını veya geciktirmesini önler.';

  @override
  String get privacyPermBatteryStatus => 'Arka Plan Sürekliliği';

  @override
  String get privacyGuaranteesTitle => 'Veri ve Gizlilik Güvenceleri';

  @override
  String get privacyGuaranteesSub => 'Asla taviz vermediğimiz ilkeler:';

  @override
  String get privacyGuarLocalTitle => 'Verileriniz Cihazınızda Kalır';

  @override
  String get privacyGuarLocalDesc =>
      'Namazlarınız, bahçe ilerlemeniz, sahabe yarışması puanlarınız, hatim planlarınız ve tesbih sayılarınız tamamen yerel cihazınızda saklanır. Tek istisna aşağıda açıklanan isteğe bağlı Boshra Postası\'dır.';

  @override
  String get privacyGuarNoAdsTitle => '%100 Ticari Olmayan ve Reklamsız';

  @override
  String get privacyGuarNoAdsDesc =>
      'Reklam ağları yok, ticari takip SDK\'ları yok ve sıfır gelir elde etme amacı. Allah rızası için saf bir vakıf.';

  @override
  String get privacyGuarRadioTitle => 'Halka Açık ve Yetkili Yayınlar';

  @override
  String get privacyGuarRadioDesc =>
      'Canlı İslami radyolar ve Kur\'an sesleri doğrudan güvenilir, halka açık İslami yayın kaynaklarından aktarılır.';

  @override
  String get privacyGuarExternalTitle => 'Dış Servisler ve GPS / IP';

  @override
  String get privacyGuarExternalDesc =>
      'Boshra konumunuzu saklayan bir sunucu çalıştırmaz. Gerektiğinde koordinatlar doğrudan AlAdhan (namaz vakitleri), Open-Meteo (hava durumu ve saat dilimi) ve Google Maps/Places veya OpenStreetMap\'e (yalnızca harita veya en yakın cami açıldığında) gönderilir. GPS reddedilirse yaklaşık şehir sorgusu yalnızca IP kullanabilir. Zekât maden ve kur oranları yalnızca açıldığında halka açık API\'lerden alınır.';

  @override
  String get privacyZeroServerTitle => 'Onay Öncesi Sıfır Sunucu Teması';

  @override
  String get privacyZeroServerDesc =>
      'Boshra Postası\'na açıkça katılmadığınız sürece Firebase, anonim oturum açma ve anlık bildirim belirteçleri asla başlatılmaz veya gönderilmez.';

  @override
  String get privacyManageTitle => 'İzinleri Yönet';

  @override
  String get privacyOpenAppPermsTitle => 'Uygulama İzin Ayarlarını Aç';

  @override
  String get privacyOpenAppPermsSub =>
      'Sistem ayarlarında konum, mikrofon, depolama ve bildirim izinlerini düzenleyin';

  @override
  String get privacySystemNotifTitle => 'Sistem Bildirim Ayarları';

  @override
  String get privacySystemNotifSub =>
      'Bildirim kanallarını, ezan seslerini ve kilit ekranı başlıklarını yapılandırın';

  @override
  String get privacyReadTermsTitle => 'Tam Kullanım Koşullarını Oku';

  @override
  String get privacyReadTermsSub =>
      'Resmi kullanım kuralları ve dini içerik şartları';

  @override
  String get privacyFooterNote =>
      'Gizliliğinize ve güvenliğinize kendi gizliliğimiz kadar değer veriyoruz. Allah hepimizin salih amellerini kabul etsin.';

  @override
  String get tasbihTitle => 'Akıllı tesbih';

  @override
  String tasbihGoalReached(String goal) {
    return 'Maşallah! $goal günlük hedefine ulaşıldı 🎯';
  }

  @override
  String get tasbihNewBadge => 'Yeni rozet';

  @override
  String get tasbihYourGift => 'Hediyeniz';

  @override
  String get tasbihMayAllahAccept => 'Allah kabul etsin 🤍';

  @override
  String get tasbihSeqComplete =>
      'Tesbihat tamamlandı — Allah kabul etsin.\n100\'e tamamlamak için: “Lâ ilâhe illallâhu vahdehû lâ şerîke leh, lehü\'l-mülkü ve lehü\'l-hamdü ve hüve alâ külli şey\'in kadîr”';

  @override
  String get tasbihNextLabel => 'Sonraki';

  @override
  String get tasbihRestartTitle => 'Sayaç sıfırlansın mı?';

  @override
  String get tasbihRestartBody =>
      'Tüm zamanların toplamı istatistiklerde saklı kalır.';

  @override
  String get tasbihRestartAction => 'Sıfırla';

  @override
  String get tasbihSeqFixedToast =>
      'Namaz sonrası tesbihatı sırasında tur sayısı sabittir';

  @override
  String get tasbihEyesFreeToast =>
      'Ekrana bakmadan mod — herhangi bir yere dokunun';

  @override
  String get tasbihEyesFreeTip => 'Ekrana bakmadan mod';

  @override
  String get tasbihStatsTip => 'İstatistikler';

  @override
  String get tasbihSugFriday =>
      'Bugün Cuma — Peygamberimize ﷺ bolca salavat getirin';

  @override
  String get tasbihSugMorning => 'Sabah virdi: Sübhanallahi ve bihamdihi ×100';

  @override
  String get tasbihSugEvening => 'Akşam virdi: Sübhanallahi ve bihamdihi ×100';

  @override
  String get tasbihSugNight => 'Gününüzü istiğfar ile kapatın';

  @override
  String get tasbihSugTahlil => 'En faziletli zikir: Lâ ilâhe illallah';

  @override
  String get tasbihEndSetTip => 'Tesbihatı bitir';

  @override
  String tasbihGoalRaised(String goal) {
    return 'Günlük hedef $goal olarak yükseltildi 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count tur tamamlandı';
  }

  @override
  String get tasbihUndoTip => 'Bir taneyi geri al';

  @override
  String tasbihRoundPill(String count) {
    return 'Tur: $count';
  }

  @override
  String get tasbihOpenCount => 'Serbest sayım';

  @override
  String get tasbihResetTip => 'Sıfırla';

  @override
  String get tasbihGestureHint =>
      'Herhangi bir yere dokunun · veya tane çeker gibi yukarı kaydırın';

  @override
  String get tasbihExitTip => 'Çıkış';

  @override
  String get tasbihTodayWord => 'bugün';

  @override
  String get tasbihMyOwnDhikr => 'Kendi zikrim';

  @override
  String get tasbihTypeDhikrHint => 'Zikrinizi veya duanızı yazın';

  @override
  String get addAction => 'Ekle';

  @override
  String get tasbihCustomCountTitle => 'Özel sayı';

  @override
  String get tasbihCustomCountHint => 'örn. 700';

  @override
  String get doneAction => 'Bitti';

  @override
  String get tasbihChooseDhikr => 'Zikrinizi seçin';

  @override
  String get tasbihAfterPrayerSet => 'Namaz sonrası tesbihatı';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'Bugün $today · Toplam $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'Bu zikir silinsin mi?';

  @override
  String get tasbihRoundSizeTitle => 'Tur sayısı';

  @override
  String get tasbihOpenInfinity => 'Serbest ∞';

  @override
  String get tasbihCustomLabel => 'Özel';

  @override
  String get tasbihSettingsTitle => 'Tesbih ayarları';

  @override
  String get tasbihHapticsLabel => 'Her tanede titreşim';

  @override
  String get tasbihHapticOff => 'Kapalı';

  @override
  String get tasbihHapticSoft => 'Hafif';

  @override
  String get tasbihHapticStrong => 'Güçlü';

  @override
  String get tasbihClickSound => 'Hafif tık sesi';

  @override
  String get tasbihDailyGoalLabel => 'Günlük hedef';

  @override
  String get tasbihBeadMaterialLabel =>
      'Tane malzemesi — hedefler ve rozetlerle açılır';

  @override
  String get tasbihNewTag => 'Yeni';

  @override
  String get tasbihBadgeEarned => 'Tebrikler — rozet kazanıldı ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'Bu rozetin hediyeleri';

  @override
  String get tasbihUseItAction => 'Kullan';

  @override
  String get tasbihStatsTitle => 'Tesbih istatistikleri';

  @override
  String get tasbihLast7Days => 'Son 7 gün';

  @override
  String get tasbihLast12Weeks => 'Son 12 hafta';

  @override
  String get tasbihByDhikr => 'Zikre göre';

  @override
  String get tasbihYourBadges => 'Rozetleriniz';

  @override
  String get tasbihAllTimeTitle => 'Tüm zamanların tesbihi';

  @override
  String get tasbihTitlePrefix => 'Ünvan';

  @override
  String get tasbihAllMilestonesPassed =>
      'Tüm aşamaları geçtiniz — Allah mübarek etsin 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$target için kalan: $left';
  }

  @override
  String get tasbihThisWeek => 'Bu hafta';

  @override
  String get tasbihDayStreak => 'Gün serisi';

  @override
  String get tasbihBestStreak => 'En iyi seri';

  @override
  String get tasbihRoundsLabel => 'Tamamlanan tur';

  @override
  String get tasbihBestDay => 'En iyi gün';

  @override
  String get tasbihGoalsReached => 'Ulaşılan hedef';

  @override
  String get tasbihSalawatLabel => 'Salavat';

  @override
  String get tasbihBadgesLabel => 'Rozetler';

  @override
  String get tasbihLessLabel => 'Daha az';

  @override
  String get tasbihMoreLabel => 'Daha fazla';

  @override
  String get tasbihEmptyStats =>
      'İlk tesbihinizi çekin, her zikir burada görünecek 🌱';

  @override
  String get tasbihOtherAdhkar => 'Diğer zikirler';

  @override
  String get tasbihNextReward => 'Sonraki ödülünüz';

  @override
  String get tasbihLeftWord => 'Kalan';

  @override
  String get tasbihShareCardTitle => 'Boshra\'daki tesbihim';

  @override
  String get tasbihShareTodaySub => 'bugün tesbih';

  @override
  String get deleteAction => 'Sil';

  @override
  String get settingsLabel => 'Ayarlar';

  @override
  String get todayLabel => 'Bugün';

  @override
  String get shareAchievementTip => 'Paylaş';

  @override
  String get loadingEllipsis => 'Yükleniyor…';

  @override
  String get stopAction => 'Durdur';

  @override
  String get readerFollowAlongTip => 'Takip et';

  @override
  String get readerRepeatTip => 'Tekrar';

  @override
  String get readerRepeatEachAyah => 'Her ayeti tekrarla';

  @override
  String get readerRepeatEachSub => 'Ezber ve tekrar için harikadır.';

  @override
  String get readerRepeatOff => 'Kapalı';

  @override
  String get readerRepeatEndless => 'Süresiz ∞';

  @override
  String get readerLoopSurah => 'Sureyi döngüye al';

  @override
  String get readerAutoNextSurah => 'Sonraki sureye geç';

  @override
  String get readerSleepChip => 'Uyku';

  @override
  String get readerEndOfSurah => 'Sure sonu';

  @override
  String get readerAtEndOfSurah => 'Surenin sonunda';

  @override
  String get readerBgLabel => 'Arka plan';

  @override
  String get readerThemeAuto => 'Otomatik';

  @override
  String get readerThemePaper => 'Sıcak kâğıt';

  @override
  String get readerThemeWarmNight => 'Sıcak gece';

  @override
  String get readerThemeBlack => 'Siyah';

  @override
  String get readerThemeSky => 'Gökyüzünü takip et';

  @override
  String get readerThemeSkyHint =>
      'Konumunuza göre akşamdan sabaha kadar sıcak gece sayfasına geçer.';

  @override
  String get readerFontLabel => 'Yazı tipi';

  @override
  String get readerFontSizeLabel => 'Yazı boyutu';

  @override
  String get readerLineSpacingLabel => 'Satır aralığı';

  @override
  String get readerTajweedTitle => 'Tecvid renkleri';

  @override
  String get readerTajweedSub =>
      'Renkler doğrulanmış bir tecvid metninden alınır.';

  @override
  String get readerTajweedMissingTitle => 'Tecvid verisi yüklü değil';

  @override
  String get readerTajweedMissingBody =>
      'Tecvid renk verisi henüz dahil edilmedi; doğruluğu korumak için kurallar asla otomatik tahmin edilmez.';

  @override
  String get readerAutoScrollTitle => 'Otomatik kaydırma';

  @override
  String get readerFocusModeTitle => 'Odak modu';

  @override
  String get readerFocusModeSub =>
      'Üst ve alt çubukları gizler. Geri dönmek için göz düğmesine dokunun.';

  @override
  String get okAction => 'Tamam';

  @override
  String get marksScreenTitle => 'İşaretlerim';

  @override
  String get marksNewCollection => 'Yeni koleksiyon';

  @override
  String get marksCollectionNameHint => 'Ad';

  @override
  String get marksCollectionLabel => 'Koleksiyon';

  @override
  String get marksHighlightColorLabel => 'Vurgu rengi';

  @override
  String get marksNoteOptionalLabel => 'Not (isteğe bağlı)';

  @override
  String get marksDeleteCollectionTitle => 'Koleksiyon silinsin mi?';

  @override
  String get marksDeleteCollectionBody =>
      'İçindeki işaretler “Yer İmleri”ne taşınacaktır.';

  @override
  String get marksEmptyScreenHint =>
      'Henüz işaret yok.\nOkurken herhangi bir ayete dokunun, ardından “Yer imi · vurgu · not” seçeneğini kullanın.';

  @override
  String get editAction => 'Düzenle';

  @override
  String get marksListenAndFollow => 'Dinle ve takip et';

  @override
  String get moodAyahTitle => 'Ruh halinize göre ayet';

  @override
  String get moodHowDoYouFeel => 'Şu an nasıl hissediyorsunuz?';

  @override
  String get moodChooseSub => 'Seçin, kalbinize dokunacak ayetleri gösterelim.';

  @override
  String get moodWriteGratitude => 'Bugünün şükrünü yaz';

  @override
  String get moodShuffle => 'Karıştır';

  @override
  String get moodAudioError => 'Ses oynatılamadı';

  @override
  String get readingStatsTitle => 'İstatistiklerim';

  @override
  String get readingStatsTodayTime => 'Bugün';

  @override
  String get readingStatsAyahsRead => 'Okunan/dinlenen ayet';

  @override
  String get readingStatsCalendar => 'Okuma takvimi';

  @override
  String readingStatsYourYear(String year) {
    return 'Kur\'an ile $year yılınız';
  }

  @override
  String get readingStatsShareSummary => 'Özetinizi paylaşın';

  @override
  String get readingStatsShareFailed => 'Paylaşım başarısız oldu';

  @override
  String readingStatsMyYear(String year) {
    return 'Kur\'an ile $year yılım';
  }

  @override
  String get readingStatsWithQuran => 'Kur\'an ile';

  @override
  String get readingStatsAyahsWord => 'ayet';

  @override
  String get readingStatsActiveDays => 'aktif gün';

  @override
  String get readingStatsMostVisited => 'En çok okunan sure';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'Tamamlanan hatimler: $count';
  }

  @override
  String get khatmaPlanTitle => 'Hatim planı';

  @override
  String get khatmaSetupHeadline => 'Size uygun bir hatim başlatın';

  @override
  String get khatmaSetupSub =>
      'Mushafı (604 sayfa) günlere böleriz ve siz okudukça ilerlemenizi takip ederiz.';

  @override
  String get khatmaPreset30Days => '30 günlük hatim';

  @override
  String get khatmaPresetRamadan => 'Ramazan hatmi';

  @override
  String get khatmaPreset3Months => '3 aylık hatim';

  @override
  String get khatmaPresetCustom => 'Özel süre';

  @override
  String khatmaDaysCount(String days) {
    return '$days gün';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'Günlük virdiniz ≈ $pages sayfa';
  }

  @override
  String get khatmaStartDate => 'Başlangıç tarihi';

  @override
  String get khatmaStartFromLast => 'Kaldığım yerden başla';

  @override
  String get khatmaStartFromLastSub => 'Aksi halde baştan başlarız.';

  @override
  String get khatmaRemindAfterFajr => 'Sabahtan sonra hatırlat';

  @override
  String get khatmaAfterFajrBy => 'Sabahtan sonra';

  @override
  String get khatmaStartBtn => 'Hatmi başlat';

  @override
  String khatmaAheadBy(String pages) {
    return 'Planın $pages sayfa önündesiniz';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'Planın $pages sayfa gerisindesiniz';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return '$total günün $day. günü';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target sayfa';
  }

  @override
  String get khatmaTodayWirdShort => 'Bugünün virdi';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return '$behind sayfa kaçırdınız. Yetişmek için bugün $remaining sayfa okuyun veya kalan günlere yayın (günde $perDay sayfa).';
  }

  @override
  String get khatmaRespawnPlan => 'Planı yeniden dağıt';

  @override
  String get khatmaOverdueNotice =>
      'Plan süresi doldu ancak kalan sayfalar var. Yeni bir 7 günlük planla devam edilsin mi?';

  @override
  String get yesAction => 'Evet';

  @override
  String get khatmasWord => 'Hatimler';

  @override
  String get khatmaLast10NightsTitle =>
      'Ramazan\'ın son on gecesi hatırlatıcısı';

  @override
  String get khatmaLast10NightsSub =>
      'Yatsıdan sonra her gece tek geceleri vurgulayan bir bildirim.';

  @override
  String get khatmaFinishedBtn => 'Bitirdim';

  @override
  String get khatmaDeletePlan => 'Planı sil';

  @override
  String get khatmaDeletePlanBody => 'Bu plandaki ilerlemeniz silinecektir.';

  @override
  String get khatmaDuaText =>
      'Allah\'ım, Kur\'an ile bana merhamet eyle; onu benim için bir rehber, bir nur ve bir rahmet kıl.';

  @override
  String get khatmaStartNewBtn => 'Yeni hatim başlat';

  @override
  String get quranSajdaToast =>
      '۩ Secde ayeti — duyulduğunda tilavet secdesi yapmak sünnettir.';

  @override
  String get quranCloseSurahTip => 'Sureyi kapat';

  @override
  String get quranSearchTip => 'Kur\'an\'da ara';

  @override
  String get quranSurahsListTip => 'Sure listesi';

  @override
  String get quranShowBarsTip => 'Çubukları göster';

  @override
  String get quranSearchBarPlaceholder =>
      'Kelime, ayet, konu veya ses ile ara…';

  @override
  String get quranCardKhatmaSub => 'Size uygun günlük vird';

  @override
  String get quranCardMarksSub => 'Yer imleri, vurgular, notlar';

  @override
  String get quranCardMoodSub => 'Hissettiklerinize dokunan ayetler';

  @override
  String get quranCardStatsSub => 'Kur\'an ile yılınız';

  @override
  String get recitationBgEnabled =>
      'Arka planda oynatma etkin, ekranınızı kilitleyebilirsiniz';

  @override
  String get recitationCurrentAyah => 'Geçerli Ayet';

  @override
  String get recitationSelectReciter => 'Hafız Seçin';

  @override
  String get searchRecitationFailed => 'Tilavet oynatılamadı';

  @override
  String get searchPickSecondCompare =>
      'İkinci bir ayet seçin ve “Karşılaştır”a dokunun';

  @override
  String get searchFilterResults => 'Sonuçları filtrele';

  @override
  String get searchSurahLabel => 'Sure';

  @override
  String get searchAllSurahs => 'Tüm sureler';

  @override
  String get searchJuzLabel => 'Cüz';

  @override
  String get searchAllJuz => 'Tüm cüzler';

  @override
  String get searchMakki => 'Mekki';

  @override
  String get searchMadani => 'Medeni';

  @override
  String get clearAction => 'Temizle';

  @override
  String get applyAction => 'Uygula';

  @override
  String get searchBoxHint => 'Ara: kelime, ayet, sure, konu…';

  @override
  String get searchVoiceTip => 'Sesli arama';

  @override
  String get searchFilterTip => 'Filtrele';

  @override
  String get searchPreparingIndex => 'Kur\'an dizini hazırlanıyor…';

  @override
  String get searchModeAnywhere => 'Herhangi bir yerde';

  @override
  String get searchModeStartsWith => 'İle başlayan';

  @override
  String get searchModeEndsWith => 'İle biten';

  @override
  String get searchScopeWholeQuran => 'Tüm Kur\'an';

  @override
  String get searchScopeSharedByMe => 'Paylaştıklarım';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return '$surah $ayah ile karşılaştırılıyor — başka bir ayet seçin';
  }

  @override
  String get searchNoMarksYet => 'Henüz işaret yok';

  @override
  String get searchNoSharedYet => 'Henüz bir ayet paylaşmadınız';

  @override
  String get searchScopeEmptySub =>
      'Burada görünecekler ve içlerinde arama yapabileceksiniz.';

  @override
  String searchVoiceClosest(String query) {
    return 'Söylediğinize en yakın ayetler: “$query”';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'Bunu mu demek istediniz: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'Şöyle hissettiğinizde: $mood';
  }

  @override
  String get searchDirectResult => 'Doğrudan sonuç';

  @override
  String get searchFromMarksNotes => 'İşaretleriniz ve notlarınızdan';

  @override
  String searchPartialResults(String count) {
    return 'Tüm kelimeleri içeren ayet yok — en yakın $count sonuç';
  }

  @override
  String searchResultsCount(String count) {
    return '$count sonuç';
  }

  @override
  String get searchNoResultsSub =>
      'Daha kısa bir kelime, harekesiz yazım deneyin veya modu/filtreleri genişletin.';

  @override
  String searchShowMore(String count) {
    return 'Daha fazla göster ($count)';
  }

  @override
  String get searchSurahWordsTip => 'Sure kelimeleri';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count seçilmiş ayet';
  }

  @override
  String get searchRecentTitle => 'Son aramalar';

  @override
  String get searchTryTyping => 'Yazmayı deneyin…';

  @override
  String get searchByMoodTitle => 'Hissettiklerinize göre';

  @override
  String get searchTopicsTitle => 'Konular';

  @override
  String get searchVoiceTileTitle =>
      'Bir ayetin bir kısmını mı hatırlıyorsunuz? Okuyun';

  @override
  String get searchVoiceTileSub => 'En yakın ayetleri önerelim';

  @override
  String get micConsentTitle => 'Kur\'an\'da Sesli Arama';

  @override
  String get micConsentSub =>
      'Hatırladığınız ayetin bir kısmını okuyun ve anında bulun';

  @override
  String get micPillNoRecord => 'Kayıt Yok';

  @override
  String get micPillInstant => 'Anında';

  @override
  String get micPillOptional => 'İsteğe Bağlı';

  @override
  String get micRow1Title => 'Yalnızca Arama İçin Konuşmadan Metne';

  @override
  String get micRow1Sub =>
      'Mikrofon yalnızca sesli aramaya dokunduğunuzda etkinleşir.';

  @override
  String get micRow2Title => 'Gizliliğiniz Korunur';

  @override
  String get micRow2Sub =>
      'Sesiniz asla kaydedilmez, saklanmaz veya Boshra sunucularına gönderilmez.';

  @override
  String get micRow3Title => 'Her Zaman Kontrolünüzde';

  @override
  String get micRow3Sub =>
      'Mikrofon erişimini istediğiniz zaman cihaz ayarlarından kaldırabilirsiniz.';

  @override
  String get micPermDeniedBanner =>
      'Mikrofon erişimi daha önce reddedildi. Uygulama ayarlarından etkinleştirin.';

  @override
  String get micDeniedOnceNote =>
      'İzin verilmedi. Tekrar deneyebilir veya metin araması kullanabilirsiniz.';

  @override
  String get micAllowBtn => 'Sesli Aramaya İzin Ver';

  @override
  String get micOpenSettingsBtn => 'Uygulama Ayarlarını Aç';

  @override
  String get notNowAction => 'Şimdi Değil';

  @override
  String get voiceUnavailableErr =>
      'Konuşma tanıma kullanılamıyor veya mikrofon izni reddedildi.';

  @override
  String get voiceRecitePrompt => 'Hatırladığınız ayeti okuyun';

  @override
  String get voiceListening => 'Dinleniyor…';

  @override
  String get searchContextTip => 'Bağlam';

  @override
  String get searchSimilarAyahsTip => 'Benzer ayetler';

  @override
  String get searchCompareAction => 'Karşılaştır';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return '$surahs surede $ayahs ayette $occurrences× geçiyor (tüm biçimler)';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'Mekki: $makki · Medeni: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count sure daha';
  }

  @override
  String get searchCompareTwoTitle => 'İki ayeti karşılaştır';

  @override
  String get searchCompareDiffHint => 'Farklı kelimeler kırmızıyla vurgulanır';

  @override
  String get searchSimilarSheetTitle => 'Buna benzeyen ayetler';

  @override
  String get searchNoSimilarFound => 'Yakın eşleşme bulunamadı.';

  @override
  String searchTopWordsTitle(String surah) {
    return '$surah suresinde en çok tekrarlanan kelimeler';
  }

  @override
  String get searchTopWordsSub =>
      'Türemiş biçimler gruplanır · sure içinde aramak için bir kelimeye dokunun';

  @override
  String get hifzSystemBtn => 'Ezber sistemi';

  @override
  String get hifzSettingsTitle => 'Ezber ayarları';

  @override
  String get hifzDailyTargets => 'Günlük hedefler';

  @override
  String get hifzTimeLabel => 'Saat';

  @override
  String hifzDailyNewLabel(String count) {
    return 'Yeni ezber (hedefsiz): günde $count ayet';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'Tekrar oturumu başına bölüm: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'Tekrarlar arası en uzun aralık: $days gün';
  }

  @override
  String get hifzWhileLearning => 'Öğrenirken';

  @override
  String hifzRepeatListen(String count) {
    return 'Her ayetin tekrar sayısı: $count';
  }

  @override
  String get hifzHintInReviews => 'Tekrarlarda ipucu';

  @override
  String get hifzHintInReviewsSub =>
      'Okumadan önce bölümün ilk kelimelerini göster.';

  @override
  String get hifzRemindersSection => 'Hatırlatıcılar ve teşvik';

  @override
  String get hifzDailyNewReminder => 'Günlük yeni bölüm hatırlatıcısı';

  @override
  String get hifzReviewReminder => 'Tekrar hatırlatıcısı';

  @override
  String get hifzStreakProtection => 'Seri koruması (pratik yapmadıysanız)';

  @override
  String get hifzComebackTitle => 'Ara verdikten sonra “Seni özledik”';

  @override
  String get hifzComebackSub =>
      'Tekrarsız geçen 2, 4, 7, 14 günden sonra nazik bir hatırlatma.';

  @override
  String get hifzReminderFootnote =>
      'Her hatırlatıcı teşvik edici bir hadis veya ayet içerir ve görevinizi tamamladığınızda otomatik olarak iptal edilir.';

  @override
  String get hifzStatsTitle => 'İstatistikler ve başarımlar';

  @override
  String get hifzAyahsMemorised => 'Ezberlenen ayet';

  @override
  String get hifzStrengthLabel => 'Sağlamlık';

  @override
  String get hifzReviewsDone => 'Yapılan tekrar';

  @override
  String get hifzNewThisWeek => 'Bu haftaki yeni ayetler';

  @override
  String get hifzTotalTime => 'Toplam süre';

  @override
  String get hifzExamAverage => 'Sınav ortalaması';

  @override
  String get hifzLast30Days => 'Son 30 gün';

  @override
  String get hifzLegendNew => 'Yeni';

  @override
  String get hifzLegendReview => 'Tekrar';

  @override
  String get hifzExamsSection => 'Sınavlar';

  @override
  String get hifzExamOral => 'Sözlü';

  @override
  String get hifzExamQuiz => 'Test';

  @override
  String get hifzAchievementsSection => 'Başarımlar';

  @override
  String get hifzSearchSurahHint => 'Sure ara…';

  @override
  String get hifzNewAchievementTitle => 'Yeni başarım!';

  @override
  String get alhamdulillahAction => 'Elhamdülillah';

  @override
  String get hifzToReviewLabel => 'tekrar edilecek';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'Bugün: $newAyahs yeni · $reviews tekrar';
  }

  @override
  String get hifzBeginJourney => 'Yolculuğunuza ilk bölümle başlayın 🌱';

  @override
  String get hifzReviewNowPrompt => 'Unutmadan şimdi tekrar edin';

  @override
  String get hifzReviewsDoneMsg => 'Tekrarlar tamamlandı — bârekallâhu fîk 🌟';

  @override
  String get hifzStartReview => 'Tekrara başla';

  @override
  String get hifzLearnNewBtn => 'Yeni ezberle';

  @override
  String get hifzYourGoalSection => 'Hedefiniz';

  @override
  String get hifzSetGoalTitle => 'Ezber hedefi belirle';

  @override
  String get hifzSetGoalSub =>
      'Neyi ve ne zamana kadar ezberleyeceğinizi seçin — günlük miktarınızı hesaplayıp hatırlatalım.';

  @override
  String get hifzToolsSection => 'Araçlar';

  @override
  String get hifzQuizTitle => 'Test';

  @override
  String get hifzQuizSub => 'Kendini sına';

  @override
  String get hifzOralSub => 'Hoca / veli için';

  @override
  String get hifzMyMapTitle => 'Ezber haritam';

  @override
  String get hifzMyMapSub => 'Sureler ve cüzler';

  @override
  String get hifzLast14Days => 'Son 14 gün';

  @override
  String get hifzWeakestPortions => 'En zayıf bölümleriniz';

  @override
  String get hifzReviewThem => 'Tekrar et';

  @override
  String get hifzGoalComplete => 'Hedef tamamlandı — elhamdülillah 🎉';

  @override
  String get hifzGoalOverdue => 'Süre doldu — hedefi düzenleyin veya uzatın';

  @override
  String hifzGoalAhead(String amount) {
    return 'Yolunda — $amount öndesiniz';
  }

  @override
  String hifzGoalBehind(String amount) {
    return '$amount geridesiniz — tempoyu biraz artırın';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days çalışma günü kaldı';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'hızınızla: $date';
  }

  @override
  String get hifzRestDayToday => 'Bugün dinlenme günü 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'Bugün: $perDay · tamamlanan $done';
  }

  @override
  String get hifzEditGoal => 'Hedefi düzenle';

  @override
  String get hifzGoalScreenTitle => 'Ezber hedefi';

  @override
  String get hifzWhatToMemorise => 'Neyi ezberlemek istiyorsunuz?';

  @override
  String get hifzRangeAmma => 'Amme Cüzü';

  @override
  String get hifzRangeJuz2930 => '29. ve 30. Cüz';

  @override
  String get hifzRangeWholeQuran => 'Tüm Kur\'an';

  @override
  String get hifzRangeJuzRange => 'Cüz aralığı';

  @override
  String get hifzRangeSurahRange => 'Sure aralığı';

  @override
  String get hifzFromJuz => 'Başlangıç cüzü';

  @override
  String get hifzToJuz => 'Bitiş cüzü';

  @override
  String get hifzStartFromEnd => 'Aralığın sonundan başla';

  @override
  String get hifzStartFromEndSub =>
      'Yeni başlayanlar için yaygın yol: Nas Suresi\'nden Nebe Suresi\'ne doğru (önce kısa sureler).';

  @override
  String get hifzTimeframeSection => 'Zaman diliminiz';

  @override
  String get hifzPickDateMode => 'Tarih seçeyim';

  @override
  String get hifzPickPaceMode => 'Günlük hızımı seçeyim';

  @override
  String get hifzFinishByLabel => 'Bitirmek istediğim tarih';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'Hızım: günde $amount';
  }

  @override
  String get hifzRestDaysLabel => 'Dinlenme günleri (yeni ezber yok)';

  @override
  String get hifzDaySat => 'Cmt';

  @override
  String get hifzDaySun => 'Paz';

  @override
  String get hifzDayMon => 'Pzt';

  @override
  String get hifzDayTue => 'Sal';

  @override
  String get hifzDayWed => 'Çar';

  @override
  String get hifzDayThu => 'Per';

  @override
  String get hifzDayFri => 'Cum';

  @override
  String get hifzYourPlanSection => 'Planınız';

  @override
  String get hifzAlreadyMemorisedRange =>
      'Bu aralığın tamamını zaten ezberlediniz 🎉 Başka bir aralık seçin.';

  @override
  String get hifzPlanTotalLabel => 'Toplam';

  @override
  String get hifzPlanDoneLabel => 'tamamlandı';

  @override
  String get hifzPlanRemainingLabel => 'Kalan';

  @override
  String get hifzPlanNewEachDay => 'Her gün yeni';

  @override
  String get hifzPageUnit => 'sayfa';

  @override
  String get hifzPlanFinishLabel => 'Bitiş';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days çalışma günü';
  }

  @override
  String get hifzDailyTimeLabel => 'Günlük süre';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes dk (tahmini)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ Bu yoğun bir tempo — günde 12 ayetin altında kalmanızı öneririz. Daha uzun bir süre düşünün.';

  @override
  String get hifzSetGoalBtn => 'Hedefi belirle';

  @override
  String get hifzUpdateGoalBtn => 'Hedefi güncelle';

  @override
  String get hifzGoalSavedSnack =>
      'Hedef belirlendi — size her gün hatırlatacağız 💚';

  @override
  String get hifzRemoveGoalBtn => 'Hedefi kaldır';

  @override
  String get hifzAlsoSection => 'Ayrıca';

  @override
  String get hifzCurrentGoalLabel => 'Mevcut hedefiniz';

  @override
  String get hifzCompleteTag => 'Tamamlandı 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return '$amount öndesiniz';
  }

  @override
  String hifzBehindByShort(String amount) {
    return '$amount geridesiniz';
  }

  @override
  String get hifzAddWhatIKnow => 'Bildiklerimi ekle';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz tam cüz  ·  $surahs tam sure';
  }

  @override
  String get hifzJuzPlural => 'Cüz';

  @override
  String get hifzSurahsPlural => 'Sure';

  @override
  String get hifzTapSurahHint => 'Bir sureye dokunun';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total ayet ezberlendi';
  }

  @override
  String get hifzNothingInSurahYet => 'Bu surede henüz ezberlenmiş bölüm yok.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return '$from–$to. Ayetler';
  }

  @override
  String get hifzNextReviewLabel => 'sonraki';

  @override
  String get hifzNowLabel => 'şimdi';

  @override
  String get hifzReviewAction => 'Tekrar et';

  @override
  String get hifzRemovePortionTitle => 'Ezberlerden kaldırılsın mı?';

  @override
  String get hifzRemovePortionBody =>
      'Bu bölüm tekrar sisteminden çıkarılacaktır.';

  @override
  String get hifzImportTitle => 'Zaten bildiklerinizi ekleyin';

  @override
  String get hifzImportSub =>
      'Bölümlere ayırıp ilk tekrarları önümüzdeki günlere yayarız, böylece birikmez.';

  @override
  String hifzJuzNum(String num) {
    return '$num. Cüz';
  }

  @override
  String get hifzFromPrefix => 'Başlangıç';

  @override
  String get hifzToPrefix => 'Bitiş';

  @override
  String get hifzHowWellKnow => 'Ne kadar iyi biliyorsunuz?';

  @override
  String get hifzLevelWeak => 'Zayıf';

  @override
  String get hifzLevelMedium => 'Orta';

  @override
  String get hifzLevelStrong => 'Sağlam';

  @override
  String get hifzAlreadyAddedRange => 'Bu aralık zaten eklendi.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count bölüm tekrarlarınıza eklendi 💚';
  }

  @override
  String get hifzReviewTitle => 'Tekrar';

  @override
  String get hifzAudioPlayError => 'Ses oynatılamadı';

  @override
  String get hifzAudioConnError =>
      'Ses oynatılamadı — bağlantınızı kontrol edin';

  @override
  String get hifzNothingToReview => 'Bugün tekrar edilecek bölüm yok 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'Ezberiniz güvende. Yeni bir bölüm öğrenin veya sınava girin.';

  @override
  String get hifzPracticeAgain => 'Tekrar pratik yap';

  @override
  String get hifzReciteThenShow =>
      'Tüm bölümü ezberden okuyun, ardından “Göster”e dokunun';

  @override
  String get hifzHintLabel => 'İpucu';

  @override
  String get hifzShowBtn => 'Göster';

  @override
  String get hifzRepeatedNext => 'Tekrar ettim — sonraki';

  @override
  String get hifzHowWellRecalled => 'Ne kadar iyi hatırladınız?';

  @override
  String get hifzGradeForgot => 'Unuttum';

  @override
  String get hifzGradeHard => 'Zor';

  @override
  String get hifzGradeGood => 'İyi';

  @override
  String get hifzGradeEasy => 'Kolay';

  @override
  String get hifzSolidLabel => 'Sağlam';

  @override
  String get hifzSessionTime => 'Oturum süresi';

  @override
  String hifzLeftKeepGoing(String count) {
    return '$count kaldı — devam edin';
  }

  @override
  String get hifzLearnTitle => 'Yeni ezberle';

  @override
  String get hifzLearnIntro =>
      'Adım adım rehberlik ederiz: dinleyin, okuyun, sonra giderek daha az ipucuyla hatırlayın.';

  @override
  String get hifzSuggestedToday => 'Bugün için önerilen';

  @override
  String get hifzGoalShortLabel => 'hedef';

  @override
  String get hifzDayUnit => 'gün';

  @override
  String get hifzFromAyah => 'Başlangıç ayeti';

  @override
  String get hifzToAyah => 'Bitiş ayeti';

  @override
  String get hifzLongPortionWarn =>
      'Bu oldukça uzun — en fazla 15 ayet daha kolay pekişir.';

  @override
  String get hifzOverlapWarn =>
      'Bu aralığın bir kısmı zaten ezberlenmiş. Başka bir aralık seçin.';

  @override
  String get hifzStartMemorising => 'Ezberlemeye başla';

  @override
  String get hifzStep1Listen => '1) Dinle';

  @override
  String hifzStep1Hint(String times) {
    return 'Metni takip ederek dikkatlice dinleyin. $times kez tekrar eder.';
  }

  @override
  String get hifzStep2Read => '2) Sesli oku';

  @override
  String get hifzStep2Hint =>
      'Ayeti 3 kez sesli okuyun ve her seferinde “Okudum”a dokunun.';

  @override
  String hifzStep3Recall(String level) {
    return '3) Hatırla — 4 üzerinden $level. seviye';
  }

  @override
  String get hifzStep3FullHidden =>
      'Tamamen gizli. Ezberden okuyun, ardından kontrol edin.';

  @override
  String get hifzStep3PartialHidden =>
      'Bazı kelimeler gizli. Ayeti ezberden tamamlayın, ardından kontrol edin.';

  @override
  String get hifzStep4Chain => '4) Ayetleri birleştir';

  @override
  String hifzStep4Hint(String from, String to) {
    return '$from. ayetten $to. ayete kadar tek seferde ezberden okuyun, ardından kontrol edin.';
  }

  @override
  String get hifzKnowItTestMe => 'Biliyorum — beni sına';

  @override
  String get hifzPlayBtn => 'Oynat';

  @override
  String get hifzIListenedNext => 'Dinledim — sonraki';

  @override
  String get hifzSkipAudio => 'Sesi atla';

  @override
  String hifzIReadItCount(String count) {
    return 'Okudum ($count/3)';
  }

  @override
  String get hifzGreatNext => 'Harika — sonraki';

  @override
  String get hifzCheckBtn => 'Kontrol et';

  @override
  String get hifzTryAgainBtn => 'Tekrar dene';

  @override
  String get hifzGotItBtn => 'Tamamdır';

  @override
  String get hifzOverlapSaveErr =>
      'Kaydedilemedi: zaten ezberlenmiş bir bölümle çakışıyor.';

  @override
  String get hifzMemorisedDoneTitle => 'Maşallah! Ezberlediniz';

  @override
  String get hifzSrsReminderInfo =>
      'Yarın, ardından 3 gün sonra, bir hafta sonra… inşallah iyice yerleşene kadar tekrar etmenizi hatırlatacağız.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'Bugün: $todayNew · hedef ilerlemesi $pct';
  }

  @override
  String get hifzLearnNextPortion => 'Sonraki bölümü öğren';

  @override
  String get hifzExamTitle => 'Sınav';

  @override
  String get hifzScopeMine => 'Ezberim';

  @override
  String get hifzScopeWeakest => 'En zayıflarım';

  @override
  String get hifzExamTooLittle =>
      'Yeterli bölüm yok. Daha fazla ezberleyin veya bir sure/cüz seçin.';

  @override
  String get hifzExamPrepError => 'Bu aralık için sorular hazırlanamadı.';

  @override
  String get hifzExamTestHeading => 'Ezberinizi sınayın';

  @override
  String get hifzOralExaminerTab => 'Sözlü (sınav yapan)';

  @override
  String get hifzOralDesc =>
      'Hoca veya veli için: öğrenci okur, sınav yapan takip eder ve 100 üzerinden puanlar.';

  @override
  String get hifzQuizDesc =>
      'Gerçek ezberi ortaya çıkarmak için kasten benzer şıklara sahip çeşitli sorular.';

  @override
  String get hifzScopeSection => 'Kapsam';

  @override
  String get hifzNumPrompts => 'Bölüm sayısı';

  @override
  String get hifzNumQuestions => 'Soru sayısı';

  @override
  String get hifzOralAyahsPrompt =>
      'Her başlangıçtan sonra okunacak ayet sayısı';

  @override
  String get hifzQuestionTypes => 'Soru türleri';

  @override
  String get hifzTimedLabel => 'Süreli (soru başına 30 sn)';

  @override
  String get hifzStartExamBtn => 'Sınavı başlat';

  @override
  String get hifzRecentExams => 'Son sınavlar';

  @override
  String get hifzPlayAgain => 'Tekrar oyna';

  @override
  String get hifzCorrectFeedback => 'Doğru! ✓';

  @override
  String get hifzTimeUpFeedback => 'Süre doldu ⏱';

  @override
  String get hifzRightAnswerLabel => 'Doğru cevap:';

  @override
  String get hifzSeeResultBtn => 'Sonucu gör';

  @override
  String get hifzNextBtn => 'Sonraki';

  @override
  String get hifzReadToStudent => 'Bu ayeti öğrenciye okuyun:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'Öğrenciden $from. ayetten $to. ayete kadar ezberden devam etmesini isteyin.';
  }

  @override
  String get hifzShowAnswerExaminer => 'Cevabı sınav yapana göster';

  @override
  String get hifzScoreStudent => 'Öğrencinin okuyuşunu puanlayın:';

  @override
  String get hifzOralFlawless => 'Kusursuz';

  @override
  String get hifzOralHesitant => 'Tereddütlü';

  @override
  String get hifzOralMistakes => 'Hatalı';

  @override
  String get hifzOralFailed => 'Başarısız';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$total üzerinden $score puan';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$total soruda $score doğru';
  }

  @override
  String get hifzResultExcellent => 'Maşallah, çok sağlam bir ezber 🌟';

  @override
  String get hifzResultGood =>
      'Güzel — pekiştirmek için zayıf noktaları tekrar edin.';

  @override
  String get hifzResultNeedsWork =>
      'Sorun değil — bu sınav nelerin çalışılması gerektiğini gösteriyor. Yakında tekrar karşınıza çıkacak.';

  @override
  String get hifzYourAverage => 'Ortalamanız';

  @override
  String hifzYourMistakesCount(String count) {
    return 'Hatalarınız ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'Kaçırdığınız bölümler otomatik olarak bugünün tekrarına geri eklendi.';

  @override
  String get hifzSpotsToRevise => 'Gözden geçirilecek yerler';

  @override
  String get hifzNewExamBtn => 'Yeni sınav';

  @override
  String hifzReviewNowCount(String count) {
    return 'Şimdi tekrar et ($count)';
  }

  @override
  String get sahabaTitle => 'Sahabeyi Tahmin Et';

  @override
  String get sahabaDiffEasy => 'Kolay';

  @override
  String get sahabaDiffMedium => 'Orta';

  @override
  String get sahabaDiffHard => 'Zor';

  @override
  String sahabaTodayDate(String date) {
    return 'Bugün • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'Dün • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return '2 gün önce • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days gün önce • $date';
  }

  @override
  String get sahabaGreetMorning => 'Günaydın';

  @override
  String get sahabaGreetAfternoon => 'İyi günler';

  @override
  String get sahabaGreetEvening => 'İyi akşamlar';

  @override
  String get sahabaJourneyBeginsTitle => 'Yolculuğunuz şimdi başlıyor';

  @override
  String get sahabaJourneyBeginsBody =>
      'İlk madalyanızı kazanmak için bugünün sorusunu cevaplayın.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return '$days günlük seriniz sizi bekliyor';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'Seriyi korumak ve +5 bonus puan kazanmak için gece yarısından önce cevaplayın.';

  @override
  String get sahabaTodayReadyBody =>
      'Bugünün sorusu hazır. Birkaç dakika büyük fark oluşturur.';

  @override
  String get sahabaChestReadyTitle => 'Sandığınız hazır!';

  @override
  String get sahabaChestReadyBody =>
      'Günlük görevler tamamlandı. Ücretsiz jokerler için Arenadaki sandığı açın.';

  @override
  String get sahabaAlmostRankTitle => 'Yeni rütbeye çok az kaldı';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return '“$rank” rütbesine ulaşmak için yalnızca $pts puan kaldı.';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return '$count kaçırılmış sorunuz var';
  }

  @override
  String get sahabaMissedCountBody =>
      'Eski bir soru olsa bile her doğru cevap yeni bir madalya açar.';

  @override
  String get sahabaOutstandingTitle => 'Harika';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'Şimdiye kadar doğruluk oranınız %$pct. Böyle devam edin!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'Bugün çok iyiydiniz';

  @override
  String get sahabaWellDoneTodayBody =>
      'Her soru sizi Sahabelerin kıssalarına biraz daha yaklaştırır. Yarın görüşmek üzere, inşallah.';

  @override
  String get sahabaSeerahRanks => 'Siyer rütbeleri';

  @override
  String get sahabaSeerahRanksSub =>
      'Her doğru cevap sizi bir sonraki rütbeye yaklaştırır';

  @override
  String get sahabaYourRankUpper => 'RÜTBENİZ';

  @override
  String get sahabaPointsUnit => 'puan';

  @override
  String get sahabaPtsShort => 'p';

  @override
  String get sahabaHighestRankReached => '👑 En yüksek rütbeye ulaştınız';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$rank için $pts p';
  }

  @override
  String get sahabaStatAnswered => 'Cevaplanan';

  @override
  String get sahabaStatAccuracy => 'Doğruluk';

  @override
  String get sahabaStatMedals => 'Madalyalar';

  @override
  String get sahabaArenaTitle => 'Meydan Okuma Arenası';

  @override
  String get sahabaArenaDefaultSub =>
      'Günlük 10 • Hayatta Kalma • görevler ve ödüller';

  @override
  String get sahabaArenaChestSub => '🎁 Sandığınız hazır! Şimdi açın';

  @override
  String get sahabaArenaDailyWaiting => 'Günlük 10 sizi bekliyor';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'Günlük 10\'u tamamla • $left kaldı';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'Hayatta kalma rekorunuz: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 Günün sorusu';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts p';
  }

  @override
  String get sahabaWellDone => 'Aferin!';

  @override
  String get sahabaNotThisTime => 'Bu sefer olmadı';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'Cevap: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'Biliyor muydunuz?';

  @override
  String get sahabaNiceTry => 'Güzel deneme! Her gün yeni bir şanstır 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'Kaçırılan bir soru ($count kaldı)';
  }

  @override
  String get sahabaFinishedAll => '🎉 Mevcut tüm soruları bitirdiniz';

  @override
  String get sahabaNewQuestionIn => 'Yeni soruya kalan: ';

  @override
  String get sahabaAcedToday => 'Bugünün meydan okumasını başarıyla geçtiniz!';

  @override
  String get sahabaAttemptDone => 'Bugünkü deneme tamamlandı';

  @override
  String get sahabaKeepStreakTomorrow =>
      'Serinizi korumak için yarın tekrar gelin 🔥';

  @override
  String get sahabaTomorrowNewChance => 'Yarın yeni bir şans, inşallah';

  @override
  String get sahabaTomorrowQuestionIn => 'Yarının sorusuna kalan: ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'Kaçırılan bir soruyu cevapla ($count)';
  }

  @override
  String get sahabaYourJourney => 'Yolculuğunuz';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'Son $days gün • $ok doğru';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 Kaçırılan sorular ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'Yarım puan kazanmak ve madalyaları açmak için istediğiniz zaman cevaplayın';

  @override
  String get sahabaStartBtn => 'Başla';

  @override
  String get sahabaShowMoreBtn => 'Daha fazla göster';

  @override
  String get sahabaMedalsTitle => '🏅 Madalyalar ve hediyeler';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 Maşallah, tüm madalyaları topladınız!';

  @override
  String get sahabaNextMedalHint => 'Bir doğru cevap sonraki madalyayı açar';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 Bu madalyayı açmak için $count doğru cevap daha gerekli';
  }

  @override
  String get sahabaCorrectExcl => 'Doğru!';

  @override
  String get sahabaNewMedal => 'Yeni madalya';

  @override
  String get sahabaNewRankUnlocked => 'Yeni rütbe açıldı!';

  @override
  String get sahabaThanksBtn => 'Teşekkürler!';

  @override
  String get sahabaMedalWord => 'Madalya';

  @override
  String get sahabaYouBadge => 'Sen';

  @override
  String get sahabaStartingRank => 'Başlangıç rütbesi';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts puan kaldı';
  }

  @override
  String get sahabaGotItBadge => 'Bildiniz';

  @override
  String get sahabaMissedBadge => 'Kaçırıldı';

  @override
  String sahabaDiffUpToast(String level) {
    return 'Zorluk arttı: $level';
  }

  @override
  String get sahabaCombo5Toast => 'KOMBO! Üst üste 5 doğru';

  @override
  String get sahabaOnFire3Toast => 'Harika gidiyorsunuz! Üst üste 3 doğru';

  @override
  String sahabaInARowToast(String count) {
    return 'Üst üste $count doğru, muhteşem!';
  }

  @override
  String get sahabaLeaveTitle => 'Meydan okumadan ayrılınsın mı?';

  @override
  String get sahabaLeaveDailyBody =>
      'Mevcut soru yanlış sayılacaktır. Kalanlara bugün daha sonra devam edebilirsiniz. Süre akmaya devam eder.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'Mevcut turunuz sona erecek; en iyi skorunuz zaten kaydedildi. Süre akmaya devam eder.';

  @override
  String get sahabaKeepPlaying => 'Oynamaya devam et';

  @override
  String get sahabaLeaveBtn => 'Ayrıl';

  @override
  String get sahabaArenaSubtitle =>
      'Süre baskısı altında Sahabeler hakkındaki bilginizi sınayın';

  @override
  String sahabaBestLabel(String best) {
    return 'En iyi $best';
  }

  @override
  String get sahabaSkipWord => 'Atla';

  @override
  String get sahabaDaily10Title => 'Günlük 10';

  @override
  String get sahabaDaily10Sub => 'Herkes için aynı sorular • tek deneme';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'Devam et • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'Meydan okumaya başla';

  @override
  String get sahabaDaily10Rule =>
      'Soru başına 20 saniye. Soru ortasında ayrılmak yanlış sayılır.';

  @override
  String get sahabaNextChallengeIn => 'Sonraki meydan okumaya kalan: ';

  @override
  String get sahabaCopyChallengeFriends =>
      'Sonucu kopyala ve arkadaşlarına meydan oku';

  @override
  String get sahabaSurvivalTitle => 'Hayatta Kalma';

  @override
  String get sahabaSurvivalDesc =>
      '3 can ve giderek zorlaşan sorular: kolay, orta, sonra zor. Ne kadar ileri gidebilirsiniz?';

  @override
  String get sahabaStartSurvivalBtn => 'Hayatta kalmaya başla';

  @override
  String get sahabaDailyQuestsTitle => 'Günlük görevler';

  @override
  String get sahabaDailyQuestsSub => 'Sandığı açmak için hepsini tamamlayın';

  @override
  String get sahabaQuestAnswerToday => 'Bugünün sorusunu cevapla';

  @override
  String get sahabaQuestFinishDaily10 => 'Günlük 10\'u tamamla';

  @override
  String get sahabaQuest5InRow => 'Üst üste 5 doğru';

  @override
  String get sahabaChestStreak => '🔥 Sandık serisi';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • 7. günde büyük sandık';
  }

  @override
  String get sahabaChestOpenedToday => 'Sandık bugün açıldı';

  @override
  String get sahabaOpenChestBtn => 'Sandığı aç (ücretsiz jokerler)';

  @override
  String get sahabaFinishQuestsChest =>
      'Sandığı açmak için görevleri tamamlayın';

  @override
  String get sahabaGetReady => 'Hazırlanın…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec sn';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return '$total sorudan $num. soru';
  }

  @override
  String sahabaQuestionNum(String num) {
    return '$num. Soru';
  }

  @override
  String get sahabaTimeIsUpExcl => 'Süre doldu!';

  @override
  String get sahabaWrongAnswer => 'Yanlış cevap';

  @override
  String get sahabaResultsBtn => 'Sonuçlar';

  @override
  String get sahabaGradePerfect => 'Mükemmel!';

  @override
  String get sahabaGradeExcellent => 'Harika!';

  @override
  String get sahabaGradeGood => 'Güzel iş';

  @override
  String get sahabaGradeTomorrow => 'Yarın daha iyi olacak';

  @override
  String get sahabaGradeNewRecord => 'Yeni rekor!';

  @override
  String get sahabaGradeChampion => 'Siyer şampiyonu';

  @override
  String get sahabaGradeWarrior => 'Cesur mücahit';

  @override
  String get sahabaGradeGoodStart => 'Güzel bir başlangıç';

  @override
  String get sahabaDaily10ResultTitle => 'Günlük 10 sonucu';

  @override
  String get sahabaSurvivalOverTitle => 'Hayatta kalma turu bitti';

  @override
  String get sahabaPersonalBestBadge => 'Kişisel rekor';

  @override
  String get sahabaCombo5TodayBadge => 'Bugün ×5 kombo';

  @override
  String get sahabaStatCorrect => 'Doğru';

  @override
  String get sahabaStatWrong => 'Yanlış';

  @override
  String get sahabaStatYourBest => 'En iyiniz';

  @override
  String get sahabaStatTopStage => 'En yüksek aşama';

  @override
  String get sahabaPlayAgainBtn => 'Tekrar oyna';

  @override
  String get sahabaBackToArena => 'Arenaya dön';

  @override
  String get sahabaGrandChest => 'Büyük sandık!';

  @override
  String get sahabaChestOpened => 'Sandık açıldı!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 Sandık serisi: $days gün';
  }

  @override
  String get sahabaAwesomeBtn => 'Harika!';

  @override
  String get lifeUndoAction => 'Geri al';

  @override
  String get lifeRamadanTitle => 'Ramazan Niyetleri';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 Maşallah! Bugünün niyetlerini tamamladınız';

  @override
  String get lifeIntentionRemoved => 'Niyet kaldırıldı';

  @override
  String get lifeSealTitle => 'Niyetlerinizi mühürleyin 🔒';

  @override
  String get lifeSealBody =>
      'Mühürlenen niyetler 1 Ramazan\'a kadar gizli ve kilitli kalır, ardından gün gün takip edebilmeniz için açılır. Mühürledikten sonra da yenilerini ekleyebilirsiniz.';

  @override
  String get lifeNotYetBtn => 'Henüz değil';

  @override
  String get lifeSealBtn => 'Mühürle';

  @override
  String get lifeNextRamadanTitle => 'Gelecek Ramazan 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'Sonucunuz (%$pct) geçmişinize kaydedilecektir. Tamamlanmamış $count niyeti aktarmak ister misiniz?';
  }

  @override
  String get lifeStartFreshBtn => 'Sıfırdan başla';

  @override
  String get lifeCarryOverBtn => 'Aktar';

  @override
  String get lifeNewIntention => 'Yeni niyet';

  @override
  String get lifeEditIntention => 'Niyeti düzenle';

  @override
  String get lifeIntentionHint => 'örn. Kur\'an\'ı iki kez hatmetmek';

  @override
  String get lifeTrackDailyTitle => 'Ramazan\'ın her günü takip et';

  @override
  String get lifeTrackDailySub => '30 kutucuk, her gün birini işaretleyin';

  @override
  String get lifeOneTimeGoalSub => 'Tek seferlik bir hedef';

  @override
  String get lifeQuickIdeas => 'Hızlı fikirler';

  @override
  String get lifeWriteFirstIntention =>
      'İlk niyetinizi yazın.\nHer biri takip edip düzenleyebileceğiniz bir hedeftir.';

  @override
  String get lifeAddOneTap => 'Tek dokunuşla ekle';

  @override
  String lifeUntilRamadan(String year) {
    return '$year H. Ramazan\'ına kalan';
  }

  @override
  String get lifeDaysWord => 'gün';

  @override
  String get lifePrepareRamadanSub =>
      'Şimdiden hazırlanın; Ramazan\'ı planlayan, onu berrak bir kalp ve net niyetlerle karşılar.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count mühürlü niyet 1 Ramazan\'ı bekliyor';
  }

  @override
  String get lifeSealWrittenBtn => 'Yazılı niyetleri mühürle';

  @override
  String get lifeRamadanKareem => 'Hayırlı Ramazanlar 🌙';

  @override
  String lifeDayOf30(String day) {
    return '30 günün $day. günü';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 Son on gün: gayret edin ve Kadir Gecesi\'ni tek gecelerde arayın.';

  @override
  String get lifeSmallDeedToday => 'Bugün için küçük bir amel';

  @override
  String get lifeEidMubarakHeading =>
      '🌙 Bayramınız Mübarek Olsun. Nasıl geçti?';

  @override
  String get lifeAfterMsgGreat =>
      'Maşallah! Bereketli bir Ramazan oldu. Allah sonrasında da istikamet versin.';

  @override
  String get lifeAfterMsgGood =>
      'Güzel adımlar. Kaçırdıklarınız istikrarla telafi edilebilir.';

  @override
  String get lifeAfterMsgGentle =>
      'Üzülmeyin; Allah az da olsa devamlı olan ameli sever. Gelecek Ramazan\'da yeniden başlayın.';

  @override
  String get lifeWriteNextRamadan => 'Gelecek Ramazan için yaz';

  @override
  String get lifeNoIntentionsThisYear =>
      'Bu yıl niyet yok. Gelecek Ramazan için şimdiden başlayın.';

  @override
  String get lifePastRamadans => 'Geçmiş Ramazanlarınız';

  @override
  String lifeIntentionsCount(String count) {
    return '$count niyet';
  }

  @override
  String get lifeSealedIntention => 'Mühürlü niyet';

  @override
  String get lifeDailyFreq => 'Günlük';

  @override
  String get lifeOnceFreq => 'Tek seferlik';

  @override
  String get lifeYourAgeTitle => 'Senin Yaşında';

  @override
  String lifeGoalAtAge(String age) {
    return '$age yaşımdaki hedefim';
  }

  @override
  String get lifeGoalYearHint => 'Bu yıl neyi başarmak istiyorsunuz?';

  @override
  String get lifeChangeBirthDate => 'Doğum tarihini değiştir';

  @override
  String get lifeGridTitle => 'Hayat tablonuz';

  @override
  String get lifeGridSub =>
      'Her daire bir yıldır. Altın noktalı yıllarda kıssalar vardır. Herhangi bir yıla dokunun.';

  @override
  String get lifeDuaFortyTitle => 'Kırk yaş duası';

  @override
  String get lifeHadithLifespan =>
      '“Ümmetimin ömrü altmış ile yetmiş arasındadır, bunu geçen pek azdır.” — Tirmizî';

  @override
  String get lifeAgesApproxNote =>
      'Yaşlar yaklaşıktır; tarihçiler bazılarında farklı görüşler belirtmiştir.';

  @override
  String get lifeAgeIntro =>
      'Sahabelerin ve âlimlerin sizin yaşınızda neler yaptığını keşfedin';

  @override
  String get lifePickBirthDate => 'Doğum tarihinizi seçin';

  @override
  String get lifeChirp1 =>
      'Her gün bir fırsattır. Kendine sor: onu nasıl değerlendirdim?';

  @override
  String get lifeChirp2 =>
      'Sahabeler de senin gibi insandı; sadece erken başladılar.';

  @override
  String get lifeChirp3 => 'İhtiyarlıktan önce gençliğinin kıymetini bil.';

  @override
  String get lifeHappyBirthday =>
      '🎂 Doğum gününüz kutlu olsun! Yeni bir yaş, yeni bir hedef';

  @override
  String get lifeYouAreLabel => 'Yaşınız';

  @override
  String get lifeYearsUnit => 'yaş';

  @override
  String get lifeDaysLived => 'yaşanan gün';

  @override
  String get lifePrayersPassed => 'geçen namaz';

  @override
  String get lifeRamadansPassed => 'Ramazan';

  @override
  String lifeDaysToBirthday(String days) {
    return 'Doğum gününüze $days gün kaldı';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'Günün örneği · $age yaşında';
  }

  @override
  String get lifeSavedFilter => 'Kaydedilenler';

  @override
  String get lifeSavedStoriesTitle => '⭐ Kaydettiğiniz kıssalar';

  @override
  String lifeAtAgeHeading(String age) {
    return '$age yaşında';
  }

  @override
  String get lifeYourAgeTag => ' (sen)';

  @override
  String get lifeNothingSavedYet =>
      'Henüz kaydedilen yok. Herhangi bir kıssada ⭐ simgesine dokunun.';

  @override
  String get lifeNoStoryAtAge =>
      'Bu yaş için kayıtlı kıssa yok, ancak en yakın olanlar şunlar:';

  @override
  String lifeAgeTagShort(String age) {
    return '$age yaş';
  }

  @override
  String get lifeWhatLiesAhead => 'Önünüzde ne var';

  @override
  String get lifeGoalThisYear => 'Bu yılki hedefim';

  @override
  String get lifeWriteOneGoalHint =>
      'Bu yaşta kendinize söz verdiğiniz bir hedef yazın';

  @override
  String get lifeGoalYearPassed =>
      'Bir yıl geçti. Başardınız mı? Yeni bir hedef yazmak için dokunun';

  @override
  String get lifeDuaJarTitle => 'Dua Kavanozu';

  @override
  String get lifeJarFullSnack =>
      '🫙 Kavanozunuz bugün doldu. Allah kabul etsin';

  @override
  String get lifeWhoPrayFor => 'Kimin için dua etmek istersiniz?';

  @override
  String get lifeNameOrDescHint => 'Bir isim veya açıklama';

  @override
  String get lifeAddToJarBtn => 'Kavanoza ekle';

  @override
  String get lifeRemovedFromJar => 'Kavanozdan çıkarıldı';

  @override
  String get lifeAddSomeoneBtn => 'Birini ekle';

  @override
  String get lifeJarEmptyTitle => 'Kavanozunuz boş';

  @override
  String lifePrayedForCount(String done, String total) {
    return '$total kişiden $done kişi için dua edildi';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'En iyi seri: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'Hepsi için dua ettim 🤲';

  @override
  String get lifeTodayJarComplete => '✨ Bugünün kavanozu tamamlandı';

  @override
  String get lifeSuggestedDuaTap => 'Önerilen dua · başkası için dokunun';

  @override
  String get lifeJarEmptyBody =>
      'Sevdiğiniz kişileri ekleyin ve her gün onlar için dua etmek üzere geri dönün. Müslümanın din kardeşi için gıyabında yaptığı dua kabul olunur ve bir melek şöyle der: “Âmin, bir misli de senin için olsun.”';

  @override
  String lifePrayedTimes(String count) {
    return '$count kez dua edildi';
  }

  @override
  String get lifeBlessingsTitle => 'Günlük Nimetler';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 Elhamdülillah, bugünün 3 nimeti tamamlandı';

  @override
  String get lifeNoOldBlessings =>
      'Henüz eski nimet yok. Anılar için yarın tekrar gelin.';

  @override
  String get lifeStageSeed => 'Bir şükür tohumu';

  @override
  String get lifeStageSprout => 'Bir şükür filizi';

  @override
  String get lifeStageTree => 'Bir şükür ağacı';

  @override
  String get lifeStagePalm => 'Bir şükür hurması';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count nimet sayıldı';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'Bugünün nimetleri ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '“Allah\'ın nimetlerini saymaya kalksanız sayamazsınız.” (16:18)\nAllah\'ın üzerimizdeki nimetleri saymakla bitmez; her gün üç tanesi üzerinde duruyoruz ki kalplerimize hatırlatalım ve lütfunu hissedelim.';

  @override
  String get lifeAlhamdulillahForHint => 'Elhamdülillah…';

  @override
  String get lifeBlessingsDoneBanner =>
      'Elhamdülillah, bugün 3 nimet not ettiniz — ve Allah\'ın nimetleri asla bitmez. Yarın şükreden bir kalple görüşmek üzere.';

  @override
  String get lifeRemindOldBlessing => '💌 Bana eski bir nimeti hatırlat';

  @override
  String get lifePreviousDays => 'Önceki günler';

  @override
  String get ghazawatTitle => 'Peygamberimizin Gazveleri ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'Deneysel';

  @override
  String get ghazawatSoonBadge => 'Yakında';

  @override
  String get ghazawatIntroBanner =>
      'Deneysel: Her gazveyi kendi haritasında canlandıran hareketli sahneler. Temsili bir canlandırmadır — Peygamberimiz ﷺ, Sahabeler ve melekler asla tasvir edilmez.';

  @override
  String get ghazwaBadrName => 'Bedir Gazvesi';

  @override
  String get ghazwaUhudName => 'Uhud Gazvesi';

  @override
  String get ghazwaKhandaqName => 'Hendek Gazvesi';

  @override
  String get ghazwaFathName => 'Mekke\'nin Fethi';

  @override
  String get ghazwaHunaynName => 'Huneyn Gazvesi';

  @override
  String get ghazwaMuslimsSide => 'Müslümanlar';

  @override
  String get ghazwaQurayshSide => 'Kureyş';

  @override
  String get ghazwaConfederatesSide => 'Ahzab (Müttefikler)';

  @override
  String get ghazwaIdolsSide => 'Putlar';

  @override
  String get ghazwaMartyrsLabel => 'Şehitler';

  @override
  String get ghazwaSlainLabel => 'Öldürülenler';

  @override
  String get ghazwaCaptivesLabel => 'Esirler';

  @override
  String get ghazwaSlainKhandama => 'Handeme\'de öldürülenler';

  @override
  String ghazwaSceneNum(String num) {
    return 'SAHNE $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'Temsili bir canlandırmadır — Peygamberimiz ﷺ, Sahabeler ve melekler asla tasvir edilmez: askerler nokta, nur ise semboldür.';

  @override
  String get ghazwaDisclaimer2 =>
      'Temsili bir canlandırmadır — Peygamberimiz ﷺ, Sahabeler ve melekler asla tasvir edilmez: askerler noktadır (her nokta = iki savaşçı), nur ise semboldür.';

  @override
  String get ghazwaBadrEndTitle => '17 Ramazan Zaferi';

  @override
  String get ghazwaBadrEndNote =>
      'Ubeyde bin el-Haris on dört şehit arasında sayılır: savaştan sonra yaraları nedeniyle şehit oldu.';

  @override
  String get ghazwaUhudEndTitle => 'Asla unutulmayan bir ders';

  @override
  String get ghazwaUhudArchersStat => 'okçu mevzisini terk etti';

  @override
  String get ghazwaUhudEndNote =>
      'Emirlere bağlı kalmak zafer kazandırır; ganimet için dahi olsa onları terk etmek gidişatı değiştirir. Uhud, sabır ve sadakatin dersi olarak kalır.';

  @override
  String get ghazwaKhandaqEndTitle => 'Sabır ve stratejiyle gelen zafer';

  @override
  String get ghazwaKhandaqSiegeStat => 'gece kuşatma';

  @override
  String get ghazwaKhandaqEndNote =>
      'Kazdıkları bir hendek, onları ayakta tutan bir sabır, ittifakı bölen bir strateji ve kuşatmayı sona erdiren bir rüzgâr.';

  @override
  String get ghazwaFathEndTitle => 'En Büyük Fetih';

  @override
  String get ghazwaFathIdolsStat => 'put yıkıldı';

  @override
  String get ghazwaFathDaysStat => 'gün Mekke\'de';

  @override
  String get ghazwaFathEndNote =>
      'Mekke\'ye neredeyse hiç savaşmadan girdiler — ve Peygamberimiz ﷺ halka şöyle buyurdu: “Gidiniz, serbestsiniz.”';

  @override
  String get weeklyShareTooltip => 'Görsel olarak paylaş';

  @override
  String get weeklyEmptyPrompt =>
      'Bu hafta henüz kayıtlı namaz yok. Ana Sayfa\'daki bahçenizden başlayın 🌱';

  @override
  String get weeklyShareTreeBtn => 'Haftalık ağacınızı paylaşın';

  @override
  String get weeklyFridayNote =>
      'Her cuma akşamı haftalık özetinizi içeren bir bildirim alırsınız.';

  @override
  String get ornamentScreenTitle => 'Ayın tezyinatı';

  @override
  String ornamentShareHeader(String month, String year) {
    return '$month $year H. Tezyinatı';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'Bu ay $possible namazdan $prayed tanesini aydınlattınız';
  }

  @override
  String get ornamentDesc =>
      'Her halka bir namaz, her yaprak bir gündür. Ne kadar çok kılarsanız o kadar parlar — ve her ay farklı görünür. Paylaşın veya telefon duvar kâğıdı olarak kaydedin.';

  @override
  String get ornamentShareSaveBtn => 'Paylaş / görsel olarak kaydet';

  @override
  String get hijriEraSuffix => 'H.';
}
