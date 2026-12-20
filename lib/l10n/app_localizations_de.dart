// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Boshra';

  @override
  String get onboarding1Title => 'Boshra… Dein Begleiter auf dem Weg des Guten';

  @override
  String get onboarding1Desc =>
      'Gestalte deinen Tag näher zu Allah, mit einfachen Schritten und Gottesdiensten, die dich stets begleiten.';

  @override
  String get onboarding2Title => 'Alles für deine Anbetung an einem Ort';

  @override
  String get onboarding2Desc =>
      'Koran, Gebetszeiten, Adhkar, Qibla und Bittgebete… in einer einfachen Erfahrung.';

  @override
  String get onboarding3Title =>
      'Ein kleiner Schritt jeden Tag… hat eine große Wirkung';

  @override
  String get onboarding3Desc =>
      'Baue deine Glaubensgewohnheiten auf und nutze die Momente deines Tages.';

  @override
  String get startJourney => 'Reise starten';

  @override
  String get next => 'Weiter';

  @override
  String get skip => 'Überspringen';

  @override
  String get navHome => 'Start';

  @override
  String get navQuran => 'Koran';

  @override
  String get navAzkar => 'Adhkar';

  @override
  String get navQibla => 'Qibla';

  @override
  String get navRadio => 'Radio';

  @override
  String get navMore => 'Mehr';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'Bis $prayerName';
  }

  @override
  String get greeting => 'Assalamu Alaikum👋';

  @override
  String get surahs => 'Suren';

  @override
  String get juzs => 'Dschuz';

  @override
  String get prayerSettingsTitle => 'Gebets- & Adhan-Einstellungen';

  @override
  String get prePrayerAlertTitle => 'Vorgebets-Erinnerung (vor dem Adhan)';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes Minuten vor dem Adhan';
  }

  @override
  String get enablePrayerAlertsTitle => 'Gebetserinnerungen aktivieren';

  @override
  String get fajr => 'Fajr';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Ischa';

  @override
  String get ayahOfTheDay => 'Vers des Tages';

  @override
  String get listen => 'Anhören';

  @override
  String get tafseer => 'Tafsir';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • Vers $verseNumber';
  }

  @override
  String get dailyWird => 'Vervollständige deinen täglichen Wird';

  @override
  String get morningAzkar => 'Morgen-Adhkar';

  @override
  String get eveningAzkar => 'Abend-Adhkar';

  @override
  String get continueReading => 'Weiter';

  @override
  String get morningAzkarNotificationTitle => 'Morgen-Adhkar 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'Beginne deinen Tag mit dem Gedenken an Allah';

  @override
  String get eveningAzkarNotificationTitle => 'Abend-Adhkar 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'Beende deinen Tag mit dem Gedenken an Allah';

  @override
  String get quickAccess => 'Schnellzugriff';

  @override
  String get qibla => 'Qibla';

  @override
  String get recitation => 'Rezitation';

  @override
  String get quran => 'Koran';

  @override
  String get quranRadio => 'Koran-Radio';

  @override
  String get azkar => 'Adhkar';

  @override
  String get continueReadingCardTitle => 'Weiterlesen';

  @override
  String surahName(String surahName) {
    return 'Sure $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'Vers $number';
  }

  @override
  String get selectedRecitationTitle => 'Ausgewählte Rezitation';

  @override
  String get live => 'Live';

  @override
  String get quranScreenTitle => 'Der Heilige Koran';

  @override
  String get startQuranJourney => 'Starte deine Reise mit dem Koran';

  @override
  String get openSurahAndRead => 'Öffne eine Sure und beginne zu lesen';

  @override
  String get browseSurahs => 'Suren durchsuchen';

  @override
  String get searchSurah => 'Nach einer Sure suchen...';

  @override
  String get tabSurahs => 'Suren';

  @override
  String get tabJuzs => 'Dschuz';

  @override
  String get tabHizbs => 'Hizb';

  @override
  String get meccan => 'Mekkanisch';

  @override
  String get medinan => 'Medinensisch';

  @override
  String ayahsCount(Object count) {
    return '$count Verse';
  }

  @override
  String get tafsirOption => 'Tafsir';

  @override
  String get recitationOption => 'Rezitation';

  @override
  String get downloadOption => 'Herunterladen';

  @override
  String get shareOption => 'Teilen';

  @override
  String get infoOption => 'Informationen';

  @override
  String get copyOption => 'Kopieren';

  @override
  String get copiedSuccessfully => 'Vers in die Zwischenablage kopiert';

  @override
  String get azkarScreenTitle => 'Adhkar';

  @override
  String get azkarScreenSubtitle => 'Nah bei Allah… in jedem Moment';

  @override
  String get azkarCategoryMorning => 'Morgen-Adhkar';

  @override
  String get azkarCategoryMorningSub => 'Gedenken für den Morgen';

  @override
  String get azkarCategoryEvening => 'Abend-Adhkar';

  @override
  String get azkarCategoryEveningSub => 'Gedenken für den Abend';

  @override
  String get azkarCategoryPrayer => 'Nach dem Gebet';

  @override
  String get azkarCategoryPrayerSub => 'Gedenken nach dem Gebet';

  @override
  String get azkarCategorySleep => 'Adhkar vor dem Schlafen';

  @override
  String get azkarCategorySleepSub => 'Gedenken vor dem Einschlafen';

  @override
  String get azkarCategoryProtection => 'Schutz-Adhkar';

  @override
  String get azkarCategoryProtectionSub => 'Für Schutz und innere Ruhe';

  @override
  String get azkarCategoryDaily => 'Tägliche Adhkar';

  @override
  String get azkarCategoryDailySub => 'Verschiedene Gedenken für den Tag';

  @override
  String get azkarAllCategories => 'Alle Kategorien';

  @override
  String get quranMessageNotificationTitle => 'Botschaft aus dem Koran 🌿';

  @override
  String get saveBookmark => 'Lesezeichen speichern';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'Lesezeichen gespeichert bei Sure $surahName, Vers $ayahNumber';
  }

  @override
  String get qiblaDirection => 'Qibla-Richtung';

  @override
  String get qiblaAccurate => 'Qibla ist genau ausgerichtet';

  @override
  String get youAreFacingQibla => 'Du schaust jetzt in Richtung Qibla';

  @override
  String get qiblaCalibration => 'Qibla-Kalibrierung';

  @override
  String get qiblaCalibrationDesc =>
      'Bewege dein Telefon langsam in einer Achterbewegung, bis der Kompass kalibriert ist.';

  @override
  String get findingLocation => 'Standort wird ermittelt...';

  @override
  String get locationPermissionError =>
      'Standortzugriff nicht möglich. Bitte aktiviere GPS.';

  @override
  String get locationPermissionTitle => 'Standortzugriff erlauben';

  @override
  String get locationPermissionDesc =>
      'Wir benötigen deinen Standort, um die Qibla-Richtung anhand deiner aktuellen Position genau zu berechnen.';

  @override
  String get preciseQibla => 'Präzise Qibla';

  @override
  String get exactLocation => 'Dein genauer Standort';

  @override
  String get alwaysUpToDate => 'Immer aktuell';

  @override
  String get allowLocationBtn => 'Standortzugriff erlauben';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get startupLocationTitle => 'Standortzugriff';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'Wir benötigen deinen Standort für genaue Gebetszeiten und die Qibla-Richtung.\n\nWenn du nicht zustimmst, verwenden wir deinen zuletzt gespeicherten Standort: $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'Wir benötigen deinen Standort für genaue Gebetszeiten und die Qibla-Richtung.\n\nWenn du nicht zustimmst, verwenden wir den Standardstandort: Mekka, Saudi-Arabien.';

  @override
  String get moreScreenTitle => 'Mehr';

  @override
  String get generalSettings => 'Allgemein';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get appLanguage => 'App-Sprache';

  @override
  String get alertsSettings => 'Hinweise';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get adhanAndReminders => 'Adhan & Gebetserinnerungen';

  @override
  String get dataAndStorage => 'Daten & Speicher';

  @override
  String get storage => 'Speicher';

  @override
  String get storageDesc => 'Heruntergeladene Suren verwalten';

  @override
  String get infoAndSupport => 'Info & Hilfe';

  @override
  String get privacyAndPermissions => 'Datenschutz & Berechtigungen';

  @override
  String get aboutBoshra => 'Über Boshra';

  @override
  String get downloadedOption => 'Heruntergeladen';

  @override
  String get totalUsed => 'Gesamt belegt';

  @override
  String get systemApp => 'System (App-Größe)';

  @override
  String get downloadedSurahs => 'Heruntergeladene Suren';

  @override
  String get cache => 'Cache';

  @override
  String get manageDownloads => 'Downloads verwalten';

  @override
  String get clearCache => 'Cache leeren';

  @override
  String get clearAllDownloads => 'Alle Downloads löschen';

  @override
  String get clearWarning =>
      'Dadurch werden alle heruntergeladenen Inhalte entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get notEnoughSpace =>
      'Nicht genügend Speicherplatz (Limit von 3 GB erreicht).';

  @override
  String get clearCacheWarning =>
      'Bist du sicher? Dadurch werden einige temporäre Daten wie dein gespeicherter Standort gelöscht.';

  @override
  String get clearAllData => 'Alle Daten löschen';

  @override
  String get clearDataWarning =>
      'Bist du sicher? Dadurch werden alle deine Daten, Einstellungen und Downloads gelöscht. Die App wird in den Ausgangszustand zurückgesetzt.';

  @override
  String get yesClear => 'Ja, löschen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get yourPrivacyMatters => 'Deine Privatsphäre ist uns wichtig.';

  @override
  String get privacyRequestsDesc =>
      'Boshra fordert nur die Berechtigungen an, die für seine Funktionen erforderlich sind.';

  @override
  String get permissions => 'Berechtigungen';

  @override
  String get locationPermDesc =>
      'Wird verwendet, um genaue Gebetszeiten zu berechnen und die Qibla-Richtung anhand deines Standorts zu bestimmen.';

  @override
  String get statusAllowed => 'Erlaubt';

  @override
  String get statusDenied => 'Abgelehnt';

  @override
  String get notificationsPermDesc =>
      'Wird verwendet, um Gebetszeiten, Adhan-Hinweise und Adhkar-Erinnerungen zu senden.';

  @override
  String get yourData => 'Deine Daten';

  @override
  String get yourDataDesc1 =>
      'Boshra erfordert kein Konto und keine Anmeldung.';

  @override
  String get yourDataDesc2 =>
      'Deine Einstellungen, heruntergeladenen Inhalte und lokalen App-Daten können auf deinem Gerät gespeichert werden, um die Funktionen der App bereitzustellen.';

  @override
  String get privacy => 'Datenschutz';

  @override
  String get privacyPolicyDesc =>
      'Erfahre, wie Boshra Informationen erhebt, verwendet, speichert und schützt.';

  @override
  String get termsAndConditions => 'Nutzungsbedingungen';

  @override
  String get termsDesc => 'Lies die Bedingungen für die Nutzung von Boshra.';

  @override
  String get dataAndPrivacy => 'Daten & Datenschutz';

  @override
  String get dataPrivacyDesc =>
      'Erfahre mehr über die von Boshra verarbeiteten Daten und deine Datenschutzeinstellungen.';

  @override
  String get permissionManagement => 'Berechtigungsverwaltung';

  @override
  String get manageLocationPerm => 'Standortberechtigung verwalten';

  @override
  String get manageLocationDesc =>
      'Öffne deine Geräteeinstellungen, um den Standortzugriff zu ändern.';

  @override
  String get manageNotificationsPerm =>
      'Benachrichtigungsberechtigung verwalten';

  @override
  String get manageNotificationsDesc =>
      'Öffne deine Geräteeinstellungen, um den Benachrichtigungszugriff zu ändern.';

  @override
  String get localData => 'Lokale Daten';

  @override
  String get clearLocalDataDesc =>
      'Lokal gespeicherte Boshra-Daten von diesem Gerät entfernen.';

  @override
  String get clearDownloadsDesc =>
      'Heruntergeladene Koran-Audios und andere Offline-Inhalte entfernen.';

  @override
  String get privacyNote => 'Datenschutzhinweis';

  @override
  String get privacyNoteDesc =>
      'Boshra verwendet den Standort nur für Funktionen, die ihn benötigen, wie Gebetszeiten und Qibla-Richtung.';

  @override
  String get boshraTagline =>
      'Dein täglicher Begleiter für Koran, Gebet und Gedenken.';

  @override
  String get boshraAboutDesc =>
      'Boshra ist ein islamischer Begleiter, der die tägliche Anbetung einfacher, ruhiger und zugänglicher macht.';

  @override
  String get whatYouCanDo => 'Was du mit Boshra tun kannst';

  @override
  String get quranDesc =>
      'Lies den Koran in einer klaren und angenehmen Leseansicht.';

  @override
  String get quranRecitation => 'Koran-Rezitation';

  @override
  String get quranRecitationDesc =>
      'Höre Koran-Rezitationen von deinem bevorzugten Rezitator.';

  @override
  String get azkarDesc =>
      'Halte dein tägliches Gedenken mit übersichtlichen und leicht nutzbaren Adhkar stets griffbereit.';

  @override
  String get prayerTimesDesc =>
      'Erhalte genaue Gebetszeiten basierend auf deinem Standort.';

  @override
  String get qiblaDesc =>
      'Finde die Richtung der Kaaba mit dem Standort und Kompass deines Geräts.';

  @override
  String get reminders => 'Erinnerungen';

  @override
  String get remindersDesc =>
      'Erhalte rechtzeitige Erinnerungen, um den ganzen Tag verbunden zu bleiben.';

  @override
  String get appInfo => 'App-Informationen';

  @override
  String get version => 'Version';

  @override
  String get buildNumber => 'Build';

  @override
  String get moreOptions => 'Mehr';

  @override
  String get rateBoshra => 'Boshra bewerten';

  @override
  String get rateBoshraDesc => 'Unterstütze Boshra mit einer Bewertung.';

  @override
  String get shareBoshra => 'Boshra teilen';

  @override
  String get shareBoshraDesc => 'Teile Boshra mit Familie und Freunden.';

  @override
  String get contactUs => 'Kontakt';

  @override
  String get contactUsDesc => 'Nimm Kontakt mit Mahmoud Ashraf auf.';

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String get openSourceDesc =>
      'Sieh dir die Lizenzen der von Boshra verwendeten Open-Source-Software von Drittanbietern an.';

  @override
  String get madeWithCare =>
      'Mit Sorgfalt erstellt für alle, die eine engere Verbindung zum Koran und zum Gedenken suchen.';

  @override
  String get locationText => 'Standort';

  @override
  String get privacyPolicyText => 'Datenschutzerklärung';

  @override
  String get clearLocalDataText => 'Lokale Daten löschen';

  @override
  String get prayerTimesText => 'Gebetszeiten';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeLightDesc => 'Klare, warme cremefarbene Oberfläche';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeDarkDesc => 'Tiefe olivdunkle Oberfläche';

  @override
  String get themeSystem => 'System';

  @override
  String get themeSystemDesc => 'Geräteeinstellungen folgen';

  @override
  String get soundType => 'Benachrichtigungstyp';

  @override
  String get soundSilent => 'Lautlos (kein Ton)';

  @override
  String get soundShort => 'Kurzer Ton';

  @override
  String get soundAdhan => 'Vollständiger Adhan';

  @override
  String get prePrayerAlertDesc => 'Erinnere mich vor dem Adhan um';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'Es ist Zeit für das $prayerName-Gebet';
  }

  @override
  String get prayerNotifBody => 'Eile zum Gebet';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return 'Das $prayerName-Gebet steht bevor';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'Noch $minutes Minuten bis zum Adhan';
  }

  @override
  String get notifDisabledTitle => 'Benachrichtigungen sind deaktiviert';

  @override
  String get notifDisabledDesc =>
      'Aktiviere Benachrichtigungen, damit Adhan und Erinnerungen dich pünktlich erreichen.';

  @override
  String get exactAlarmTitle => 'Exakte Alarme sind deaktiviert';

  @override
  String get exactAlarmDesc =>
      'Erlaube „Alarme & Erinnerungen“, damit der Adhan genau zur rechten Zeit ertönt.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get errorGeneric =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get errorNoInternet =>
      'Keine Internetverbindung. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get errorLoadFailed => 'Inhalt konnte nicht geladen werden.';

  @override
  String get downloadingProgress => 'Wird heruntergeladen…';

  @override
  String get downloadSuccess => 'Erfolgreich heruntergeladen';

  @override
  String get downloadFailed =>
      'Download fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get shareFailed =>
      'Bild konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get audioLoadFailed =>
      'Audio konnte nicht abgespielt werden. Überprüfe deine Verbindung.';

  @override
  String get radioLoadFailed => 'Radiosender konnten nicht geladen werden';

  @override
  String get continueReadingBtn => 'Weiterlesen';

  @override
  String get permSetupTitle => 'Verpasse kein Gebet mehr';

  @override
  String get permSetupSubtitle =>
      'Erlaube einmalig einige Berechtigungen, damit Adhan und Erinnerungen immer pünktlich ankommen – auch wenn die App geschlossen ist.';

  @override
  String get permNotifTitle => 'Benachrichtigungen';

  @override
  String get permNotifDesc =>
      'Um Adhan, Gebetserinnerungen, Adhkar und Koran-Botschaften anzuzeigen.';

  @override
  String get permExactTitle => 'Alarme & Erinnerungen';

  @override
  String get permExactDesc =>
      'Ermöglicht Android, den Adhan auf die Minute genau auszulösen.';

  @override
  String get permBatteryTitle => 'Uneingeschränkter Akku';

  @override
  String get permBatteryDesc =>
      'Verhindert, dass das System die App in den Ruhezustand versetzt und Benachrichtigungen verwirft.';

  @override
  String get permAutostartTitle => 'Autostart & Hintergrund';

  @override
  String permAutostartDesc(String brand) {
    return 'Deine Telefonmarke ($brand) blockiert möglicherweise Hintergrund-Apps. Erlaube Boshra den Autostart und die Ausführung im Hintergrund.';
  }

  @override
  String get permChannelsTitle => 'Benachrichtigungskategorien & Ton';

  @override
  String get permChannelsDesc =>
      'Einige Benachrichtigungskategorien sind deaktiviert. Aktiviere sie, um den Adhan zu hören.';

  @override
  String get permAllowAll => 'Alle erlauben';

  @override
  String get permAllow => 'Erlauben';

  @override
  String get permGranted => 'Erlaubt';

  @override
  String get permContinue => 'Weiter';

  @override
  String get permLater => 'Später';

  @override
  String get permAllSet =>
      'Alles bereit! Benachrichtigungen kommen zuverlässig an.';

  @override
  String get permMissingNote =>
      'Einige Berechtigungen sind noch aus. Benachrichtigungen könnten verspätet oder gar nicht ankommen.';

  @override
  String get permFix => 'Jetzt beheben';

  @override
  String get adhanStopAction => 'Adhan stoppen';

  @override
  String get adhanBannerTitle => 'Adhan-Banner';

  @override
  String get adhanBannerDesc =>
      'Erscheint zur Adhan-Zeit oben auf dem Bildschirm und auf dem Sperrbildschirm mit einer Taste zum Stoppen.';

  @override
  String get adhanBannerPreview => 'Banner-Vorschau';

  @override
  String get adhanBannerVerse =>
      'Gewiss, das Gebet ist den Gläubigen zu festgesetzten Zeiten vorgeschrieben.';

  @override
  String get notifSettingsTitle => 'Benachrichtigungen & Adhan';

  @override
  String get modeSilent => 'Lautlos';

  @override
  String get modeShort => 'Kurzer Hinweis';

  @override
  String get modeAdhan => 'Vollständiger Adhan';

  @override
  String get modeSilentDesc => 'Benachrichtigung ohne Ton';

  @override
  String get modeShortDesc => 'Normaler Benachrichtigungston';

  @override
  String get modeAdhanDesc => 'Vollständiger Adhan mit Stopp-Taste';

  @override
  String minutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get remindersSection => 'Tägliche Erinnerungen';

  @override
  String afterFajrDesc(int minutes) {
    return '$minutes Min. nach Fajr';
  }

  @override
  String afterAsrDesc(int minutes) {
    return '$minutes Min. nach Asr (vor Sonnenuntergang)';
  }

  @override
  String get ayahReminderTitle => 'Vers des Tages';

  @override
  String get ayahReminderDesc =>
      'Jeden Tag ein neuer Vers zur von dir gewählten Uhrzeit';

  @override
  String get reminderTime => 'Uhrzeit';

  @override
  String get muadhinTitle => 'Muezzin';

  @override
  String get atAdhanTime => 'Zur Adhan-Zeit';

  @override
  String get advancedSection => 'Genauigkeit & Berechnung';

  @override
  String get calcMethodTitle => 'Berechnungsmethode';

  @override
  String get calcMethodAuto => 'Automatisch (nach deinem Standort)';

  @override
  String get asrSchoolTitle => 'Asr-Berechnung';

  @override
  String get asrStandard => 'Standard (Schafi\'i, Maliki, Hanbali)';

  @override
  String get asrHanafi => 'Hanafi';

  @override
  String get adjustTimesTitle => 'Zeiten feinabstimmen (Minuten)';

  @override
  String get testAdhanButton => 'Adhan jetzt testen';

  @override
  String get locationFallbackWarning =>
      'Dein Standort ist nicht verfügbar, daher werden die Zeiten für Mekka berechnet. Aktiviere den Standort für genaue Zeiten.';

  @override
  String get sadaqaJariyaTitle => 'Laufende Wohltätigkeit';

  @override
  String get sadaqaHadith =>
      '„Wer jemanden zum Guten anleitet, erhält denselben Lohn wie derjenige, der es tut.“';

  @override
  String get narratedByMuslim => 'Überliefert von Muslim';

  @override
  String get yourInviteCode => 'Dein Einladungscode';

  @override
  String get codeCopied => 'Code kopiert';

  @override
  String get shareAppButton => 'App teilen';

  @override
  String get shareViaWhatsApp => 'Über WhatsApp teilen';

  @override
  String get startFirstShare => 'Teile die App zum ersten Mal 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'Du hast die App $count-mal geteilt — möge Allah es annehmen';
  }

  @override
  String get haveFriendCode => 'Hast du den Einladungscode eines Freundes?';

  @override
  String recordedInviteFrom(Object code) {
    return 'Einladung $code gespeichert — möge Allah sie belohnen';
  }

  @override
  String get invalidInviteCode => 'Ungültiger Code (z. B. BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'Das ist dein eigener Code 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'Ich nutze „Boshra“ für Adhan, Koran und Adhkar — sehr empfehlenswert 🌙\nTeile es als laufende Wohltätigkeit — „Wer jemanden zum Guten anleitet, erhält denselben Lohn wie derjenige, der es tut.“\n\n$link\nEinladungscode: $code';
  }

  @override
  String get diagTitle => 'Wird der Adhan ertönen?';

  @override
  String get diagAllGood =>
      'Alles in Ordnung — der Adhan wird inschallah pünktlich ertönen';

  @override
  String diagCanImprove(Object count) {
    return 'Der Adhan sollte ertönen, aber $count Punkt(e) können verbessert werden';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count Problem(e) könnten den Adhan blockieren — behebe sie über die Schaltflächen unten';
  }

  @override
  String get diagFix => 'Beheben';

  @override
  String get diagTestAdhanNow => 'Adhan jetzt testen';

  @override
  String get diagReschedule => 'Neu planen';

  @override
  String get diagRecentEvents => 'Letzte Ereignisse';

  @override
  String get diagNoEvents => 'Noch keine Ereignisse';

  @override
  String get diagCopyReport => 'Bericht für Support kopieren';

  @override
  String get diagReportCopied => 'Support-Bericht kopiert';

  @override
  String get diagNotifications => 'Benachrichtigungen';

  @override
  String get diagNotifEnabled => 'Aktiviert';

  @override
  String get diagNotifBlocked =>
      'Blockiert — der Adhan kann nicht angezeigt werden';

  @override
  String get diagEnable => 'Aktivieren';

  @override
  String get diagChannels => 'Benachrichtigungskanäle';

  @override
  String get diagChannelsAllEnabled => 'Alle aktiviert';

  @override
  String get diagChannelMuted =>
      'Ein Kanal ist in den Systemeinstellungen stummgeschaltet';

  @override
  String get diagOpenSettings => 'Einstellungen öffnen';

  @override
  String get diagExactAlarms => 'Exakte Alarme';

  @override
  String get diagExactAlarmsAllowed =>
      'Erlaubt — Adhan ertönt auf die Sekunde genau';

  @override
  String get diagExactAlarmsNotAllowed =>
      'Nicht erlaubt — der Adhan könnte verspätet sein';

  @override
  String get diagAllow => 'Erlauben';

  @override
  String get diagBattery => 'Akkuoptimierung';

  @override
  String get diagBatteryExempt => 'App ist ausgenommen';

  @override
  String get diagBatteryMayKill =>
      'Das System könnte die App im Hintergrund beenden';

  @override
  String get diagExempt => 'Ausnehmen';

  @override
  String get diagPrayerMode => 'Gebetsmodus';

  @override
  String get diagPrayerModeFullSilence =>
      'Vollständige Stummschaltung bereit (Nicht-stören-Zugriff erteilt)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'Ohne „Nicht stören“-Zugriff können wir nur auf Vibration umschalten';

  @override
  String get diagGrantPermission => 'Zugriff gewähren';

  @override
  String get diagAutostart => 'Autostart';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'Konfiguriert ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return '$brand beendet Hintergrund-Apps — Autostart aktivieren';
  }

  @override
  String get diagOpen => 'Öffnen';

  @override
  String get diagLocation => 'Standort';

  @override
  String diagLocationManual(Object city) {
    return 'Manuelle Stadt: $city';
  }

  @override
  String get diagLocationApprox => 'Ungefähr';

  @override
  String get diagLocationUnknown => 'Unbekannt — Standardstadt wird verwendet';

  @override
  String get diagLocationGpsOff => 'Standortdienst (GPS) ist aus';

  @override
  String get diagLocationDenied => 'Standortberechtigung abgelehnt';

  @override
  String get diagLocationPermanentlyDenied =>
      'Berechtigung dauerhaft abgelehnt — Einstellungen öffnen';

  @override
  String get diagLocationNoFix =>
      'Gerät konnte keinen Standort ermitteln (schwaches Signal / Standortgenauigkeit aus)';

  @override
  String get diagLocationMock =>
      'Ein simulierter Standort ist auf dem Gerät aktiv — ignoriert';

  @override
  String get diagLocationTzMismatch =>
      'Standort widerspricht der Zeitzone des Geräts (simulierter Standort?)';

  @override
  String get diagFixLocation => 'Standort korrigieren';

  @override
  String get diagSetLocation => 'Festlegen';

  @override
  String get diagLastScheduling => 'Letzte Planung';

  @override
  String get diagNeverScheduled => 'Noch nie geplant';

  @override
  String get diagScheduleNow => 'Jetzt planen';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count Hinweise';
  }

  @override
  String get diagScheduleIncomplete => 'unvollständig (Offline-Berechnung)';

  @override
  String get diagScheduleError => 'Fehler';

  @override
  String get diagNextAdhan => 'Nächster Adhan';

  @override
  String get diagAllPrayersSilent =>
      'Alle Gebete stehen auf kurz/lautlos (kein voller Adhan)';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count Adhans im System geplant';
  }

  @override
  String get diagNoAdhanArmed =>
      'Kein Adhan im Alarmsystem geplant! Tippe auf Planen';

  @override
  String get diagOfflineMode => 'Offline-Modus';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count Monate zwischengespeichert — funktioniert ohne Internet';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'Nur $count Monat zwischengespeichert (wird online automatisch ergänzt)';
  }

  @override
  String get diagInternet => 'Internet';

  @override
  String get diagInternetConnected =>
      'Verbindung zum Gebetszeiten-Server besteht';

  @override
  String get diagInternetUnavailable =>
      'Derzeit nicht verfügbar — zwischengespeicherte Zeiten reichen aus';

  @override
  String get diagTestAdhanTitle => 'Adhan-Test';

  @override
  String get diagTestAdhanBody => 'Wenn du das hörst, funktioniert alles';

  @override
  String get diagStop => 'Stopp';

  @override
  String get diagAgoJustNow => 'gerade eben';

  @override
  String diagAgoMinutes(Object m) {
    return 'vor $m Min.';
  }

  @override
  String diagAgoHours(Object h) {
    return 'vor $h Std.';
  }

  @override
  String diagAgoDays(Object d) {
    return 'vor $d T.';
  }

  @override
  String get zakatCalculatorTitle => 'Zakat-Rechner';

  @override
  String get zakatCurrency => 'Währung';

  @override
  String get zakatTodayPricesGram => 'Heutige Preise (pro Gramm)';

  @override
  String get zakatRefresh => 'Aktualisieren';

  @override
  String get zakatEditManually => 'Manuell bearbeiten';

  @override
  String get zakatCouldNotLoadPrices =>
      'Preise konnten nicht geladen werden (offline). Tippe auf ✏️, um den Grammpreis einzugeben.';

  @override
  String get zakatGold24 => 'Gold 24k';

  @override
  String get zakatGold21 => 'Gold 21k';

  @override
  String get zakatGold18 => 'Gold 18k';

  @override
  String get zakatSilver => 'Silber';

  @override
  String get zakatGram => 'g';

  @override
  String get zakatUsingManualPrices =>
      '✏️ Deine manuellen Preise werden verwendet';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'Weltmarktpreis × Wechselkurs — aktualisiert $date';
  }

  @override
  String get zakatPriceOld => ' (alt)';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatGoldNisab => 'Gold (85 g)';

  @override
  String get zakatSilverNisab => 'Silber (595 g)';

  @override
  String get zakatNisabExplanation =>
      'Verwende den Nisab, dem deine vertrauenswürdige Gelehrtenmeinung folgt. Der Silber-Nisab ist niedriger und betrifft daher mehr Menschen.';

  @override
  String get zakatYourWealth => 'Dein Vermögen';

  @override
  String get zakatCashSavings => 'Bargeld, Ersparnisse & Bankkonten';

  @override
  String get zakatSharesInvestments => 'Aktien & Investitionen';

  @override
  String get zakatTradeGoods => 'Handelswaren (Marktwert)';

  @override
  String get zakatMoneyOwedToYou => 'Forderungen (sicher einbringlich)';

  @override
  String get zakatDebtsDue => 'Fällige Schulden (werden abgezogen)';

  @override
  String get zakatJewelleryNote =>
      'Gelehrte sind sich bei Zakat auf getragenen Schmuck uneinig; hier wird er mitgezählt — lasse die Goldfelder leer, wenn du der anderen Ansicht folgst.';

  @override
  String get zakatTotalZakatableWealth => 'Gesamtes zakatpflichtiges Vermögen';

  @override
  String get zakatEnterPriceForNisab =>
      'Gib den Gold-/Silberpreis ein, um den Nisab zu berechnen';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'Nisab: $amount $cur';
  }

  @override
  String get zakatDue25 => 'Fällige Zakat (2,5 %)';

  @override
  String get zakatHawlCondition =>
      'Sofern ein vollständiges Mondjahr (Hawl) darüber vergangen ist.';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'Unter dem Nisab (es fehlen $amount $cur) — derzeit keine Zakat fällig.';
  }

  @override
  String get zakatCopyResult => 'Ergebnis kopieren';

  @override
  String get zakatResultCopied => 'Ergebnis kopiert';

  @override
  String get zakatYearlyReminder => 'Jährliche Zakat-Erinnerung';

  @override
  String get zakatReminderExplanation =>
      'Wähle das Datum, an dem dein Vermögen den Nisab erreicht hat. Wir erinnern dich eine Woche vor Ablauf des Mondjahres und am Tag selbst, jedes Jahr (≈354 Tage).';

  @override
  String get zakatSetDate => 'Datum festlegen';

  @override
  String zakatNextDue(Object date) {
    return 'Nächste Fälligkeit: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'Hinweis: Nur zur allgemeinen Orientierung. Für Sonderfälle (Aktien, Unternehmen, Schulden, Handelsimmobilien…) frage einen Gelehrten.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'Manuelle lokale Preise ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'Dein lokaler Juwelierpreis kann vom Weltmarktpreis abweichen. Gib deinen eigenen Grammpreis ein oder lasse das Feld leer für den automatischen Preis.';

  @override
  String get zakatGold24PerGram => 'Gold 24k pro Gramm';

  @override
  String get zakatSilverPerGram => 'Silber pro Gramm';

  @override
  String get zakatPickHawlHelp =>
      'Datum, an dem dein Vermögen den Nisab erreichte';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'Zakat — Boshra\nZakatpflichtiges Vermögen: $total $cur\nNisab ($nisabType): $nisabVal $cur\nFällige Zakat (2,5 %): $due $cur';
  }

  @override
  String get trackerTitle => 'Gebets-Tracker';

  @override
  String get trackerTimeNotStarted => 'Seine Zeit hat noch nicht begonnen 🌙';

  @override
  String get trackerLearningHabits => '🧠 Deine Gewohnheiten werden gelernt';

  @override
  String get trackerLearningDesc =>
      'Erfasse deine Gebete mindestens 5 Tage lang, dann schlagen wir persönliche Verbesserungen vor (Auswertung erfolgt nur auf deinem Gerät).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 Fajr entgleitet dir: $missed von den letzten $days Tagen';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'Deine Erinnerung zum frühen Schlafengehen ist jeden Abend um $time aktiv 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'Fajr zu verpassen liegt meist am späten Zubettgehen. Möchtest du eine abendliche Erinnerung zum frühen Schlafen?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'Aktivieren ($time)';
  }

  @override
  String get trackerNotNow => 'Nicht jetzt';

  @override
  String get trackerChangeTime => 'Uhrzeit ändern';

  @override
  String get trackerTurnOff => 'Ausschalten';

  @override
  String get trackerPickAnotherTime => 'Andere Uhrzeit wählen';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer liegt meist kurz vor Ende seiner Zeit';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'Deine sanfte Erinnerung für $prayer kommt jetzt früher (Mitte des Zeitfensters statt kurz vor Schluss).';
  }

  @override
  String get trackerGreatConsistency => '✨ Tolle Beständigkeit';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 Dein schwächstes Gebet: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'Kein Gebet wird wiederholt verpasst. Weiter so!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'In den letzten $days Tagen $missed-mal verpasst. Die sanfte Erinnerung hilft.';
  }

  @override
  String get trackerTurnOffNudge => 'Sanfte Erinnerung ausschalten';

  @override
  String get trackerTurnOnNudge => 'Sanfte Erinnerung einschalten';

  @override
  String get trackerStopLearning => 'Gewohnheiten nicht mehr lernen';

  @override
  String get trackerStartLearning => 'Meine Gewohnheiten lernen';

  @override
  String get trackerStartStreakToday => 'Starte deine Serie heute';

  @override
  String trackerStreakDays(Object count) {
    return '$count-Tage-Serie, alle fünf Gebete';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'Beste Serie: $best — diese Woche: $pct %';
  }

  @override
  String get trackerToday => 'Heute';

  @override
  String get trackerYesterday => 'Gestern';

  @override
  String get trackerYourGarden => 'Dein Garten 🌳';

  @override
  String get trackerGardenDesc =>
      'Jedes Gebet hat einen Baum, der mit jedem Tag wächst, an dem du es einhältst';

  @override
  String get trackerDayUnit => 'T.';

  @override
  String get trackerTodayPrayers => 'Heutige Gebete';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'Gebete am $date';
  }

  @override
  String get trackerPrayedMark => 'Gebetet ✓';

  @override
  String get trackerNotMarked => 'Nicht markiert';

  @override
  String get trackerThisWeek => 'Diese Woche';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'Insgesamt erfasst: $count Gebete';
  }

  @override
  String get gardenTitle => 'Mein Garten';

  @override
  String get gardenHomeCardTitle => 'Dein Gebetsgarten 🌳';

  @override
  String get gardenEnterFull => 'Deinen gesamten Garten betreten 🌿';

  @override
  String get gardenTooEarlySeed => 'Zu früh… der Samen wartet 🌱';

  @override
  String get gardenChooseMonth => 'Monat wählen';

  @override
  String get gardenOf => 'Garten von';

  @override
  String get gardenHijriSuffix => 'n. H.';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count perfekte Tage';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'Beste Serie $count';
  }

  @override
  String get gardenBlessedForest => 'Ein gesegneter Wald';

  @override
  String gardenWeekNumber(Object num) {
    return 'Woche $num';
  }

  @override
  String get gardenMsgFlourishing => 'Maschallah! Ein blühender Garten 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'Ein schöner Garten — mach weiter, und er wird zu einem Wald 🌿';

  @override
  String get gardenMsgWaterToday =>
      'Jedes Gebet gießt einen Baum. Starte heute 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'Der Garten wartet… dein erstes Gebet pflanzt den ersten Baum 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'Gebetet ✓ um $time';
  }

  @override
  String get plantStatusPrayed => 'Gebetet ✓';

  @override
  String get plantStatusPending => 'Seine Zeit ist da — noch nicht erfasst 💧';

  @override
  String get plantStatusMissed => 'Nicht erfasst — der Baum braucht Wasser';

  @override
  String get plantStatusUpcoming => 'Seine Zeit ist noch nicht gekommen 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'Ein früchtetragender Baum! $streak Tage in Folge bei $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$streak Tage in Folge bei $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'Tag $streak deiner Serie bei $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'Jedes Gebet lässt den Baum wachsen — Beständigkeit ist sein Wasser 💧';

  @override
  String get plantUndo => 'Rückgängig';

  @override
  String get plantWaterAction => 'Ich habe gebetet — Baum gießen 💧';

  @override
  String get plantStageSeed => 'Samen';

  @override
  String get plantStageSprout => 'Keimling';

  @override
  String get plantStageSapling => 'Setzling';

  @override
  String get plantStageYoungTree => 'Junger Baum';

  @override
  String get plantStageTree => 'Baum';

  @override
  String get plantStageFruitTree => 'Obstbaum';

  @override
  String get treeCherryBlossom => 'Kirschblüte';

  @override
  String get treeDatePalm => 'Dattelpalme';

  @override
  String get treeOrangeTree => 'Orangenbaum';

  @override
  String get treePomegranate => 'Granatapfelbaum';

  @override
  String get treeCypress => 'Zypresse';

  @override
  String get weeklySummaryTitle => 'Wochenübersicht';

  @override
  String get weeklyShareAsImage => 'Als Bild teilen';

  @override
  String get weeklyNoPrayersLogged =>
      'Diese Woche noch keine Gebete erfasst. Starte in deinem Garten auf der Startseite 🌱';

  @override
  String get weeklyShareYourTree => 'Teile deinen Wochenbaum';

  @override
  String get weeklyNotificationHint =>
      'Jeden Freitagabend erhältst du eine Benachrichtigung mit deiner Wochenübersicht.';

  @override
  String get weeklyImageError =>
      'Bild konnte nicht erstellt werden, bitte erneut versuchen';

  @override
  String get weeklyCardTitle => 'Meine Wochenübersicht';

  @override
  String get weeklyCardTreeSubtitle => 'Mein Gebetsbaum diese Woche 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct % meiner Gebete erfasst';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'Am stärksten: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'Am schwächsten: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 $count-Tage-Serie, alle fünf Gebete';
  }

  @override
  String get weeklyCardAppBranding => 'Boshra — Adhan, Adhkar & Koran';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'Du hast $total von $max gebetet';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'am stärksten: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'am schwächsten: $prayer';
  }

  @override
  String get amLabel => 'vorm.';

  @override
  String get pmLabel => 'nachm.';

  @override
  String get exactAlarmPermissionTitle => 'Exakte Alarme';

  @override
  String get exactAlarmPermissionDesc =>
      'Stellt sicher, dass der Adhan auf die Sekunde genau ertönt, auch im Ruhezustand oder bei gesperrtem Bildschirm';

  @override
  String get storagePermissionTitle => 'Gerätespeicher';

  @override
  String get storagePermissionDesc =>
      'Zum lokalen Speichern heruntergeladener Koran-Rezitationen für die Offline-Wiedergabe';

  @override
  String get notificationsPermissionFullDesc =>
      'Für pünktliche Adhan-Gebetsbenachrichtigungen, Vorgebets-Hinweise und tägliche Adhkar-Erinnerungen';

  @override
  String get noCommercialTrackingDesc =>
      'Boshra ist 100 % werbefrei, ohne kommerzielle Tracker, gewinnorientierte Analysen oder Datenmonetarisierung – bereitgestellt als reine laufende Wohltätigkeit (Sadaqa Dschariya).';

  @override
  String get quranRecitationsFeatureDesc =>
      'Gefühlvolle Rezitationen bekannter Rezitatoren mit Tafsir, Verswiederholungen und Offline-Downloads';

  @override
  String get islamicRadiosFeatureTitle => 'Islamische Radiosender';

  @override
  String get islamicRadiosFeatureDesc =>
      'Livestream von über 165 Koran- und islamischen Radiosendern rund um die Uhr';

  @override
  String get prayerTimesFeatureDesc =>
      'Genaue Gebetszeiten mit 9 bekannten Muezzin-Stimmen, Vorgebets-Erinnerungen und ausblendbaren Bannern';

  @override
  String get smartTasbeehFeatureTitle => 'Smarter Tasbih';

  @override
  String get smartTasbeehFeatureDesc =>
      'Interaktiver digitaler Tasbih-Zähler mit haptischem Feedback, Vorlagen und Verlaufsverfolgung';

  @override
  String get visitWebsite => 'Unsere Website besuchen';

  @override
  String get visitWebsiteDesc =>
      'Funktionen entdecken, Rezitationen herunterladen und mehr';

  @override
  String get viewMoreOnWebsite => 'Mehr auf unserer Website ansehen';

  @override
  String get pressBackAgainToExit => 'Zum Beenden erneut Zurück drücken';

  @override
  String get quickZakat => 'Zakat';

  @override
  String get quickMemorise => 'Auswendiglernen';

  @override
  String get quickGratitude => 'Dankbarkeit';

  @override
  String get quickTheMoon => 'Der Mond';

  @override
  String get discoverTitle => 'Entdecken';

  @override
  String get prophetsCampaignsTitle => 'Feldzüge des Propheten ﷺ';

  @override
  String get todaysFunTitle => 'Heutige Herausforderungen';

  @override
  String get guessCompanionTitle => 'Errate den Gefährten';

  @override
  String get todaysQuestionReady => 'Heutige Frage';

  @override
  String missedQuestionsCount(String count) {
    return '$count verpasst';
  }

  @override
  String get doneCheck => 'Erledigt ✓';

  @override
  String get nameOfTheDayTitle => 'Name des Tages';

  @override
  String get fridayChestTitle => 'Freitagstruhe';

  @override
  String get readyToOpen => 'Bereit zum Öffnen!';

  @override
  String get closedStatus => 'Geschlossen';

  @override
  String get myQuranMarksTitle => 'Meine Koran-Markierungen';

  @override
  String get viewAll => 'Alle anzeigen';

  @override
  String get prayerModeIqamaTitle => 'Gebetsmodus & Iqama';

  @override
  String get prayerModeIqamaSub =>
      'Automatisch stumm nach dem Adhan + Erinnerung X Minuten nach dem Adhan';

  @override
  String get vibrationLightAlertsTitle => 'Vibrations- & Lichthinweise';

  @override
  String get vibrationLightAlertsSub =>
      'Optional — für alle, die sich nicht auf Ton verlassen möchten';

  @override
  String get willAdhanRingTitle => 'Wird der Adhan ertönen?';

  @override
  String get willAdhanRingSub =>
      'Grün/Rot-Prüfung aller Einstellungen, die den Adhan stummschalten könnten, mit Ein-Tipp-Behebung';

  @override
  String get smartTasbihTitle => 'Smarter Tasbih';

  @override
  String get smartTasbihSub =>
      'Echte Perlen mit Haptik • Nach-dem-Gebet-Set • Tagesziel & Statistiken';

  @override
  String get zakatCalcTitle => 'Zakat-Rechner';

  @override
  String get zakatCalcSub =>
      'Mit aktuellen Gold- & Silberpreisen in deiner Währung + jährlicher Erinnerung';

  @override
  String get prayerTrackerTitle => 'Gebets-Tracker';

  @override
  String get prayerTrackerSub =>
      'Erfasse deine Gebete und lass deine Bäume wachsen';

  @override
  String get myGardenTitle => 'Mein Garten';

  @override
  String get myGardenSub =>
      'Ein monatlicher Hidschri-Garten — ein Baum für jedes Gebet, jeden Tag';

  @override
  String get weeklySummarySub =>
      'Deine Gebete diese Woche + dein Baum zum Teilen';

  @override
  String get shukranLillahTitle => 'Schukran Lillah';

  @override
  String get shukranLillahSub =>
      'Eine abendliche Frage: Welchen Segen hast du heute bemerkt?';

  @override
  String get letterToMyselfTitle => 'Ein Brief an mich selbst';

  @override
  String get letterToMyselfSub =>
      'Versiegelt bis zu einem Hidschri-Datum deiner Wahl';

  @override
  String get hijriDayStoryTitle => 'Geschichte des Hidschri-Tages';

  @override
  String get hijriDayStorySub =>
      'Ein historisches Ereignis oder ein Nutzen für jeden Tag';

  @override
  String get campaignsBetaTitle => 'Feldzüge des Propheten ﷺ';

  @override
  String get campaignsBetaSub => 'Animierte Kartenszenen — beginnend mit Badr';

  @override
  String get hijrahRoadBetaTitle => 'Auf dem Weg der Hidschra (Beta)';

  @override
  String get hijrahRoadBetaSub =>
      'Vorstellbare Simulation: Weg zur Höhle Thawr';

  @override
  String get theMoonTitle => 'Der Mond';

  @override
  String get theMoonSub => 'Mondphase und die Nacht der Mondsichel-Sichtung';

  @override
  String get qiblaShadowTitle => 'Qibla-Schatten';

  @override
  String get qiblaShadowSub =>
      'Der Tag, an dem die Sonne genau über der Kaaba steht';

  @override
  String get ongoingCharityTitle => 'Laufende Wohltätigkeit';

  @override
  String get ongoingCharitySub => 'Teile die App mit deinem Einladungscode';

  @override
  String get seasonThemeTitle => 'Monat des Moments';

  @override
  String get seasonThemeSub =>
      'Während des Radschab: ein mondbeschienener Startbildschirm, die Radschab → Ramadan-Karte und ruhigere Farben.';

  @override
  String get openRajabJourney => 'Radschab-Reise öffnen';

  @override
  String get replayRajabIntro =>
      'Szene „Mondsichel des Radschab“ erneut abspielen';

  @override
  String get livingThemeTitle => 'Lebendiges Design';

  @override
  String get livingThemeSub =>
      'Morgendämmerung, Sonnenaufgang, Mittag, Sonnenuntergang… Sonne und Mond an ihrem echten Stand in deiner Stadt.';

  @override
  String get azkarSearchHint => 'Adhkar suchen (z. B. Reise, Regen)...';

  @override
  String get azkarNoResults => 'Keine Ergebnisse gefunden';

  @override
  String get azkarEmptyCategory => 'Keine Adhkar für diese Kategorie gefunden.';

  @override
  String get storageAppData => 'App-Daten';

  @override
  String get storageBoshraLimit => 'Boshra-Speicherlimit';

  @override
  String get radioLiveBadge => 'Live';

  @override
  String get tafsirUnavailableNow =>
      'Entschuldigung, der Tafsir ist derzeit nicht verfügbar.';

  @override
  String get privacyStatusActive => 'Aktiv';

  @override
  String get privacyStatusOff => 'Aus';

  @override
  String get privacyHeroTitle =>
      'Deine Privatsphäre ist unser heiliges Vertrauen';

  @override
  String get privacyHeroBody =>
      'Boshra ist 100 % kostenlos um Allahs willen, ohne Werbung, ohne Tracking und ohne Sammlung persönlicher Daten. Alles bleibt auf deinem Gerät – außer dem optionalen Boshra-Postfach, falls du es aktivierst.';

  @override
  String get privacyBadgeNoAccount => 'Kein Konto';

  @override
  String get privacyBadgeLocalDefault => 'Standardmäßig lokal';

  @override
  String get privacyBadgeZeroAds => 'Keine Werbung';

  @override
  String get termsOfficialDoc => 'Offizielle Nutzungsbedingungen';

  @override
  String get termsUpdatedDec2026 => 'Boshra • Aktualisiert: Dezember 2026';

  @override
  String get termsKeyPrinciples => 'Zusammenfassung der Grundprinzipien:';

  @override
  String get termsPillFree => '100 % kostenloser Waqf';

  @override
  String get termsPillNoAds => 'Niemals Werbung';

  @override
  String get termsPillPrivacy => 'Volle Privatsphäre';

  @override
  String get termsPillVerified => 'Geprüfte Inhalte';

  @override
  String get termsPillPost => 'Optionales Boshra-Postfach';

  @override
  String get termsPillVoice => 'Optionale Sprachsuche';

  @override
  String get termsPostRulesSub =>
      'Nutzungs- & Sicherheitsrichtlinien für Inhalte';

  @override
  String get termsPostAutoModeration =>
      'Briefe werden automatisch geprüft, um beleidigende Sprache, persönliche Daten, Links und Namen zu blockieren. Empfänger können jeden Brief zur sofortigen Entfernung melden; Wiederholungstäter werden gesperrt.';

  @override
  String get tafsirCachedOffline => 'Offline gespeichert';

  @override
  String get tafsirTypeExegesis => 'Tafsir';

  @override
  String get tafsirTypeTranslation => 'Bedeutungsübersetzung';

  @override
  String tafsirSourceLabel(String source) {
    return 'Quelle: $source';
  }

  @override
  String get tafsirLoadError =>
      'Tafsir konnte nicht geladen werden. Überprüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get tafsirRetry => 'Erneut versuchen';

  @override
  String get qiblaUnsupportedTitle => 'Kompasssensor nicht verfügbar';

  @override
  String get qiblaUnsupportedDesc =>
      'Dein Gerät liefert keine Magnetometer-Daten. Du kannst dich dennoch mithilfe der exakten Peilung vom wahren Norden unten zur Qibla ausrichten.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° vom wahren Norden';
  }

  @override
  String get qiblaUsingCachedLocation =>
      'Zuletzt gespeicherter Standort wird verwendet';

  @override
  String get radioSleepTitle => 'Schlaftimer';

  @override
  String get radioSleepSubtitle =>
      'Das Radio stoppt automatisch nach der von dir gewählten Zeit';

  @override
  String get radioSleepFade => 'Sanftes Ausblenden';

  @override
  String get radioSleepFadeSub =>
      'Die Lautstärke wird vor dem Stoppen sanft verringert';

  @override
  String get radioSleepCancel => 'Timer abbrechen';

  @override
  String get radioSleepAdd15 => '+15 Min.';

  @override
  String radioSleepLeft(String time) {
    return 'Stoppt in $time';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count Min.';
  }

  @override
  String get radioSleepOneHour => '1 Std.';

  @override
  String get radioSleepTwoHours => '2 Std.';

  @override
  String radioSleepHours(String count) {
    return '$count Std.';
  }

  @override
  String get radioAdhanPause => 'Radio beim Adhan pausieren';

  @override
  String get radioAdhanPauseSub =>
      'Pausiert vorübergehend und läuft nach dem Adhan weiter';

  @override
  String get radioAdhanPaused => 'Für den Adhan pausiert';

  @override
  String get radioLiveStream => 'Livestream';

  @override
  String get radioStationsTitle => 'Sender';

  @override
  String get radioSearchHint => 'Nach Rezitator oder Sender suchen…';

  @override
  String get radioFilterAll => 'Alle';

  @override
  String get radioFilterFavorites => 'Favoriten';

  @override
  String get radioFilterRecent => 'Zuletzt';

  @override
  String get radioNoResults => 'Keine Ergebnisse';

  @override
  String get radioNoFavorites =>
      'Tippe auf ♥, um einen Sender zu deinen Favoriten hinzuzufügen';

  @override
  String get radioNoRecent => 'Du hast noch keinen Sender angehört';

  @override
  String get radioAddFavorite => 'Zu Favoriten hinzufügen';

  @override
  String get radioRemoveFavorite => 'Aus Favoriten entfernen';

  @override
  String get radioRiwayaLabel => 'Leseart';

  @override
  String get radioReconnecting => 'Verbindung wird wiederhergestellt…';

  @override
  String get radioPlaybackFailed =>
      'Dieser Sender konnte gerade nicht abgespielt werden';

  @override
  String get radioContinueListening => 'Weiterhören';

  @override
  String get radioTapToPlay => 'Zum Abspielen tippen';

  @override
  String get radioKindQuran => 'Koran';

  @override
  String get radioKindTafsir => 'Tafsir';

  @override
  String get radioKindLectures => 'Sira & Vorträge';

  @override
  String get radioKindHadith => 'Hadith & Fiqh';

  @override
  String get radioKindDhikr => 'Dhikr & Ruqya';

  @override
  String get radioKindTranslation => 'Übersetzungen';

  @override
  String get radioKindNasheed => 'Naschids';

  @override
  String get radioRiwayaWarsh => 'Warsch';

  @override
  String get radioRiwayaQalun => 'Qalun';

  @override
  String get radioRiwayaDuri => 'Ad-Duri';

  @override
  String get radioRiwayaSusi => 'As-Susi';

  @override
  String get radioRiwayaShuba => 'Schu\'ba';

  @override
  String get radioRiwayaBazzi => 'Al-Bazzi';

  @override
  String get radioRiwayaQunbul => 'Qunbul';

  @override
  String get homeRamadanLetterChip => '✉️ Ramadan-Brief';

  @override
  String get homeAtYourAgeChip => '🎂 In deinem Alter';

  @override
  String get homeDuaJarChip => '🫙 Dua-Glas';

  @override
  String get homeDailyBlessingsChip => '🌴 Tägliche Segnungen';

  @override
  String get khatmaAcceptedTitle => 'Möge Allah deine Khatma annehmen 🎉';

  @override
  String get khatmaStartTitle => 'Starte deine Khatma';

  @override
  String get khatmaStartSub =>
      'Ein täglicher Wird, der zu deiner Zeit passt — wir verfolgen deinen Fortschritt.';

  @override
  String get khatmaTodayWirdTitle => 'Heutiger Koran-Wird';

  @override
  String khatmaStartsOn(String date) {
    return 'Startet am $date';
  }

  @override
  String get khatmaTodayDone => 'Heutiger Wird erledigt ✓';

  @override
  String khatmaPagesLeft(String count) {
    return 'Noch $count Seiten';
  }

  @override
  String get khatmaContinueBtn => 'Lesen';

  @override
  String marksViewAllCount(String count) {
    return 'Alle Markierungen anzeigen ($count)';
  }

  @override
  String get marksEmptyTitle => 'Speichere deine Lieblingsverse';

  @override
  String get marksEmptyDesc =>
      'Tippe beim Lesen auf einen beliebigen Vers, um ein Lesezeichen, eine Hervorhebung oder Notiz hinzuzufügen und ihn hier schnell wiederzufinden.';

  @override
  String get ayahLabel => 'Vers';

  @override
  String get unknownLabel => 'Unbekannt';

  @override
  String get termsQuestionsPrompt => 'Hast du Fragen zu diesen Bedingungen?';

  @override
  String get emailAction => 'E-Mail';

  @override
  String get sadaqaTitle => 'Laufende Wohltätigkeit';

  @override
  String get sadaqaNarratedMuslim => 'Überliefert von Muslim';

  @override
  String get sadaqaYourInviteCode => 'Dein Einladungscode';

  @override
  String get sadaqaCodeCopied => 'Code kopiert';

  @override
  String get sadaqaShareApp => 'App teilen';

  @override
  String get sadaqaShareWhatsApp => 'Über WhatsApp teilen';

  @override
  String get sadaqaFirstSharePrompt => 'Teile die App zum ersten Mal 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'Du hast $count-mal geteilt — möge Allah es annehmen';
  }

  @override
  String get sadaqaFriendCodePrompt =>
      'Hast du den Einladungscode eines Freundes?';

  @override
  String get sadaqaInvalidCode => 'Ungültiger Code (z. B. BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'Das ist dein eigener Code';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'Einladung $code gespeichert — möge Allah sie belohnen';
  }

  @override
  String get gratitudeTitle => 'Schukran Lillah';

  @override
  String get gratitudePrompt => 'Welchen Segen hast du heute bemerkt? 🤍';

  @override
  String get gratitudeHint =>
      'z. B. eine ruhige Tasse Tee, ein Anruf meiner Mutter…';

  @override
  String get gratitudeSavedLabel => 'Gespeichert ✓ — Alhamdulillah';

  @override
  String get gratitudeNightlyTitle => 'Jeden Abend eine Frage';

  @override
  String get gratitudeNightlySub =>
      'Eine ruhige Benachrichtigung eine Stunde nach Ischa (entfällt, wenn du heute schon geschrieben hast)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'Dankbarkeitskarte — $month $year n. H.';
  }

  @override
  String get gratitudeMonthEmpty =>
      'Diesen Monat noch keine Segnungen notiert. Die erste Zeile heute Abend startet die Karte 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count Segnungen in diesem Monat — am Monatsende ist deine Karte bereit zum Teilen.';
  }

  @override
  String get gratitudeShareCard => 'Monatskarte teilen';

  @override
  String get gratitudeHistoryTitle => 'Deine Segnungen';

  @override
  String get gratitudeDeviceOnlyNote =>
      'Alles, was du schreibst, bleibt ausschließlich auf deinem Gerät.';

  @override
  String get gratitudeImageError => 'Bild konnte nicht erstellt werden';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'Segnungen im $month $year n. H.';
  }

  @override
  String get gratitudeCardSubtitle =>
      'Alhamdulillah für das, womit Er uns segnete 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'und $count weitere…';
  }

  @override
  String get gratitudeCardFooter => 'Boshra-App';

  @override
  String get treasureTitle => 'Schatztruhe';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ Meine Sammlung ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'Deine Freitagstruhe ist bereit!';

  @override
  String get treasureClosedTitle => 'Die Truhe ist geschlossen';

  @override
  String get treasureReadySub =>
      'Eine Überraschung darin: ein seltenes Bittgebet, ein Fakt oder eine kurze Geschichte';

  @override
  String treasureNextInDays(String days) {
    return 'Nächste Truhe in $days Tag(en)';
  }

  @override
  String get treasureOpenBtn => 'Truhe öffnen';

  @override
  String get treasureLocked => 'Gesperrt';

  @override
  String get treasureKindDua => '🤲 Bittgebet';

  @override
  String get treasureKindFact => '💡 Fakt';

  @override
  String get treasureKindStory => '📖 Geschichte';

  @override
  String get treasureRarityRare => 'Selten ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'Besonders ⭐⭐';

  @override
  String get treasureRarityCommon => 'Gewöhnlich ⭐';

  @override
  String get treasureNewBanner => '🎉 Neuer Schatz!';

  @override
  String get namesOfAllahTitle => 'Namen Allahs';

  @override
  String get namesTestYourself => 'Teste dich selbst';

  @override
  String namesMemorizedProgress(String done, String total) {
    return '$done von $total auswendig gelernt';
  }

  @override
  String get namesFilterMemorized => 'Auswendig gelernt';

  @override
  String get namesFilterRemaining => 'Verbleibend';

  @override
  String get namesMemorizedCheck => 'Gelernt ✓';

  @override
  String get namesMarkMemorized => 'Ich habe ihn gelernt';

  @override
  String get namesLearnMore => 'Mehr erfahren';

  @override
  String namesPracticeScore(String score, String total) {
    return 'Dein Ergebnis: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'Welcher Name Allahs bedeutet:';

  @override
  String get copiedToClipboard => 'Kopiert';

  @override
  String get copy => 'Kopieren';

  @override
  String get save => 'Speichern';

  @override
  String get back => 'Zurück';

  @override
  String get adhanChooseMuadhin => 'Muezzin wählen';

  @override
  String get adhanMuadhinDesc =>
      'Der ausgewählte Muezzin ertönt, wenn die Gebetszeit eintritt.';

  @override
  String get defaultLabel => 'Standard';

  @override
  String get placeSearchHint => 'Stadt, Stadtteil oder Adresse suchen…';

  @override
  String get placeLocateFailed =>
      'Dieser Ort konnte nicht gefunden werden, versuche einen anderen';

  @override
  String placeNoResults(String query) {
    return 'Keine Ergebnisse für „$query“';
  }

  @override
  String get mapCurrentLocFailed =>
      'Dein aktueller Standort konnte nicht ermittelt werden';

  @override
  String get mapPrayerLocationLabel => 'Standort für Gebetszeiten';

  @override
  String get mapFindingName => 'Ortsname wird ermittelt…';

  @override
  String get mapPointOnMap => 'Punkt auf der Karte';

  @override
  String get mapConfirmLocation => 'Diesen Standort bestätigen';

  @override
  String get locHelpServiceOff => 'Standortdienst (GPS) ist ausgeschaltet';

  @override
  String get locHelpPermissionDenied =>
      'Standortberechtigung wurde nicht erteilt';

  @override
  String get locHelpMockLocation =>
      'Das Telefon verwendet einen simulierten Standort';

  @override
  String get locHelpTzMismatch =>
      'Standort widerspricht der Zeitzone des Geräts';

  @override
  String get locHelpInaccurate =>
      'Das Telefon konnte keinen genauen Standort ermitteln';

  @override
  String get locHelpIntro =>
      'Probiere diese Schritte der Reihe nach (löst ~95 % der Fälle):';

  @override
  String get locHelpStepCommon =>
      'Stelle sicher, dass der Standort in den Schnelleinstellungen aktiviert ist.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'Einstellungen → Standort → Google-Standortgenauigkeit aktivieren.';

  @override
  String get locHelpStepAppPerm =>
      'Einstellungen → Apps → Boshra → Berechtigungen → Standort: Bei Nutzung + Genauer Standort.';

  @override
  String get locHelpStepBattery =>
      'Einstellungen → Akku → Boshra → uneingeschränkte Hintergrundaktivität erlauben.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'Einstellungen → Standort → Standortdienste → Genauigkeit verbessern: WLAN- und Bluetooth-Suche aktivieren.';

  @override
  String get locHelpStepPowerSaving =>
      'Deaktiviere kurzzeitig den Energiesparmodus, tippe auf Erneut versuchen und warte ~20 Sek. am Fenster.';

  @override
  String get locHelpStepMockOff =>
      'Falls in den Entwickleroptionen eine App für simulierte Standorte aktiv ist, deaktiviere sie.';

  @override
  String get locHelpStepHuawei =>
      'Aktiviere: Einstellungen → Standort → Erweitert → Standortgenauigkeit verbessern.';

  @override
  String get locHelpOpenAccuracy =>
      'Einstellungen für Standortgenauigkeit öffnen';

  @override
  String get locHelpOpenAppSettings => 'App-Einstellungen (Berechtigungen)';

  @override
  String get locHelpChooseCity => 'Stadt manuell wählen (100 % zuverlässig)';

  @override
  String get ayahSajdaNote =>
      'Dieser Vers ist eine Stelle der Niederwerfung (Sadschdat at-Tilawa).';

  @override
  String get ayahPlayFromHere => 'Ab hier abspielen (mitlesen)';

  @override
  String get ayahMarkHighlightNote => 'Lesezeichen · Markierung · Notiz';

  @override
  String get surahInfoFetchFailed =>
      'Entschuldigung, Informationen zu dieser Sure konnten nicht abgerufen werden.';

  @override
  String get surahInfoServerError =>
      'Beim Verbinden mit dem Server ist ein Fehler aufgetreten.';

  @override
  String get storageOf3Gb => 'von 3 GB';

  @override
  String get prayerLocUpdatedPrecisely => 'Standort präzise aktualisiert ✓';

  @override
  String get prayerLocManual => 'Manuell gewählt';

  @override
  String get prayerLocDefault => 'Standardstandort (nicht genau)';

  @override
  String get prayerLocNetwork =>
      'Ungefähr (Netzwerk) — bitte bestätige deine Stadt';

  @override
  String get prayerLocCached => 'Zuletzt gespeicherter Standort';

  @override
  String get prayerLocAutoGps => 'Automatisch (GPS)';

  @override
  String get prayerAlertTypeTitle => 'Hinweistyp pro Gebet';

  @override
  String get prayerAlertTypeSub =>
      'Vollständiger Adhan / kurzer Hinweis / lautlos — mit Live-Vorschau';

  @override
  String get openAction => 'Öffnen';

  @override
  String get checkNowAction => 'Jetzt prüfen';

  @override
  String get willAdhanWorkSub =>
      'Berechtigungen, Akku, Standort und letzte Planung prüfen';

  @override
  String get chooseYourCityAction => 'Deine Stadt wählen';

  @override
  String get updateMyLocationAction => 'Meinen Standort aktualisieren';

  @override
  String get showOnMapAction => 'Auf Karte anzeigen';

  @override
  String get changeCityAction => 'Stadt ändern';

  @override
  String get wrongLocationAction => 'Falscher Standort?';

  @override
  String get fridayRemindersTitle => 'Freitags-Erinnerungen';

  @override
  String get fridayRemindersSub =>
      '5 Hinweise: Segenswünsche für den Propheten ﷺ und Sure Al-Kahf (Donnerstagabend → Asr)';

  @override
  String get fridayRemindersTimes =>
      'Do nach Ischa · vor Fajr · Sonnenaufgang · nach Dhuhr · nach Asr';

  @override
  String get aboutTitle => 'Über Boshra';

  @override
  String get aboutTagline =>
      'Dein täglicher islamischer Begleiter • 100 % kostenlos & werbefrei';

  @override
  String get aboutMissionTitle => 'Unsere Mission';

  @override
  String get aboutMissionBody =>
      'Boshra wurde als dein ruhiger spiritueller Rückzugsort erschaffen – vereint genaue Gebetszeiten und Adhan, Koranlesen und -nachdenken, Gebetsgewohnheiten durch deinen Gebetsgarten und den Boshra-Vogel sowie islamisches Wissen mit dem Sahaba-Quiz und den 99 Namen Allahs – alles in einer werbefreien Umgebung ohne Ablenkung.';

  @override
  String get aboutCoreFeatures => 'Kernfunktionen';

  @override
  String get aboutFeatQuranTitle => 'Der Heilige Koran & Tafsir';

  @override
  String get aboutFeatQuranSub =>
      'Uthmanische Schrift, leicht verständlicher Tafsir, Surenverzeichnis und persönliche Khatma-Pläne.';

  @override
  String get aboutFeatAudioTitle => 'Koran-Audio & Offline-Downloads';

  @override
  String get aboutFeatAudioSub =>
      'Gefühlvolle Rezitationen bekannter Rezitatoren mit vollständigem Offline-Download der Suren.';

  @override
  String get aboutFeatPrayerTitle => 'Genaue Gebetszeiten & Adhan';

  @override
  String get aboutFeatPrayerSub =>
      'Präzise Berechnung, 9 bekannte Muezzin-Stimmen, ausblendbares Adhan-Banner und Vorgebets-Erinnerungen.';

  @override
  String get aboutFeatBirdTitle => 'Boshra-Begleitvogel';

  @override
  String get aboutFeatBirdSub =>
      'Ein interaktiver Begleiter, der deine Gebete teilt, die Moschee besucht und prophetische Geschenke bringt.';

  @override
  String get aboutFeatGardenTitle => 'Gebetsgarten & Serien';

  @override
  String get aboutFeatGardenSub =>
      'Ein wachsender spiritueller Garten mit eigenen Baumarten pro Gebet, der mit deiner täglichen Serie aufblüht.';

  @override
  String get aboutFeatQuizTitle => 'Sahaba-Quiz (365 Tage)';

  @override
  String get aboutFeatQuizSub =>
      'Jeden Tag eine Frage aus der Sira mit Schwierigkeitsgraden, Punkten und Ehrenmedaillen.';

  @override
  String get aboutFeatNamesTitle => '99 Namen Allahs';

  @override
  String get aboutFeatNamesSub =>
      'Entdecke Bedeutungen, Erklärungen und spirituelle Betrachtungen der 99 Göttlichen Namen.';

  @override
  String get aboutFeatChestTitle => 'Freitagstruhe & Wöchentliche Schätze';

  @override
  String get aboutFeatChestSub =>
      'Wöchentliche Freitagsgeschenke, prophetische Sunnas und spirituelle Erinnerungen für den Dschumu\'a.';

  @override
  String get aboutFeatTasbihTitle => 'Smarter Tasbih & Adhkar';

  @override
  String get aboutFeatTasbihSub =>
      'Morgen- und Abend-Adhkar, Hisn al-Muslim, mit haptischem digitalem Tasbih.';

  @override
  String get aboutFeatQiblaTitle => 'Präziser Qibla-Kompass';

  @override
  String get aboutFeatQiblaSub =>
      'Echtzeit-Kompass, der genau in Richtung der Heiligen Kaaba zeigt.';

  @override
  String get aboutFeatRadioTitle => 'Über 165 islamische Live-Radios';

  @override
  String get aboutFeatRadioSub =>
      '24/7-Streaming internationaler Koransender, Tafsir und islamischer Programme.';

  @override
  String get aboutFeatBattlesTitle => 'Interaktive Schlachten-Simulatoren';

  @override
  String get aboutFeatBattlesSub =>
      'Interaktive animierte Karten und historische Zusammenfassungen der frühen islamischen Feldzüge.';

  @override
  String get aboutFeatThemeTitle => 'Lebendiges Himmels-Design';

  @override
  String get aboutFeatThemeSub =>
      'Dynamische Ästhetik, die sich den realen Sonnenphasen und der Himmelsstimmung anpasst.';

  @override
  String get aboutConnectSection => 'Kontakt & Unterstützung';

  @override
  String get aboutRateTitle => 'Boshra bei Google Play bewerten';

  @override
  String get aboutRateSub =>
      'Deine 5-Sterne-Bewertung hilft mehr Muslimen, Boshra zu entdecken';

  @override
  String get aboutShareTitle => 'Boshra mit Liebsten teilen';

  @override
  String get aboutShareSub =>
      'Teile den Lohn, indem du die App an Familie und Freunde weitergibst';

  @override
  String get aboutShareMessage =>
      'Boshra: Dein täglicher islamischer Begleiter mit Koran, Adhan, Adhkar und Gebets-Tracker — 100 % kostenlos und werbefrei:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'WhatsApp-Support';

  @override
  String get aboutWhatsappSub =>
      'Schlage neue Funktionen vor oder sende direkt Feedback';

  @override
  String get aboutEmailTitle => 'E-Mail an den Entwickler';

  @override
  String get aboutLicensesTitle => 'Open-Source-Lizenzen';

  @override
  String get aboutLicensesSub =>
      'Open-Source-Bibliotheken von Drittanbietern, die Boshra ermöglichen';

  @override
  String get aboutLegalese =>
      'Boshra ist ein kostenloser Waqf um Allahs willen • Der Umma gewidmet';

  @override
  String get aboutDevelopedBy => 'Entwickelt von';

  @override
  String get aboutDeveloperName => 'Ing. Mahmoud Ashraf';

  @override
  String get aboutDedicationBadge =>
      'Sadaqa Dschariya • In liebevollem Gedenken';

  @override
  String get aboutDedicationPerson =>
      'Bitte bete um Barmherzigkeit und Vergebung für die Verstorbene:\nBoshra Mohamed';

  @override
  String get aboutDedicationDua =>
      '„Möge Allah ihr Seine umfassende Barmherzigkeit und Vergebung schenken, ihre Ruhestätte erleuchten und sie ohne Abrechnung in das höchste Paradies (Al-Firdaws) aufnehmen.“';

  @override
  String get aboutClosingDua =>
      '„O Allah, mache dieses Werk rein um Deines Edlen Angesichts willen und zu einer laufenden Wohltätigkeit für mich, meine Eltern und jeden, der zu seiner Entwicklung und Verbreitung beigetragen hat.“';

  @override
  String aboutVersionLine(String build, String version) {
    return 'Version $version (Build $build)';
  }

  @override
  String get aboutFooterLove => 'Mit Hingabe für die Umma erschaffen 🤍';

  @override
  String get privacyPermsSectionTitle =>
      'Berechtigungen & warum sie benötigt werden';

  @override
  String get privacyPermsSectionSub =>
      'Wir fordern nur Berechtigungen an, die für genaue religiöse Funktionen unerlässlich sind:';

  @override
  String get privacyPermLocationTitle => 'Standortzugriff (Optional)';

  @override
  String get privacyPermLocationReason =>
      'Optional — wird verwendet, um genaue Gebetszeiten, die Qibla-Richtung (lokal) und nahegelegene Moscheen zu berechnen. Wenn du online bist, werden Koordinaten nur an den jeweils benötigten externen Dienst gesendet (AlAdhan, Open-Meteo sowie Google Maps/Places oder OpenStreetMap nur beim Öffnen der Karte oder der nächsten Moschee). Du kannst die Berechtigung ablehnen und jede Stadt manuell wählen.';

  @override
  String get privacyPermLocationStatus =>
      'Optional • Manuelle Stadt unterstützt';

  @override
  String get privacyPermNotifTitle => 'Benachrichtigungsberechtigung';

  @override
  String get privacyPermNotifReason =>
      'Um den Adhan zu den Gebetszeiten, Vorgebets-Erinnerungen, tägliche Morgen-/Abend-Adhkar und einen Hinweis bei Eingang eines Briefs im Boshra-Postfach (falls aktiviert) abzuspielen.';

  @override
  String get privacyPermNotifStatus => 'Adhan-Hinweise';

  @override
  String get privacyPermAlarmTitle => 'Berechtigung für exakte Alarme';

  @override
  String get privacyPermAlarmReason =>
      'Auf Android erforderlich, um den Adhan auf die Sekunde genau auszulösen – selbst im Ruhezustand des Geräts.';

  @override
  String get privacyPermAlarmStatus => 'Exaktes Timing';

  @override
  String get privacyPermStorageTitle => 'Speicherzugriff';

  @override
  String get privacyPermStorageReason =>
      'Zum Speichern heruntergeladener Koran-Rezitationen für das spirituelle Hören offline ohne Internet.';

  @override
  String get privacyPermStorageStatus => 'Offline-Audio';

  @override
  String get privacyPermMicTitle => 'Mikrofon & Sprachsuche';

  @override
  String get privacyPermMicReason =>
      'Wird optional nur genutzt, wenn du auf die Sprachsuche tippst, um in Koranversen zu suchen. Deine Stimme wird niemals aufgenommen, gespeichert oder an unsere Server gesendet.';

  @override
  String get privacyPermMicStatus => 'Optional • Nur für die Suche';

  @override
  String get privacyPermBatteryTitle => 'Ausnahme vom Energiesparmodus';

  @override
  String get privacyPermBatteryReason =>
      'Verhindert, dass das Android-Energiemanagement Adhan-Alarme im Hintergrund beendet oder verzögert.';

  @override
  String get privacyPermBatteryStatus => 'Hintergrund aktiv halten';

  @override
  String get privacyGuaranteesTitle => 'Daten- & Datenschutzgarantien';

  @override
  String get privacyGuaranteesSub =>
      'Grundsätze, bei denen wir keine Kompromisse eingehen:';

  @override
  String get privacyGuarLocalTitle => 'Deine Daten bleiben auf deinem Gerät';

  @override
  String get privacyGuarLocalDesc =>
      'Deine Gebete, Gartenfortschritte, Sahaba-Quizpunkte, Khatma-Pläne und Tasbih-Zählungen werden ausschließlich lokal auf deinem Gerät gespeichert. Die einzige Ausnahme ist das optionale Boshra-Postfach, das unten erläutert wird.';

  @override
  String get privacyGuarNoAdsTitle => '100 % nicht-kommerziell & werbefrei';

  @override
  String get privacyGuarNoAdsDesc =>
      'Keine Werbenetzwerke, keine kommerziellen Tracking-SDKs und keinerlei Monetarisierung. Ein reiner Waqf um Allahs willen.';

  @override
  String get privacyGuarRadioTitle => 'Öffentliche & autorisierte Streams';

  @override
  String get privacyGuarRadioDesc =>
      'Islamische Live-Radiosender und Koran-Audios werden direkt von vertrauenswürdigen, öffentlich zugänglichen islamischen Streams übertragen.';

  @override
  String get privacyGuarExternalTitle => 'Externe Dienste & GPS vs. IP';

  @override
  String get privacyGuarExternalDesc =>
      'Boshra betreibt keinen Server, der deinen Standort speichert. Bei Bedarf werden Koordinaten direkt an AlAdhan (Gebetszeiten), Open-Meteo (Wetter & Zeitzone) und Google Maps/Places oder OpenStreetMap (nur beim Öffnen der Karte oder der nächsten Moschee) gesendet. Wird GPS abgelehnt, kann eine ungefähre Stadtermittlung per IP erfolgen. Edelmetall- & Wechselkurse für Zakat werden nur beim Öffnen von öffentlichen APIs abgerufen.';

  @override
  String get privacyZeroServerTitle => 'Kein Serverkontakt vor Zustimmung';

  @override
  String get privacyZeroServerDesc =>
      'Firebase, anonyme Anmeldung und Push-Benachrichtigungstokens werden niemals initialisiert oder gesendet, es sei denn, du aktivierst ausdrücklich das Boshra-Postfach.';

  @override
  String get privacyManageTitle => 'Berechtigungen verwalten';

  @override
  String get privacyOpenAppPermsTitle =>
      'App-Berechtigungseinstellungen öffnen';

  @override
  String get privacyOpenAppPermsSub =>
      'Standort-, Mikrofon-, Speicher- und Benachrichtigungsberechtigungen in den Systemeinstellungen ändern';

  @override
  String get privacySystemNotifTitle => 'System-Benachrichtigungseinstellungen';

  @override
  String get privacySystemNotifSub =>
      'Benachrichtigungskanäle, Adhan-Töne und Sperrbildschirm-Banner konfigurieren';

  @override
  String get privacyReadTermsTitle => 'Vollständige Nutzungsbedingungen lesen';

  @override
  String get privacyReadTermsSub =>
      'Offizielle Nutzungsrichtlinien und Bedingungen für religiöse Inhalte';

  @override
  String get privacyFooterNote =>
      'Wir schätzen deine Privatsphäre und Sicherheit genauso wie unsere eigene. Möge Allah unsere gemeinsamen guten Taten annehmen.';

  @override
  String get tasbihTitle => 'Smarter Tasbih';

  @override
  String tasbihGoalReached(String goal) {
    return 'Maschallah! Tagesziel von $goal erreicht 🎯';
  }

  @override
  String get tasbihNewBadge => 'Neues Abzeichen';

  @override
  String get tasbihYourGift => 'Dein Geschenk';

  @override
  String get tasbihMayAllahAccept => 'Möge Allah es annehmen 🤍';

  @override
  String get tasbihSeqComplete =>
      'Durchgang abgeschlossen — möge Allah es annehmen.\nUm 100 zu vervollständigen: „La ilaha illallah wahdahu la scharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli schai’in qadir“';

  @override
  String get tasbihNextLabel => 'Weiter';

  @override
  String get tasbihRestartTitle => 'Zählung von null neu starten?';

  @override
  String get tasbihRestartBody =>
      'Dein Gesamtstand bleibt in den Statistiken erhalten.';

  @override
  String get tasbihRestartAction => 'Neu starten';

  @override
  String get tasbihSeqFixedToast =>
      'Die Rundengröße ist während des Nach-dem-Gebet-Sets festgelegt';

  @override
  String get tasbihEyesFreeToast => 'Blickfreier Modus — tippe überall';

  @override
  String get tasbihEyesFreeTip => 'Blickfreier Modus';

  @override
  String get tasbihStatsTip => 'Statistiken';

  @override
  String get tasbihSugFriday =>
      'Es ist Freitag — sende viele Segenswünsche an den Propheten ﷺ';

  @override
  String get tasbihSugMorning => 'Morgen-Set: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugEvening => 'Abend-Set: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugNight => 'Schließe deinen Tag mit Istighfar ab';

  @override
  String get tasbihSugTahlil => 'Der beste Dhikr: La ilaha illallah';

  @override
  String get tasbihEndSetTip => 'Set beenden';

  @override
  String tasbihGoalRaised(String goal) {
    return 'Tagesziel auf $goal erhöht 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count Runden geschafft';
  }

  @override
  String get tasbihUndoTip => 'Eine Perle rückgängig machen';

  @override
  String tasbihRoundPill(String count) {
    return 'Runde: $count';
  }

  @override
  String get tasbihOpenCount => 'Offene Zählung';

  @override
  String get tasbihResetTip => 'Neu starten';

  @override
  String get tasbihGestureHint =>
      'Überall tippen · oder nach oben wischen wie beim Ziehen einer Perle';

  @override
  String get tasbihExitTip => 'Beenden';

  @override
  String get tasbihTodayWord => 'heute';

  @override
  String get tasbihMyOwnDhikr => 'Mein eigener Dhikr';

  @override
  String get tasbihTypeDhikrHint => 'Gib deinen Dhikr oder dein Bittgebet ein';

  @override
  String get addAction => 'Hinzufügen';

  @override
  String get tasbihCustomCountTitle => 'Eigene Anzahl';

  @override
  String get tasbihCustomCountHint => 'z. B. 700';

  @override
  String get doneAction => 'Fertig';

  @override
  String get tasbihChooseDhikr => 'Wähle deinen Dhikr';

  @override
  String get tasbihAfterPrayerSet => 'Nach-dem-Gebet-Set';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'Heute $today · Gesamt $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'Diesen Dhikr löschen?';

  @override
  String get tasbihRoundSizeTitle => 'Rundengröße';

  @override
  String get tasbihOpenInfinity => 'Offen ∞';

  @override
  String get tasbihCustomLabel => 'Benutzerdefiniert';

  @override
  String get tasbihSettingsTitle => 'Tasbih-Einstellungen';

  @override
  String get tasbihHapticsLabel => 'Haptik bei jeder Perle';

  @override
  String get tasbihHapticOff => 'Aus';

  @override
  String get tasbihHapticSoft => 'Sanft';

  @override
  String get tasbihHapticStrong => 'Stark';

  @override
  String get tasbihClickSound => 'Sanftes Klickgeräusch';

  @override
  String get tasbihDailyGoalLabel => 'Tagesziel';

  @override
  String get tasbihBeadMaterialLabel =>
      'Perlenmaterial — freigeschaltet durch Ziele & Abzeichen';

  @override
  String get tasbihNewTag => 'Neu';

  @override
  String get tasbihBadgeEarned => 'Glückwunsch — Abzeichen verdient ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'Geschenke dieses Abzeichens';

  @override
  String get tasbihUseItAction => 'Verwenden';

  @override
  String get tasbihStatsTitle => 'Tasbih-Statistiken';

  @override
  String get tasbihLast7Days => 'Letzte 7 Tage';

  @override
  String get tasbihLast12Weeks => 'Letzte 12 Wochen';

  @override
  String get tasbihByDhikr => 'Nach Dhikr';

  @override
  String get tasbihYourBadges => 'Deine Abzeichen';

  @override
  String get tasbihAllTimeTitle => 'Dein gesamter Tasbih';

  @override
  String get tasbihTitlePrefix => 'Titel';

  @override
  String get tasbihAllMilestonesPassed =>
      'Du hast alle Meilensteine erreicht — möge Allah dich segnen 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return 'Noch $left bis $target';
  }

  @override
  String get tasbihThisWeek => 'Diese Woche';

  @override
  String get tasbihDayStreak => 'Tage-Serie';

  @override
  String get tasbihBestStreak => 'Beste Serie';

  @override
  String get tasbihRoundsLabel => 'Runden geschafft';

  @override
  String get tasbihBestDay => 'Bester Tag';

  @override
  String get tasbihGoalsReached => 'Ziele erreicht';

  @override
  String get tasbihSalawatLabel => 'Salawat';

  @override
  String get tasbihBadgesLabel => 'Abzeichen';

  @override
  String get tasbihLessLabel => 'Weniger';

  @override
  String get tasbihMoreLabel => 'Mehr';

  @override
  String get tasbihEmptyStats =>
      'Zähle deinen ersten Tasbih und jeder Dhikr erscheint hier 🌱';

  @override
  String get tasbihOtherAdhkar => 'Weitere Adhkar';

  @override
  String get tasbihNextReward => 'Deine nächste Belohnung';

  @override
  String get tasbihLeftWord => 'Übrig';

  @override
  String get tasbihShareCardTitle => 'Mein Tasbih auf Boshra';

  @override
  String get tasbihShareTodaySub => 'Tasbih heute';

  @override
  String get deleteAction => 'Löschen';

  @override
  String get settingsLabel => 'Einstellungen';

  @override
  String get todayLabel => 'Heute';

  @override
  String get shareAchievementTip => 'Teilen';

  @override
  String get loadingEllipsis => 'Wird geladen…';

  @override
  String get stopAction => 'Stopp';

  @override
  String get readerFollowAlongTip => 'Mitlesen';

  @override
  String get readerRepeatTip => 'Wiederholen';

  @override
  String get readerRepeatEachAyah => 'Jeden Vers wiederholen';

  @override
  String get readerRepeatEachSub =>
      'Ideal zum Auswendiglernen und Wiederholen.';

  @override
  String get readerRepeatOff => 'Aus';

  @override
  String get readerRepeatEndless => 'Endlos ∞';

  @override
  String get readerLoopSurah => 'Sure in Schleife abspielen';

  @override
  String get readerAutoNextSurah => 'Mit nächster Sure fortfahren';

  @override
  String get readerSleepChip => 'Schlaf';

  @override
  String get readerEndOfSurah => 'Ende der Sure';

  @override
  String get readerAtEndOfSurah => 'Am Ende der Sure';

  @override
  String get readerBgLabel => 'Hintergrund';

  @override
  String get readerThemeAuto => 'Auto';

  @override
  String get readerThemePaper => 'Warmes Papier';

  @override
  String get readerThemeWarmNight => 'Warme Nacht';

  @override
  String get readerThemeBlack => 'Schwarz';

  @override
  String get readerThemeSky => 'Dem Himmel folgen';

  @override
  String get readerThemeSkyHint =>
      'Wechselt nach Maghrib bis Fajr basierend auf deinem Standort zu einer warmen Nachtseite.';

  @override
  String get readerFontLabel => 'Schriftart';

  @override
  String get readerFontSizeLabel => 'Schriftgröße';

  @override
  String get readerLineSpacingLabel => 'Zeilenabstand';

  @override
  String get readerTajweedTitle => 'Tadschwid-Farben';

  @override
  String get readerTajweedSub =>
      'Farben stammen aus einem geprüften Tadschwid-Text.';

  @override
  String get readerTajweedMissingTitle => 'Tadschwid-Daten nicht installiert';

  @override
  String get readerTajweedMissingBody =>
      'Tadschwid-Farbdaten sind noch nicht enthalten; Regeln werden zur Wahrung der Genauigkeit niemals automatisch erraten.';

  @override
  String get readerAutoScrollTitle => 'Automatisches Scrollen';

  @override
  String get readerFocusModeTitle => 'Fokusmodus';

  @override
  String get readerFocusModeSub =>
      'Blendet die obere und untere Leiste aus. Tippe auf das Augensymbol, um zurückzukehren.';

  @override
  String get okAction => 'OK';

  @override
  String get marksScreenTitle => 'Meine Markierungen';

  @override
  String get marksNewCollection => 'Neue Sammlung';

  @override
  String get marksCollectionNameHint => 'Name';

  @override
  String get marksCollectionLabel => 'Sammlung';

  @override
  String get marksHighlightColorLabel => 'Markierungsfarbe';

  @override
  String get marksNoteOptionalLabel => 'Notiz (optional)';

  @override
  String get marksDeleteCollectionTitle => 'Sammlung löschen?';

  @override
  String get marksDeleteCollectionBody =>
      'Ihre Markierungen werden zu „Lesezeichen“ verschoben.';

  @override
  String get marksEmptyScreenHint =>
      'Noch keine Markierungen.\nTippe beim Lesen auf einen Vers und dann auf „Lesezeichen · Markierung · Notiz“.';

  @override
  String get editAction => 'Bearbeiten';

  @override
  String get marksListenAndFollow => 'Hören & mitlesen';

  @override
  String get moodAyahTitle => 'Vers für deine Stimmung';

  @override
  String get moodHowDoYouFeel => 'Wie fühlst du dich gerade?';

  @override
  String get moodChooseSub =>
      'Wähle aus, und wir zeigen dir Verse, die dich dort abholen.';

  @override
  String get moodWriteGratitude => 'Heutige Dankbarkeit schreiben';

  @override
  String get moodShuffle => 'Zufällig';

  @override
  String get moodAudioError => 'Audio konnte nicht abgespielt werden';

  @override
  String get readingStatsTitle => 'Meine Statistiken';

  @override
  String get readingStatsTodayTime => 'Heute';

  @override
  String get readingStatsAyahsRead => 'Verse gelesen/gehört';

  @override
  String get readingStatsCalendar => 'Lesekalender';

  @override
  String readingStatsYourYear(String year) {
    return 'Dein Jahr $year mit dem Koran';
  }

  @override
  String get readingStatsShareSummary => 'Zusammenfassung teilen';

  @override
  String get readingStatsShareFailed => 'Teilen fehlgeschlagen';

  @override
  String readingStatsMyYear(String year) {
    return 'Mein Jahr $year mit dem Koran';
  }

  @override
  String get readingStatsWithQuran => 'mit dem Koran';

  @override
  String get readingStatsAyahsWord => 'Verse';

  @override
  String get readingStatsActiveDays => 'aktive Tage';

  @override
  String get readingStatsMostVisited => 'Meistbesuchte Sure';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'Abgeschlossene Khatmas: $count';
  }

  @override
  String get khatmaPlanTitle => 'Khatma-Plan';

  @override
  String get khatmaSetupHeadline => 'Starte eine Khatma, die zu dir passt';

  @override
  String get khatmaSetupSub =>
      'Wir verteilen den Mushaf (604 Seiten) auf die Tage und verfolgen deinen Fortschritt beim Lesen.';

  @override
  String get khatmaPreset30Days => '30-Tage-Khatma';

  @override
  String get khatmaPresetRamadan => 'Ramadan-Khatma';

  @override
  String get khatmaPreset3Months => '3-Monats-Khatma';

  @override
  String get khatmaPresetCustom => 'Eigene Dauer';

  @override
  String khatmaDaysCount(String days) {
    return '$days Tage';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'Dein täglicher Wird ≈ $pages Seiten';
  }

  @override
  String get khatmaStartDate => 'Startdatum';

  @override
  String get khatmaStartFromLast => 'Ab meiner letzten Stelle beginnen';

  @override
  String get khatmaStartFromLastSub =>
      'Andernfalls beginnen wir ganz am Anfang.';

  @override
  String get khatmaRemindAfterFajr => 'Nach Fajr erinnern';

  @override
  String get khatmaAfterFajrBy => 'Nach Fajr um';

  @override
  String get khatmaStartBtn => 'Khatma starten';

  @override
  String khatmaAheadBy(String pages) {
    return '$pages Seiten vor dem Plan';
  }

  @override
  String khatmaBehindBy(String pages) {
    return '$pages Seiten im Rückstand';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'Tag $day von $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target Seiten';
  }

  @override
  String get khatmaTodayWirdShort => 'Heutiger Wird';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'Du hast $behind Seiten verpasst. Lies heute $remaining, um aufzuholen, oder verteile sie auf die verbleibenden Tage ($perDay Seiten pro Tag).';
  }

  @override
  String get khatmaRespawnPlan => 'Plan neu verteilen';

  @override
  String get khatmaOverdueNotice =>
      'Der Planzeitraum ist abgelaufen und es sind noch Seiten übrig. Mit einem neuen 7-Tage-Plan fortfahren?';

  @override
  String get yesAction => 'Ja';

  @override
  String get khatmasWord => 'Khatmas';

  @override
  String get khatmaLast10NightsTitle =>
      'Erinnerung an die letzten zehn Nächte des Ramadan';

  @override
  String get khatmaLast10NightsSub =>
      'Jede Nacht nach Ischa eine Benachrichtigung, mit Hervorhebung der ungeraden Nächte.';

  @override
  String get khatmaFinishedBtn => 'Ich habe sie beendet';

  @override
  String get khatmaDeletePlan => 'Plan löschen';

  @override
  String get khatmaDeletePlanBody =>
      'Dein Fortschritt in diesem Plan wird entfernt.';

  @override
  String get khatmaDuaText =>
      'O Allah, erbarme Dich meiner durch den Koran und mache ihn für mich zu einer Rechtleitung, einem Licht und einer Barmherzigkeit.';

  @override
  String get khatmaStartNewBtn => 'Neue Khatma starten';

  @override
  String get quranSajdaToast =>
      '۩ Eine Stelle der Niederwerfung — es ist empfohlen, sich beim Hören niederzuwerfen.';

  @override
  String get quranCloseSurahTip => 'Sure schließen';

  @override
  String get quranSearchTip => 'Im Koran suchen';

  @override
  String get quranSurahsListTip => 'Surenliste';

  @override
  String get quranShowBarsTip => 'Leisten anzeigen';

  @override
  String get quranSearchBarPlaceholder =>
      'Nach Wort, Vers, Thema oder per Sprache suchen…';

  @override
  String get quranCardKhatmaSub => 'Ein täglicher Wird, der zu dir passt';

  @override
  String get quranCardMarksSub => 'Lesezeichen, Markierungen, Notizen';

  @override
  String get quranCardMoodSub => 'Verse passend zu deiner Stimmung';

  @override
  String get quranCardStatsSub => 'Dein Jahr mit dem Koran';

  @override
  String get recitationBgEnabled =>
      'Hintergrundwiedergabe aktiviert, du kannst deinen Bildschirm jetzt sperren';

  @override
  String get recitationCurrentAyah => 'Aktueller Vers';

  @override
  String get recitationSelectReciter => 'Rezitator wählen';

  @override
  String get searchRecitationFailed =>
      'Rezitation konnte nicht abgespielt werden';

  @override
  String get searchPickSecondCompare =>
      'Wähle einen zweiten Vers und tippe auf „Vergleichen“';

  @override
  String get searchFilterResults => 'Ergebnisse filtern';

  @override
  String get searchSurahLabel => 'Sure';

  @override
  String get searchAllSurahs => 'Alle Suren';

  @override
  String get searchJuzLabel => 'Dschuz';

  @override
  String get searchAllJuz => 'Alle Dschuz';

  @override
  String get searchMakki => 'Mekkanisch';

  @override
  String get searchMadani => 'Medinensisch';

  @override
  String get clearAction => 'Zurücksetzen';

  @override
  String get applyAction => 'Anwenden';

  @override
  String get searchBoxHint => 'Suche: Wort, Vers, Sure, Thema…';

  @override
  String get searchVoiceTip => 'Sprachsuche';

  @override
  String get searchFilterTip => 'Filter';

  @override
  String get searchPreparingIndex => 'Koran-Index wird vorbereitet…';

  @override
  String get searchModeAnywhere => 'Überall';

  @override
  String get searchModeStartsWith => 'Beginnt mit';

  @override
  String get searchModeEndsWith => 'Endet mit';

  @override
  String get searchScopeWholeQuran => 'Ganzer Koran';

  @override
  String get searchScopeSharedByMe => 'Von mir geteilt';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'Vergleich mit $surah $ayah — wähle einen weiteren Vers';
  }

  @override
  String get searchNoMarksYet => 'Noch keine Markierungen';

  @override
  String get searchNoSharedYet => 'Du hast noch keinen Vers geteilt';

  @override
  String get searchScopeEmptySub =>
      'Sie erscheinen hier und du kannst darin suchen.';

  @override
  String searchVoiceClosest(String query) {
    return 'Ähnlichste Verse zu dem, was du gesagt hast: „$query“';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'Meintest du: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'Wenn du dich fühlst: $mood';
  }

  @override
  String get searchDirectResult => 'Direktes Ergebnis';

  @override
  String get searchFromMarksNotes => 'Aus deinen Markierungen & Notizen';

  @override
  String searchPartialResults(String count) {
    return 'Kein Vers enthält alle Wörter — die $count ähnlichsten';
  }

  @override
  String searchResultsCount(String count) {
    return '$count Ergebnisse';
  }

  @override
  String get searchNoResultsSub =>
      'Versuche ein kürzeres Wort, ohne Vokalzeichen, oder lockere Modus / Filter.';

  @override
  String searchShowMore(String count) {
    return 'Mehr anzeigen ($count)';
  }

  @override
  String get searchSurahWordsTip => 'Wörter der Sure';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count ausgewählte Verse';
  }

  @override
  String get searchRecentTitle => 'Letzte Suchen';

  @override
  String get searchTryTyping => 'Versuche einzugeben…';

  @override
  String get searchByMoodTitle => 'Nach deiner Stimmung';

  @override
  String get searchTopicsTitle => 'Themen';

  @override
  String get searchVoiceTileTitle =>
      'Erinnerst du dich an einen Teil eines Verses? Rezitiere ihn';

  @override
  String get searchVoiceTileSub => 'Wir schlagen die ähnlichsten Verse vor';

  @override
  String get micConsentTitle => 'Sprachsuche im Koran';

  @override
  String get micConsentSub =>
      'Rezitiere einen Teil eines Verses, an den du dich erinnerst, und finde ihn sofort';

  @override
  String get micPillNoRecord => 'Keine Aufnahme';

  @override
  String get micPillInstant => 'Sofort';

  @override
  String get micPillOptional => 'Optional';

  @override
  String get micRow1Title => 'Sprache-zu-Text nur für die Suche';

  @override
  String get micRow1Sub =>
      'Das Mikrofon wird nur aktiviert, wenn du auf die Sprachsuche tippst.';

  @override
  String get micRow2Title => 'Deine Privatsphäre bleibt geschützt';

  @override
  String get micRow2Sub =>
      'Deine Stimme wird niemals aufgenommen, gespeichert oder an Boshra-Server gesendet.';

  @override
  String get micRow3Title => 'Immer unter deiner Kontrolle';

  @override
  String get micRow3Sub =>
      'Du kannst den Mikrofonzugriff jederzeit in den Geräteeinstellungen widerrufen.';

  @override
  String get micPermDeniedBanner =>
      'Der Mikrofonzugriff wurde zuvor abgelehnt. Aktiviere ihn in den App-Einstellungen.';

  @override
  String get micDeniedOnceNote =>
      'Berechtigung wurde nicht erteilt. Du kannst es erneut versuchen oder die Textsuche verwenden.';

  @override
  String get micAllowBtn => 'Sprachsuche erlauben';

  @override
  String get micOpenSettingsBtn => 'App-Einstellungen öffnen';

  @override
  String get notNowAction => 'Nicht jetzt';

  @override
  String get voiceUnavailableErr =>
      'Spracherkennung nicht verfügbar oder Mikrofonberechtigung wurde abgelehnt.';

  @override
  String get voiceRecitePrompt =>
      'Rezitiere den Vers, an den du dich erinnerst';

  @override
  String get voiceListening => 'Hört zu…';

  @override
  String get searchContextTip => 'Kontext';

  @override
  String get searchSimilarAyahsTip => 'Ähnliche Verse';

  @override
  String get searchCompareAction => 'Vergleichen';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'Erscheint $occurrences× in $ayahs Versen in $surahs Suren (alle Formen)';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'Mekkanisch: $makki · Medinensisch: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count weitere Suren';
  }

  @override
  String get searchCompareTwoTitle => 'Zwei Verse vergleichen';

  @override
  String get searchCompareDiffHint =>
      'Unterschiedliche Wörter sind rot hervorgehoben';

  @override
  String get searchSimilarSheetTitle => 'Verse, die diesem ähneln';

  @override
  String get searchNoSimilarFound => 'Keine nahen Übereinstimmungen gefunden.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'Häufigste Wörter in $surah';
  }

  @override
  String get searchTopWordsSub =>
      'Abgeleitete Formen sind gruppiert · tippe auf ein Wort, um in der Sure zu suchen';

  @override
  String get hifzSystemBtn => 'Auswendiglern-System';

  @override
  String get hifzSettingsTitle => 'Einstellungen zum Auswendiglernen';

  @override
  String get hifzDailyTargets => 'Tagesziele';

  @override
  String get hifzTimeLabel => 'Uhrzeit';

  @override
  String hifzDailyNewLabel(String count) {
    return 'Neues Auswendiglernen (ohne Ziel): $count Verse / Tag';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'Abschnitte pro Wiederholungssitzung: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'Längster Abstand zwischen Wiederholungen: $days Tage';
  }

  @override
  String get hifzWhileLearning => 'Beim Lernen';

  @override
  String hifzRepeatListen(String count) {
    return 'Wiederholungen pro Vers: $count';
  }

  @override
  String get hifzHintInReviews => 'Hinweis bei Wiederholungen';

  @override
  String get hifzHintInReviewsSub =>
      'Zeige die ersten Wörter des Abschnitts vor dem Rezitieren.';

  @override
  String get hifzRemindersSection => 'Erinnerungen & Ermutigung';

  @override
  String get hifzDailyNewReminder => 'Tägliche Erinnerung für neuen Abschnitt';

  @override
  String get hifzReviewReminder => 'Wiederholungs-Erinnerung';

  @override
  String get hifzStreakProtection =>
      'Serienschutz (wenn du noch nicht geübt hast)';

  @override
  String get hifzComebackTitle => '„Wir vermissen dich“ nach einer Pause';

  @override
  String get hifzComebackSub =>
      'Ein sanfter Anstoß nach 2, 4, 7, 14 Tagen ohne Wiederholung.';

  @override
  String get hifzReminderFootnote =>
      'Jede Erinnerung enthält einen ermutigenden Hadith oder Vers und wird automatisch abgebrochen, sobald du die Aufgabe erledigt hast.';

  @override
  String get hifzStatsTitle => 'Statistiken & Erfolge';

  @override
  String get hifzAyahsMemorised => 'Verse gelernt';

  @override
  String get hifzStrengthLabel => 'Festigkeit';

  @override
  String get hifzReviewsDone => 'Wiederholungen';

  @override
  String get hifzNewThisWeek => 'Neue Verse diese Woche';

  @override
  String get hifzTotalTime => 'Gesamtzeit';

  @override
  String get hifzExamAverage => 'Prüfungsdurchschnitt';

  @override
  String get hifzLast30Days => 'Letzte 30 Tage';

  @override
  String get hifzLegendNew => 'Neu';

  @override
  String get hifzLegendReview => 'Wiederholung';

  @override
  String get hifzExamsSection => 'Prüfungen';

  @override
  String get hifzExamOral => 'Mündlich';

  @override
  String get hifzExamQuiz => 'Quiz';

  @override
  String get hifzAchievementsSection => 'Erfolge';

  @override
  String get hifzSearchSurahHint => 'Sure suchen…';

  @override
  String get hifzNewAchievementTitle => 'Neuer Erfolg!';

  @override
  String get alhamdulillahAction => 'Alhamdulillah';

  @override
  String get hifzToReviewLabel => 'zu wiederholen';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'Heute: $newAyahs neu · $reviews Wiederholungen';
  }

  @override
  String get hifzBeginJourney =>
      'Beginne deine Reise mit einem ersten Abschnitt 🌱';

  @override
  String get hifzReviewNowPrompt => 'Wiederhole jetzt, bevor es verblasst';

  @override
  String get hifzReviewsDoneMsg =>
      'Wiederholungen erledigt — Barakallahu fik 🌟';

  @override
  String get hifzStartReview => 'Wiederholung starten';

  @override
  String get hifzLearnNewBtn => 'Neu lernen';

  @override
  String get hifzYourGoalSection => 'Dein Ziel';

  @override
  String get hifzSetGoalTitle => 'Lernziel festlegen';

  @override
  String get hifzSetGoalSub =>
      'Wähle was und bis wann — wir berechnen dein Tagespensum und erinnern dich.';

  @override
  String get hifzToolsSection => 'Werkzeuge';

  @override
  String get hifzQuizTitle => 'Quiz';

  @override
  String get hifzQuizSub => 'Teste dich selbst';

  @override
  String get hifzOralSub => 'Für Lehrer / Eltern';

  @override
  String get hifzMyMapTitle => 'Mein Hifz';

  @override
  String get hifzMyMapSub => 'Suren & Dschuz';

  @override
  String get hifzLast14Days => 'Letzte 14 Tage';

  @override
  String get hifzWeakestPortions => 'Deine schwächsten Abschnitte';

  @override
  String get hifzReviewThem => 'Jetzt wiederholen';

  @override
  String get hifzGoalComplete => 'Ziel erreicht — Alhamdulillah 🎉';

  @override
  String get hifzGoalOverdue =>
      'Frist überschritten — passe das Ziel an oder verlängere es';

  @override
  String hifzGoalAhead(String amount) {
    return 'Im Plan — $amount voraus';
  }

  @override
  String hifzGoalBehind(String amount) {
    return '$amount im Rückstand — ziehe das Tempo etwas an';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return 'Noch $days Lerntage';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'bei deinem Tempo $date';
  }

  @override
  String get hifzRestDayToday => 'Heute ist Ruhetag 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'Heute: $perDay · erledigt $done';
  }

  @override
  String get hifzEditGoal => 'Ziel bearbeiten';

  @override
  String get hifzGoalScreenTitle => 'Lernziel';

  @override
  String get hifzWhatToMemorise => 'Was möchtest du auswendig lernen?';

  @override
  String get hifzRangeAmma => 'Dschuz Amma';

  @override
  String get hifzRangeJuz2930 => 'Dschuz 29 & 30';

  @override
  String get hifzRangeWholeQuran => 'Der ganze Koran';

  @override
  String get hifzRangeJuzRange => 'Dschuz-Bereich';

  @override
  String get hifzRangeSurahRange => 'Suren-Bereich';

  @override
  String get hifzFromJuz => 'Von Dschuz';

  @override
  String get hifzToJuz => 'Bis Dschuz';

  @override
  String get hifzStartFromEnd => 'Am Ende des Bereichs beginnen';

  @override
  String get hifzStartFromEndSub =>
      'Der übliche Weg für Anfänger: von An-Nas rückwärts bis An-Naba (kurze Suren zuerst).';

  @override
  String get hifzTimeframeSection => 'Dein Zeitrahmen';

  @override
  String get hifzPickDateMode => 'Ich wähle ein Datum';

  @override
  String get hifzPickPaceMode => 'Ich wähle mein Tagestempo';

  @override
  String get hifzFinishByLabel => 'Ich möchte fertig sein bis';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'Mein Tempo: $amount pro Tag';
  }

  @override
  String get hifzRestDaysLabel => 'Ruhetage (kein neues Auswendiglernen)';

  @override
  String get hifzDaySat => 'Sa';

  @override
  String get hifzDaySun => 'So';

  @override
  String get hifzDayMon => 'Mo';

  @override
  String get hifzDayTue => 'Di';

  @override
  String get hifzDayWed => 'Mi';

  @override
  String get hifzDayThu => 'Do';

  @override
  String get hifzDayFri => 'Fr';

  @override
  String get hifzYourPlanSection => 'Dein Plan';

  @override
  String get hifzAlreadyMemorisedRange =>
      'Du hast diesen gesamten Bereich bereits auswendig gelernt 🎉 Wähle einen anderen.';

  @override
  String get hifzPlanTotalLabel => 'Gesamt';

  @override
  String get hifzPlanDoneLabel => 'erledigt';

  @override
  String get hifzPlanRemainingLabel => 'Verbleibend';

  @override
  String get hifzPlanNewEachDay => 'Neu pro Tag';

  @override
  String get hifzPageUnit => 'Seite';

  @override
  String get hifzPlanFinishLabel => 'Abschluss';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days Lerntage';
  }

  @override
  String get hifzDailyTimeLabel => 'Tägliche Zeit';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes Min. (Schätzung)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ Das ist ein hohes Tempo — wir empfehlen unter 12 Verse pro Tag. Erwäge einen längeren Zeitrahmen.';

  @override
  String get hifzSetGoalBtn => 'Ziel festlegen';

  @override
  String get hifzUpdateGoalBtn => 'Ziel aktualisieren';

  @override
  String get hifzGoalSavedSnack =>
      'Ziel festgelegt — wir erinnern dich jeden Tag 💚';

  @override
  String get hifzRemoveGoalBtn => 'Ziel entfernen';

  @override
  String get hifzAlsoSection => 'Außerdem';

  @override
  String get hifzCurrentGoalLabel => 'Dein aktuelles Ziel';

  @override
  String get hifzCompleteTag => 'Abgeschlossen 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return '$amount voraus';
  }

  @override
  String hifzBehindByShort(String amount) {
    return '$amount im Rückstand';
  }

  @override
  String get hifzAddWhatIKnow => 'Hinzufügen, was ich schon kann';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz vollständige Dschuz  ·  $surahs vollständige Suren';
  }

  @override
  String get hifzJuzPlural => 'Dschuz';

  @override
  String get hifzSurahsPlural => 'Suren';

  @override
  String get hifzTapSurahHint => 'Tippe auf eine Sure';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total Verse gelernt';
  }

  @override
  String get hifzNothingInSurahYet =>
      'In dieser Sure noch nichts auswendig gelernt.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'Verse $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'nächste';

  @override
  String get hifzNowLabel => 'jetzt';

  @override
  String get hifzReviewAction => 'Wiederholen';

  @override
  String get hifzRemovePortionTitle => 'Aus dem Gelernten entfernen?';

  @override
  String get hifzRemovePortionBody =>
      'Dieser Abschnitt wird aus dem Wiederholungssystem entfernt.';

  @override
  String get hifzImportTitle => 'Hinzufügen, was du schon kannst';

  @override
  String get hifzImportSub =>
      'Wir teilen es in Abschnitte auf und verteilen die ersten Wiederholungen auf die kommenden Tage, damit sie sich nicht stapeln.';

  @override
  String hifzJuzNum(String num) {
    return 'Dschuz $num';
  }

  @override
  String get hifzFromPrefix => 'Von';

  @override
  String get hifzToPrefix => 'Bis';

  @override
  String get hifzHowWellKnow => 'Wie gut beherrschst du es?';

  @override
  String get hifzLevelWeak => 'Schwach';

  @override
  String get hifzLevelMedium => 'Mittel';

  @override
  String get hifzLevelStrong => 'Sicher';

  @override
  String get hifzAlreadyAddedRange =>
      'Dieser Bereich wurde bereits hinzugefügt.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count Abschnitte zu deinen Wiederholungen hinzugefügt 💚';
  }

  @override
  String get hifzReviewTitle => 'Wiederholung';

  @override
  String get hifzAudioPlayError => 'Audio konnte nicht abgespielt werden';

  @override
  String get hifzAudioConnError =>
      'Audio konnte nicht abgespielt werden — überprüfe deine Verbindung';

  @override
  String get hifzNothingToReview => 'Heute nichts zu wiederholen 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'Dein Gelerntes ist sicher. Lerne etwas Neues oder mache eine Prüfung.';

  @override
  String get hifzPracticeAgain => 'Erneut üben';

  @override
  String get hifzReciteThenShow =>
      'Rezitiere den ganzen Abschnitt aus dem Gedächtnis und tippe dann auf „Anzeigen“';

  @override
  String get hifzHintLabel => 'Hinweis';

  @override
  String get hifzShowBtn => 'Anzeigen';

  @override
  String get hifzRepeatedNext => 'Wiederholt — weiter';

  @override
  String get hifzHowWellRecalled => 'Wie gut konntest du es abrufen?';

  @override
  String get hifzGradeForgot => 'Vergessen';

  @override
  String get hifzGradeHard => 'Schwer';

  @override
  String get hifzGradeGood => 'Gut';

  @override
  String get hifzGradeEasy => 'Leicht';

  @override
  String get hifzSolidLabel => 'Gefestigt';

  @override
  String get hifzSessionTime => 'Sitzungsdauer';

  @override
  String hifzLeftKeepGoing(String count) {
    return 'Noch $count — weiter so';
  }

  @override
  String get hifzLearnTitle => 'Neu lernen';

  @override
  String get hifzLearnIntro =>
      'Wir begleiten dich Schritt für Schritt: anhören, laut lesen, dann mit immer weniger Hinweisen abrufen.';

  @override
  String get hifzSuggestedToday => 'Vorschlag für heute';

  @override
  String get hifzGoalShortLabel => 'Ziel';

  @override
  String get hifzDayUnit => 'Tag';

  @override
  String get hifzFromAyah => 'Ab Vers';

  @override
  String get hifzToAyah => 'Bis Vers';

  @override
  String get hifzLongPortionWarn =>
      'Das ist lang — bis zu 15 Verse lassen sich leichter festigen.';

  @override
  String get hifzOverlapWarn =>
      'Ein Teil dieses Bereichs ist bereits gelernt. Wähle einen anderen Bereich.';

  @override
  String get hifzStartMemorising => 'Auswendiglernen starten';

  @override
  String get hifzStep1Listen => '1) Anhören';

  @override
  String hifzStep1Hint(String times) {
    return 'Höre genau zu und lies den Text mit. Es wird $times-mal wiederholt.';
  }

  @override
  String get hifzStep2Read => '2) Laut lesen';

  @override
  String get hifzStep2Hint =>
      'Lies den Vers 3-mal laut und tippe jedes Mal auf „Ich habe ihn gelesen“.';

  @override
  String hifzStep3Recall(String level) {
    return '3) Abrufen — Stufe $level von 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'Vollständig verborgen. Rezitiere aus dem Gedächtnis und prüfe dann.';

  @override
  String get hifzStep3PartialHidden =>
      'Einige Wörter sind verborgen. Ergänze den Vers aus dem Gedächtnis und prüfe dann.';

  @override
  String get hifzStep4Chain => '4) Verse verknüpfen';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'Rezitiere Vers $from bis $to in einem Zug aus dem Gedächtnis und prüfe dann.';
  }

  @override
  String get hifzKnowItTestMe => 'Ich kann es — teste mich';

  @override
  String get hifzPlayBtn => 'Abspielen';

  @override
  String get hifzIListenedNext => 'Angehört — weiter';

  @override
  String get hifzSkipAudio => 'Audio überspringen';

  @override
  String hifzIReadItCount(String count) {
    return 'Ich habe ihn gelesen ($count/3)';
  }

  @override
  String get hifzGreatNext => 'Super — weiter';

  @override
  String get hifzCheckBtn => 'Prüfen';

  @override
  String get hifzTryAgainBtn => 'Nochmal versuchen';

  @override
  String get hifzGotItBtn => 'Verstanden';

  @override
  String get hifzOverlapSaveErr =>
      'Konnte nicht gespeichert werden: überschneidet sich mit bereits Gelerntem.';

  @override
  String get hifzMemorisedDoneTitle =>
      'Maschallah! Du hast es auswendig gelernt';

  @override
  String get hifzSrsReminderInfo =>
      'Wir erinnern dich morgen an die Wiederholung, dann nach 3 Tagen, einer Woche… bis es fest sitzt, inschallah.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'Heute: $todayNew · Zielfortschritt $pct';
  }

  @override
  String get hifzLearnNextPortion => 'Nächsten Abschnitt lernen';

  @override
  String get hifzExamTitle => 'Prüfung';

  @override
  String get hifzScopeMine => 'Mein Gelerntes';

  @override
  String get hifzScopeWeakest => 'Meine schwächsten';

  @override
  String get hifzExamTooLittle =>
      'Zu wenig Stoff. Lerne mehr auswendig oder wähle eine Sure bzw. einen Dschuz.';

  @override
  String get hifzExamPrepError =>
      'Für diesen Bereich konnten keine Fragen vorbereitet werden.';

  @override
  String get hifzExamTestHeading => 'Teste dein Auswendiglernen';

  @override
  String get hifzOralExaminerTab => 'Mündlich (Prüfer)';

  @override
  String get hifzOralDesc =>
      'Für Lehrer oder Eltern: Der Schüler rezitiert, der Prüfer liest mit und bewertet auf einer Skala bis 100.';

  @override
  String get hifzQuizDesc =>
      'Abwechslungsreiche Fragen mit bewusst ähnlichen Antworten, um echtes Beherrschen zu prüfen.';

  @override
  String get hifzScopeSection => 'Umfang';

  @override
  String get hifzNumPrompts => 'Anzahl der Aufgaben';

  @override
  String get hifzNumQuestions => 'Anzahl der Fragen';

  @override
  String get hifzOralAyahsPrompt =>
      'Verse, die nach jeder Vorgabe rezitiert werden';

  @override
  String get hifzQuestionTypes => 'Fragetypen';

  @override
  String get hifzTimedLabel => 'Zeitlimit (30 Sek. pro Frage)';

  @override
  String get hifzStartExamBtn => 'Prüfung starten';

  @override
  String get hifzRecentExams => 'Letzte Prüfungen';

  @override
  String get hifzPlayAgain => 'Nochmal spielen';

  @override
  String get hifzCorrectFeedback => 'Richtig! ✓';

  @override
  String get hifzTimeUpFeedback => 'Zeit abgelaufen ⏱';

  @override
  String get hifzRightAnswerLabel => 'Die richtige Antwort:';

  @override
  String get hifzSeeResultBtn => 'Ergebnis anzeigen';

  @override
  String get hifzNextBtn => 'Weiter';

  @override
  String get hifzReadToStudent => 'Lies dem Schüler diesen Vers vor:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'Bitte den Schüler, von Vers $from bis $to aus dem Gedächtnis fortzufahren.';
  }

  @override
  String get hifzShowAnswerExaminer => 'Antwort für den Prüfer anzeigen';

  @override
  String get hifzScoreStudent => 'Bewerte die Rezitation des Schülers:';

  @override
  String get hifzOralFlawless => 'Fehlerfrei';

  @override
  String get hifzOralHesitant => 'Zögernd';

  @override
  String get hifzOralMistakes => 'Fehler';

  @override
  String get hifzOralFailed => 'Nicht bestanden';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score von $total Punkten';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score von $total richtig';
  }

  @override
  String get hifzResultExcellent => 'Maschallah, sehr sicher gelernt 🌟';

  @override
  String get hifzResultGood =>
      'Gut — wiederhole die schwachen Stellen, um sie zu festigen.';

  @override
  String get hifzResultNeedsWork =>
      'Kein Problem — diese Prüfung zeigt, was noch Übung braucht. Es kommt bald wieder dran.';

  @override
  String get hifzYourAverage => 'Dein Durchschnitt';

  @override
  String hifzYourMistakesCount(String count) {
    return 'Deine Fehler ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'Die verfehlten Abschnitte wurden automatisch wieder zur heutigen Wiederholung hinzugefügt.';

  @override
  String get hifzSpotsToRevise => 'Stellen zum Wiederholen';

  @override
  String get hifzNewExamBtn => 'Neue Prüfung';

  @override
  String hifzReviewNowCount(String count) {
    return 'Jetzt wiederholen ($count)';
  }

  @override
  String get sahabaTitle => 'Errate den Gefährten';

  @override
  String get sahabaDiffEasy => 'Leicht';

  @override
  String get sahabaDiffMedium => 'Mittel';

  @override
  String get sahabaDiffHard => 'Schwer';

  @override
  String sahabaTodayDate(String date) {
    return 'Heute • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'Gestern • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return 'Vor 2 Tagen • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return 'Vor $days Tagen • $date';
  }

  @override
  String get sahabaGreetMorning => 'Guten Morgen';

  @override
  String get sahabaGreetAfternoon => 'Guten Tag';

  @override
  String get sahabaGreetEvening => 'Guten Abend';

  @override
  String get sahabaJourneyBeginsTitle => 'Deine Reise beginnt jetzt';

  @override
  String get sahabaJourneyBeginsBody =>
      'Beantworte die heutige Frage, um deine allererste Medaille zu verdienen.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'Deine $days-Tage-Serie wartet';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'Antworte vor Mitternacht, um sie zu behalten und +5 Bonuspunkte zu verdienen.';

  @override
  String get sahabaTodayReadyBody =>
      'Die heutige Frage ist bereit. Ein paar Minuten machen einen großen Unterschied.';

  @override
  String get sahabaChestReadyTitle => 'Deine Truhe ist bereit!';

  @override
  String get sahabaChestReadyBody =>
      'Tägliche Aufgaben abgeschlossen. Öffne die Truhe in der Arena für kostenlose Joker.';

  @override
  String get sahabaAlmostRankTitle => 'Fast ein neuer Rang';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'Nur noch $pts Punkte bis zum Rang „$rank“.';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'Du hast $count verpasste Fragen';
  }

  @override
  String get sahabaMissedCountBody =>
      'Jede richtige Antwort – auch bei einer älteren Frage – schaltet eine neue Medaille frei.';

  @override
  String get sahabaOutstandingTitle => 'Herausragend';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'Deine Trefferquote liegt bisher bei $pct %. Weiter so!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'Gut gemacht heute';

  @override
  String get sahabaWellDoneTodayBody =>
      'Jede Frage bringt dich den Geschichten der Gefährten näher. Bis morgen, inschallah.';

  @override
  String get sahabaSeerahRanks => 'Sira-Ränge';

  @override
  String get sahabaSeerahRanksSub =>
      'Jede richtige Antwort bringt dich dem nächsten Rang näher';

  @override
  String get sahabaYourRankUpper => 'DEIN RANG';

  @override
  String get sahabaPointsUnit => 'Punkte';

  @override
  String get sahabaPtsShort => 'Pkt.';

  @override
  String get sahabaHighestRankReached =>
      '👑 Du hast den höchsten Rang erreicht';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return 'Noch $pts Pkt. bis $rank';
  }

  @override
  String get sahabaStatAnswered => 'Beantwortet';

  @override
  String get sahabaStatAccuracy => 'Trefferquote';

  @override
  String get sahabaStatMedals => 'Medaillen';

  @override
  String get sahabaArenaTitle => 'Herausforderungs-Arena';

  @override
  String get sahabaArenaDefaultSub =>
      'Tägliche 10 • Überleben • Aufgaben & Belohnungen';

  @override
  String get sahabaArenaChestSub => '🎁 Deine Truhe ist bereit! Jetzt öffnen';

  @override
  String get sahabaArenaDailyWaiting => 'Deine Täglichen 10 warten';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'Schließe die Täglichen 10 ab • noch $left';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'Dein Überlebens-Rekord: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 Frage des Tages';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts Pkt.';
  }

  @override
  String get sahabaWellDone => 'Gut gemacht!';

  @override
  String get sahabaNotThisTime => 'Diesmal nicht';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'Antwort: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'Wusstest du schon?';

  @override
  String get sahabaNiceTry =>
      'Guter Versuch! Jeder Tag ist eine neue Chance 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'Verpasste Frage (noch $count)';
  }

  @override
  String get sahabaFinishedAll =>
      '🎉 Du hast alle verfügbaren Fragen abgeschlossen';

  @override
  String get sahabaNewQuestionIn => 'Neue Frage in ';

  @override
  String get sahabaAcedToday =>
      'Du hast die heutige Herausforderung gemeistert!';

  @override
  String get sahabaAttemptDone => 'Heutiger Versuch abgeschlossen';

  @override
  String get sahabaKeepStreakTomorrow =>
      'Komm morgen wieder, um deine Serie zu halten 🔥';

  @override
  String get sahabaTomorrowNewChance =>
      'Morgen ist eine neue Chance, inschallah';

  @override
  String get sahabaTomorrowQuestionIn => 'Morgige Frage in ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'Verpasste Frage beantworten ($count)';
  }

  @override
  String get sahabaYourJourney => 'Deine Reise';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'Letzte $days Tage • $ok richtig';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 Verpasste Fragen ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'Beantworte sie jederzeit für halbe Punkte und schalte Medaillen frei';

  @override
  String get sahabaStartBtn => 'Start';

  @override
  String get sahabaShowMoreBtn => 'Mehr anzeigen';

  @override
  String get sahabaMedalsTitle => '🏅 Medaillen & Geschenke';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 Du hast alle Medaillen gesammelt, Maschallah!';

  @override
  String get sahabaNextMedalHint =>
      'Eine richtige Antwort schaltet die nächste Medaille frei';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 Noch $count richtige Antworten für diese Medaille';
  }

  @override
  String get sahabaCorrectExcl => 'Richtig!';

  @override
  String get sahabaNewMedal => 'Neue Medaille';

  @override
  String get sahabaNewRankUnlocked => 'Neuer Rang freigeschaltet!';

  @override
  String get sahabaThanksBtn => 'Danke!';

  @override
  String get sahabaMedalWord => 'Medaille';

  @override
  String get sahabaYouBadge => 'Du';

  @override
  String get sahabaStartingRank => 'Startrang';

  @override
  String sahabaPointsToGo(String pts) {
    return 'Noch $pts Punkte';
  }

  @override
  String get sahabaGotItBadge => 'Richtig gelöst';

  @override
  String get sahabaMissedBadge => 'Verpasst';

  @override
  String sahabaDiffUpToast(String level) {
    return 'Schwierigkeit erhöht: $level';
  }

  @override
  String get sahabaCombo5Toast => 'KOMBO! 5 in Folge';

  @override
  String get sahabaOnFire3Toast => 'Auf Erfolgskurs! 3 in Folge';

  @override
  String sahabaInARowToast(String count) {
    return '$count in Folge, großartig!';
  }

  @override
  String get sahabaLeaveTitle => 'Herausforderung verlassen?';

  @override
  String get sahabaLeaveDailyBody =>
      'Die aktuelle Frage zählt als falsch. Du kannst den Rest heute später fortsetzen. Die Uhr läuft weiter.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'Dein aktueller Durchgang endet; dein Bestwert ist bereits gespeichert. Die Uhr läuft weiter.';

  @override
  String get sahabaKeepPlaying => 'Weiterspielen';

  @override
  String get sahabaLeaveBtn => 'Verlassen';

  @override
  String get sahabaArenaSubtitle =>
      'Teste dein Wissen über die Gefährten unter Zeitdruck';

  @override
  String sahabaBestLabel(String best) {
    return 'Rekord $best';
  }

  @override
  String get sahabaSkipWord => 'Überspringen';

  @override
  String get sahabaDaily10Title => 'Tägliche 10';

  @override
  String get sahabaDaily10Sub => 'Gleiche Fragen für alle • ein Versuch';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'Fortsetzen • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'Herausforderung starten';

  @override
  String get sahabaDaily10Rule =>
      '20 Sekunden pro Frage. Verlassen mitten in einer Frage zählt als falsch.';

  @override
  String get sahabaNextChallengeIn => 'Nächste Herausforderung in ';

  @override
  String get sahabaCopyChallengeFriends =>
      'Ergebnis kopieren & Freunde herausfordern';

  @override
  String get sahabaSurvivalTitle => 'Überleben';

  @override
  String get sahabaSurvivalDesc =>
      '3 Leben und immer schwerere Fragen: leicht, mittel, dann schwer. Wie weit kommst du?';

  @override
  String get sahabaStartSurvivalBtn => 'Überleben starten';

  @override
  String get sahabaDailyQuestsTitle => 'Tägliche Aufgaben';

  @override
  String get sahabaDailyQuestsSub => 'Schließe alle ab, um die Truhe zu öffnen';

  @override
  String get sahabaQuestAnswerToday => 'Heutige Frage beantworten';

  @override
  String get sahabaQuestFinishDaily10 => 'Tägliche 10 abschließen';

  @override
  String get sahabaQuest5InRow => '5 Richtige in Folge';

  @override
  String get sahabaChestStreak => '🔥 Truhen-Serie';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • große Truhe an Tag 7';
  }

  @override
  String get sahabaChestOpenedToday => 'Truhe heute geöffnet';

  @override
  String get sahabaOpenChestBtn => 'Truhe öffnen (kostenlose Joker)';

  @override
  String get sahabaFinishQuestsChest =>
      'Aufgaben abschließen, um die Truhe zu öffnen';

  @override
  String get sahabaGetReady => 'Mach dich bereit…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec Sek.';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'Frage $num von $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'Frage $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'Zeit abgelaufen!';

  @override
  String get sahabaWrongAnswer => 'Falsche Antwort';

  @override
  String get sahabaResultsBtn => 'Ergebnisse';

  @override
  String get sahabaGradePerfect => 'Perfekt!';

  @override
  String get sahabaGradeExcellent => 'Ausgezeichnet!';

  @override
  String get sahabaGradeGood => 'Gut gemacht';

  @override
  String get sahabaGradeTomorrow => 'Morgen läuft es besser';

  @override
  String get sahabaGradeNewRecord => 'Neuer Rekord!';

  @override
  String get sahabaGradeChampion => 'Sira-Meister';

  @override
  String get sahabaGradeWarrior => 'Tapferer Kämpfer';

  @override
  String get sahabaGradeGoodStart => 'Ein guter Anfang';

  @override
  String get sahabaDaily10ResultTitle => 'Ergebnis der Täglichen 10';

  @override
  String get sahabaSurvivalOverTitle => 'Überlebenslauf beendet';

  @override
  String get sahabaPersonalBestBadge => 'Persönliche Bestleistung';

  @override
  String get sahabaCombo5TodayBadge => 'Kombo ×5 heute';

  @override
  String get sahabaStatCorrect => 'Richtig';

  @override
  String get sahabaStatWrong => 'Falsch';

  @override
  String get sahabaStatYourBest => 'Dein Rekord';

  @override
  String get sahabaStatTopStage => 'Höchste Stufe';

  @override
  String get sahabaPlayAgainBtn => 'Nochmal spielen';

  @override
  String get sahabaBackToArena => 'Zurück zur Arena';

  @override
  String get sahabaGrandChest => 'Große Truhe!';

  @override
  String get sahabaChestOpened => 'Truhe geöffnet!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 Truhen-Serie: $days Tage';
  }

  @override
  String get sahabaAwesomeBtn => 'Großartig!';

  @override
  String get lifeUndoAction => 'Rückgängig';

  @override
  String get lifeRamadanTitle => 'Ramadan-Vorsätze';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 Maschallah! Du hast die heutigen Vorsätze erfüllt';

  @override
  String get lifeIntentionRemoved => 'Vorsatz entfernt';

  @override
  String get lifeSealTitle => 'Vorsätze versiegeln 🔒';

  @override
  String get lifeSealBody =>
      'Versiegelte Vorsätze bleiben bis zum 1. Ramadan verborgen und gesperrt und öffnen sich dann, damit du sie Tag für Tag verfolgen kannst. Du kannst auch danach noch neue hinzufügen.';

  @override
  String get lifeNotYetBtn => 'Noch nicht';

  @override
  String get lifeSealBtn => 'Versiegeln';

  @override
  String get lifeNextRamadanTitle => 'Nächster Ramadan 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'Dein Ergebnis ($pct %) wird in deinem Verlauf gespeichert. Möchtest du die $count unerledigten Vorsätze übernehmen?';
  }

  @override
  String get lifeStartFreshBtn => 'Neu beginnen';

  @override
  String get lifeCarryOverBtn => 'Übernehmen';

  @override
  String get lifeNewIntention => 'Neuer Vorsatz';

  @override
  String get lifeEditIntention => 'Vorsatz bearbeiten';

  @override
  String get lifeIntentionHint => 'z. B. Den Koran zweimal vollständig lesen';

  @override
  String get lifeTrackDailyTitle => 'Jeden Tag im Ramadan verfolgen';

  @override
  String get lifeTrackDailySub => '30 Felder, jeden Tag eins abhaken';

  @override
  String get lifeOneTimeGoalSub => 'Ein einmaliges Ziel';

  @override
  String get lifeQuickIdeas => 'Schnelle Ideen';

  @override
  String get lifeWriteFirstIntention =>
      'Schreibe deinen ersten Vorsatz.\nJeder einzelne lässt sich verfolgen und bearbeiten.';

  @override
  String get lifeAddOneTap => 'Mit einem Tipp hinzufügen';

  @override
  String lifeUntilRamadan(String year) {
    return 'Bis Ramadan $year n. H.';
  }

  @override
  String get lifeDaysWord => 'Tage';

  @override
  String get lifePrepareRamadanSub =>
      'Bereite dich jetzt vor; wer den Ramadan plant, begegnet ihm mit klarem Herzen und klaren Vorsätzen.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count versiegelte Vorsätze warten auf den 1. Ramadan';
  }

  @override
  String get lifeSealWrittenBtn => 'Geschriebene Vorsätze versiegeln';

  @override
  String get lifeRamadanKareem => 'Ramadan Karim 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'Tag $day von 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 Die letzten zehn Nächte: strenge dich an und suche Lailat al-Qadr in den ungeraden Nächten.';

  @override
  String get lifeSmallDeedToday => 'Kleine gute Tat für heute';

  @override
  String get lifeEidMubarakHeading => '🌙 Eid Mubarak. Wie lief es?';

  @override
  String get lifeAfterMsgGreat =>
      'Maschallah! Ein gesegneter Ramadan. Möge Allah dich auch danach standhaft halten.';

  @override
  String get lifeAfterMsgGood =>
      'Gute Schritte. Was du verpasst hast, lässt sich durch Beständigkeit ausgleichen.';

  @override
  String get lifeAfterMsgGentle =>
      'Sei nicht traurig; Allah liebt kleine, beständige Taten. Starte im nächsten Ramadan neu.';

  @override
  String get lifeWriteNextRamadan => 'Für den nächsten Ramadan schreiben';

  @override
  String get lifeNoIntentionsThisYear =>
      'Keine Vorsätze in diesem Jahr. Starte jetzt für den nächsten Ramadan.';

  @override
  String get lifePastRamadans => 'Deine vergangenen Ramadane';

  @override
  String lifeIntentionsCount(String count) {
    return '$count Vorsätze';
  }

  @override
  String get lifeSealedIntention => 'Versiegelter Vorsatz';

  @override
  String get lifeDailyFreq => 'Täglich';

  @override
  String get lifeOnceFreq => 'Einmalig';

  @override
  String get lifeYourAgeTitle => 'In deinem Alter';

  @override
  String lifeGoalAtAge(String age) {
    return 'Mein Ziel mit $age Jahren';
  }

  @override
  String get lifeGoalYearHint => 'Was möchtest du in diesem Jahr erreichen?';

  @override
  String get lifeChangeBirthDate => 'Geburtsdatum ändern';

  @override
  String get lifeGridTitle => 'Dein Lebensraster';

  @override
  String get lifeGridSub =>
      'Jeder Kreis ist ein Jahr. Jahre mit goldenem Punkt enthalten Geschichten. Tippe auf ein Jahr.';

  @override
  String get lifeDuaFortyTitle => 'Das Bittgebet mit vierzig Jahren';

  @override
  String get lifeHadithLifespan =>
      '„Die Lebensspanne meiner Umma liegt zwischen sechzig und siebzig Jahren, und nur wenige überschreiten sie.“ — At-Tirmidhi';

  @override
  String get lifeAgesApproxNote =>
      'Altersangaben sind ungefähr; Historiker sind sich bei manchen uneinig.';

  @override
  String get lifeAgeIntro =>
      'Entdecke, was die Gefährten und Gelehrten in deinem Alter taten';

  @override
  String get lifePickBirthDate => 'Wähle dein Geburtsdatum';

  @override
  String get lifeChirp1 =>
      'Jeder Tag ist eine Chance. Frage dich: Was habe ich daraus gemacht?';

  @override
  String get lifeChirp2 =>
      'Die Gefährten waren Menschen wie du; sie haben einfach früh begonnen.';

  @override
  String get lifeChirp3 => 'Nutze deine Jugend vor dem Alter.';

  @override
  String get lifeHappyBirthday =>
      '🎂 Alles Gute zum Geburtstag! Ein neues Jahr, ein neues Ziel';

  @override
  String get lifeYouAreLabel => 'Du bist';

  @override
  String get lifeYearsUnit => 'Jahre';

  @override
  String get lifeDaysLived => 'gelebte Tage';

  @override
  String get lifePrayersPassed => 'vergangene Gebete';

  @override
  String get lifeRamadansPassed => 'Ramadane';

  @override
  String lifeDaysToBirthday(String days) {
    return 'Noch $days Tage bis zu deinem Geburtstag';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'Vorbild des Tages · Alter $age';
  }

  @override
  String get lifeSavedFilter => 'Gespeichert';

  @override
  String get lifeSavedStoriesTitle => '⭐ Deine gespeicherten Geschichten';

  @override
  String lifeAtAgeHeading(String age) {
    return 'Mit $age Jahren';
  }

  @override
  String get lifeYourAgeTag => ' (du)';

  @override
  String get lifeNothingSavedYet =>
      'Noch nichts gespeichert. Tippe auf ⭐ bei einer Geschichte.';

  @override
  String get lifeNoStoryAtAge =>
      'Für dieses Alter ist keine Geschichte verzeichnet, aber hier sind die nächstgelegenen:';

  @override
  String lifeAgeTagShort(String age) {
    return 'Alter $age';
  }

  @override
  String get lifeWhatLiesAhead => 'Was vor dir liegt';

  @override
  String get lifeGoalThisYear => 'Mein Ziel für dieses Jahr';

  @override
  String get lifeWriteOneGoalHint =>
      'Schreibe ein Ziel, dem du dich in diesem Alter verpflichtest';

  @override
  String get lifeGoalYearPassed =>
      'Ein Jahr ist vergangen. Hast du es geschafft? Tippe für ein neues Ziel';

  @override
  String get lifeDuaJarTitle => 'Dua-Glas';

  @override
  String get lifeJarFullSnack =>
      '🫙 Dein Glas ist heute voll. Möge Allah es annehmen';

  @override
  String get lifeWhoPrayFor => 'Für wen möchtest du beten?';

  @override
  String get lifeNameOrDescHint => 'Ein Name oder eine Beschreibung';

  @override
  String get lifeAddToJarBtn => 'Ins Glas legen';

  @override
  String get lifeRemovedFromJar => 'Aus dem Glas entfernt';

  @override
  String get lifeAddSomeoneBtn => 'Jemanden hinzufügen';

  @override
  String get lifeJarEmptyTitle => 'Dein Glas ist leer';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'Für $done von $total gebetet';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'Beste Serie: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'Für alle gebetet 🤲';

  @override
  String get lifeTodayJarComplete => '✨ Das heutige Glas ist vollständig';

  @override
  String get lifeSuggestedDuaTap =>
      'Vorgeschlagenes Bittgebet · tippen für ein anderes';

  @override
  String get lifeJarEmptyBody =>
      'Füge geliebte Menschen hinzu und kehre täglich zurück, um für sie zu beten. Das Bittgebet eines Muslims für seinen Bruder in dessen Abwesenheit wird erhört, und ein Engel spricht: „Amin, und für dich das Gleiche.“';

  @override
  String lifePrayedTimes(String count) {
    return '$count-mal gebetet';
  }

  @override
  String get lifeBlessingsTitle => 'Tägliche Segnungen';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 Alhamdulillah, die 3 heutigen Segnungen sind vollständig';

  @override
  String get lifeNoOldBlessings =>
      'Noch keine älteren Segnungen. Komm morgen wieder für Erinnerungen.';

  @override
  String get lifeStageSeed => 'Ein Samen der Dankbarkeit';

  @override
  String get lifeStageSprout => 'Ein Keimling der Dankbarkeit';

  @override
  String get lifeStageTree => 'Ein Baum der Dankbarkeit';

  @override
  String get lifeStagePalm => 'Eine Palme der Dankbarkeit';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count Segnungen gezählt';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'Heutige Segnungen ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '„Und wenn ihr die Gunst Allahs aufzählen wolltet, könntet ihr sie nicht erfassen.“ (16:18)\nAllahs Segnungen für uns sind unzählbar; wir halten jeden Tag bei dreien inne, einfach um unsere Herzen zu erinnern und Seine Gnade zu spüren.';

  @override
  String get lifeAlhamdulillahForHint => 'Alhamdulillah für…';

  @override
  String get lifeBlessingsDoneBanner =>
      'Alhamdulillah, du hast heute 3 Segnungen notiert — und Allahs Segnungen enden nie. Bis morgen mit dankbarem Herzen.';

  @override
  String get lifeRemindOldBlessing => '💌 Erinnere mich an einen alten Segen';

  @override
  String get lifePreviousDays => 'Vorherige Tage';

  @override
  String get ghazawatTitle => 'Feldzüge des Propheten ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'Experimentell';

  @override
  String get ghazawatSoonBadge => 'Bald';

  @override
  String get ghazawatIntroBanner =>
      'Experimentell: animierte Szenen, die jeden Feldzug auf seiner Karte nachstellen. Eine vorstellbare Simulation — der Prophet ﷺ, die Gefährten und die Engel werden niemals abgebildet.';

  @override
  String get ghazwaBadrName => 'Die Schlacht von Badr';

  @override
  String get ghazwaUhudName => 'Die Schlacht von Uhud';

  @override
  String get ghazwaKhandaqName => 'Die Grabenschlacht';

  @override
  String get ghazwaFathName => 'Die Eroberung Mekkas';

  @override
  String get ghazwaHunaynName => 'Die Schlacht von Hunain';

  @override
  String get ghazwaMuslimsSide => 'Muslime';

  @override
  String get ghazwaQurayshSide => 'Quraisch';

  @override
  String get ghazwaConfederatesSide => 'Verbündete';

  @override
  String get ghazwaIdolsSide => 'Götzen';

  @override
  String get ghazwaMartyrsLabel => 'Märtyrer';

  @override
  String get ghazwaSlainLabel => 'Gefallene';

  @override
  String get ghazwaCaptivesLabel => 'Gefangene';

  @override
  String get ghazwaSlainKhandama => 'Gefallene bei Khandama';

  @override
  String ghazwaSceneNum(String num) {
    return 'SZENE $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'Eine vorstellbare Simulation — der Prophet ﷺ, die Gefährten und die Engel werden niemals abgebildet: Soldaten sind Punkte, Licht ist ein Symbol.';

  @override
  String get ghazwaDisclaimer2 =>
      'Eine vorstellbare Simulation — der Prophet ﷺ, die Gefährten und die Engel werden niemals abgebildet: Soldaten sind Punkte (jeder Punkt = zwei Kämpfer), Licht ist ein Symbol.';

  @override
  String get ghazwaBadrEndTitle => 'Sieg am 17. Ramadan';

  @override
  String get ghazwaBadrEndNote =>
      '‘Ubayda ibn al-Harith zählt zu den Vierzehn: Er erlag seinen Wunden nach der Schlacht.';

  @override
  String get ghazwaUhudEndTitle => 'Eine unvergessene Lehre';

  @override
  String get ghazwaUhudArchersStat => 'Bogenschützen verließen ihren Posten';

  @override
  String get ghazwaUhudEndNote =>
      'Das Befolgen von Befehlen bringt den Sieg; sie zu missachten — selbst wegen Beute — wendet das Blatt. Uhud bleibt eine Lehre in Geduld und Hingabe.';

  @override
  String get ghazwaKhandaqEndTitle => 'Sieg durch Geduld & List';

  @override
  String get ghazwaKhandaqSiegeStat => 'Nächte der Belagerung';

  @override
  String get ghazwaKhandaqEndNote =>
      'Ein Graben, den sie aushoben, Geduld, die sie trug, eine List, die die Koalition spaltete, und ein Wind, der die Belagerung beendete.';

  @override
  String get ghazwaFathEndTitle => 'Die größte Eroberung';

  @override
  String get ghazwaFathIdolsStat => 'Götzen gestürzt';

  @override
  String get ghazwaFathDaysStat => 'Tage in Mekka';

  @override
  String get ghazwaFathEndNote =>
      'Sie betraten Mekka fast ohne Kampf — und er sprach zu seinen Bewohnern: „Geht — ihr seid frei.“';

  @override
  String get weeklyShareTooltip => 'Als Bild teilen';

  @override
  String get weeklyEmptyPrompt =>
      'Diese Woche noch keine Gebete erfasst. Starte in deinem Garten auf der Startseite 🌱';

  @override
  String get weeklyShareTreeBtn => 'Teile deinen Wochenbaum';

  @override
  String get weeklyFridayNote =>
      'Jeden Freitagabend erhältst du eine Benachrichtigung mit deiner Wochenübersicht.';

  @override
  String get ornamentScreenTitle => 'Ornament des Monats';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'Ornament von $month $year n. H.';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'Du hast diesen Monat $prayed von $possible Gebeten zum Leuchten gebracht';
  }

  @override
  String get ornamentDesc =>
      'Jeder Ring ist ein Gebet, jedes Blütenblatt ein Tag. Je mehr du einhältst, desto heller leuchtet es — und jeden Monat sieht es anders aus. Teile es oder speichere es als Hintergrundbild.';

  @override
  String get ornamentShareSaveBtn => 'Teilen / als Bild speichern';

  @override
  String get hijriEraSuffix => 'n. H.';
}
