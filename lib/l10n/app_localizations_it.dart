// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Boshra';

  @override
  String get onboarding1Title => 'Bushra... Il tuo compagno sulla via del bene';

  @override
  String get onboarding1Desc =>
      'Rendi la tua giornata più vicina ad Allah, con semplici passi.';

  @override
  String get onboarding2Title =>
      'Tutto ciò di cui hai bisogno per la tua adorazione, in un unico posto';

  @override
  String get onboarding2Desc =>
      'Corano, orari di preghiera, Adhkar, Qibla e suppliche.';

  @override
  String get onboarding3Title =>
      'Un piccolo passo ogni giorno... fa un grande impatto';

  @override
  String get onboarding3Desc =>
      'Costruisci le tue abitudini di fede e cogli i momenti della tua giornata.';

  @override
  String get startJourney => 'Inizia il tuo viaggio';

  @override
  String get next => 'Avanti';

  @override
  String get skip => 'Salta';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Corano';

  @override
  String get navAzkar => 'Azkar';

  @override
  String get navQibla => 'Qibla';

  @override
  String get navRadio => 'Radio';

  @override
  String get navMore => 'Altro';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'Fino a $prayerName';
  }

  @override
  String get greeting => 'Assalamu Alaikum👋';

  @override
  String get surahs => 'Sure';

  @override
  String get juzs => 'Juzs';

  @override
  String get prayerSettingsTitle => 'Impostazioni Preghiera e Adhan';

  @override
  String get prePrayerAlertTitle => 'Avviso prima della preghiera';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes minuti prima dell\'Adhan';
  }

  @override
  String get enablePrayerAlertsTitle => 'Abilita Avvisi Preghiera';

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
  String get ayahOfTheDay => 'Versetto del Giorno';

  @override
  String get listen => 'Ascolta';

  @override
  String get tafseer => 'Tafsir';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • Versetto $verseNumber';
  }

  @override
  String get dailyWird => 'Completa il tuo Wird quotidiano';

  @override
  String get morningAzkar => 'Azkar del mattino';

  @override
  String get eveningAzkar => 'Azkar della sera';

  @override
  String get continueReading => 'Continua';

  @override
  String get morningAzkarNotificationTitle => 'Azkar del Mattino 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'Inizia la tua giornata con il ricordo di Allah';

  @override
  String get eveningAzkarNotificationTitle => 'Azkar della Sera 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'Concludi la tua giornata con il ricordo di Allah';

  @override
  String get quickAccess => 'Accesso Rapido';

  @override
  String get qibla => 'Qibla';

  @override
  String get recitation => 'Recitazione';

  @override
  String get quran => 'Corano';

  @override
  String get quranRadio => 'Radio Corano';

  @override
  String get azkar => 'Azkar';

  @override
  String get continueReadingCardTitle => 'Continua a leggere';

  @override
  String surahName(String surahName) {
    return 'Sura $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'Versetto $number';
  }

  @override
  String get selectedRecitationTitle => 'Recitazione Selezionata';

  @override
  String get live => 'In diretta';

  @override
  String get quranScreenTitle => 'Il Sacro Corano';

  @override
  String get startQuranJourney => 'Inizia il tuo viaggio con il Corano';

  @override
  String get openSurahAndRead => 'Apri una Sura e inizia a leggere';

  @override
  String get browseSurahs => 'Sfoglia le Sure';

  @override
  String get searchSurah => 'Cerca una Sura...';

  @override
  String get tabSurahs => 'Sure';

  @override
  String get tabJuzs => 'Juzs';

  @override
  String get tabHizbs => 'Hizbs';

  @override
  String get meccan => 'Meccana';

  @override
  String get medinan => 'Medinese';

  @override
  String ayahsCount(Object count) {
    return '$count Versetti';
  }

  @override
  String get tafsirOption => 'Tafsir';

  @override
  String get recitationOption => 'Recitazione';

  @override
  String get downloadOption => 'Scarica';

  @override
  String get shareOption => 'Condividi';

  @override
  String get infoOption => 'Informazioni';

  @override
  String get copyOption => 'Copia';

  @override
  String get copiedSuccessfully => 'Versetto copiato negli appunti';

  @override
  String get azkarScreenTitle => 'Azkar';

  @override
  String get azkarScreenSubtitle => 'Vicino ad Allah… in ogni momento';

  @override
  String get azkarCategoryMorning => 'Azkar del mattino';

  @override
  String get azkarCategoryMorningSub => 'Invocazioni per il mattino';

  @override
  String get azkarCategoryEvening => 'Azkar della sera';

  @override
  String get azkarCategoryEveningSub => 'Invocazioni per la sera';

  @override
  String get azkarCategoryPrayer => 'Dopo la preghiera';

  @override
  String get azkarCategoryPrayerSub => 'Invocazioni dopo la preghiera';

  @override
  String get azkarCategorySleep => 'Azkar del sonno';

  @override
  String get azkarCategorySleepSub => 'Invocazioni prima di dormire';

  @override
  String get azkarCategoryProtection => 'Azkar di protezione';

  @override
  String get azkarCategoryProtectionSub => 'Per protezione e serenità';

  @override
  String get azkarCategoryDaily => 'Azkar quotidiani';

  @override
  String get azkarCategoryDailySub => 'Varie invocazioni per la giornata';

  @override
  String get azkarAllCategories => 'Tutte le categorie';

  @override
  String get quranMessageNotificationTitle => 'Messaggio dal Corano 🌿';

  @override
  String get saveBookmark => 'Salva Segnalibro';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'Segnalibro salvato a Sura $surahName Ayah $ayahNumber';
  }

  @override
  String get qiblaDirection => 'Direzione della Qibla';

  @override
  String get qiblaAccurate => 'Qibla esatta';

  @override
  String get youAreFacingQibla => 'Ora sei di fronte alla Qibla';

  @override
  String get qiblaCalibration => 'Calibrazione della Qibla';

  @override
  String get qiblaCalibrationDesc =>
      'Muovi lentamente il telefono a forma di 8 per calibrare la bussola.';

  @override
  String get findingLocation => 'Ricerca posizione...';

  @override
  String get locationPermissionError =>
      'Impossibile accedere alla posizione. Abilita il GPS.';

  @override
  String get locationPermissionTitle => 'Consenti l’accesso alla posizione';

  @override
  String get locationPermissionDesc =>
      'Abbiamo bisogno della tua posizione per calcolare con precisione la direzione della Qibla.';

  @override
  String get preciseQibla => 'Qibla precisa';

  @override
  String get exactLocation => 'La tua posizione esatta';

  @override
  String get alwaysUpToDate => 'Sempre aggiornato';

  @override
  String get allowLocationBtn => 'Consenti accesso';

  @override
  String get notNow => 'Non ora';

  @override
  String get startupLocationTitle => 'Accesso alla posizione';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'Abbiamo bisogno della tua posizione per orari di preghiera e direzione della Qibla precisi.\n\nSe non consenti, useremo l’ultima posizione salvata: $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'Abbiamo bisogno della tua posizione per orari di preghiera e direzione della Qibla precisi.\n\nSe non consenti, useremo la posizione predefinita: La Mecca, Arabia Saudita.';

  @override
  String get moreScreenTitle => 'Altro';

  @override
  String get generalSettings => 'Generale';

  @override
  String get appearance => 'Aspetto';

  @override
  String get systemDefault => 'Predefinito';

  @override
  String get appLanguage => 'Lingua dell\'App';

  @override
  String get alertsSettings => 'Avvisi';

  @override
  String get notifications => 'Notifiche';

  @override
  String get adhanAndReminders => 'Adhan e promemoria';

  @override
  String get dataAndStorage => 'Dati e Archiviazione';

  @override
  String get storage => 'Archiviazione';

  @override
  String get storageDesc => 'Gestisci Sure scaricate';

  @override
  String get infoAndSupport => 'Info e Supporto';

  @override
  String get privacyAndPermissions => 'Privacy e Autorizzazioni';

  @override
  String get aboutBoshra => 'Informazioni su Boshra';

  @override
  String get downloadedOption => 'Scaricato';

  @override
  String get totalUsed => 'Totale Usato';

  @override
  String get systemApp => 'Sistema (App)';

  @override
  String get downloadedSurahs => 'Sure scaricate';

  @override
  String get cache => 'Cache';

  @override
  String get manageDownloads => 'Gestisci Download';

  @override
  String get clearCache => 'Svuota Cache';

  @override
  String get clearAllDownloads => 'Cancella tutti i download';

  @override
  String get clearWarning => 'Questo rimuoverà tutti i contenuti scaricati.';

  @override
  String get notEnoughSpace => 'Spazio insufficiente (limite 3GB raggiunto).';

  @override
  String get clearCacheWarning =>
      'Sei sicuro? Questo eliminerà i dati temporanei.';

  @override
  String get clearAllData => 'Cancella tutti i dati';

  @override
  String get clearDataWarning =>
      'Sei sicuro? L\'app tornerà allo stato iniziale.';

  @override
  String get yesClear => 'Sì, Cancella';

  @override
  String get cancel => 'Annulla';

  @override
  String get yourPrivacyMatters => 'La tua privacy è importante per noi.';

  @override
  String get privacyRequestsDesc =>
      'Boshra richiede solo le autorizzazioni necessarie per offrire le sue funzioni.';

  @override
  String get permissions => 'Autorizzazioni';

  @override
  String get locationPermDesc =>
      'Utilizzata per calcolare con precisione gli orari di preghiera e determinare la direzione della Qibla in base alla tua posizione.';

  @override
  String get statusAllowed => 'Consentito';

  @override
  String get statusDenied => 'Negato';

  @override
  String get notificationsPermDesc =>
      'Utilizzate per inviare gli orari di preghiera, gli avvisi dell\'Adhan e i promemoria degli Azkar.';

  @override
  String get yourData => 'I tuoi dati';

  @override
  String get yourDataDesc1 => 'Boshra non richiede un account né l\'accesso.';

  @override
  String get yourDataDesc2 =>
      'Le tue preferenze, i contenuti scaricati e le impostazioni locali possono essere memorizzati sul dispositivo per fornire le funzionalità dell\'app.';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyPolicyDesc =>
      'Scopri come Boshra raccoglie, utilizza, conserva e protegge le informazioni.';

  @override
  String get termsAndConditions => 'Termini e condizioni';

  @override
  String get termsDesc =>
      'Consulta i termini che regolano l\'utilizzo di Boshra.';

  @override
  String get dataAndPrivacy => 'Dati e privacy';

  @override
  String get dataPrivacyDesc =>
      'Scopri quali dati vengono elaborati da Boshra e quali sono le tue opzioni sulla privacy.';

  @override
  String get permissionManagement => 'Gestione autorizzazioni';

  @override
  String get manageLocationPerm => 'Gestisci autorizzazione posizione';

  @override
  String get manageLocationDesc =>
      'Apri le impostazioni del dispositivo per modificare l\'accesso alla posizione.';

  @override
  String get manageNotificationsPerm => 'Gestisci autorizzazione notifiche';

  @override
  String get manageNotificationsDesc =>
      'Apri le impostazioni del dispositivo per modificare l\'accesso alle notifiche.';

  @override
  String get localData => 'Dati locali';

  @override
  String get clearLocalDataDesc =>
      'Rimuovi i dati Boshra archiviati localmente sul dispositivo.';

  @override
  String get clearDownloadsDesc =>
      'Rimuovi le recitazioni del Corano e altri contenuti scaricati per l\'utilizzo offline.';

  @override
  String get privacyNote => 'Nota sulla privacy';

  @override
  String get privacyNoteDesc =>
      'Boshra utilizza la posizione esclusivamente per le funzioni che ne hanno bisogno, come gli orari di preghiera e la direzione della Qibla.';

  @override
  String get boshraTagline =>
      'Il tuo compagno quotidiano per il Corano, la preghiera e il ricordo di Allah.';

  @override
  String get boshraAboutDesc =>
      'Boshra è un\'app islamica progettata per rendere la pratica quotidiana più semplice, serena e accessibile.';

  @override
  String get whatYouCanDo => 'Cosa puoi fare con Boshra';

  @override
  String get quranDesc =>
      'Leggi il Corano con un\'esperienza chiara e confortevole.';

  @override
  String get quranRecitation => 'Recitazione del Corano';

  @override
  String get quranRecitationDesc =>
      'Ascolta le recitazioni del tuo recitatore preferito.';

  @override
  String get azkarDesc =>
      'Mantieni i tuoi Azkar quotidiani organizzati e facili da utilizzare.';

  @override
  String get prayerTimesDesc =>
      'Consulta orari di preghiera accurati in base alla tua posizione.';

  @override
  String get qiblaDesc =>
      'Trova la direzione della Kaaba utilizzando la posizione e la bussola del dispositivo.';

  @override
  String get reminders => 'Promemoria';

  @override
  String get remindersDesc =>
      'Ricevi promemoria puntuali per restare costante durante la giornata.';

  @override
  String get appInfo => 'Informazioni sull\'app';

  @override
  String get version => 'Versione';

  @override
  String get buildNumber => 'Build';

  @override
  String get moreOptions => 'Altro';

  @override
  String get rateBoshra => 'Valuta Boshra';

  @override
  String get rateBoshraDesc => 'Sostieni Boshra lasciando una recensione.';

  @override
  String get shareBoshra => 'Condividi Boshra';

  @override
  String get shareBoshraDesc => 'Condividi Boshra con familiari e amici.';

  @override
  String get contactUs => 'Contattaci';

  @override
  String get contactUsDesc => 'Contatta Mahmoud Ashraf.';

  @override
  String get openSourceLicenses => 'Licenze open source';

  @override
  String get openSourceDesc =>
      'Visualizza le licenze del software open source di terze parti utilizzato da Boshra.';

  @override
  String get madeWithCare =>
      'Realizzato con cura per chi desidera una connessione più vicina al Corano e al ricordo di Allah.';

  @override
  String get locationText => 'Posizione';

  @override
  String get privacyPolicyText => 'Informativa sulla privacy';

  @override
  String get clearLocalDataText => 'Cancella dati locali';

  @override
  String get prayerTimesText => 'Tempi di preghiera';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeLightDesc => 'Interfaccia chiara e calda';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeDarkDesc => 'Interfaccia scura e profonda';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeSystemDesc => 'Segui impostazioni dispositivo';

  @override
  String get soundType => 'Tipo di notifica';

  @override
  String get soundSilent => 'Silenzioso (senza suono)';

  @override
  String get soundShort => 'Segnale breve';

  @override
  String get soundAdhan => 'Adhan completo';

  @override
  String get prePrayerAlertDesc => 'Avvisami prima dell’Adhan di';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'È l’ora della preghiera di $prayerName';
  }

  @override
  String get prayerNotifBody => 'Affrettatevi alla preghiera';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return 'La preghiera di $prayerName si avvicina';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'Mancano $minutes minuti all’Adhan';
  }

  @override
  String get notifDisabledTitle => 'Le notifiche sono disattivate';

  @override
  String get notifDisabledDesc =>
      'Attiva le notifiche per ricevere Adhan e promemoria in orario.';

  @override
  String get exactAlarmTitle => 'Le sveglie esatte sono disattivate';

  @override
  String get exactAlarmDesc =>
      'Consenti «Sveglie e promemoria» affinché l’Adhan arrivi all’ora esatta.';

  @override
  String get openSettings => 'Apri impostazioni';

  @override
  String get retry => 'Riprova';

  @override
  String get errorGeneric => 'Qualcosa è andato storto. Riprova.';

  @override
  String get errorNoInternet =>
      'Nessuna connessione internet. Controlla la connessione e riprova.';

  @override
  String get errorLoadFailed => 'Impossibile caricare il contenuto.';

  @override
  String get downloadingProgress => 'Download in corso…';

  @override
  String get downloadSuccess => 'Download completato';

  @override
  String get downloadFailed => 'Download non riuscito. Riprova.';

  @override
  String get shareFailed => 'Impossibile creare l’immagine. Riprova.';

  @override
  String get audioLoadFailed =>
      'Impossibile riprodurre l’audio. Controlla la connessione.';

  @override
  String get radioLoadFailed => 'Impossibile caricare le stazioni';

  @override
  String get continueReadingBtn => 'Continua a leggere';

  @override
  String get permSetupTitle => 'Non perdere nessuna preghiera';

  @override
  String get permSetupSubtitle =>
      'Consenti alcune autorizzazioni una volta sola: Adhan e promemoria arriveranno sempre in orario, anche con l’app chiusa.';

  @override
  String get permNotifTitle => 'Notifiche';

  @override
  String get permNotifDesc =>
      'Per mostrare Adhan, promemoria di preghiera, Azkar e messaggi del Corano.';

  @override
  String get permExactTitle => 'Sveglie e promemoria';

  @override
  String get permExactDesc =>
      'Permette ad Android di emettere l’Adhan al minuto esatto.';

  @override
  String get permBatteryTitle => 'Batteria senza restrizioni';

  @override
  String get permBatteryDesc =>
      'Impedisce al sistema di sospendere l’app e perdere notifiche.';

  @override
  String get permAutostartTitle => 'Avvio automatico e background';

  @override
  String permAutostartDesc(String brand) {
    return 'Il tuo telefono ($brand) può bloccare le app in background. Consenti a Boshra l’avvio automatico e l’esecuzione in background.';
  }

  @override
  String get permChannelsTitle => 'Categorie di notifica e suono';

  @override
  String get permChannelsDesc =>
      'Alcune categorie di notifica sono disattivate. Attivale per sentire l’Adhan.';

  @override
  String get permAllowAll => 'Consenti tutto';

  @override
  String get permAllow => 'Consenti';

  @override
  String get permGranted => 'Consentito';

  @override
  String get permContinue => 'Continua';

  @override
  String get permLater => 'Più tardi';

  @override
  String get permAllSet =>
      'Tutto pronto! Le notifiche arriveranno in modo affidabile.';

  @override
  String get permMissingNote =>
      'Alcune autorizzazioni sono ancora disattivate. Le notifiche potrebbero ritardare o non arrivare.';

  @override
  String get permFix => 'Risolvi ora';

  @override
  String get adhanStopAction => 'Interrompi l’adhan';

  @override
  String get adhanBannerTitle => 'Banner dell’adhan';

  @override
  String get adhanBannerDesc =>
      'Appare in alto sullo schermo e nella schermata di blocco all’ora dell’adhan, con un pulsante per interromperlo.';

  @override
  String get adhanBannerPreview => 'Anteprima del banner';

  @override
  String get adhanBannerVerse =>
      'In verità, la preghiera è un obbligo per i credenti, a tempi stabiliti.';

  @override
  String get notifSettingsTitle => 'Notifiche e Adhan';

  @override
  String get modeSilent => 'Silenzioso';

  @override
  String get modeShort => 'Avviso breve';

  @override
  String get modeAdhan => 'Adhan completo';

  @override
  String get modeSilentDesc => 'Notifica senza suono';

  @override
  String get modeShortDesc => 'Suono di notifica normale';

  @override
  String get modeAdhanDesc => 'Adhan completo con pulsante Stop';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get remindersSection => 'Promemoria giornalieri';

  @override
  String afterFajrDesc(int minutes) {
    return '$minutes min dopo il Fajr';
  }

  @override
  String afterAsrDesc(int minutes) {
    return '$minutes min dopo l’Asr (prima del tramonto)';
  }

  @override
  String get ayahReminderTitle => 'Versetto del giorno';

  @override
  String get ayahReminderDesc =>
      'Un nuovo versetto ogni giorno all’ora che scegli';

  @override
  String get reminderTime => 'Orario';

  @override
  String get muadhinTitle => 'Muezzin';

  @override
  String get atAdhanTime => 'All’ora dell’Adhan';

  @override
  String get advancedSection => 'Precisione e calcolo';

  @override
  String get calcMethodTitle => 'Metodo di calcolo';

  @override
  String get calcMethodAuto => 'Automatico (in base alla posizione)';

  @override
  String get asrSchoolTitle => 'Calcolo dell’Asr';

  @override
  String get asrStandard => 'Standard (shafiita, malikita, hanbalita)';

  @override
  String get asrHanafi => 'Hanafita';

  @override
  String get adjustTimesTitle => 'Regolazione fine degli orari (minuti)';

  @override
  String get testAdhanButton => 'Prova l’Adhan ora';

  @override
  String get locationFallbackWarning =>
      'La tua posizione non è disponibile: gli orari sono calcolati per La Mecca. Attiva la posizione per orari precisi.';

  @override
  String get sadaqaJariyaTitle => 'Carità continua (Sadaqa Jariya)';

  @override
  String get sadaqaHadith =>
      '«Chi guida verso il bene avrà una ricompensa pari a chi lo compie.»';

  @override
  String get narratedByMuslim => 'Riportato da Muslim';

  @override
  String get yourInviteCode => 'Il tuo codice invito';

  @override
  String get codeCopied => 'Codice copiato';

  @override
  String get shareAppButton => 'Condividi l\'applicazione';

  @override
  String get shareViaWhatsApp => 'Condividi via WhatsApp';

  @override
  String get startFirstShare => 'Fai la tua prima condivisione 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'Hai condiviso l\'app $count volta/volte — che Allah accetti';
  }

  @override
  String get haveFriendCode => 'Hai il codice invito di un amico?';

  @override
  String recordedInviteFrom(Object code) {
    return 'Invito registrato di $code — che Allah lo ricompensi';
  }

  @override
  String get invalidInviteCode => 'Codice non valido (es: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'Questo è il tuo codice personale 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'Uso l\'applicazione «Boshra» per l\'Adhan, il Corano e gli Azkar — ve la consiglio 🌙\nCondividetela come carità continua — «Chi guida verso il bene avrà una ricompensa pari a chi lo compie.»\n\n$link\nCodice invito: $code';
  }

  @override
  String get diagTitle => 'L\'Adhan suonerà?';

  @override
  String get diagAllGood =>
      'Tutto a posto — l\'Adhan suonerà in orario insha\'Allah';

  @override
  String diagCanImprove(Object count) {
    return 'L\'Adhan dovrebbe suonare, ma ci sono $count punto/i da migliorare';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count problema/i potrebbero impedire l\'Adhan — risolvi con i pulsanti sotto';
  }

  @override
  String get diagFix => 'Risolvi';

  @override
  String get diagTestAdhanNow => 'Prova l\'Adhan adesso';

  @override
  String get diagReschedule => 'Riprogramma';

  @override
  String get diagRecentEvents => 'Eventi recenti';

  @override
  String get diagNoEvents => 'Nessun evento ancora';

  @override
  String get diagCopyReport => 'Copia report per assistenza';

  @override
  String get diagReportCopied => 'Report di supporto copiato';

  @override
  String get diagNotifications => 'Notifiche';

  @override
  String get diagNotifEnabled => 'Abilitate';

  @override
  String get diagNotifBlocked => 'Bloccate — l\'Adhan non potrà apparire';

  @override
  String get diagEnable => 'Attiva';

  @override
  String get diagChannels => 'Canali di notifica';

  @override
  String get diagChannelsAllEnabled => 'Tutti abilitati';

  @override
  String get diagChannelMuted =>
      'Un canale è silenziato nelle impostazioni di sistema';

  @override
  String get diagOpenSettings => 'Apri impostazioni';

  @override
  String get diagExactAlarms => 'Allarmi precisi';

  @override
  String get diagExactAlarmsAllowed =>
      'Consentito — l\'Adhan scatta al secondo esatto';

  @override
  String get diagExactAlarmsNotAllowed =>
      'Non consentito — l\'Adhan potrebbe ritardare';

  @override
  String get diagAllow => 'Consenti';

  @override
  String get diagBattery => 'Ottimizzazione batteria';

  @override
  String get diagBatteryExempt => 'Applicazione esentata';

  @override
  String get diagBatteryMayKill =>
      'Il sistema potrebbe arrestare l\'app in background';

  @override
  String get diagExempt => 'Esenta';

  @override
  String get diagPrayerMode => 'Modalità preghiera';

  @override
  String get diagPrayerModeFullSilence =>
      'Silenzio totale pronto (accesso Non Disturbare consentito)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'Senza accesso a «Non disturbare» possiamo solo vibrare';

  @override
  String get diagGrantPermission => 'Concedi permesso';

  @override
  String get diagAutostart => 'Avvio automatico';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'Configurato ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return 'I dispositivi $brand chiudono le app — attiva l\'avvio automatico';
  }

  @override
  String get diagOpen => 'Apri';

  @override
  String get diagLocation => 'Posizione';

  @override
  String diagLocationManual(Object city) {
    return 'Città manuale: $city';
  }

  @override
  String get diagLocationApprox => 'Approssimativa';

  @override
  String get diagLocationUnknown => 'Sconosciuta — uso città predefinita';

  @override
  String get diagLocationGpsOff =>
      'Il servizio di localizzazione (GPS) è disattivato';

  @override
  String get diagLocationDenied => 'Autorizzazione di posizione negata';

  @override
  String get diagLocationPermanentlyDenied =>
      'Permesso negato in modo permanente — apri impostazioni';

  @override
  String get diagLocationNoFix =>
      'Impossibile rilevare la posizione (segnale debole)';

  @override
  String get diagLocationMock => 'Posizione fittizia attiva — ignorata';

  @override
  String get diagLocationTzMismatch =>
      'La posizione contraddice il fuso orario del dispositivo';

  @override
  String get diagFixLocation => 'Correggi posizione';

  @override
  String get diagSetLocation => 'Imposta';

  @override
  String get diagLastScheduling => 'Ultima pianificazione';

  @override
  String get diagNeverScheduled => 'Non ancora programmato';

  @override
  String get diagScheduleNow => 'Pianifica adesso';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count avvisi';
  }

  @override
  String get diagScheduleIncomplete => 'incompleto (calcolo offline)';

  @override
  String get diagScheduleError => 'errore';

  @override
  String get diagNextAdhan => 'Prossimo Adhan';

  @override
  String get diagAllPrayersSilent =>
      'Tutte le preghiere sono impostate su silenzioso o notifica breve';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count Adhan programmati nel sistema';
  }

  @override
  String get diagNoAdhanArmed =>
      'Nessun Adhan programmato negli allarmi! Tocca pianifica';

  @override
  String get diagOfflineMode => 'Modalità offline';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count mesi in cache — funziona senza internet';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'Solo $count mese in cache (si completerà online)';
  }

  @override
  String get diagInternet => 'Internet';

  @override
  String get diagInternetConnected => 'Connesso al server degli orari';

  @override
  String get diagInternetUnavailable =>
      'Non disponibile ora — gli orari salvati sono sufficienti';

  @override
  String get diagTestAdhanTitle => 'Test dell\'Adhan';

  @override
  String get diagTestAdhanBody => 'Se senti questo, tutto funziona';

  @override
  String get diagStop => 'Stop';

  @override
  String get diagAgoJustNow => 'adesso';

  @override
  String diagAgoMinutes(Object m) {
    return '$m min fa';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h ore fa';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d giorni fa';
  }

  @override
  String get zakatCalculatorTitle => 'Calcolatore della Zakat';

  @override
  String get zakatCurrency => 'Valuta';

  @override
  String get zakatTodayPricesGram => 'Prezzi di oggi (al grammo)';

  @override
  String get zakatRefresh => 'Aggiorna';

  @override
  String get zakatEditManually => 'Modifica manualmente';

  @override
  String get zakatCouldNotLoadPrices =>
      'Impossibile caricare i prezzi (offline). Tocca ✏️ per inserire il prezzo al grammo.';

  @override
  String get zakatGold24 => 'Oro 24 carati';

  @override
  String get zakatGold21 => 'Oro 21 carati';

  @override
  String get zakatGold18 => 'Oro 18 carati';

  @override
  String get zakatSilver => 'Argento';

  @override
  String get zakatGram => 'g';

  @override
  String get zakatUsingManualPrices => '✏️ Utilizzo dei tuoi prezzi manuali';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'Prezzo globale × tasso di cambio — aggiornato $date';
  }

  @override
  String get zakatPriceOld => ' (vecchio)';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatGoldNisab => 'Oro (85 g)';

  @override
  String get zakatSilverNisab => 'Argento (595 g)';

  @override
  String get zakatNisabExplanation =>
      'Usa il nisab indicato dalla tua autorità religiosa di fiducia. Il nisab d\'argento ha un valore inferiore e copre più persone.';

  @override
  String get zakatYourWealth => 'I tuoi beni';

  @override
  String get zakatCashSavings => 'Contanti, risparmi e conti bancari';

  @override
  String get zakatSharesInvestments => 'Azioni, investimenti e fondi';

  @override
  String get zakatTradeGoods => 'Merci commerciali (valore di mercato)';

  @override
  String get zakatMoneyOwedToYou => 'Crediti da riscuotere (sicuri)';

  @override
  String get zakatDebtsDue => 'Debiti a breve termine da pagare (dedotti)';

  @override
  String get zakatJewelleryNote =>
      'Gli studiosi divergono sulla Zakat per i gioielli personali; lascia vuoti i campi se segui l\'opinione di esenzione.';

  @override
  String get zakatTotalZakatableWealth => 'Totale dei beni soggetti a Zakat';

  @override
  String get zakatEnterPriceForNisab =>
      'Inserisci il prezzo dell\'oro/argento per calcolare il nisab';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'Nisab: $amount $cur';
  }

  @override
  String get zakatDue25 => 'Zakat dovuta (2,5%)';

  @override
  String get zakatHawlCondition =>
      'A condizione che sia trascorso un anno lunare completo (Hawl).';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'Sotto la soglia del nisab (mancano $amount $cur) — nessuna Zakat dovuta ora.';
  }

  @override
  String get zakatCopyResult => 'Copia risultato';

  @override
  String get zakatResultCopied => 'Risultato copiato';

  @override
  String get zakatYearlyReminder => 'Promemoria annuale Zakat';

  @override
  String get zakatReminderExplanation =>
      'Scegli la data in cui hai raggiunto il nisab. Ti ricorderemo una settimana prima e il giorno esatto ogni anno lunare.';

  @override
  String get zakatSetDate => 'Imposta data';

  @override
  String zakatNextDue(Object date) {
    return 'Prossima scadenza: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'Nota: guida generale. Per casi particolari (azioni societarie, immobili commerciali...), consulta uno studioso.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'Prezzi locali manuali ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'Il prezzo locale dell\'orefice può differire da quello mondiale. Inserisci il prezzo al grammo o lascia vuoto.';

  @override
  String get zakatGold24PerGram => 'Oro 24k al grammo';

  @override
  String get zakatSilverPerGram => 'Argento al grammo';

  @override
  String get zakatPickHawlHelp => 'Data in cui hai raggiunto il nisab';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'Zakat — Boshra\nTotale beni imponibili: $total $cur\nNisab ($nisabType): $nisabVal $cur\nZakat dovuta (2,5%): $due $cur';
  }

  @override
  String get trackerTitle => 'Monitoraggio preghiere';

  @override
  String get trackerTimeNotStarted =>
      'L\'orario di questa preghiera non è ancora iniziato 🌙';

  @override
  String get trackerLearningHabits => '🧠 Analisi delle tue abitudini';

  @override
  String get trackerLearningDesc =>
      'Registra le tue preghiere per almeno 5 giorni e ti suggeriremo miglioramenti su misura (analisi solo sul dispositivo).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 Il Fajr ti sfugge: $missed degli ultimi $days giorni';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'Il promemoria per dormire presto è attivo alle $time ogni sera 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'Perdere il Fajr è spesso dovuto al dormire tardi. Vuoi un promemoria serale per dormire presto?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'Attiva ($time)';
  }

  @override
  String get trackerNotNow => 'Non ora';

  @override
  String get trackerChangeTime => 'Modifica orario';

  @override
  String get trackerTurnOff => 'Disattiva';

  @override
  String get trackerPickAnotherTime => 'Scegli un altro orario';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer viene spesso pregata verso la fine del suo tempo';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'Il promemoria per $prayer ora arriverà prima (a metà finestra invece che alla fine).';
  }

  @override
  String get trackerGreatConsistency => '✨ Ottima costanza';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 Preghiera meno frequente: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'Nessuna preghiera viene persa ripetutamente. Continua così!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'Mancata $missed volte negli ultimi $days giorni. Il promemoria gentile ti aiuterà.';
  }

  @override
  String get trackerTurnOffNudge => 'Disattiva promemoria gentile';

  @override
  String get trackerTurnOnNudge => 'Attiva promemoria gentile';

  @override
  String get trackerStopLearning => 'Interrompi analisi abitudini';

  @override
  String get trackerStartLearning => 'Analizza le mie abitudini';

  @override
  String get trackerStartStreakToday => 'Inizia la tua serie oggi';

  @override
  String trackerStreakDays(Object count) {
    return 'Serie di $count giorni, tutte e cinque le preghiere';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'Miglior serie: $best — questa settimana: $pct%';
  }

  @override
  String get trackerToday => 'Oggi';

  @override
  String get trackerYesterday => 'Ieri';

  @override
  String get trackerYourGarden => 'Il tuo giardino 🌳';

  @override
  String get trackerGardenDesc =>
      'Ogni preghiera ha un albero che cresce ogni giorno di costanza';

  @override
  String get trackerDayUnit => 'g';

  @override
  String get trackerTodayPrayers => 'Preghiere di oggi';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'Preghiere del $date';
  }

  @override
  String get trackerPrayedMark => 'Pregata ✓';

  @override
  String get trackerNotMarked => 'Non registrata';

  @override
  String get trackerThisWeek => 'Questa settimana';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'Totale registrato: $count preghiere';
  }

  @override
  String get gardenTitle => 'Il mio giardino';

  @override
  String get gardenHomeCardTitle => 'Il tuo giardino di preghiere 🌳';

  @override
  String get gardenEnterFull => 'Entra nel tuo giardino completo 🌿';

  @override
  String get gardenTooEarlySeed => 'Troppo presto… il seme attende 🌱';

  @override
  String get gardenChooseMonth => 'Scegli il mese';

  @override
  String get gardenOf => 'Giardino di';

  @override
  String get gardenHijriSuffix => 'H';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count giorni perfetti';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'Miglior serie $count';
  }

  @override
  String get gardenBlessedForest => 'Una foresta benedetta';

  @override
  String gardenWeekNumber(Object num) {
    return 'Settimana $num';
  }

  @override
  String get gardenMsgFlourishing =>
      'Masha Allah! Un giardino rigoglioso 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'Un bel giardino — continua così e diventerà una foresta 🌿';

  @override
  String get gardenMsgWaterToday =>
      'Ogni preghiera innaffia un albero. Inizia oggi 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'Il giardino ti aspetta… la prima preghiera pianta il primo albero 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'Pregata ✓ alle $time';
  }

  @override
  String get plantStatusPrayed => 'Pregata ✓';

  @override
  String get plantStatusPending =>
      'L\'orario è giunto — non ancora registrata 💧';

  @override
  String get plantStatusMissed =>
      'Non registrata — l\'albero ha bisogno d\'acqua';

  @override
  String get plantStatusUpcoming => 'Non è ancora l\'ora 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'Un albero da frutto! $streak giorni consecutivi per $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$streak giorni di fila per $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'Giorno $streak della tua serie per $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'Ogni preghiera fa crescere l\'albero — la costanza è la sua acqua 💧';

  @override
  String get plantUndo => 'Annulla';

  @override
  String get plantWaterAction => 'Ho pregato — innaffia l\'albero 💧';

  @override
  String get plantStageSeed => 'Seme';

  @override
  String get plantStageSprout => 'Germoglio';

  @override
  String get plantStageSapling => 'Arbusto';

  @override
  String get plantStageYoungTree => 'Alberello';

  @override
  String get plantStageTree => 'Albero';

  @override
  String get plantStageFruitTree => 'Albero da frutto';

  @override
  String get treeCherryBlossom => 'Ciliegio in fiore';

  @override
  String get treeDatePalm => 'Palma da dattero';

  @override
  String get treeOrangeTree => 'Arancio';

  @override
  String get treePomegranate => 'Melograno';

  @override
  String get treeCypress => 'Cipresso';

  @override
  String get weeklySummaryTitle => 'Riepilogo settimanale';

  @override
  String get weeklyShareAsImage => 'Condividi come immagine';

  @override
  String get weeklyNoPrayersLogged =>
      'Nessuna preghiera registrata questa settimana. Inizia dal tuo giardino nella Home 🌱';

  @override
  String get weeklyShareYourTree => 'Condividi il tuo albero settimanale';

  @override
  String get weeklyNotificationHint =>
      'Ogni venerdì sera dopo l\'Isha riceverai una notifica con il tuo riepilogo settimanale.';

  @override
  String get weeklyImageError => 'Impossibile creare l\'immagine, riprova';

  @override
  String get weeklyCardTitle => 'Il mio riepilogo settimanale';

  @override
  String get weeklyCardTreeSubtitle =>
      'Il mio albero delle preghiere questa settimana 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct% delle mie preghiere eseguite puntualmente';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'Preghiera più costante: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'Meno costante: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 Serie di $count giorni, tutte le preghiere';
  }

  @override
  String get weeklyCardAppBranding => 'Boshra — Adhan, Azkar & Corano';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'Hai pregato $total su $max';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'la più costante: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'e la meno costante: $prayer';
  }

  @override
  String get amLabel => 'AM';

  @override
  String get pmLabel => 'PM';

  @override
  String get exactAlarmPermissionTitle => 'Sveglie esatte';

  @override
  String get exactAlarmPermissionDesc =>
      'Garantisce che l\'Adhan si attivi al secondo esatto anche quando lo schermo è bloccato o a riposo';

  @override
  String get storagePermissionTitle => 'Memoria del dispositivo';

  @override
  String get storagePermissionDesc =>
      'Per salvare le recitazioni del Corano scaricate per l\'ascolto offline';

  @override
  String get notificationsPermissionFullDesc =>
      'Per inviare puntualmente gli avvisi dell\'Adhan, promemoria prima della preghiera e Azkar quotidiani';

  @override
  String get noCommercialTrackingDesc =>
      'Boshra è al 100% priva di pubblicità, tracker commerciali o monetizzazione; offerta come carità continua (Sadaqah Jariyah).';

  @override
  String get quranRecitationsFeatureDesc =>
      'Recitazioni toccanti di celebri recitatori con Tafsir e download offline';

  @override
  String get islamicRadiosFeatureTitle => 'Radio islamiche';

  @override
  String get islamicRadiosFeatureDesc =>
      'Streaming live di oltre 165 stazioni radio coraniche e islamiche 24/7';

  @override
  String get prayerTimesFeatureDesc =>
      'Orari di preghiera accurati con 9 voci di Muadhin, avvisi pre-preghiera e banner di arresto';

  @override
  String get smartTasbeehFeatureTitle => 'Tasbeeh intelligente';

  @override
  String get smartTasbeehFeatureDesc =>
      'Contatore interattivo di Tasbeeh con feedback aptico e salvataggio dei conteggi';

  @override
  String get visitWebsite => 'Visita il nostro sito web';

  @override
  String get visitWebsiteDesc =>
      'Esplora le funzionalità, scarica recitazioni e altro';

  @override
  String get viewMoreOnWebsite => 'Scopri di più sul nostro sito web';

  @override
  String get pressBackAgainToExit => 'Premi di nuovo indietro per uscire';

  @override
  String get quickZakat => 'Zakat';

  @override
  String get quickMemorise => 'Memorizza';

  @override
  String get quickGratitude => 'Gratitudine';

  @override
  String get quickTheMoon => 'La Luna';

  @override
  String get discoverTitle => 'Scopri';

  @override
  String get prophetsCampaignsTitle => 'Campagne del Profeta ﷺ';

  @override
  String get todaysFunTitle => 'Sfide di oggi';

  @override
  String get guessCompanionTitle => 'Indovina il Compagno';

  @override
  String get todaysQuestionReady => 'Domanda di oggi';

  @override
  String missedQuestionsCount(String count) {
    return '$count perse';
  }

  @override
  String get doneCheck => 'Fatto ✓';

  @override
  String get nameOfTheDayTitle => 'Nome del giorno';

  @override
  String get fridayChestTitle => 'Scrigno del venerdì';

  @override
  String get readyToOpen => 'Pronto da aprire!';

  @override
  String get closedStatus => 'Chiuso';

  @override
  String get myQuranMarksTitle => 'I miei segnalibri';

  @override
  String get viewAll => 'Vedi tutto';

  @override
  String get prayerModeIqamaTitle => 'Modalità preghiera e Iqama';

  @override
  String get prayerModeIqamaSub =>
      'Silenzioso automatico dopo l’Adhan + avviso Iqama';

  @override
  String get vibrationLightAlertsTitle => 'Avvisi con vibrazione e luce';

  @override
  String get vibrationLightAlertsSub =>
      'Facoltativo — per chi preferisce non affidarsi al suono';

  @override
  String get willAdhanRingTitle => 'L’Adhan suonerà?';

  @override
  String get willAdhanRingSub =>
      'Controllo completo di tutto ciò che può bloccare l’Adhan con soluzioni rapide';

  @override
  String get smartTasbihTitle => 'Tasbih intelligente';

  @override
  String get smartTasbihSub =>
      'Grani tattili • dhikr dopo la preghiera • obiettivo e statistiche';

  @override
  String get zakatCalcTitle => 'Calcolatore Zakat';

  @override
  String get zakatCalcSub =>
      'Con prezzi aggiornati di oro e argento nella tua valuta + promemoria';

  @override
  String get prayerTrackerTitle => 'Monitoraggio preghiere';

  @override
  String get prayerTrackerSub =>
      'Registra le tue preghiere e fai crescere i tuoi alberi';

  @override
  String get myGardenTitle => 'Il mio giardino';

  @override
  String get myGardenSub =>
      'Un giardino mensile islamico — un albero per ogni preghiera';

  @override
  String get weeklySummarySub =>
      'Le tue preghiere questa settimana e il tuo albero da condividere';

  @override
  String get shukranLillahTitle => 'Shukran Lillah';

  @override
  String get shukranLillahSub =>
      'Una domanda ogni sera: quale benedizione hai notato oggi?';

  @override
  String get letterToMyselfTitle => 'Una lettera a me stesso';

  @override
  String get letterToMyselfSub =>
      'Sigillata fino a una data islamica scelta da te';

  @override
  String get hijriDayStoryTitle => 'Storia del giorno islamico';

  @override
  String get hijriDayStorySub =>
      'Un evento storico o un insegnamento per ogni giorno';

  @override
  String get campaignsBetaTitle => 'Campagne del Profeta ﷺ';

  @override
  String get campaignsBetaSub =>
      'Scene animate sulla mappa — a partire da Badr';

  @override
  String get hijrahRoadBetaTitle => 'Sulla via dell’Egira (beta)';

  @override
  String get hijrahRoadBetaSub =>
      'Simulazione interattiva: cammina verso la grotta di Thawr';

  @override
  String get theMoonTitle => 'La Luna';

  @override
  String get theMoonSub => 'Fase lunare e notte di osservazione della falce';

  @override
  String get qiblaShadowTitle => 'Ombra della Qibla';

  @override
  String get qiblaShadowSub =>
      'Il giorno in cui il sole è esattamente sopra la Kaaba';

  @override
  String get ongoingCharityTitle => 'Carità continua (Sadaqa Jariya)';

  @override
  String get ongoingCharitySub => 'Condividi l’app con il tuo codice invito';

  @override
  String get seasonThemeTitle => 'Atmosfera del mese';

  @override
  String get seasonThemeSub =>
      'In Rajab: cielo lunare, scheda verso il Ramadan e colori calmi.';

  @override
  String get openRajabJourney => 'Apri il percorso di Rajab';

  @override
  String get replayRajabIntro => 'Rivedi la scena della falce di Rajab';

  @override
  String get livingThemeTitle => 'Tema vivo';

  @override
  String get livingThemeSub =>
      'Alba, sorgere, mezzogiorno, tramonto… sole e luna reali nella tua città.';

  @override
  String get azkarSearchHint => 'Cerca Azkar (es. viaggio, pioggia)...';

  @override
  String get azkarNoResults => 'Nessun risultato trovato';

  @override
  String get azkarEmptyCategory => 'Nessun Dhikr trovato in questa categoria.';

  @override
  String get storageAppData => 'Dati dell’app';

  @override
  String get storageBoshraLimit => 'Limite di archiviazione Boshra';

  @override
  String get radioLiveBadge => 'In diretta';

  @override
  String get tafsirUnavailableNow =>
      'Spiacenti, il Tafsir non è disponibile al momento.';

  @override
  String get privacyStatusActive => 'Attivo';

  @override
  String get privacyStatusOff => 'Disattivato';

  @override
  String get privacyHeroTitle => 'La tua privacy è la nostra responsabilità';

  @override
  String get privacyHeroBody =>
      'Boshra è 100% gratuito per amore di Allah, senza pubblicità né tracciamento. Tutto resta sul tuo dispositivo, tranne la Posta di Boshra facoltativa se la attivi.';

  @override
  String get privacyBadgeNoAccount => 'Nessun account';

  @override
  String get privacyBadgeLocalDefault => 'Locale di default';

  @override
  String get privacyBadgeZeroAds => 'Zero pubblicità';

  @override
  String get termsOfficialDoc => 'Termini ufficiali di utilizzo';

  @override
  String get termsUpdatedDec2026 => 'Boshra • Aggiornato: dicembre 2026';

  @override
  String get termsKeyPrinciples => 'Riepilogo dei principi chiave:';

  @override
  String get termsPillFree => '100% gratuito';

  @override
  String get termsPillNoAds => 'Zero pubblicità';

  @override
  String get termsPillPrivacy => 'Privacy completa';

  @override
  String get termsPillVerified => 'Contenuto verificato';

  @override
  String get termsPillPost => 'Posta di Boshra facoltativa';

  @override
  String get termsPillVoice => 'Ricerca vocale facoltativa';

  @override
  String get termsPostRulesSub => 'Regole d’uso e contenuti sicuri';

  @override
  String get termsPostAutoModeration =>
      'Le lettere sono filtrate automaticamente per bloccare linguaggio offensivo, dati personali, link e nomi. I destinatari possono segnalare ogni lettera per la rimozione immediata.';

  @override
  String get tafsirCachedOffline => 'Salvato offline';

  @override
  String get tafsirTypeExegesis => 'Tafsir';

  @override
  String get tafsirTypeTranslation => 'Traduzione del significato';

  @override
  String tafsirSourceLabel(String source) {
    return 'Fonte: $source';
  }

  @override
  String get tafsirLoadError =>
      'Impossibile caricare il Tafsir. Controlla la connessione e riprova.';

  @override
  String get tafsirRetry => 'Riprova';

  @override
  String get qiblaUnsupportedTitle => 'Sensore bussola non disponibile';

  @override
  String get qiblaUnsupportedDesc =>
      'Il dispositivo non supporta il magnetometro. Puoi comunque orientarti verso la Qibla usando l’angolo esatto dal nord geografico.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° dal Nord geografico';
  }

  @override
  String get qiblaUsingCachedLocation => 'Uso dell’ultima posizione salvata';

  @override
  String get radioSleepTitle => 'Timer di spegnimento';

  @override
  String get radioSleepSubtitle =>
      'La radio si ferma automaticamente dopo il tempo scelto';

  @override
  String get radioSleepFade => 'Dissolvenza graduale';

  @override
  String get radioSleepFadeSub =>
      'Il volume si abbassa dolcemente prima di fermarsi';

  @override
  String get radioSleepCancel => 'Annulla timer';

  @override
  String get radioSleepAdd15 => '+15 min';

  @override
  String radioSleepLeft(String time) {
    return 'Si ferma tra $time';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count min';
  }

  @override
  String get radioSleepOneHour => '1 ora';

  @override
  String get radioSleepTwoHours => '2 ore';

  @override
  String radioSleepHours(String count) {
    return '$count ore';
  }

  @override
  String get radioAdhanPause => 'Metti in pausa durante l’Adhan';

  @override
  String get radioAdhanPauseSub => 'Si mette in pausa e riprende dopo l’Adhan';

  @override
  String get radioAdhanPaused => 'In pausa per l’Adhan';

  @override
  String get radioLiveStream => 'Diretta streaming';

  @override
  String get radioStationsTitle => 'Stazioni';

  @override
  String get radioSearchHint => 'Cerca un recitatore o una stazione…';

  @override
  String get radioFilterAll => 'Tutte';

  @override
  String get radioFilterFavorites => 'Preferite';

  @override
  String get radioFilterRecent => 'Recenti';

  @override
  String get radioNoResults => 'Nessun risultato';

  @override
  String get radioNoFavorites =>
      'Tocca ♥ per aggiungere una stazione ai preferiti';

  @override
  String get radioNoRecent => 'Non hai ancora ascoltato alcuna stazione';

  @override
  String get radioAddFavorite => 'Aggiungi ai preferiti';

  @override
  String get radioRemoveFavorite => 'Rimuovi dai preferiti';

  @override
  String get radioRiwayaLabel => 'Lettura';

  @override
  String get radioReconnecting => 'Riconnessione…';

  @override
  String get radioPlaybackFailed =>
      'Impossibile riprodurre questa stazione ora';

  @override
  String get radioContinueListening => 'Continua ad ascoltare';

  @override
  String get radioTapToPlay => 'Tocca per riprodurre';

  @override
  String get radioKindQuran => 'Corano';

  @override
  String get radioKindTafsir => 'Tafsir';

  @override
  String get radioKindLectures => 'Sira e lezioni';

  @override
  String get radioKindHadith => 'Hadith e fiqh';

  @override
  String get radioKindDhikr => 'Dhikr e ruqyah';

  @override
  String get radioKindTranslation => 'Traduzioni';

  @override
  String get radioKindNasheed => 'Nasheed';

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
  String get homeRamadanLetterChip => '✉️ Lettera al Ramadan';

  @override
  String get homeAtYourAgeChip => '🎂 Alla tua età';

  @override
  String get homeDuaJarChip => '🫙 Barattolo delle du‘a';

  @override
  String get homeDailyBlessingsChip => '🌴 Benedizioni del giorno';

  @override
  String get khatmaAcceptedTitle => 'Che Allah accetti la tua khatma 🎉';

  @override
  String get khatmaStartTitle => 'Inizia la tua khatma';

  @override
  String get khatmaStartSub =>
      'Un wird quotidiano adatto al tuo tempo, con monitoraggio dei progressi.';

  @override
  String get khatmaTodayWirdTitle => 'Wird del Corano di oggi';

  @override
  String khatmaStartsOn(String date) {
    return 'Inizia il $date';
  }

  @override
  String get khatmaTodayDone => 'Wird di oggi completato ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count pagine rimanenti';
  }

  @override
  String get khatmaContinueBtn => 'Leggi';

  @override
  String marksViewAllCount(String count) {
    return 'Vedi tutti i segnalibri ($count)';
  }

  @override
  String get marksEmptyTitle => 'Salva i tuoi versetti preferiti';

  @override
  String get marksEmptyDesc =>
      'Tocca qualsiasi versetto durante la lettura per aggiungere un segnalibro, un’evidenziazione o una nota.';

  @override
  String get ayahLabel => 'Versetto';

  @override
  String get unknownLabel => 'Sconosciuto';

  @override
  String get termsQuestionsPrompt => 'Hai domande su questi termini?';

  @override
  String get emailAction => 'Email';

  @override
  String get sadaqaTitle => 'Carità continua';

  @override
  String get sadaqaNarratedMuslim => 'Riportato da Muslim';

  @override
  String get sadaqaYourInviteCode => 'Il tuo codice di invito';

  @override
  String get sadaqaCodeCopied => 'Codice copiato';

  @override
  String get sadaqaShareApp => 'Condividi l’app';

  @override
  String get sadaqaShareWhatsApp => 'Condividi su WhatsApp';

  @override
  String get sadaqaFirstSharePrompt => 'Fai la tua prima condivisione 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'Hai condiviso $count volta/e — che Allah lo accetti';
  }

  @override
  String get sadaqaFriendCodePrompt => 'Hai il codice di invito di un amico?';

  @override
  String get sadaqaInvalidCode => 'Codice non valido (es. BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'Questo è il tuo stesso codice';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'Invito $code registrato — che Allah lo ricompensi';
  }

  @override
  String get gratitudeTitle => 'Grazie ad Allah';

  @override
  String get gratitudePrompt => 'Quale benedizione hai notato oggi? 🤍';

  @override
  String get gratitudeHint =>
      'es. una tazza di tè in tranquillità, una chiamata di mia madre…';

  @override
  String get gratitudeSavedLabel => 'Salvato ✓ — Alhamdulillah';

  @override
  String get gratitudeNightlyTitle => 'Una domanda ogni sera';

  @override
  String get gratitudeNightlySub =>
      'Una notifica tranquilla un’ora dopo Isha (saltata se hai già scritto oggi)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'Scheda di gratitudine — $month $year H';
  }

  @override
  String get gratitudeMonthEmpty =>
      'Nessuna benedizione scritta questo mese. La prima riga di stasera avvia la scheda 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count benedizioni questo mese — a fine mese la tua scheda è pronta da condividere.';
  }

  @override
  String get gratitudeShareCard => 'Condividi la scheda del mese';

  @override
  String get gratitudeHistoryTitle => 'Le tue benedizioni';

  @override
  String get gratitudeDeviceOnlyNote =>
      'Tutto ciò che scrivi resta solo sul tuo dispositivo.';

  @override
  String get gratitudeImageError => 'Impossibile creare l’immagine';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'Benedizioni di $month $year H';
  }

  @override
  String get gratitudeCardSubtitle => 'Alhamdulillah per ciò che ha donato 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'e altre $count…';
  }

  @override
  String get gratitudeCardFooter => 'App Boshra';

  @override
  String get treasureTitle => 'Forziere del tesoro';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ La mia raccolta ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'Il tuo forziere del venerdì è pronto!';

  @override
  String get treasureClosedTitle => 'Il forziere è chiuso';

  @override
  String get treasureReadySub =>
      'Una sorpresa dentro: una du‘a rara, un fatto o un breve racconto';

  @override
  String treasureNextInDays(String days) {
    return 'Prossimo forziere tra $days giorno/i';
  }

  @override
  String get treasureOpenBtn => 'Apri il forziere';

  @override
  String get treasureLocked => 'Bloccato';

  @override
  String get treasureKindDua => '🤲 Du‘a';

  @override
  String get treasureKindFact => '💡 Curiosità';

  @override
  String get treasureKindStory => '📖 Racconto';

  @override
  String get treasureRarityRare => 'Raro ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'Speciale ⭐⭐';

  @override
  String get treasureRarityCommon => 'Comune ⭐';

  @override
  String get treasureNewBanner => '🎉 Nuovo tesoro!';

  @override
  String get namesOfAllahTitle => 'I Nomi di Allah';

  @override
  String get namesTestYourself => 'Mettiti alla prova';

  @override
  String namesMemorizedProgress(String done, String total) {
    return 'Memorizzati $done su $total';
  }

  @override
  String get namesFilterMemorized => 'Memorizzati';

  @override
  String get namesFilterRemaining => 'Rimanenti';

  @override
  String get namesMemorizedCheck => 'Memorizzato ✓';

  @override
  String get namesMarkMemorized => 'L’ho memorizzato';

  @override
  String get namesLearnMore => 'Scopri di più';

  @override
  String namesPracticeScore(String score, String total) {
    return 'Il tuo punteggio: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'Quale Nome di Allah significa:';

  @override
  String get copiedToClipboard => 'Copiato';

  @override
  String get copy => 'Copia';

  @override
  String get save => 'Salva';

  @override
  String get back => 'Indietro';

  @override
  String get adhanChooseMuadhin => 'Scegli il muezzin';

  @override
  String get adhanMuadhinDesc =>
      'Il muezzin selezionato suonerà all’ora della preghiera.';

  @override
  String get defaultLabel => 'Predefinito';

  @override
  String get placeSearchHint => 'Cerca una città, un quartiere o un indirizzo…';

  @override
  String get placeLocateFailed =>
      'Impossibile trovare questo luogo, provane un altro';

  @override
  String placeNoResults(String query) {
    return 'Nessun risultato per «$query»';
  }

  @override
  String get mapCurrentLocFailed =>
      'Impossibile ottenere la tua posizione attuale';

  @override
  String get mapPrayerLocationLabel => 'Posizione per gli orari di preghiera';

  @override
  String get mapFindingName => 'Ricerca del nome…';

  @override
  String get mapPointOnMap => 'Punto sulla mappa';

  @override
  String get mapConfirmLocation => 'Conferma questa posizione';

  @override
  String get locHelpServiceOff =>
      'Il servizio di localizzazione (GPS) è disattivato';

  @override
  String get locHelpPermissionDenied =>
      'Il permesso di localizzazione non è concesso';

  @override
  String get locHelpMockLocation =>
      'Il telefono sta usando una posizione fittizia';

  @override
  String get locHelpTzMismatch =>
      'La posizione non corrisponde al fuso orario del dispositivo';

  @override
  String get locHelpInaccurate => 'Impossibile ottenere una posizione precisa';

  @override
  String get locHelpIntro =>
      'Prova questi passaggi in ordine (risolve ~95% dei casi):';

  @override
  String get locHelpStepCommon =>
      'Assicurati che la Posizione sia attiva nelle impostazioni rapide.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'Impostazioni → Posizione → attiva Precisione della posizione di Google.';

  @override
  String get locHelpStepAppPerm =>
      'Impostazioni → App → Boshra → Autorizzazioni → Posizione: Mentre in uso + Posizione precisa.';

  @override
  String get locHelpStepBattery =>
      'Impostazioni → Batteria → Boshra → consenti attività in background senza restrizioni.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'Impostazioni → Posizione → Servizi di localizzazione → Migliora precisione: attiva Wi-Fi e Bluetooth.';

  @override
  String get locHelpStepPowerSaving =>
      'Disattiva temporaneamente il risparmio energetico, tocca Riprova e attendi ~20 s vicino a una finestra.';

  @override
  String get locHelpStepMockOff =>
      'Se è attiva un’app di posizione fittizia nelle opzioni sviluppatore, disattivala.';

  @override
  String get locHelpStepHuawei =>
      'Attiva: Impostazioni → Posizione → Avanzate → Migliora precisione posizione.';

  @override
  String get locHelpOpenAccuracy => 'Apri impostazioni precisione posizione';

  @override
  String get locHelpOpenAppSettings => 'Impostazioni app (autorizzazioni)';

  @override
  String get locHelpChooseCity => 'Scegli città manualmente (100% affidabile)';

  @override
  String get ayahSajdaNote =>
      'Questo versetto è un luogo di prostrazione (sajdat al-tilawah).';

  @override
  String get ayahPlayFromHere => 'Riproduci da qui (segui la recitazione)';

  @override
  String get ayahMarkHighlightNote => 'Segnalibro · evidenziazione · nota';

  @override
  String get surahInfoFetchFailed =>
      'Spiacenti, impossibile recuperare le informazioni per questa sura.';

  @override
  String get surahInfoServerError =>
      'Si è verificato un errore durante la connessione al server.';

  @override
  String get storageOf3Gb => 'su 3 GB';

  @override
  String get prayerLocUpdatedPrecisely =>
      'Posizione aggiornata con precisione ✓';

  @override
  String get prayerLocManual => 'Scelta manualmente';

  @override
  String get prayerLocDefault => 'Posizione predefinita (non precisa)';

  @override
  String get prayerLocNetwork =>
      'Approssimativa (rete) — conferma la tua città';

  @override
  String get prayerLocCached => 'Ultima posizione salvata';

  @override
  String get prayerLocAutoGps => 'Automatica (GPS)';

  @override
  String get prayerAlertTypeTitle => 'Tipo di avviso per preghiera';

  @override
  String get prayerAlertTypeSub =>
      'Adhan completo / avviso breve / silenzioso — con anteprima';

  @override
  String get openAction => 'Apri';

  @override
  String get checkNowAction => 'Controlla ora';

  @override
  String get willAdhanWorkSub =>
      'Controlla autorizzazioni, batteria, posizione e ultima pianificazione';

  @override
  String get chooseYourCityAction => 'Scegli la tua città';

  @override
  String get updateMyLocationAction => 'Aggiorna la mia posizione';

  @override
  String get showOnMapAction => 'Mostra sulla mappa';

  @override
  String get changeCityAction => 'Cambia città';

  @override
  String get wrongLocationAction => 'Posizione errata?';

  @override
  String get fridayRemindersTitle => 'Promemoria del venerdì';

  @override
  String get fridayRemindersSub =>
      '5 avvisi: benedizioni sul Profeta ﷺ e Sura Al-Kahf (giovedì sera → Asr)';

  @override
  String get fridayRemindersTimes =>
      'Gio dopo Isha · prima del Fajr · alba · dopo Dhuhr · dopo Asr';

  @override
  String get aboutTitle => 'Informazioni su Boshra';

  @override
  String get aboutTagline =>
      'Il tuo compagno islamico quotidiano • 100% gratuito e senza pubblicità';

  @override
  String get aboutMissionTitle => 'La nostra missione';

  @override
  String get aboutMissionBody =>
      'Boshra è stato creato come il tuo rifugio spirituale sereno: orari di preghiera e Adhan precisi, lettura e riflessione sul Corano, giardino delle preghiere con l’uccellino Bushra, quiz sui Compagni e i 99 Nomi di Allah — tutto senza pubblicità né distrazioni.';

  @override
  String get aboutCoreFeatures => 'Funzionalità principali';

  @override
  String get aboutFeatQuranTitle => 'Sacro Corano e Tafsir';

  @override
  String get aboutFeatQuranSub =>
      'Scrittura othmanica, Tafsir semplice, indice delle sure e piani di khatma.';

  @override
  String get aboutFeatAudioTitle => 'Recitazioni audio e download offline';

  @override
  String get aboutFeatAudioSub =>
      'Recitazioni toccanti di grandi recitatori con download completo delle sure offline.';

  @override
  String get aboutFeatPrayerTitle => 'Orari di preghiera precisi e Adhan';

  @override
  String get aboutFeatPrayerSub =>
      'Calcolo preciso, 9 voci di muezzin, banner interattivo e avvisi prima della preghiera.';

  @override
  String get aboutFeatBirdTitle => 'L’uccellino compagno Bushra';

  @override
  String get aboutFeatBirdSub =>
      'Un compagno interattivo che condivide le tue preghiere, visita la moschea e porta hadith.';

  @override
  String get aboutFeatGardenTitle => 'Giardino delle preghiere e serie';

  @override
  String get aboutFeatGardenSub =>
      'Un giardino spirituale con un albero per ogni preghiera che fiorisce con la tua costanza.';

  @override
  String get aboutFeatQuizTitle => 'Quiz sui Compagni (365 giorni)';

  @override
  String get aboutFeatQuizSub =>
      'Una domanda quotidiana dalla Sira con livelli di difficoltà, punti e medaglie.';

  @override
  String get aboutFeatNamesTitle => 'I 99 Nomi di Allah';

  @override
  String get aboutFeatNamesSub =>
      'Scopri i significati, le spiegazioni e le riflessioni sui 99 Nomi Divini.';

  @override
  String get aboutFeatChestTitle => 'Forziere del venerdì e tesori settimanali';

  @override
  String get aboutFeatChestSub =>
      'Doni settimanali del venerdì, Sunnah profetiche e promemoria spirituali.';

  @override
  String get aboutFeatTasbihTitle => 'Tasbih intelligente e Azkar';

  @override
  String get aboutFeatTasbihSub =>
      'Azkar del mattino e della sera, Fortezza del Musulmano e tasbih digitale aptico.';

  @override
  String get aboutFeatQiblaTitle => 'Bussola precisa della Qibla';

  @override
  String get aboutFeatQiblaSub =>
      'Bussola in tempo reale che punta con precisione verso la Sacra Kaaba.';

  @override
  String get aboutFeatRadioTitle => '165+ radio islamiche in diretta';

  @override
  String get aboutFeatRadioSub =>
      'Streaming 24/7 di stazioni internazionali del Corano, Tafsir e trasmissioni islamiche.';

  @override
  String get aboutFeatBattlesTitle => 'Simulatori interattivi delle battaglie';

  @override
  String get aboutFeatBattlesSub =>
      'Visualizzazione animata e racconto storico delle grandi battaglie islamiche.';

  @override
  String get aboutFeatThemeTitle => 'Tema cielo vivente';

  @override
  String get aboutFeatThemeSub =>
      'Sfumature dinamiche che si armonizzano con alba, tramonto e cielo della tua città.';

  @override
  String get aboutConnectSection => 'Condividi e contatta';

  @override
  String get aboutRateTitle => 'Valuta Boshra su Google Play';

  @override
  String get aboutRateSub =>
      'La tua recensione a 5 stelle aiuta altri musulmani a scoprire Boshra';

  @override
  String get aboutShareTitle => 'Condividi Boshra con i tuoi cari';

  @override
  String get aboutShareSub =>
      'Condividi la ricompensa facendo conoscere l’app a familiari e amici';

  @override
  String get aboutShareMessage =>
      'Boshra: il tuo compagno islamico quotidiano con Corano, Adhan e Azkar — 100% gratuito e senza pubblicità:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'Supporto WhatsApp';

  @override
  String get aboutWhatsappSub =>
      'Suggerisci nuove funzioni o invia il tuo feedback';

  @override
  String get aboutEmailTitle => 'Scrivi allo sviluppatore';

  @override
  String get aboutLicensesTitle => 'Licenze open source';

  @override
  String get aboutLicensesSub => 'Librerie open source utilizzate in Boshra';

  @override
  String get aboutLegalese =>
      'Boshra è un waqf gratuito per Allah • Dedicato alla Umma';

  @override
  String get aboutDevelopedBy => 'Sviluppato da';

  @override
  String get aboutDeveloperName => 'Ing. Mahmoud Ashraf';

  @override
  String get aboutDedicationBadge => 'Sadaqah Jariyah • In caro ricordo';

  @override
  String get aboutDedicationPerson =>
      'Per favore prega per la misericordia e il perdono della defunta:\nBoshra Mohamed';

  @override
  String get aboutDedicationDua =>
      '«Che Allah le conceda la Sua vasta misericordia e il Suo perdono, illumini la sua dimora e l’ammetta nel Paradiso più alto (Al-Firdaws) senza giudizio.»';

  @override
  String get aboutClosingDua =>
      '«O Allah, rendi quest’opera puramente per il Tuo Nobile Volto e una carità continua per me, i miei genitori e tutti coloro che contribuiscono a diffonderla.»';

  @override
  String aboutVersionLine(String build, String version) {
    return 'Versione $version (Build $build)';
  }

  @override
  String get aboutFooterLove => 'Realizzato con devozione per la Umma 🤍';

  @override
  String get privacyPermsSectionTitle =>
      'Autorizzazioni e motivo del loro utilizzo';

  @override
  String get privacyPermsSectionSub =>
      'Richiediamo solo le autorizzazioni essenziali per le funzioni religiose:';

  @override
  String get privacyPermLocationTitle => 'Accesso alla posizione (Opzionale)';

  @override
  String get privacyPermLocationReason =>
      'Opzionale — usato per orari di preghiera precisi, Qibla (localmente) e moschee vicine. Puoi negarlo e scegliere la città manualmente in qualsiasi momento.';

  @override
  String get privacyPermLocationStatus => 'Opzionale • Città manuale';

  @override
  String get privacyPermNotifTitle => 'Permesso notifiche';

  @override
  String get privacyPermNotifReason =>
      'Per riprodurre l’Adhan, avvisi pre-preghiera, Azkar quotidiani e notifiche della Posta di Boshra se attivata.';

  @override
  String get privacyPermNotifStatus => 'Avvisi Adhan';

  @override
  String get privacyPermAlarmTitle => 'Permesso sveglie esatte';

  @override
  String get privacyPermAlarmReason =>
      'Necessario su Android per attivare l’Adhan al secondo esatto, anche in standby.';

  @override
  String get privacyPermAlarmStatus => 'Orario esatto';

  @override
  String get privacyPermStorageTitle => 'Accesso all’archiviazione';

  @override
  String get privacyPermStorageReason =>
      'Per salvare le recitazioni del Corano scaricate per l’ascolto offline.';

  @override
  String get privacyPermStorageStatus => 'Audio offline';

  @override
  String get privacyPermMicTitle => 'Microfono e ricerca vocale';

  @override
  String get privacyPermMicReason =>
      'Opzionale, solo per la ricerca vocale nei versetti del Corano. La tua voce non viene mai registrata né salvata.';

  @override
  String get privacyPermMicStatus => 'Opzionale • Solo ricerca';

  @override
  String get privacyPermBatteryTitle => 'Esclusione risparmio batteria';

  @override
  String get privacyPermBatteryReason =>
      'Impedisce ad Android di ritardare o bloccare le sveglie dell’Adhan in background.';

  @override
  String get privacyPermBatteryStatus => 'Attivo in background';

  @override
  String get privacyGuaranteesTitle => 'Garanzie su dati e privacy';

  @override
  String get privacyGuaranteesSub =>
      'Principi su cui non scendiamo mai a compromessi:';

  @override
  String get privacyGuarLocalTitle => 'I tuoi dati restano sul tuo dispositivo';

  @override
  String get privacyGuarLocalDesc =>
      'Le tue preghiere, il giardino, i punti del quiz, i piani di khatma e il tasbih restano solo sul dispositivo, tranne la Posta di Boshra opzionale.';

  @override
  String get privacyGuarNoAdsTitle => '100% non commerciale e senza pubblicità';

  @override
  String get privacyGuarNoAdsDesc =>
      'Nessuna rete pubblicitaria, nessun tracker commerciale e nessuna monetizzazione. Un puro waqf per Allah.';

  @override
  String get privacyGuarRadioTitle => 'Streaming pubblici e autorizzati';

  @override
  String get privacyGuarRadioDesc =>
      'Le radio islamiche e l’audio del Corano provengono da fonti pubbliche e affidabili senza pubblicità.';

  @override
  String get privacyGuarExternalTitle => 'Servizi esterni e GPS rispetto a IP';

  @override
  String get privacyGuarExternalDesc =>
      'Boshra non memorizza la tua posizione su alcun server. Le coordinate vengono inviate solo ad AlAdhan, Open-Meteo o Google Maps/OpenStreetMap quando usi tali funzioni.';

  @override
  String get privacyZeroServerTitle =>
      'Nessun contatto col server prima del consenso';

  @override
  String get privacyZeroServerDesc =>
      'Firebase e i token di notifica non vengono mai inizializzati né inviati senza il tuo consenso esplicito alla Posta di Boshra.';

  @override
  String get privacyManageTitle => 'Gestisci autorizzazioni';

  @override
  String get privacyOpenAppPermsTitle => 'Apri impostazioni autorizzazioni app';

  @override
  String get privacyOpenAppPermsSub =>
      'Modifica posizione, microfono, archiviazione e notifiche nelle impostazioni di sistema';

  @override
  String get privacySystemNotifTitle => 'Impostazioni notifiche di sistema';

  @override
  String get privacySystemNotifSub =>
      'Configura canali di notifica, suoni Adhan e banner su schermata di blocco';

  @override
  String get privacyReadTermsTitle => 'Leggi i termini e condizioni completi';

  @override
  String get privacyReadTermsSub =>
      'Linee guida ufficiali d’uso e termini sui contenuti religiosi';

  @override
  String get privacyFooterNote =>
      'Tuteliamo la tua privacy e sicurezza come la nostra. Che Allah accetti le nostre buone azioni.';

  @override
  String get tasbihTitle => 'Tasbih intelligente';

  @override
  String tasbihGoalReached(String goal) {
    return 'Masha Allah! Obiettivo giornaliero di $goal raggiunto 🎯';
  }

  @override
  String get tasbihNewBadge => 'Nuovo distintivo';

  @override
  String get tasbihYourGift => 'Il tuo dono';

  @override
  String get tasbihMayAllahAccept => 'Che Allah lo accetti 🤍';

  @override
  String get tasbihSeqComplete =>
      'Serie completata — che Allah la accetti.\nPer arrivare a 100: «La ilaha illallah wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay’in qadir»';

  @override
  String get tasbihNextLabel => 'Successivo';

  @override
  String get tasbihRestartTitle => 'Ricominciare il conteggio da zero?';

  @override
  String get tasbihRestartBody =>
      'Il tuo totale complessivo rimane nelle statistiche.';

  @override
  String get tasbihRestartAction => 'Ricomincia';

  @override
  String get tasbihSeqFixedToast =>
      'La dimensione del giro è fissa nella serie dopo la preghiera';

  @override
  String get tasbihEyesFreeToast => 'Modalità senza guardare — tocca ovunque';

  @override
  String get tasbihEyesFreeTip => 'Modalità senza guardare';

  @override
  String get tasbihStatsTip => 'Statistiche';

  @override
  String get tasbihSugFriday =>
      'È venerdì — invia molte benedizioni sul Profeta ﷺ';

  @override
  String get tasbihSugMorning => 'Mattino: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugEvening => 'Sera: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugNight => 'Chiudi la giornata con l’istighfar';

  @override
  String get tasbihSugTahlil => 'Il miglior dhikr: La ilaha illallah';

  @override
  String get tasbihEndSetTip => 'Termina la serie';

  @override
  String tasbihGoalRaised(String goal) {
    return 'Obiettivo giornaliero aumentato a $goal 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count giri completati';
  }

  @override
  String get tasbihUndoTip => 'Annulla un grano';

  @override
  String tasbihRoundPill(String count) {
    return 'Giro: $count';
  }

  @override
  String get tasbihOpenCount => 'Conteggio libero';

  @override
  String get tasbihResetTip => 'Azzera';

  @override
  String get tasbihGestureHint =>
      'Tocca ovunque · o scorri verso l’alto come un grano';

  @override
  String get tasbihExitTip => 'Esci';

  @override
  String get tasbihTodayWord => 'oggi';

  @override
  String get tasbihMyOwnDhikr => 'Il mio dhikr';

  @override
  String get tasbihTypeDhikrHint => 'Scrivi il tuo dhikr o du‘a';

  @override
  String get addAction => 'Aggiungi';

  @override
  String get tasbihCustomCountTitle => 'Conteggio personalizzato';

  @override
  String get tasbihCustomCountHint => 'es. 700';

  @override
  String get doneAction => 'Fatto';

  @override
  String get tasbihChooseDhikr => 'Scegli il tuo dhikr';

  @override
  String get tasbihAfterPrayerSet => 'Serie dopo la preghiera';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'Oggi $today · Totale $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'Eliminare questo dhikr?';

  @override
  String get tasbihRoundSizeTitle => 'Dimensione del giro';

  @override
  String get tasbihOpenInfinity => 'Libero ∞';

  @override
  String get tasbihCustomLabel => 'Personalizzato';

  @override
  String get tasbihSettingsTitle => 'Impostazioni tasbih';

  @override
  String get tasbihHapticsLabel => 'Vibrazione ad ogni grano';

  @override
  String get tasbihHapticOff => 'Spento';

  @override
  String get tasbihHapticSoft => 'Leggera';

  @override
  String get tasbihHapticStrong => 'Forte';

  @override
  String get tasbihClickSound => 'Suono clic leggero';

  @override
  String get tasbihDailyGoalLabel => 'Obiettivo giornaliero';

  @override
  String get tasbihBeadMaterialLabel =>
      'Materiale dei grani — sbloccato con obiettivi e distintivi';

  @override
  String get tasbihNewTag => 'Nuovo';

  @override
  String get tasbihBadgeEarned => 'Complimenti — distintivo ottenuto ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'Premi di questo distintivo';

  @override
  String get tasbihUseItAction => 'Usa';

  @override
  String get tasbihStatsTitle => 'Statistiche tasbih';

  @override
  String get tasbihLast7Days => 'Ultimi 7 giorni';

  @override
  String get tasbihLast12Weeks => 'Ultime 12 settimane';

  @override
  String get tasbihByDhikr => 'Per dhikr';

  @override
  String get tasbihYourBadges => 'I tuoi distintivi';

  @override
  String get tasbihAllTimeTitle => 'Il tuo tasbih totale';

  @override
  String get tasbihTitlePrefix => 'Titolo';

  @override
  String get tasbihAllMilestonesPassed =>
      'Hai superato ogni traguardo — che Allah ti benedica 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$left per raggiungere $target';
  }

  @override
  String get tasbihThisWeek => 'Questa settimana';

  @override
  String get tasbihDayStreak => 'Giorni di fila';

  @override
  String get tasbihBestStreak => 'Miglior serie';

  @override
  String get tasbihRoundsLabel => 'Giri fatti';

  @override
  String get tasbihBestDay => 'Giorno migliore';

  @override
  String get tasbihGoalsReached => 'Obiettivi raggiunti';

  @override
  String get tasbihSalawatLabel => 'Salawat';

  @override
  String get tasbihBadgesLabel => 'Distintivi';

  @override
  String get tasbihLessLabel => 'Meno';

  @override
  String get tasbihMoreLabel => 'Più';

  @override
  String get tasbihEmptyStats =>
      'Conta il tuo primo tasbih e ogni dhikr apparirà qui 🌱';

  @override
  String get tasbihOtherAdhkar => 'Altri adhkar';

  @override
  String get tasbihNextReward => 'Il tuo prossimo premio';

  @override
  String get tasbihLeftWord => 'Mancano';

  @override
  String get tasbihShareCardTitle => 'Il mio tasbih su Boshra';

  @override
  String get tasbihShareTodaySub => 'tasbih oggi';

  @override
  String get deleteAction => 'Elimina';

  @override
  String get settingsLabel => 'Impostazioni';

  @override
  String get todayLabel => 'Oggi';

  @override
  String get shareAchievementTip => 'Condividi';

  @override
  String get loadingEllipsis => 'Caricamento…';

  @override
  String get stopAction => 'Ferma';

  @override
  String get readerFollowAlongTip => 'Segui la recitazione';

  @override
  String get readerRepeatTip => 'Ripeti';

  @override
  String get readerRepeatEachAyah => 'Ripeti ogni versetto';

  @override
  String get readerRepeatEachSub => 'Ottimo per memorizzare e ripassare.';

  @override
  String get readerRepeatOff => 'No';

  @override
  String get readerRepeatEndless => 'Continuo ∞';

  @override
  String get readerLoopSurah => 'Ripeti la sura';

  @override
  String get readerAutoNextSurah =>
      'Passa automaticamente alla sura successiva';

  @override
  String get readerSleepChip => 'Timer';

  @override
  String get readerEndOfSurah => 'Fine della sura';

  @override
  String get readerAtEndOfSurah => 'Alla fine della sura';

  @override
  String get readerBgLabel => 'Sfondo';

  @override
  String get readerThemeAuto => 'Auto';

  @override
  String get readerThemePaper => 'Carta calda';

  @override
  String get readerThemeWarmNight => 'Notte calda';

  @override
  String get readerThemeBlack => 'Nero';

  @override
  String get readerThemeSky => 'Segui il cielo';

  @override
  String get readerThemeSkyHint =>
      'Passa automaticamente a uno sfondo notturno caldo dal Maghrib al Fajr in base alla tua posizione.';

  @override
  String get readerFontLabel => 'Carattere';

  @override
  String get readerFontSizeLabel => 'Dimensione testo';

  @override
  String get readerLineSpacingLabel => 'Interlinea';

  @override
  String get readerTajweedTitle => 'Colori Tajweed';

  @override
  String get readerTajweedSub =>
      'I colori provengono da un testo Tajweed verificato.';

  @override
  String get readerTajweedMissingTitle => 'Dati Tajweed non installati';

  @override
  String get readerTajweedMissingBody =>
      'I dati Tajweed non sono ancora inclusi per preservare l’accuratezza.';

  @override
  String get readerAutoScrollTitle => 'Scorrimento automatico';

  @override
  String get readerFocusModeTitle => 'Modalità concentrazione';

  @override
  String get readerFocusModeSub =>
      'Nasconde le barre superiore e inferiore. Tocca l’icona dell’occhio per tornare.';

  @override
  String get okAction => 'OK';

  @override
  String get marksScreenTitle => 'I miei segnalibri';

  @override
  String get marksNewCollection => 'Nuova raccolta';

  @override
  String get marksCollectionNameHint => 'Nome';

  @override
  String get marksCollectionLabel => 'Raccolta';

  @override
  String get marksHighlightColorLabel => 'Colore evidenziazione';

  @override
  String get marksNoteOptionalLabel => 'Nota (opzionale)';

  @override
  String get marksDeleteCollectionTitle => 'Eliminare la raccolta?';

  @override
  String get marksDeleteCollectionBody =>
      'I suoi segnalibri verranno spostati in «Segnalibri».';

  @override
  String get marksEmptyScreenHint =>
      'Nessun segnalibro ancora.\nTocca qualsiasi versetto durante la lettura e scegli «Segnalibro · evidenziazione · nota».';

  @override
  String get editAction => 'Modifica';

  @override
  String get marksListenAndFollow => 'Ascolta e segui';

  @override
  String get moodAyahTitle => 'Versetto per il tuo stato';

  @override
  String get moodHowDoYouFeel => 'Come ti senti adesso?';

  @override
  String get moodChooseSub =>
      'Scegli e ti mostreremo versetti adatti al momento.';

  @override
  String get moodWriteGratitude => 'Scrivi la gratitudine di oggi';

  @override
  String get moodShuffle => 'Mescola';

  @override
  String get moodAudioError => 'Impossibile riprodurre l’audio';

  @override
  String get readingStatsTitle => 'Le mie statistiche';

  @override
  String get readingStatsTodayTime => 'Oggi';

  @override
  String get readingStatsAyahsRead => 'Versetti letti/ascoltati';

  @override
  String get readingStatsCalendar => 'Calendario di lettura';

  @override
  String readingStatsYourYear(String year) {
    return 'Il tuo $year con il Corano';
  }

  @override
  String get readingStatsShareSummary => 'Condividi il riepilogo';

  @override
  String get readingStatsShareFailed => 'Condivisione non riuscita';

  @override
  String readingStatsMyYear(String year) {
    return 'Il mio $year con il Corano';
  }

  @override
  String get readingStatsWithQuran => 'con il Corano';

  @override
  String get readingStatsAyahsWord => 'versetti';

  @override
  String get readingStatsActiveDays => 'giorni attivi';

  @override
  String get readingStatsMostVisited => 'Sura più letta';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'Khatma completate: $count';
  }

  @override
  String get khatmaPlanTitle => 'Piano di khatma';

  @override
  String get khatmaSetupHeadline => 'Inizia una khatma adatta al tuo ritmo';

  @override
  String get khatmaSetupSub =>
      'Distribuiamo le 604 pagine del Mushaf sui giorni e seguiamo i tuoi progressi.';

  @override
  String get khatmaPreset30Days => 'Khatma in 30 giorni';

  @override
  String get khatmaPresetRamadan => 'Khatma del Ramadan';

  @override
  String get khatmaPreset3Months => 'Khatma in 3 mesi';

  @override
  String get khatmaPresetCustom => 'Durata personalizzata';

  @override
  String khatmaDaysCount(String days) {
    return '$days giorni';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'Il tuo wird quotidiano ≈ $pages pagine';
  }

  @override
  String get khatmaStartDate => 'Data di inizio';

  @override
  String get khatmaStartFromLast => 'Inizia da dove mi ero fermato';

  @override
  String get khatmaStartFromLastSub => 'Altrimenti si inizia dall’inizio.';

  @override
  String get khatmaRemindAfterFajr => 'Ricordamelo dopo il Fajr';

  @override
  String get khatmaAfterFajrBy => 'Dopo il Fajr di';

  @override
  String get khatmaStartBtn => 'Avvia khatma';

  @override
  String khatmaAheadBy(String pages) {
    return 'In anticipo di $pages pagine';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'In ritardo di $pages pagine';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'Giorno $day di $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target pagine';
  }

  @override
  String get khatmaTodayWirdShort => 'Wird di oggi';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'Hai saltato $behind pagine. Leggine $remaining oggi o distribuiscile ($perDay pagine al giorno).';
  }

  @override
  String get khatmaRespawnPlan => 'Ricalcola il piano';

  @override
  String get khatmaOverdueNotice =>
      'Il periodo è terminato con pagine rimaste. Continuare con un piano di 7 giorni?';

  @override
  String get yesAction => 'Sì';

  @override
  String get khatmasWord => 'Khatma';

  @override
  String get khatmaLast10NightsTitle => 'Promemoria ultime 10 notti di Ramadan';

  @override
  String get khatmaLast10NightsSub =>
      'Notifica ogni sera dopo Isha evidenziando le notti dispari.';

  @override
  String get khatmaFinishedBtn => 'Ho finito';

  @override
  String get khatmaDeletePlan => 'Elimina piano';

  @override
  String get khatmaDeletePlanBody =>
      'I tuoi progressi in questo piano verranno rimossi.';

  @override
  String get khatmaDuaText =>
      'O Allah, abbi misericordia di me attraverso il Corano e rendilo guida, luce e misericordia per me.';

  @override
  String get khatmaStartNewBtn => 'Inizia una nuova khatma';

  @override
  String get quranSajdaToast =>
      '۩ Luogo di prostrazione — è raccomandato prostrarsi ascoltandolo.';

  @override
  String get quranCloseSurahTip => 'Chiudi sura';

  @override
  String get quranSearchTip => 'Cerca nel Corano';

  @override
  String get quranSurahsListTip => 'Elenco delle sure';

  @override
  String get quranShowBarsTip => 'Mostra barre';

  @override
  String get quranSearchBarPlaceholder =>
      'Cerca per parola, versetto, tema o voce…';

  @override
  String get quranCardKhatmaSub => 'Un wird quotidiano su misura';

  @override
  String get quranCardMarksSub => 'Segnalibri, evidenziazioni e note';

  @override
  String get quranCardMoodSub => 'Versetti adatti a come ti senti';

  @override
  String get quranCardStatsSub => 'Il tuo anno con il Corano';

  @override
  String get recitationBgEnabled =>
      'Riproduzione in background attiva, ora puoi bloccare lo schermo';

  @override
  String get recitationCurrentAyah => 'Versetto attuale';

  @override
  String get recitationSelectReciter => 'Seleziona recitatore';

  @override
  String get searchRecitationFailed => 'Impossibile riprodurre la recitazione';

  @override
  String get searchPickSecondCompare =>
      'Scegli un secondo versetto e tocca «Confronta»';

  @override
  String get searchFilterResults => 'Filtra risultati';

  @override
  String get searchSurahLabel => 'Sura';

  @override
  String get searchAllSurahs => 'Tutte le sure';

  @override
  String get searchJuzLabel => 'Juz';

  @override
  String get searchAllJuz => 'Tutti i juz';

  @override
  String get searchMakki => 'Meccana';

  @override
  String get searchMadani => 'Medinese';

  @override
  String get clearAction => 'Cancella';

  @override
  String get applyAction => 'Applica';

  @override
  String get searchBoxHint => 'Cerca: parola, versetto, sura, tema…';

  @override
  String get searchVoiceTip => 'Ricerca vocale';

  @override
  String get searchFilterTip => 'Filtra';

  @override
  String get searchPreparingIndex => 'Preparazione dell’indice del Corano…';

  @override
  String get searchModeAnywhere => 'Ovunque';

  @override
  String get searchModeStartsWith => 'Inizia con';

  @override
  String get searchModeEndsWith => 'Finisce con';

  @override
  String get searchScopeWholeQuran => 'Tutto il Corano';

  @override
  String get searchScopeSharedByMe => 'Condivisi da me';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'Confronto con $surah $ayah — scegli un altro versetto';
  }

  @override
  String get searchNoMarksYet => 'Nessun segnalibro ancora';

  @override
  String get searchNoSharedYet => 'Non hai ancora condiviso alcun versetto';

  @override
  String get searchScopeEmptySub => 'Appariranno qui e potrai cercarci dentro.';

  @override
  String searchVoiceClosest(String query) {
    return 'Versetti più vicini a ciò che hai detto: «$query»';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'Intendevi: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'Per quando ti senti: $mood';
  }

  @override
  String get searchDirectResult => 'Risultato diretto';

  @override
  String get searchFromMarksNotes => 'Dai tuoi segnalibri e note';

  @override
  String searchPartialResults(String count) {
    return 'Nessun versetto ha tutte le parole — $count più vicini';
  }

  @override
  String searchResultsCount(String count) {
    return '$count risultati';
  }

  @override
  String get searchNoResultsSub =>
      'Prova una parola più breve, senza diacritici, o modifica i filtri.';

  @override
  String searchShowMore(String count) {
    return 'Mostra altro ($count)';
  }

  @override
  String get searchSurahWordsTip => 'Parole della sura';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count versetti selezionati';
  }

  @override
  String get searchRecentTitle => 'Ricerche recenti';

  @override
  String get searchTryTyping => 'Prova a scrivere…';

  @override
  String get searchByMoodTitle => 'In base a come ti senti';

  @override
  String get searchTopicsTitle => 'Argomenti';

  @override
  String get searchVoiceTileTitle => 'Ricordi parte di un versetto? Recitalo';

  @override
  String get searchVoiceTileSub => 'Ti suggeriamo i versetti più vicini';

  @override
  String get micConsentTitle => 'Ricerca vocale nel Corano';

  @override
  String get micConsentSub =>
      'Recita parte di un versetto che ricordi e trovalo subito';

  @override
  String get micPillNoRecord => 'Nessuna registrazione';

  @override
  String get micPillInstant => 'Istantanea';

  @override
  String get micPillOptional => '100% opzionale';

  @override
  String get micRow1Title => 'Voce in testo solo per la ricerca';

  @override
  String get micRow1Sub =>
      'Il microfono si attiva solo quando tocchi la ricerca vocale.';

  @override
  String get micRow2Title => 'La tua privacy è protetta';

  @override
  String get micRow2Sub =>
      'La tua voce non viene mai registrata, salvata né inviata ai server di Boshra.';

  @override
  String get micRow3Title => 'Sempre sotto il tuo controllo';

  @override
  String get micRow3Sub =>
      'Puoi revocare l’accesso al microfono in qualsiasi momento dalle impostazioni.';

  @override
  String get micPermDeniedBanner =>
      'L’accesso al microfono è stato negato. Attivalo nelle impostazioni dell’app.';

  @override
  String get micDeniedOnceNote =>
      'Permesso non concesso. Puoi riprovare o usare la ricerca testuale.';

  @override
  String get micAllowBtn => 'Consenti ricerca vocale';

  @override
  String get micOpenSettingsBtn => 'Apri impostazioni app';

  @override
  String get notNowAction => 'Non ora';

  @override
  String get voiceUnavailableErr =>
      'Il riconoscimento vocale non è disponibile o il microfono è stato negato.';

  @override
  String get voiceRecitePrompt => 'Recita il versetto che ricordi';

  @override
  String get voiceListening => 'In ascolto…';

  @override
  String get searchContextTip => 'Contesto';

  @override
  String get searchSimilarAyahsTip => 'Versetti simili';

  @override
  String get searchCompareAction => 'Confronta';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'Compare $occurrences volte in $ayahs versetti di $surahs sure';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'Meccana: $makki · Medinese: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count altre sure';
  }

  @override
  String get searchCompareTwoTitle => 'Confronta due versetti';

  @override
  String get searchCompareDiffHint =>
      'Le parole diverse sono evidenziate in rosso';

  @override
  String get searchSimilarSheetTitle => 'Versetti simili a questo';

  @override
  String get searchNoSimilarFound => 'Nessuna corrispondenza vicina trovata.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'Parole più ripetute in $surah';
  }

  @override
  String get searchTopWordsSub =>
      'Forme derivate raggruppate · tocca una parola per cercarla nella sura';

  @override
  String get hifzSystemBtn => 'Sistema di memorizzazione';

  @override
  String get hifzSettingsTitle => 'Impostazioni memorizzazione';

  @override
  String get hifzDailyTargets => 'Obiettivi giornalieri';

  @override
  String get hifzTimeLabel => 'Tempo';

  @override
  String hifzDailyNewLabel(String count) {
    return 'Nuova memorizzazione (senza obiettivo): $count versetti/giorno';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'Porzioni per sessione di ripasso: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'Intervallo massimo tra i ripassi: $days giorni';
  }

  @override
  String get hifzWhileLearning => 'Durante lo studio';

  @override
  String hifzRepeatListen(String count) {
    return 'Ripetizioni per versetto: $count';
  }

  @override
  String get hifzHintInReviews => 'Suggerimento nei ripassi';

  @override
  String get hifzHintInReviewsSub =>
      'Mostra le prime parole prima di recitare.';

  @override
  String get hifzRemindersSection => 'Promemoria e incoraggiamento';

  @override
  String get hifzDailyNewReminder => 'Promemoria quotidiano nuova porzione';

  @override
  String get hifzReviewReminder => 'Promemoria di ripasso';

  @override
  String get hifzStreakProtection => 'Protezione serie (se non hai praticato)';

  @override
  String get hifzComebackTitle => 'Messaggi «Ci manchi» dopo una pausa';

  @override
  String get hifzComebackSub =>
      'Un gentile promemoria dopo 2, 4, 7 e 14 giorni senza ripasso.';

  @override
  String get hifzReminderFootnote =>
      'Ogni promemoria include un hadith o versetto incoraggiante e si annulla appena completato.';

  @override
  String get hifzStatsTitle => 'Statistiche e traguardi';

  @override
  String get hifzAyahsMemorised => 'Versetti memorizzati';

  @override
  String get hifzStrengthLabel => 'Solidità';

  @override
  String get hifzReviewsDone => 'Ripassi fatti';

  @override
  String get hifzNewThisWeek => 'Nuovi questa settimana';

  @override
  String get hifzTotalTime => 'Tempo totale';

  @override
  String get hifzExamAverage => 'Media esami';

  @override
  String get hifzLast30Days => 'Ultimi 30 giorni';

  @override
  String get hifzLegendNew => 'Nuovo';

  @override
  String get hifzLegendReview => 'Ripasso';

  @override
  String get hifzExamsSection => 'Esami';

  @override
  String get hifzExamOral => 'Orale';

  @override
  String get hifzExamQuiz => 'Quiz';

  @override
  String get hifzAchievementsSection => 'Traguardi';

  @override
  String get hifzSearchSurahHint => 'Cerca una sura…';

  @override
  String get hifzNewAchievementTitle => 'Nuovo traguardo!';

  @override
  String get alhamdulillahAction => 'Alhamdulillah';

  @override
  String get hifzToReviewLabel => 'da ripassare';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'Oggi: $newAyahs nuovi · $reviews ripassi';
  }

  @override
  String get hifzBeginJourney =>
      'Inizia il tuo percorso con una prima porzione 🌱';

  @override
  String get hifzReviewNowPrompt => 'Ripassa ora prima che sfugga';

  @override
  String get hifzReviewsDoneMsg => 'Ripassi completati — barakallahu fik 🌟';

  @override
  String get hifzStartReview => 'Inizia ripasso';

  @override
  String get hifzLearnNewBtn => 'Impara nuovo';

  @override
  String get hifzYourGoalSection => 'Il tuo obiettivo';

  @override
  String get hifzSetGoalTitle => 'Imposta un obiettivo di memorizzazione';

  @override
  String get hifzSetGoalSub =>
      'Scegli cosa e entro quando: calcoliamo la quota giornaliera e te la ricordiamo.';

  @override
  String get hifzToolsSection => 'Strumenti';

  @override
  String get hifzQuizTitle => 'Quiz';

  @override
  String get hifzQuizSub => 'Mettiti alla prova';

  @override
  String get hifzOralSub => 'Per insegnante o genitore';

  @override
  String get hifzMyMapTitle => 'La mia memorizzazione';

  @override
  String get hifzMyMapSub => 'Sure e juz';

  @override
  String get hifzLast14Days => 'Ultimi 14 giorni';

  @override
  String get hifzWeakestPortions => 'Le tue porzioni più deboli';

  @override
  String get hifzReviewThem => 'Ripassale';

  @override
  String get hifzGoalComplete => 'Obiettivo completato — alhamdulillah 🎉';

  @override
  String get hifzGoalOverdue =>
      'Scadenza superata — modifica o proroga l\'obiettivo';

  @override
  String hifzGoalAhead(String amount) {
    return 'In linea — avanti di $amount';
  }

  @override
  String hifzGoalBehind(String amount) {
    return 'Indietro di $amount — aumenta un po\' il ritmo';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days giorni di studio rimasti';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'al tuo ritmo $date';
  }

  @override
  String get hifzRestDayToday => 'Oggi giorno di riposo 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'Oggi: $perDay · fatti $done';
  }

  @override
  String get hifzEditGoal => 'Modifica obiettivo';

  @override
  String get hifzGoalScreenTitle => 'Obiettivo di memorizzazione';

  @override
  String get hifzWhatToMemorise => 'Cosa vuoi memorizzare?';

  @override
  String get hifzRangeAmma => 'Juz Amma';

  @override
  String get hifzRangeJuz2930 => 'Juz 29 e 30';

  @override
  String get hifzRangeWholeQuran => 'Tutto il Corano';

  @override
  String get hifzRangeJuzRange => 'Intervallo di juz';

  @override
  String get hifzRangeSurahRange => 'Intervallo di sure';

  @override
  String get hifzFromJuz => 'Dal juz';

  @override
  String get hifzToJuz => 'Al juz';

  @override
  String get hifzStartFromEnd => 'Inizia dalla fine dell\'intervallo';

  @override
  String get hifzStartFromEndSub =>
      'Percorso comune per principianti: da An-Nas ad An-Naba (prima le sure brevi).';

  @override
  String get hifzTimeframeSection => 'Le tue tempistiche';

  @override
  String get hifzPickDateMode => 'Scelgo una data';

  @override
  String get hifzPickPaceMode => 'Scelgo il ritmo giornaliero';

  @override
  String get hifzFinishByLabel => 'Voglio finire entro';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'Il mio ritmo: $amount al giorno';
  }

  @override
  String get hifzRestDaysLabel =>
      'Giorni di riposo (nessuna nuova memorizzazione)';

  @override
  String get hifzDaySat => 'Sab';

  @override
  String get hifzDaySun => 'Dom';

  @override
  String get hifzDayMon => 'Lun';

  @override
  String get hifzDayTue => 'Mar';

  @override
  String get hifzDayWed => 'Mer';

  @override
  String get hifzDayThu => 'Gio';

  @override
  String get hifzDayFri => 'Ven';

  @override
  String get hifzYourPlanSection => 'Il tuo piano';

  @override
  String get hifzAlreadyMemorisedRange =>
      'Hai già memorizzato tutto questo intervallo 🎉 Scegline un altro.';

  @override
  String get hifzPlanTotalLabel => 'Totale';

  @override
  String get hifzPlanDoneLabel => 'fatto';

  @override
  String get hifzPlanRemainingLabel => 'Rimanente';

  @override
  String get hifzPlanNewEachDay => 'Nuovo ogni giorno';

  @override
  String get hifzPageUnit => 'pagina';

  @override
  String get hifzPlanFinishLabel => 'Fine';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days giorni di studio';
  }

  @override
  String get hifzDailyTimeLabel => 'Tempo giornaliero';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes min (stima)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ Ritmo impegnativo — consigliamo meno di 12 versetti al giorno. Valuta un periodo più lungo.';

  @override
  String get hifzSetGoalBtn => 'Imposta obiettivo';

  @override
  String get hifzUpdateGoalBtn => 'Aggiorna obiettivo';

  @override
  String get hifzGoalSavedSnack =>
      'Obiettivo salvato — te lo ricorderemo ogni giorno 💚';

  @override
  String get hifzRemoveGoalBtn => 'Rimuovi obiettivo';

  @override
  String get hifzAlsoSection => 'Inoltre';

  @override
  String get hifzCurrentGoalLabel => 'Il tuo obiettivo attuale';

  @override
  String get hifzCompleteTag => 'Completato 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return 'Avanti di $amount';
  }

  @override
  String hifzBehindByShort(String amount) {
    return 'Indietro di $amount';
  }

  @override
  String get hifzAddWhatIKnow => 'Aggiungi ciò che so';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz juz completi  ·  $surahs sure complete';
  }

  @override
  String get hifzJuzPlural => 'Juz';

  @override
  String get hifzSurahsPlural => 'Sure';

  @override
  String get hifzTapSurahHint => 'Tocca una sura';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total versetti memorizzati';
  }

  @override
  String get hifzNothingInSurahYet => 'Nulla di memorizzato in questa sura.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'Versetti $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'prossimo';

  @override
  String get hifzNowLabel => 'ora';

  @override
  String get hifzReviewAction => 'Ripassa';

  @override
  String get hifzRemovePortionTitle => 'Rimuovere dai memorizzati?';

  @override
  String get hifzRemovePortionBody =>
      'Questa porzione uscirà dal sistema di ripasso.';

  @override
  String get hifzImportTitle => 'Aggiungi ciò che sai già';

  @override
  String get hifzImportSub =>
      'Lo dividiamo in porzioni e distribuiamo i primi ripassi nei giorni successivi per non accumularli.';

  @override
  String hifzJuzNum(String num) {
    return 'Juz $num';
  }

  @override
  String get hifzFromPrefix => 'Da';

  @override
  String get hifzToPrefix => 'A';

  @override
  String get hifzHowWellKnow => 'Quanto bene la conosci?';

  @override
  String get hifzLevelWeak => 'Debole';

  @override
  String get hifzLevelMedium => 'Medio';

  @override
  String get hifzLevelStrong => 'Forte';

  @override
  String get hifzAlreadyAddedRange =>
      'Questo intervallo era già stato aggiunto.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count porzioni aggiunte ai tuoi ripassi 💚';
  }

  @override
  String get hifzReviewTitle => 'Ripasso';

  @override
  String get hifzAudioPlayError => 'Impossibile riprodurre l\'audio';

  @override
  String get hifzAudioConnError =>
      'Impossibile riprodurre l\'audio — controlla la connessione';

  @override
  String get hifzNothingToReview => 'Niente da ripassare oggi 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'La tua memorizzazione è al sicuro. Impara qualcosa di nuovo o fai un esame.';

  @override
  String get hifzPracticeAgain => 'Ripeti pratica';

  @override
  String get hifzReciteThenShow =>
      'Recita l\'intera porzione a memoria, poi tocca «Mostra»';

  @override
  String get hifzHintLabel => 'Suggerimento';

  @override
  String get hifzShowBtn => 'Mostra';

  @override
  String get hifzRepeatedNext => 'Ripetuto — avanti';

  @override
  String get hifzHowWellRecalled => 'Quanto bene l\'hai ricordato?';

  @override
  String get hifzGradeForgot => 'Dimenticato';

  @override
  String get hifzGradeHard => 'Difficile';

  @override
  String get hifzGradeGood => 'Bene';

  @override
  String get hifzGradeEasy => 'Facile';

  @override
  String get hifzSolidLabel => 'Solide';

  @override
  String get hifzSessionTime => 'Durata';

  @override
  String hifzLeftKeepGoing(String count) {
    return '$count rimasti — continua';
  }

  @override
  String get hifzLearnTitle => 'Nuova memorizzazione';

  @override
  String get hifzLearnIntro =>
      'Ti guidiamo passo dopo passo: ascolta, leggi e poi ripeti con sempre meno indizi.';

  @override
  String get hifzSuggestedToday => 'Consigliato per oggi';

  @override
  String get hifzGoalShortLabel => 'obiettivo';

  @override
  String get hifzDayUnit => 'giorno';

  @override
  String get hifzFromAyah => 'Dal versetto';

  @override
  String get hifzToAyah => 'Al versetto';

  @override
  String get hifzLongPortionWarn =>
      'È lungo — fino a 15 versetti è più facile da padroneggiare.';

  @override
  String get hifzOverlapWarn =>
      'Parte di questo intervallo è già memorizzata. Scegline un altro.';

  @override
  String get hifzStartMemorising => 'Inizia a memorizzare';

  @override
  String get hifzStep1Listen => '1) Ascolta';

  @override
  String hifzStep1Hint(String times) {
    return 'Ascolta attentamente seguendo il testo. Si ripete $times volte.';
  }

  @override
  String get hifzStep2Read => '2) Leggi ad alta voce';

  @override
  String get hifzStep2Hint =>
      'Leggi il versetto ad alta voce 3 volte, toccando «L\'ho letto» ogni volta.';

  @override
  String hifzStep3Recall(String level) {
    return '3) Ripetizione — livello $level di 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'Completamente nascosto. Recitalo a memoria, poi controlla.';

  @override
  String get hifzStep3PartialHidden =>
      'Alcune parole sono nascoste. Completa il versetto a memoria, poi controlla.';

  @override
  String get hifzStep4Chain => '4) Collega i versetti';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'Recita dal versetto $from al $to di seguito a memoria, poi controlla.';
  }

  @override
  String get hifzKnowItTestMe => 'La so — mettimi alla prova';

  @override
  String get hifzPlayBtn => 'Riproduci';

  @override
  String get hifzIListenedNext => 'Ascoltato — avanti';

  @override
  String get hifzSkipAudio => 'Salta audio';

  @override
  String hifzIReadItCount(String count) {
    return 'L\'ho letto ($count/3)';
  }

  @override
  String get hifzGreatNext => 'Ottimo — avanti';

  @override
  String get hifzCheckBtn => 'Controlla';

  @override
  String get hifzTryAgainBtn => 'Riprova';

  @override
  String get hifzGotItBtn => 'Preso';

  @override
  String get hifzOverlapSaveErr =>
      'Impossibile salvare: si sovrappone a ciò che è già memorizzato.';

  @override
  String get hifzMemorisedDoneTitle => 'Masha’Allah! L\'hai memorizzato';

  @override
  String get hifzSrsReminderInfo =>
      'Te lo ricorderemo domani, poi dopo 3 giorni, una settimana… finché non sarà saldo, in sha Allah.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'Oggi: $todayNew · progresso obiettivo $pct';
  }

  @override
  String get hifzLearnNextPortion => 'Impara la porzione successiva';

  @override
  String get hifzExamTitle => 'Esame';

  @override
  String get hifzScopeMine => 'I miei acquisiti';

  @override
  String get hifzScopeWeakest => 'I più deboli';

  @override
  String get hifzExamTooLittle =>
      'Troppo poco materiale. Memorizza di più o scegli una sura/juz.';

  @override
  String get hifzExamPrepError =>
      'Impossibile preparare domande per questo intervallo.';

  @override
  String get hifzExamTestHeading => 'Metti alla prova la tua memorizzazione';

  @override
  String get hifzOralExaminerTab => 'Orale (esaminatore)';

  @override
  String get hifzOralDesc =>
      'Per insegnante o genitore: lo studente recita, l\'esaminatore segue e valuta su 100.';

  @override
  String get hifzQuizDesc =>
      'Domande varie con opzioni volutamente simili per rivelare la vera memorizzazione.';

  @override
  String get hifzScopeSection => 'Ambito';

  @override
  String get hifzNumPrompts => 'Numero di brani';

  @override
  String get hifzNumQuestions => 'Numero di domande';

  @override
  String get hifzOralAyahsPrompt => 'Versetti da recitare dopo ogni spunto';

  @override
  String get hifzQuestionTypes => 'Tipi di domande';

  @override
  String get hifzTimedLabel => 'A tempo (30 s per domanda)';

  @override
  String get hifzStartExamBtn => 'Inizia esame';

  @override
  String get hifzRecentExams => 'Esami recenti';

  @override
  String get hifzPlayAgain => 'Riascolta';

  @override
  String get hifzCorrectFeedback => 'Corretto! ✓';

  @override
  String get hifzTimeUpFeedback => 'Tempo scaduto ⏱';

  @override
  String get hifzRightAnswerLabel => 'Risposta corretta:';

  @override
  String get hifzSeeResultBtn => 'Vedi risultato';

  @override
  String get hifzNextBtn => 'Avanti';

  @override
  String get hifzReadToStudent => 'Leggi questo versetto allo studente:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'Chiedi allo studente di continuare dal versetto $from al $to a memoria.';
  }

  @override
  String get hifzShowAnswerExaminer => 'Mostra la risposta all\'esaminatore';

  @override
  String get hifzScoreStudent => 'Valuta la recitazione dello studente:';

  @override
  String get hifzOralFlawless => 'Impeccabile';

  @override
  String get hifzOralHesitant => 'Esitante';

  @override
  String get hifzOralMistakes => 'Errori';

  @override
  String get hifzOralFailed => 'Fallito';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score su $total punti';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score corrette su $total';
  }

  @override
  String get hifzResultExcellent => 'Masha’Allah, memorizzazione solida 🌟';

  @override
  String get hifzResultGood => 'Bene — ripassa i punti deboli per fissarli.';

  @override
  String get hifzResultNeedsWork =>
      'Va bene così — questo esame mostra cosa rinforzare. Tornerà presto.';

  @override
  String get hifzYourAverage => 'La tua media';

  @override
  String hifzYourMistakesCount(String count) {
    return 'I tuoi errori ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'Le porzioni sbagliate sono state aggiunte automaticamente al ripasso di oggi.';

  @override
  String get hifzSpotsToRevise => 'Punti da ripassare';

  @override
  String get hifzNewExamBtn => 'Nuovo esame';

  @override
  String hifzReviewNowCount(String count) {
    return 'Ripassa ora ($count)';
  }

  @override
  String get sahabaTitle => 'Indovina il Compagno';

  @override
  String get sahabaDiffEasy => 'Facile';

  @override
  String get sahabaDiffMedium => 'Medio';

  @override
  String get sahabaDiffHard => 'Difficile';

  @override
  String sahabaTodayDate(String date) {
    return 'Oggi • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'Ieri • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return '2 giorni fa • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days giorni fa • $date';
  }

  @override
  String get sahabaGreetMorning => 'Buongiorno';

  @override
  String get sahabaGreetAfternoon => 'Buon pomeriggio';

  @override
  String get sahabaGreetEvening => 'Buonasera';

  @override
  String get sahabaJourneyBeginsTitle => 'Il tuo percorso inizia ora';

  @override
  String get sahabaJourneyBeginsBody =>
      'Rispondi alla domanda di oggi per vincere la tua prima medaglia.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'La tua serie di $days giorni ti aspetta';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'Rispondi prima di mezzanotte per mantenerla e ottenere +5 punti bonus.';

  @override
  String get sahabaTodayReadyBody =>
      'La domanda di oggi è pronta. Pochi minuti fanno la differenza.';

  @override
  String get sahabaChestReadyTitle => 'Il tuo forziere è pronto!';

  @override
  String get sahabaChestReadyBody =>
      'Missioni giornaliere complete. Apri il forziere nell\'Arena per aiuti gratis.';

  @override
  String get sahabaAlmostRankTitle => 'Quasi un nuovo grado';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'Solo $pts punti per raggiungere «$rank».';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'Hai $count domande perse';
  }

  @override
  String get sahabaMissedCountBody =>
      'Ogni risposta corretta, anche vecchia, sblocca una nuova medaglia.';

  @override
  String get sahabaOutstandingTitle => 'Eccellente';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'La tua precisione è del $pct% finora. Continua così!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'Ben fatto oggi';

  @override
  String get sahabaWellDoneTodayBody =>
      'Ogni domanda ti avvicina alle storie dei Compagni. A domani, insha’Allah.';

  @override
  String get sahabaSeerahRanks => 'Gradi della Sira';

  @override
  String get sahabaSeerahRanksSub =>
      'Ogni risposta corretta ti avvicina al grado successivo';

  @override
  String get sahabaYourRankUpper => 'IL TUO GRADO';

  @override
  String get sahabaPointsUnit => 'punti';

  @override
  String get sahabaPtsShort => 'pt';

  @override
  String get sahabaHighestRankReached => '👑 Hai raggiunto il grado più alto';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$pts pt per $rank';
  }

  @override
  String get sahabaStatAnswered => 'Risposte';

  @override
  String get sahabaStatAccuracy => 'Precisione';

  @override
  String get sahabaStatMedals => 'Medaglie';

  @override
  String get sahabaArenaTitle => 'Arena delle Sfide';

  @override
  String get sahabaArenaDefaultSub =>
      'Sfida dei 10 • Sopravvivenza • missioni e premi';

  @override
  String get sahabaArenaChestSub => '🎁 Il tuo forziere è pronto! Aprilo ora';

  @override
  String get sahabaArenaDailyWaiting => 'La tua Sfida dei 10 ti aspetta';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'Completa la Sfida dei 10 • $left rimasti';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'Il tuo record sopravvivenza: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 Domanda del giorno';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts pt';
  }

  @override
  String get sahabaWellDone => 'Ben fatto!';

  @override
  String get sahabaNotThisTime => 'Non questa volta';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'Risposta: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'Lo sapevi?';

  @override
  String get sahabaNiceTry =>
      'Bel tentativo! Ogni giorno è una nuova occasione 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'Domanda persa ($count rimaste)';
  }

  @override
  String get sahabaFinishedAll =>
      '🎉 Hai completato tutto ciò che è disponibile';

  @override
  String get sahabaNewQuestionIn => 'Nuova domanda tra ';

  @override
  String get sahabaAcedToday => 'Hai superato la sfida di oggi!';

  @override
  String get sahabaAttemptDone => 'Tentativo di oggi terminato';

  @override
  String get sahabaKeepStreakTomorrow =>
      'Torna domani per mantenere la serie 🔥';

  @override
  String get sahabaTomorrowNewChance =>
      'Domani è una nuova occasione, insha’Allah';

  @override
  String get sahabaTomorrowQuestionIn => 'Domanda di domani tra ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'Rispondi a una domanda persa ($count)';
  }

  @override
  String get sahabaYourJourney => 'Il tuo percorso';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'Ultimi $days giorni • $ok corrette';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 Domande perse ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'Rispondi quando vuoi per metà punti e sblocca medaglie';

  @override
  String get sahabaStartBtn => 'Inizia';

  @override
  String get sahabaShowMoreBtn => 'Mostra altro';

  @override
  String get sahabaMedalsTitle => '🏅 Medaglie e premi';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 Hai raccolto tutte le medaglie, masha’Allah!';

  @override
  String get sahabaNextMedalHint =>
      'Una risposta corretta sblocca la prossima medaglia';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 Ancora $count risposte corrette per sbloccare questa medaglia';
  }

  @override
  String get sahabaCorrectExcl => 'Corretto!';

  @override
  String get sahabaNewMedal => 'Nuova medaglia';

  @override
  String get sahabaNewRankUnlocked => 'Nuovo grado sbloccato!';

  @override
  String get sahabaThanksBtn => 'Grazie!';

  @override
  String get sahabaMedalWord => 'Medaglia';

  @override
  String get sahabaYouBadge => 'Tu';

  @override
  String get sahabaStartingRank => 'Grado iniziale';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts punti mancanti';
  }

  @override
  String get sahabaGotItBadge => 'Indovinato';

  @override
  String get sahabaMissedBadge => 'Sbagliato';

  @override
  String sahabaDiffUpToast(String level) {
    return 'Difficoltà aumentata: $level';
  }

  @override
  String get sahabaCombo5Toast => 'COMBO! 5 di fila';

  @override
  String get sahabaOnFire3Toast => 'In fiamme! 3 di fila';

  @override
  String sahabaInARowToast(String count) {
    return '$count di fila, fantastico!';
  }

  @override
  String get sahabaLeaveTitle => 'Uscire dalla sfida?';

  @override
  String get sahabaLeaveDailyBody =>
      'La domanda attuale conterà come sbagliata. Puoi continuare più tardi oggi. Il timer non si ferma.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'La partita attuale terminerà; il tuo record è già salvato. Il timer non si ferma.';

  @override
  String get sahabaKeepPlaying => 'Continua';

  @override
  String get sahabaLeaveBtn => 'Esci';

  @override
  String get sahabaArenaSubtitle =>
      'Metti alla prova la tua conoscenza dei Compagni sotto pressione';

  @override
  String sahabaBestLabel(String best) {
    return 'Record $best';
  }

  @override
  String get sahabaSkipWord => 'Salta';

  @override
  String get sahabaDaily10Title => 'Sfida dei 10';

  @override
  String get sahabaDaily10Sub => 'Stesse domande per tutti • un tentativo';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'Continua • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'Inizia la sfida';

  @override
  String get sahabaDaily10Rule =>
      '20 secondi a domanda. Uscire a metà conta come errore.';

  @override
  String get sahabaNextChallengeIn => 'Prossima sfida tra ';

  @override
  String get sahabaCopyChallengeFriends =>
      'Copia il risultato e sfida gli amici';

  @override
  String get sahabaSurvivalTitle => 'Sopravvivenza';

  @override
  String get sahabaSurvivalDesc =>
      '3 vite e domande sempre più difficili. Fin dove arriverai?';

  @override
  String get sahabaStartSurvivalBtn => 'Inizia sopravvivenza';

  @override
  String get sahabaDailyQuestsTitle => 'Missioni giornaliere';

  @override
  String get sahabaDailyQuestsSub => 'Completale tutte per aprire il forziere';

  @override
  String get sahabaQuestAnswerToday => 'Rispondi alla domanda di oggi';

  @override
  String get sahabaQuestFinishDaily10 => 'Completa la Sfida dei 10';

  @override
  String get sahabaQuest5InRow => '5 risposte giuste di fila';

  @override
  String get sahabaChestStreak => '🔥 Serie forzieri';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • grande forziere al giorno 7';
  }

  @override
  String get sahabaChestOpenedToday => 'Forziere aperto oggi';

  @override
  String get sahabaOpenChestBtn => 'Apri forziere (aiuti gratis)';

  @override
  String get sahabaFinishQuestsChest => 'Completa le missioni per sbloccare';

  @override
  String get sahabaGetReady => 'Preparati…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec s';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'Domanda $num di $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'Domanda $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'Tempo scaduto!';

  @override
  String get sahabaWrongAnswer => 'Risposta sbagliata';

  @override
  String get sahabaResultsBtn => 'Risultati';

  @override
  String get sahabaGradePerfect => 'Perfetto!';

  @override
  String get sahabaGradeExcellent => 'Eccellente!';

  @override
  String get sahabaGradeGood => 'Ottimo lavoro';

  @override
  String get sahabaGradeTomorrow => 'Domani andrà meglio';

  @override
  String get sahabaGradeNewRecord => 'Nuovo record!';

  @override
  String get sahabaGradeChampion => 'Campione della Sira';

  @override
  String get sahabaGradeWarrior => 'Valoroso guerriero';

  @override
  String get sahabaGradeGoodStart => 'Un buon inizio';

  @override
  String get sahabaDaily10ResultTitle => 'Risultato Sfida dei 10';

  @override
  String get sahabaSurvivalOverTitle => 'Sopravvivenza terminata';

  @override
  String get sahabaPersonalBestBadge => 'Record personale';

  @override
  String get sahabaCombo5TodayBadge => 'Combo ×5 oggi';

  @override
  String get sahabaStatCorrect => 'Corrette';

  @override
  String get sahabaStatWrong => 'Sbagliate';

  @override
  String get sahabaStatYourBest => 'Il tuo record';

  @override
  String get sahabaStatTopStage => 'Livello max';

  @override
  String get sahabaPlayAgainBtn => 'Gioca ancora';

  @override
  String get sahabaBackToArena => 'Torna all\'Arena';

  @override
  String get sahabaGrandChest => 'Grande forziere!';

  @override
  String get sahabaChestOpened => 'Forziere aperto!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 Serie forzieri: $days giorni';
  }

  @override
  String get sahabaAwesomeBtn => 'Fantastico!';

  @override
  String get lifeUndoAction => 'Annulla';

  @override
  String get lifeRamadanTitle => 'Intenzioni di Ramadan';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 MashaAllah! Hai completato le intenzioni di oggi';

  @override
  String get lifeIntentionRemoved => 'Intenzione rimossa';

  @override
  String get lifeSealTitle => 'Sigilla le tue intenzioni 🔒';

  @override
  String get lifeSealBody =>
      'Le intenzioni sigillate restano nascoste fino al 1° Ramadan, poi si aprono per seguirle ogni giorno. Puoi sempre aggiungerne di nuove.';

  @override
  String get lifeNotYetBtn => 'Non ancora';

  @override
  String get lifeSealBtn => 'Sigilla';

  @override
  String get lifeNextRamadanTitle => 'Prossimo Ramadan 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'Il tuo risultato ($pct%) sarà salvato. Riportare le $count intenzioni non completate al prossimo anno?';
  }

  @override
  String get lifeStartFreshBtn => 'Ricomincia da zero';

  @override
  String get lifeCarryOverBtn => 'Riporta';

  @override
  String get lifeNewIntention => 'Nuova intenzione';

  @override
  String get lifeEditIntention => 'Modifica intenzione';

  @override
  String get lifeIntentionHint => 'es. Completare il Corano due volte';

  @override
  String get lifeTrackDailyTitle => 'Seguila ogni giorno di Ramadan';

  @override
  String get lifeTrackDailySub => '30 caselle, una al giorno';

  @override
  String get lifeOneTimeGoalSub => 'Obiettivo singolo';

  @override
  String get lifeQuickIdeas => 'Idee rapide';

  @override
  String get lifeWriteFirstIntention =>
      'Scrivi la tua prima intenzione.\nOgnuna è un punto da seguire e modificare.';

  @override
  String get lifeAddOneTap => 'Aggiungi con un tocco';

  @override
  String lifeUntilRamadan(String year) {
    return 'Al Ramadan $year E';
  }

  @override
  String get lifeDaysWord => 'giorni';

  @override
  String get lifePrepareRamadanSub =>
      'Preparati ora; chi pianifica il Ramadan lo accoglie con cuore sereno e intenzioni chiare.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count intenzioni sigillate attendono il 1° Ramadan';
  }

  @override
  String get lifeSealWrittenBtn => 'Sigilla intenzioni scritte';

  @override
  String get lifeRamadanKareem => 'Ramadan Kareem 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'Giorno $day di 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 Le ultime dieci notti: impegnati e cerca Laylat al-Qadr nelle notti dispari.';

  @override
  String get lifeSmallDeedToday => 'Piccola buona azione oggi';

  @override
  String get lifeEidMubarakHeading => '🌙 Eid Mubarak. Com\'è andata?';

  @override
  String get lifeAfterMsgGreat =>
      'MashaAllah! Un Ramadan fruttuoso. Che Allah ti mantenga saldo dopo.';

  @override
  String get lifeAfterMsgGood =>
      'Buoni passi. Ciò che manca si recupera con la costanza dopo il Ramadan.';

  @override
  String get lifeAfterMsgGentle =>
      'Non rattristarti; Allah ama le azioni piccole e costanti. Ricomincia al prossimo Ramadan.';

  @override
  String get lifeWriteNextRamadan => 'Scrivi per il prossimo Ramadan';

  @override
  String get lifeNoIntentionsThisYear =>
      'Nessuna intenzione quest\'anno. Inizia ora per il prossimo Ramadan.';

  @override
  String get lifePastRamadans => 'I tuoi Ramadan passati';

  @override
  String lifeIntentionsCount(String count) {
    return '$count intenzioni';
  }

  @override
  String get lifeSealedIntention => 'Intenzione sigillata';

  @override
  String get lifeDailyFreq => 'Giornaliera';

  @override
  String get lifeOnceFreq => 'Una volta';

  @override
  String get lifeYourAgeTitle => 'Alla tua età';

  @override
  String lifeGoalAtAge(String age) {
    return 'Il mio obiettivo a $age anni';
  }

  @override
  String get lifeGoalYearHint => 'Cosa vuoi realizzare quest\'anno?';

  @override
  String get lifeChangeBirthDate => 'Cambia data di nascita';

  @override
  String get lifeGridTitle => 'La griglia della tua vita';

  @override
  String get lifeGridSub =>
      'Ogni cerchio è un anno. Quelli dorati custodiscono storie. Tocca un anno.';

  @override
  String get lifeDuaFortyTitle => 'Invocazione dei quarant\'anni';

  @override
  String get lifeHadithLifespan =>
      '«L\'età della mia Ummah è tra sessanta e settanta anni, pochi la superano.» — al-Tirmidhi';

  @override
  String get lifeAgesApproxNote =>
      'Le età sono approssimative; gli storici divergono su alcune.';

  @override
  String get lifeAgeIntro =>
      'Scopri cosa fecero i Compagni e gli studiosi alla tua età';

  @override
  String get lifePickBirthDate => 'Scegli la data di nascita';

  @override
  String get lifeChirp1 =>
      'Ogni giorno è un\'opportunità. Chiediti: cosa ne ho fatto?';

  @override
  String get lifeChirp2 =>
      'I Compagni erano umani come te; hanno solo iniziato presto.';

  @override
  String get lifeChirp3 => 'Cogli la tua giovinezza prima della vecchiaia.';

  @override
  String get lifeHappyBirthday =>
      '🎂 Buon compleanno! Nuovo anno, nuovo obiettivo';

  @override
  String get lifeYouAreLabel => 'Hai';

  @override
  String get lifeYearsUnit => 'anni';

  @override
  String get lifeDaysLived => 'giorni vissuti';

  @override
  String get lifePrayersPassed => 'preghiere';

  @override
  String get lifeRamadansPassed => 'Ramadan';

  @override
  String lifeDaysToBirthday(String days) {
    return '$days giorni al tuo compleanno';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'Modello del giorno · $age anni';
  }

  @override
  String get lifeSavedFilter => 'Salvati';

  @override
  String get lifeSavedStoriesTitle => '⭐ Le tue storie salvate';

  @override
  String lifeAtAgeHeading(String age) {
    return 'A $age anni';
  }

  @override
  String get lifeYourAgeTag => ' (tu)';

  @override
  String get lifeNothingSavedYet =>
      'Nulla di salvato. Tocca ⭐ su qualsiasi storia.';

  @override
  String get lifeNoStoryAtAge =>
      'Nessuna storia a questa età, ma ecco le più vicine:';

  @override
  String lifeAgeTagShort(String age) {
    return '$age anni';
  }

  @override
  String get lifeWhatLiesAhead => 'Cosa ti aspetta';

  @override
  String get lifeGoalThisYear => 'Il mio obiettivo per quest\'anno';

  @override
  String get lifeWriteOneGoalHint =>
      'Scrivi un obiettivo a cui impegnarti a questa età';

  @override
  String get lifeGoalYearPassed =>
      'È passato un anno. Ce l\'hai fatta? Tocca per un nuovo obiettivo';

  @override
  String get lifeDuaJarTitle => 'Barattolo delle Suppliche';

  @override
  String get lifeJarFullSnack =>
      '🫙 Il tuo barattolo è pieno oggi. Che Allah accetti';

  @override
  String get lifeWhoPrayFor => 'Per chi vorresti pregare?';

  @override
  String get lifeNameOrDescHint => 'Un nome o descrizione';

  @override
  String get lifeAddToJarBtn => 'Aggiungi al barattolo';

  @override
  String get lifeRemovedFromJar => 'Rimosso dal barattolo';

  @override
  String get lifeAddSomeoneBtn => 'Aggiungi qualcuno';

  @override
  String get lifeJarEmptyTitle => 'Il tuo barattolo è vuoto';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'Pregato per $done di $total';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'Miglior serie: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'Pregato per tutti 🤲';

  @override
  String get lifeTodayJarComplete => '✨ Barattolo di oggi completo';

  @override
  String get lifeSuggestedDuaTap => 'Supplica suggerita · tocca per un\'altra';

  @override
  String get lifeJarEmptyBody =>
      'Aggiungi le persone care e torna ogni giorno a pregare per loro. La supplica in assenza è esaudita e un angelo dice: «Amin, e altrettanto per te.»';

  @override
  String lifePrayedTimes(String count) {
    return 'Pregato $count volte';
  }

  @override
  String get lifeBlessingsTitle => 'Benedizioni quotidiane';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 Alhamdulillah, le 3 benedizioni di oggi sono complete';

  @override
  String get lifeNoOldBlessings =>
      'Nessuna benedizione passata ancora. Torna domani per i ricordi.';

  @override
  String get lifeStageSeed => 'Seme di gratitudine';

  @override
  String get lifeStageSprout => 'Germoglio di gratitudine';

  @override
  String get lifeStageTree => 'Albero di gratitudine';

  @override
  String get lifeStagePalm => 'Palma di gratitudine';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count benedizioni contate';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'Benedizioni di oggi ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '«Se voleste contare le grazie di Allah, non potreste enumerarle.» (16:18)\nLe sue benedizioni sono infinite; ne annotiamo tre al giorno solo per ricordare la Sua grazia.';

  @override
  String get lifeAlhamdulillahForHint => 'Alhamdulillah per…';

  @override
  String get lifeBlessingsDoneBanner =>
      'Alhamdulillah, hai annotato 3 benedizioni oggi — e le grazie di Allah non finiscono mai. A domani con cuore grato.';

  @override
  String get lifeRemindOldBlessing => '💌 Ricordami una benedizione passata';

  @override
  String get lifePreviousDays => 'Giorni precedenti';

  @override
  String get ghazawatTitle => 'Campagne del Profeta ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'Sperimentale';

  @override
  String get ghazawatSoonBadge => 'Presto';

  @override
  String get ghazawatIntroBanner =>
      'Sperimentale: scene animate sulla mappa. Simulazione immaginaria; il Profeta ﷺ, i Compagni e gli angeli non sono mai raffigurati.';

  @override
  String get ghazwaBadrName => 'La Battaglia di Badr';

  @override
  String get ghazwaUhudName => 'La Battaglia di Uhud';

  @override
  String get ghazwaKhandaqName => 'La Battaglia del Fossato';

  @override
  String get ghazwaFathName => 'La Conquista della Mecca';

  @override
  String get ghazwaHunaynName => 'La Battaglia di Hunayn';

  @override
  String get ghazwaMuslimsSide => 'Musulmani';

  @override
  String get ghazwaQurayshSide => 'Quraysh';

  @override
  String get ghazwaConfederatesSide => 'Confederati';

  @override
  String get ghazwaIdolsSide => 'Idoli';

  @override
  String get ghazwaMartyrsLabel => 'Martiri';

  @override
  String get ghazwaSlainLabel => 'Caduti';

  @override
  String get ghazwaCaptivesLabel => 'Prigionieri';

  @override
  String get ghazwaSlainKhandama => 'Caduti a Khandama';

  @override
  String ghazwaSceneNum(String num) {
    return 'SCENA $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'Simulazione immaginaria: il Profeta ﷺ, i Compagni e gli angeli non sono mai raffigurati; i soldati sono punti, la luce è un simbolo.';

  @override
  String get ghazwaDisclaimer2 =>
      'Simulazione immaginaria: i soldati sono punti (ogni punto = due combattenti), la luce è un simbolo.';

  @override
  String get ghazwaBadrEndTitle => 'Vittoria il 17 Ramadan';

  @override
  String get ghazwaBadrEndNote =>
      '‘Ubayda ibn al-Harith è contato tra i quattordici: morì per le ferite dopo la battaglia.';

  @override
  String get ghazwaUhudEndTitle => 'Una lezione indimenticabile';

  @override
  String get ghazwaUhudArchersStat => 'arcieri lasciarono la postazione';

  @override
  String get ghazwaUhudEndNote =>
      'Seguire gli ordini porta vittoria; abbandonarli ribalta le sorti. Uhud resta una lezione di pazienza e devozione.';

  @override
  String get ghazwaKhandaqEndTitle => 'Vittoria con pazienza e strategia';

  @override
  String get ghazwaKhandaqSiegeStat => 'notti d\'assedio';

  @override
  String get ghazwaKhandaqEndNote =>
      'Un fossato scavato, la pazienza che li sostenne, l\'astuzia che divise i coalizzati e un vento che pose fine all\'assedio.';

  @override
  String get ghazwaFathEndTitle => 'La Grande Conquista';

  @override
  String get ghazwaFathIdolsStat => 'idoli abbattuti';

  @override
  String get ghazwaFathDaysStat => 'giorni alla Mecca';

  @override
  String get ghazwaFathEndNote =>
      'Entrarono alla Mecca quasi senza combattere, ed egli disse agli abitanti: «Andate, siete liberi.»';

  @override
  String get weeklyShareTooltip => 'Condividi come immagine';

  @override
  String get weeklyEmptyPrompt =>
      'Nessuna preghiera registrata questa settimana. Inizia dal tuo giardino nella Home 🌱';

  @override
  String get weeklyShareTreeBtn => 'Condividi il tuo albero settimanale';

  @override
  String get weeklyFridayNote =>
      'Ogni venerdì sera ricevi una notifica con il tuo riepilogo settimanale.';

  @override
  String get ornamentScreenTitle => 'Ornamento del mese';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'Ornamento di $month $year E';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'Hai illuminato $prayed su $possible preghiere questo mese';
  }

  @override
  String get ornamentDesc =>
      'Ogni anello è una preghiera, ogni petalo un giorno. Più sei costante, più risplende. Condividilo o usalo come sfondo.';

  @override
  String get ornamentShareSaveBtn => 'Condividi / salva immagine';

  @override
  String get hijriEraSuffix => 'E';
}
