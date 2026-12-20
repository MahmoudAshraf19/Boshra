// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Boshra';

  @override
  String get onboarding1Title =>
      'Bushra... Votre compagnon sur le chemin du bien';

  @override
  String get onboarding1Desc =>
      'Rapprochez-vous d\'Allah chaque jour, avec des étapes simples.';

  @override
  String get onboarding2Title =>
      'Tout ce dont vous avez besoin, en un seul endroit';

  @override
  String get onboarding2Desc =>
      'Coran, heures de prière, Adhkar, Qibla et invocations.';

  @override
  String get onboarding3Title => 'Un petit pas chaque jour... un grand impact';

  @override
  String get onboarding3Desc =>
      'Construisez vos habitudes de foi et saisissez les moments de votre journée.';

  @override
  String get startJourney => 'Commencez votre voyage';

  @override
  String get next => 'Suivant';

  @override
  String get skip => 'Passer';

  @override
  String get navHome => 'Accueil';

  @override
  String get navQuran => 'Coran';

  @override
  String get navAzkar => 'Azkar';

  @override
  String get navQibla => 'Qibla';

  @override
  String get navRadio => 'Radio';

  @override
  String get navMore => 'Plus';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'Jusqu\'à $prayerName';
  }

  @override
  String get greeting => 'Assalamu Alaikum👋';

  @override
  String get surahs => 'Sourates';

  @override
  String get juzs => 'Juzs';

  @override
  String get prayerSettingsTitle => 'Paramètres de Prière et Adhan';

  @override
  String get prePrayerAlertTitle => 'Alerte avant la prière';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes minutes avant l\'Adhan';
  }

  @override
  String get enablePrayerAlertsTitle => 'Activer les alertes de prière';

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
  String get ayahOfTheDay => 'Verset du Jour';

  @override
  String get listen => 'Écouter';

  @override
  String get tafseer => 'Tafsir';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • Verset $verseNumber';
  }

  @override
  String get dailyWird => 'Complétez votre Wird quotidien';

  @override
  String get morningAzkar => 'Azkar du matin';

  @override
  String get eveningAzkar => 'Azkar du soir';

  @override
  String get continueReading => 'Continuer';

  @override
  String get morningAzkarNotificationTitle => 'Azkar du Matin 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'Commencez votre journée par le rappel d\'Allah';

  @override
  String get eveningAzkarNotificationTitle => 'Azkar du Soir 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'Terminez votre journée par le rappel d\'Allah';

  @override
  String get quickAccess => 'Accès Rapide';

  @override
  String get qibla => 'Qibla';

  @override
  String get recitation => 'Récitation';

  @override
  String get quran => 'Coran';

  @override
  String get quranRadio => 'Radio Coran';

  @override
  String get azkar => 'Azkar';

  @override
  String get continueReadingCardTitle => 'Continuer la lecture';

  @override
  String surahName(String surahName) {
    return 'Sourate $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'Verset $number';
  }

  @override
  String get selectedRecitationTitle => 'Récitation Sélectionnée';

  @override
  String get live => 'En direct';

  @override
  String get quranScreenTitle => 'Le Saint Coran';

  @override
  String get startQuranJourney => 'Commencez votre voyage avec le Coran';

  @override
  String get openSurahAndRead => 'Ouvrez une sourate et commencez à lire';

  @override
  String get browseSurahs => 'Parcourir les Sourates';

  @override
  String get searchSurah => 'Rechercher une Sourate...';

  @override
  String get tabSurahs => 'Sourates';

  @override
  String get tabJuzs => 'Juzs';

  @override
  String get tabHizbs => 'Hizbs';

  @override
  String get meccan => 'Mecquoise';

  @override
  String get medinan => 'Médinoise';

  @override
  String ayahsCount(Object count) {
    return '$count Versets';
  }

  @override
  String get tafsirOption => 'Tafsir';

  @override
  String get recitationOption => 'Récitation';

  @override
  String get downloadOption => 'Télécharger';

  @override
  String get shareOption => 'Partager';

  @override
  String get infoOption => 'Information';

  @override
  String get copyOption => 'Copier';

  @override
  String get copiedSuccessfully => 'Verset copié dans le presse-papiers';

  @override
  String get azkarScreenTitle => 'Azkar';

  @override
  String get azkarScreenSubtitle => 'Proche d’Allah… à chaque instant';

  @override
  String get azkarCategoryMorning => 'Azkar du matin';

  @override
  String get azkarCategoryMorningSub => 'Rappels pour le matin';

  @override
  String get azkarCategoryEvening => 'Azkar du soir';

  @override
  String get azkarCategoryEveningSub => 'Rappels pour le soir';

  @override
  String get azkarCategoryPrayer => 'Après la prière';

  @override
  String get azkarCategoryPrayerSub => 'Rappels après la prière';

  @override
  String get azkarCategorySleep => 'Azkar du sommeil';

  @override
  String get azkarCategorySleepSub => 'Rappels avant de dormir';

  @override
  String get azkarCategoryProtection => 'Azkar de protection';

  @override
  String get azkarCategoryProtectionSub => 'Pour la protection et la sérénité';

  @override
  String get azkarCategoryDaily => 'Azkar quotidiens';

  @override
  String get azkarCategoryDailySub => 'Divers rappels pour la journée';

  @override
  String get azkarAllCategories => 'Toutes les catégories';

  @override
  String get quranMessageNotificationTitle => 'Message du Coran 🌿';

  @override
  String get saveBookmark => 'Enregistrer le signet';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'Signet enregistré à la Sourate $surahName Ayah $ayahNumber';
  }

  @override
  String get qiblaDirection => 'Direction de la Qibla';

  @override
  String get qiblaAccurate => 'Qibla exacte';

  @override
  String get youAreFacingQibla => 'Vous faites maintenant face à la Qibla';

  @override
  String get qiblaCalibration => 'Étalonnage de la Qibla';

  @override
  String get qiblaCalibrationDesc =>
      'Veuillez déplacer lentement votre téléphone en formant un 8 pour étalonner la boussole.';

  @override
  String get findingLocation => 'Recherche d\'emplacement...';

  @override
  String get locationPermissionError =>
      'Impossible d\'accéder à l\'emplacement. Veuillez activer le GPS.';

  @override
  String get locationPermissionTitle => 'Autoriser l’accès à la position';

  @override
  String get locationPermissionDesc =>
      'Nous avons besoin de votre position pour calculer avec précision la direction de la Qibla depuis votre emplacement.';

  @override
  String get preciseQibla => 'Qibla précise';

  @override
  String get exactLocation => 'Votre emplacement exact';

  @override
  String get alwaysUpToDate => 'Toujours à jour';

  @override
  String get allowLocationBtn => 'Autoriser l\'accès';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get startupLocationTitle => 'Accès à la position';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'Nous avons besoin de votre position pour des horaires de prière et une direction de la Qibla précis.\n\nSi vous refusez, nous utiliserons votre dernière position enregistrée : $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'Nous avons besoin de votre position pour des horaires de prière et une direction de la Qibla précis.\n\nSi vous refusez, nous utiliserons la position par défaut : La Mecque, Arabie saoudite.';

  @override
  String get moreScreenTitle => 'Plus';

  @override
  String get generalSettings => 'Général';

  @override
  String get appearance => 'Apparence';

  @override
  String get systemDefault => 'Par défaut';

  @override
  String get appLanguage => 'Langue de l\'application';

  @override
  String get alertsSettings => 'Alertes';

  @override
  String get notifications => 'Notifications';

  @override
  String get adhanAndReminders => 'Adhan et rappels';

  @override
  String get dataAndStorage => 'Données et Stockage';

  @override
  String get storage => 'Stockage';

  @override
  String get storageDesc => 'Gérer les sourates téléchargées';

  @override
  String get infoAndSupport => 'Info et Support';

  @override
  String get privacyAndPermissions => 'Confidentialité et Permissions';

  @override
  String get aboutBoshra => 'À propos de Boshra';

  @override
  String get downloadedOption => 'Téléchargé';

  @override
  String get totalUsed => 'Total Utilisé';

  @override
  String get systemApp => 'Système (App)';

  @override
  String get downloadedSurahs => 'Sourates téléchargées';

  @override
  String get cache => 'Cache';

  @override
  String get manageDownloads => 'Gérer les téléchargements';

  @override
  String get clearCache => 'Vider le cache';

  @override
  String get clearAllDownloads => 'Effacer tous les téléchargements';

  @override
  String get clearWarning => 'Cela supprimera tout le contenu téléchargé.';

  @override
  String get notEnoughSpace => 'Espace insuffisant (limite de 3 Go atteinte).';

  @override
  String get clearCacheWarning =>
      'Êtes-vous sûr ? Cela supprimera les données temporaires.';

  @override
  String get clearAllData => 'Effacer toutes les données';

  @override
  String get clearDataWarning =>
      'Êtes-vous sûr ? L\'application reviendra à son état initial.';

  @override
  String get yesClear => 'Oui, effacer';

  @override
  String get cancel => 'Annuler';

  @override
  String get yourPrivacyMatters =>
      'Votre confidentialité est importante pour nous.';

  @override
  String get privacyRequestsDesc =>
      'Boshra demande uniquement les autorisations nécessaires à ses fonctionnalités.';

  @override
  String get permissions => 'Autorisations';

  @override
  String get locationPermDesc =>
      'Utilisée pour calculer avec précision les horaires de prière et déterminer la direction de la Qibla selon votre position.';

  @override
  String get statusAllowed => 'Autorisé';

  @override
  String get statusDenied => 'Refusé';

  @override
  String get notificationsPermDesc =>
      'Utilisées pour envoyer les horaires de prière, les alertes de l’Adhan et les rappels d’Azkar.';

  @override
  String get yourData => 'Vos données';

  @override
  String get yourDataDesc1 => 'Boshra ne nécessite ni compte ni connexion.';

  @override
  String get yourDataDesc2 =>
      'Vos préférences, contenus téléchargés et paramètres locaux peuvent être stockés sur votre appareil afin de fournir les fonctionnalités de l’application.';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get privacyPolicyDesc =>
      'Découvrez comment Boshra collecte, utilise, stocke et protège les informations.';

  @override
  String get termsAndConditions => 'Conditions générales';

  @override
  String get termsDesc =>
      'Consultez les conditions régissant votre utilisation de Boshra.';

  @override
  String get dataAndPrivacy => 'Données et confidentialité';

  @override
  String get dataPrivacyDesc =>
      'Découvrez les données traitées par Boshra et vos options de confidentialité.';

  @override
  String get permissionManagement => 'Gestion des autorisations';

  @override
  String get manageLocationPerm => 'Gérer l’autorisation de localisation';

  @override
  String get manageLocationDesc =>
      'Ouvrez les réglages de votre appareil pour modifier l’accès à la localisation.';

  @override
  String get manageNotificationsPerm =>
      'Gérer l’autorisation des notifications';

  @override
  String get manageNotificationsDesc =>
      'Ouvrez les réglages de votre appareil pour modifier l’accès aux notifications.';

  @override
  String get localData => 'Données locales';

  @override
  String get clearLocalDataDesc =>
      'Supprimez les données Boshra stockées localement sur cet appareil.';

  @override
  String get clearDownloadsDesc =>
      'Supprimez les récitations du Corán et autres contenus téléchargés pour une utilisation hors ligne.';

  @override
  String get privacyNote => 'Note de confidentialité';

  @override
  String get privacyNoteDesc =>
      'Boshra utilise la localisation uniquement pour les fonctionnalités qui en ont besoin, telles que les horaires de prière et la direction de la Qibla.';

  @override
  String get boshraTagline =>
      'Votre compagnon quotidien pour le Coran, la prière et le rappel d’Allah.';

  @override
  String get boshraAboutDesc =>
      'Boshra est une application islamique conçue pour rendre votre pratique quotidienne plus simple, sereine et accessible.';

  @override
  String get whatYouCanDo => 'Ce que vous pouvez faire avec Boshra';

  @override
  String get quranDesc =>
      'Lisez le Coran avec une expérience claire et agréable.';

  @override
  String get quranRecitation => 'Récitation du Coran';

  @override
  String get quranRecitationDesc =>
      'Écoutez les récitations de votre récitant préféré.';

  @override
  String get azkarDesc =>
      'Gardez vos rappels quotidiens organisés et faciles à utiliser.';

  @override
  String get prayerTimesDesc =>
      'Consultez des horaires de prière précis selon votre localisation.';

  @override
  String get qiblaDesc =>
      'Trouvez la direction de la Kaaba grâce à la localisation et à la boussole de votre appareil.';

  @override
  String get reminders => 'Rappels';

  @override
  String get remindersDesc =>
      'Recevez des rappels au bon moment pour rester connecté à vos pratiques quotidiennes.';

  @override
  String get appInfo => 'Informations sur l’application';

  @override
  String get version => 'Version';

  @override
  String get buildNumber => 'Build';

  @override
  String get moreOptions => 'Plus';

  @override
  String get rateBoshra => 'Évaluer Boshra';

  @override
  String get rateBoshraDesc => 'Soutenez Boshra en laissant un avis.';

  @override
  String get shareBoshra => 'Partager Boshra';

  @override
  String get shareBoshraDesc =>
      'Partagez Boshra avec votre famille et vos amis.';

  @override
  String get contactUs => 'Nous contacter';

  @override
  String get contactUsDesc => 'Contactez Mahmoud Ashraf.';

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String get openSourceDesc =>
      'Consultez les licences des logiciels open source utilisés par Boshra.';

  @override
  String get madeWithCare =>
      'Créé avec soin pour celles et ceux qui souhaitent se rapprocher du Coran et du rappel d’Allah.';

  @override
  String get locationText => 'Emplacement';

  @override
  String get privacyPolicyText => 'Politique de confidentialité';

  @override
  String get clearLocalDataText => 'Effacer les données locales';

  @override
  String get prayerTimesText => 'Horaires de prière';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeLightDesc => 'Interface claire et chaleureuse';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeDarkDesc => 'Interface sombre et profonde';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeSystemDesc => 'Suivre les paramètres de l\'appareil';

  @override
  String get soundType => 'Type de notification';

  @override
  String get soundSilent => 'Silencieux (sans son)';

  @override
  String get soundShort => 'Bip court';

  @override
  String get soundAdhan => 'Adhan complet';

  @override
  String get prePrayerAlertDesc => 'Me prévenir avant l’Adhan de';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'C’est l’heure de la prière de $prayerName';
  }

  @override
  String get prayerNotifBody => 'Hâtez-vous vers la prière';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return 'La prière de $prayerName approche';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'Il reste $minutes minutes avant l’Adhan';
  }

  @override
  String get notifDisabledTitle => 'Les notifications sont désactivées';

  @override
  String get notifDisabledDesc =>
      'Activez les notifications pour recevoir l’Adhan et les rappels à l’heure.';

  @override
  String get exactAlarmTitle => 'Les alarmes exactes sont désactivées';

  @override
  String get exactAlarmDesc =>
      'Autorisez « Alarmes et rappels » pour que l’Adhan arrive à l’heure exacte.';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get retry => 'Réessayer';

  @override
  String get errorGeneric => 'Une erreur s’est produite. Veuillez réessayer.';

  @override
  String get errorNoInternet =>
      'Pas de connexion internet. Vérifiez votre connexion et réessayez.';

  @override
  String get errorLoadFailed => 'Impossible de charger le contenu.';

  @override
  String get downloadingProgress => 'Téléchargement…';

  @override
  String get downloadSuccess => 'Téléchargement réussi';

  @override
  String get downloadFailed => 'Échec du téléchargement. Réessayez.';

  @override
  String get shareFailed => 'Impossible de créer l’image. Réessayez.';

  @override
  String get audioLoadFailed =>
      'Impossible de lire l’audio. Vérifiez votre connexion.';

  @override
  String get radioLoadFailed => 'Impossible de charger les stations';

  @override
  String get continueReadingBtn => 'Continuer la lecture';

  @override
  String get permSetupTitle => 'Ne manquez aucune prière';

  @override
  String get permSetupSubtitle =>
      'Autorisez quelques permissions une seule fois pour que l’Adhan et les rappels arrivent toujours à l’heure, même app fermée.';

  @override
  String get permNotifTitle => 'Notifications';

  @override
  String get permNotifDesc =>
      'Pour afficher l’Adhan, les rappels de prière, les Azkar et les messages du Coran.';

  @override
  String get permExactTitle => 'Alarmes et rappels';

  @override
  String get permExactDesc =>
      'Permet à Android de déclencher l’Adhan à la minute exacte.';

  @override
  String get permBatteryTitle => 'Batterie sans restriction';

  @override
  String get permBatteryDesc =>
      'Empêche le système de mettre l’app en veille et de perdre des notifications.';

  @override
  String get permAutostartTitle => 'Démarrage auto et arrière-plan';

  @override
  String permAutostartDesc(String brand) {
    return 'Votre téléphone ($brand) peut bloquer les apps en arrière-plan. Autorisez Boshra à démarrer seule et à tourner en arrière-plan.';
  }

  @override
  String get permChannelsTitle => 'Catégories de notification et son';

  @override
  String get permChannelsDesc =>
      'Certaines catégories de notification sont désactivées. Activez-les pour entendre l’Adhan.';

  @override
  String get permAllowAll => 'Tout autoriser';

  @override
  String get permAllow => 'Autoriser';

  @override
  String get permGranted => 'Autorisé';

  @override
  String get permContinue => 'Continuer';

  @override
  String get permLater => 'Plus tard';

  @override
  String get permAllSet =>
      'Tout est prêt ! Les notifications arriveront de façon fiable.';

  @override
  String get permMissingNote =>
      'Certaines permissions sont encore désactivées. Les notifications peuvent être en retard ou manquer.';

  @override
  String get permFix => 'Corriger';

  @override
  String get adhanStopAction => 'Arrêter l’adhan';

  @override
  String get adhanBannerTitle => 'Bannière de l’adhan';

  @override
  String get adhanBannerDesc =>
      'S’affiche en haut de l’écran et sur l’écran de verrouillage à l’heure de l’adhan, avec un bouton pour l’arrêter.';

  @override
  String get adhanBannerPreview => 'Aperçu de la bannière';

  @override
  String get adhanBannerVerse =>
      'En vérité, la prière est prescrite aux croyants à des heures déterminées.';

  @override
  String get notifSettingsTitle => 'Notifications et Adhan';

  @override
  String get modeSilent => 'Silencieux';

  @override
  String get modeShort => 'Alerte courte';

  @override
  String get modeAdhan => 'Adhan complet';

  @override
  String get modeSilentDesc => 'Notification sans son';

  @override
  String get modeShortDesc => 'Son de notification normal';

  @override
  String get modeAdhanDesc => 'Adhan complet avec bouton d’arrêt';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get remindersSection => 'Rappels quotidiens';

  @override
  String afterFajrDesc(int minutes) {
    return '$minutes min après le Fajr';
  }

  @override
  String afterAsrDesc(int minutes) {
    return '$minutes min après l’Asr (avant le coucher du soleil)';
  }

  @override
  String get ayahReminderTitle => 'Verset du jour';

  @override
  String get ayahReminderDesc =>
      'Un nouveau verset chaque jour à l’heure de votre choix';

  @override
  String get reminderTime => 'Heure';

  @override
  String get muadhinTitle => 'Muezzin';

  @override
  String get atAdhanTime => 'À l’heure de l’Adhan';

  @override
  String get advancedSection => 'Précision et calcul';

  @override
  String get calcMethodTitle => 'Méthode de calcul';

  @override
  String get calcMethodAuto => 'Automatique (selon votre position)';

  @override
  String get asrSchoolTitle => 'Calcul de l’Asr';

  @override
  String get asrStandard => 'Standard (chafi’ite, malikite, hanbalite)';

  @override
  String get asrHanafi => 'Hanafite';

  @override
  String get adjustTimesTitle => 'Réglage fin des horaires (minutes)';

  @override
  String get testAdhanButton => 'Tester l’Adhan maintenant';

  @override
  String get locationFallbackWarning =>
      'Votre position est indisponible : les horaires sont calculés pour La Mecque. Activez la localisation pour des horaires précis.';

  @override
  String get sadaqaJariyaTitle => 'Aumône continue (Sadaqa Jariya)';

  @override
  String get sadaqaHadith =>
      '« Celui qui guide vers un bien a la même récompense que celui qui l\'a accompli. »';

  @override
  String get narratedByMuslim => 'Rapporté par Mouslim';

  @override
  String get yourInviteCode => 'Votre code d\'invitation';

  @override
  String get codeCopied => 'Code copié';

  @override
  String get shareAppButton => 'Partager l\'application';

  @override
  String get shareViaWhatsApp => 'Partager via WhatsApp';

  @override
  String get startFirstShare => 'Faites votre premier partage 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'Vous avez partagé l\'application $count fois — qu\'Allah accepte';
  }

  @override
  String get haveFriendCode => 'Avez-vous le code d\'un ami ?';

  @override
  String recordedInviteFrom(Object code) {
    return 'Invitation enregistrée de $code — qu\'Allah le récompense';
  }

  @override
  String get invalidInviteCode => 'Code invalide (ex: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'C\'est votre propre code 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'J\'utilise l\'application « Boshra » pour l\'Adhan, le Coran et les Invocations — je vous la recommande 🌙\nPartagez-la comme aumône continue (Sadaqa Jariya) — « Celui qui guide vers un bien a la même récompense que celui qui l\'a accompli. »\n\n$link\nCode d\'invitation : $code';
  }

  @override
  String get diagTitle => 'L\'Adhan va-t-il sonner ?';

  @override
  String get diagAllGood =>
      'Tout est en ordre — l\'Adhan sonnera à l\'heure insha\'Allah';

  @override
  String diagCanImprove(Object count) {
    return 'L\'Adhan devrait sonner, mais $count point(s) peuvent être améliorés';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count problème(s) peuvent bloquer l\'Adhan — réparez avec les boutons ci-dessous';
  }

  @override
  String get diagFix => 'Réparer';

  @override
  String get diagTestAdhanNow => 'Tester l\'Adhan maintenant';

  @override
  String get diagReschedule => 'Re-planifier';

  @override
  String get diagRecentEvents => 'Événements récents';

  @override
  String get diagNoEvents => 'Aucun événement pour le moment';

  @override
  String get diagCopyReport => 'Copier le rapport pour le support';

  @override
  String get diagReportCopied => 'Rapport de support copié';

  @override
  String get diagNotifications => 'Notifications';

  @override
  String get diagNotifEnabled => 'Activées';

  @override
  String get diagNotifBlocked =>
      'Bloquées — l\'Adhan ne pourra pas s\'afficher';

  @override
  String get diagEnable => 'Activer';

  @override
  String get diagChannels => 'Canaux de notification';

  @override
  String get diagChannelsAllEnabled => 'Tous activés';

  @override
  String get diagChannelMuted =>
      'Un canal est mis en sourdine dans les paramètres du système';

  @override
  String get diagOpenSettings => 'Ouvrir les paramètres';

  @override
  String get diagExactAlarms => 'Alarmes précises';

  @override
  String get diagExactAlarmsAllowed =>
      'Autorisé — l\'Adhan sonne à la seconde exacte';

  @override
  String get diagExactAlarmsNotAllowed =>
      'Non autorisé — l\'Adhan risque d\'être en retard';

  @override
  String get diagAllow => 'Autoriser';

  @override
  String get diagBattery => 'Optimisation de batterie';

  @override
  String get diagBatteryExempt => 'Application exemptée';

  @override
  String get diagBatteryMayKill =>
      'Le système risque d\'arrêter l\'app en arrière-plan';

  @override
  String get diagExempt => 'Exempter';

  @override
  String get diagPrayerMode => 'Mode prière';

  @override
  String get diagPrayerModeFullSilence =>
      'Silence total prêt (accès Ne pas déranger accordé)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'Sans accès « Ne pas déranger », nous ne pouvons passer qu\'en vibreur';

  @override
  String get diagGrantPermission => 'Accorder l\'accès';

  @override
  String get diagAutostart => 'Démarrage automatique';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'Configuré ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return 'L\'appareil $brand ferme les applications — activez le démarrage automatique';
  }

  @override
  String get diagOpen => 'Ouvrir';

  @override
  String get diagLocation => 'Localisation';

  @override
  String diagLocationManual(Object city) {
    return 'Ville manuelle : $city';
  }

  @override
  String get diagLocationApprox => 'Approximatif';

  @override
  String get diagLocationUnknown =>
      'Inconnu — utilisation d\'une ville par défaut';

  @override
  String get diagLocationGpsOff =>
      'Le service de localisation (GPS) est désactivé';

  @override
  String get diagLocationDenied => 'Autorisation de localisation refusée';

  @override
  String get diagLocationPermanentlyDenied =>
      'Autorisation refusée définitivement — ouvrez les paramètres';

  @override
  String get diagLocationNoFix =>
      'Impossible de déterminer la position (signal faible)';

  @override
  String get diagLocationMock => 'Une fausse localisation est active — ignorée';

  @override
  String get diagLocationTzMismatch =>
      'La position contredit le fuseau horaire de l\'appareil';

  @override
  String get diagFixLocation => 'Corriger la position';

  @override
  String get diagSetLocation => 'Définir';

  @override
  String get diagLastScheduling => 'Dernière planification';

  @override
  String get diagNeverScheduled => 'Pas encore planifié';

  @override
  String get diagScheduleNow => 'Planifier maintenant';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count alertes';
  }

  @override
  String get diagScheduleIncomplete => 'incomplet (calcul hors ligne)';

  @override
  String get diagScheduleError => 'erreur';

  @override
  String get diagNextAdhan => 'Prochain Adhan';

  @override
  String get diagAllPrayersSilent =>
      'Toutes les prières sont sur silencieux ou notification courte';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count Adhans programmés dans le système';
  }

  @override
  String get diagNoAdhanArmed =>
      'Aucun Adhan n\'est armé dans les alarmes ! Appuyez sur planifier';

  @override
  String get diagOfflineMode => 'Mode hors ligne';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count mois en cache — fonctionne sans internet';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'Seulement $count mois en cache (se complètera en ligne)';
  }

  @override
  String get diagInternet => 'Internet';

  @override
  String get diagInternetConnected => 'Connecté au serveur des horaires';

  @override
  String get diagInternetUnavailable =>
      'Indisponible actuellement — les horaires en cache suffisent';

  @override
  String get diagTestAdhanTitle => 'Test de l\'Adhan';

  @override
  String get diagTestAdhanBody => 'Si vous entendez cela, tout fonctionne';

  @override
  String get diagStop => 'Arrêter';

  @override
  String get diagAgoJustNow => 'à l\'instant';

  @override
  String diagAgoMinutes(Object m) {
    return 'il y a $m min';
  }

  @override
  String diagAgoHours(Object h) {
    return 'il y a $h h';
  }

  @override
  String diagAgoDays(Object d) {
    return 'il y a $d j';
  }

  @override
  String get zakatCalculatorTitle => 'Calculateur de Zakat';

  @override
  String get zakatCurrency => 'Devise';

  @override
  String get zakatTodayPricesGram => 'Prix du jour (au gramme)';

  @override
  String get zakatRefresh => 'Actualiser';

  @override
  String get zakatEditManually => 'Modifier manuellement';

  @override
  String get zakatCouldNotLoadPrices =>
      'Impossible de charger les cours (hors ligne). Appuyez sur ✏️ pour saisir le prix au gramme.';

  @override
  String get zakatGold24 => 'Or 24 carats';

  @override
  String get zakatGold21 => 'Or 21 carats';

  @override
  String get zakatGold18 => 'Or 18 carats';

  @override
  String get zakatSilver => 'Argent';

  @override
  String get zakatGram => 'g';

  @override
  String get zakatUsingManualPrices => '✏️ Utilisation de vos prix manuels';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'Cours mondial × taux de change — mis à jour $date';
  }

  @override
  String get zakatPriceOld => ' (ancien)';

  @override
  String get zakatNisab => 'Nissab';

  @override
  String get zakatGoldNisab => 'Or (85 g)';

  @override
  String get zakatSilverNisab => 'Argent (595 g)';

  @override
  String get zakatNisabExplanation =>
      'Utilisez le nissab préconisé par votre autorité religieuse de confiance. Le nissab d\'argent étant plus bas, il concerne davantage de donateurs.';

  @override
  String get zakatYourWealth => 'Vos biens';

  @override
  String get zakatCashSavings => 'Espèces, épargne et comptes bancaires';

  @override
  String get zakatSharesInvestments => 'Actions, investissements et fonds';

  @override
  String get zakatTradeGoods => 'Marchandises commerciales (valeur marchande)';

  @override
  String get zakatMoneyOwedToYou => 'Argent qu\'on vous doit (recouvrable)';

  @override
  String get zakatDebtsDue => 'Dettes immédiates que vous devez (déduites)';

  @override
  String get zakatJewelleryNote =>
      'Les savants divergent sur la Zakat des bijoux portés ; si vous suivez l\'avis dispensateur, laissez les champs vides.';

  @override
  String get zakatTotalZakatableWealth =>
      'Total des biens assujettis à la Zakat';

  @override
  String get zakatEnterPriceForNisab =>
      'Saisissez le cours de l\'or ou de l\'argent pour calculer le nissab';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'Nissab : $amount $cur';
  }

  @override
  String get zakatDue25 => 'Zakat due (2,5%)';

  @override
  String get zakatHawlCondition =>
      'À condition qu\'une année lunaire complète (Hawl) se soit écoulée.';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'En dessous du nissab (il manque $amount $cur) — aucune Zakat due pour le moment.';
  }

  @override
  String get zakatCopyResult => 'Copier le résultat';

  @override
  String get zakatResultCopied => 'Résultat copié';

  @override
  String get zakatYearlyReminder => 'Rappel annuel de Zakat';

  @override
  String get zakatReminderExplanation =>
      'Choisissez la date où vos biens ont atteint le nissab. Nous vous rappellerons une semaine avant et le jour même chaque année lunaire.';

  @override
  String get zakatSetDate => 'Définir la date';

  @override
  String zakatNextDue(Object date) {
    return 'Prochaine échéance : $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'Remarque : guide indicatif. Pour les cas particuliers (actions complexes, immobilier commercial...), consultez un savant.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'Prix locaux manuels ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'Le cours chez votre bijoutier local peut différer du cours mondial. Saisissez votre prix au gramme ou laissez vide.';

  @override
  String get zakatGold24PerGram => 'Or 24 carats par gramme';

  @override
  String get zakatSilverPerGram => 'Argent par gramme';

  @override
  String get zakatPickHawlHelp => 'Date où vos biens ont atteint le nissab';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'Zakat — Boshra\nTotal des biens imposables : $total $cur\nNissab ($nisabType) : $nisabVal $cur\nZakat due (2,5%) : $due $cur';
  }

  @override
  String get trackerTitle => 'Suivi des prières';

  @override
  String get trackerTimeNotStarted =>
      'L\'heure de cette prière n\'a pas encore commencé 🌙';

  @override
  String get trackerLearningHabits => '🧠 Apprentissage de vos habitudes';

  @override
  String get trackerLearningDesc =>
      'Enregistrez vos prières pendant au moins 5 jours et nous vous suggérerons des améliorations sur mesure (analyse 100% locale).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 Le Fajr vous échappe : $missed fois sur les $days derniers jours';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'Votre rappel pour dormir tôt est actif à $time chaque soir 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'Manquer le Fajr est souvent dû au coucher tardif. Voulez-vous un rappel pour dormir tôt chaque soir ?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'Activer ($time)';
  }

  @override
  String get trackerNotNow => 'Pas maintenant';

  @override
  String get trackerChangeTime => 'Changer l\'heure';

  @override
  String get trackerTurnOff => 'Désactiver';

  @override
  String get trackerPickAnotherTime => 'Choisir une autre heure';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer est souvent accomplie vers la fin de son heure';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'Le rappel doux pour $prayer arrive désormais plus tôt (au milieu plutôt qu\'à la fin).';
  }

  @override
  String get trackerGreatConsistency => '✨ Excellente régularité';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 Prière la moins régulière : $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'Aucune prière ne vous échappe régulièrement. Continuez ainsi !';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'Manquée $missed fois sur les $days derniers jours. Le rappel doux vous aide.';
  }

  @override
  String get trackerTurnOffNudge => 'Désactiver le rappel doux';

  @override
  String get trackerTurnOnNudge => 'Activer le rappel doux';

  @override
  String get trackerStopLearning => 'Arrêter l\'analyse des habitudes';

  @override
  String get trackerStartLearning => 'Analyser mes habitudes';

  @override
  String get trackerStartStreakToday => 'Commencez votre série aujourd\'hui';

  @override
  String trackerStreakDays(Object count) {
    return 'Série de $count jours, les cinq prières';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'Meilleure série : $best — cette semaine : $pct%';
  }

  @override
  String get trackerToday => 'Aujourd\'hui';

  @override
  String get trackerYesterday => 'Hier';

  @override
  String get trackerYourGarden => 'Votre jardin 🌳';

  @override
  String get trackerGardenDesc =>
      'Chaque prière a son arbre qui grandit à mesure que vous êtes assidu';

  @override
  String get trackerDayUnit => 'j';

  @override
  String get trackerTodayPrayers => 'Prières d\'aujourd\'hui';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'Prières du $date';
  }

  @override
  String get trackerPrayedMark => 'Priée ✓';

  @override
  String get trackerNotMarked => 'Non marquée';

  @override
  String get trackerThisWeek => 'Cette semaine';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'Total enregistré : $count prières';
  }

  @override
  String get gardenTitle => 'Mon jardin';

  @override
  String get gardenHomeCardTitle => 'Votre jardin de prières 🌳';

  @override
  String get gardenEnterFull => 'Entrer dans votre jardin complet 🌿';

  @override
  String get gardenTooEarlySeed => 'Trop tôt… la graine attend 🌱';

  @override
  String get gardenChooseMonth => 'Choisir le mois';

  @override
  String get gardenOf => 'Jardin de';

  @override
  String get gardenHijriSuffix => 'H';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count jours parfaits';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'Meilleure série $count';
  }

  @override
  String get gardenBlessedForest => 'Une forêt bénie';

  @override
  String gardenWeekNumber(Object num) {
    return 'Semaine $num';
  }

  @override
  String get gardenMsgFlourishing => 'Machallah ! Un jardin florissant 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'Un beau jardin — continuez pour en faire une forêt 🌿';

  @override
  String get gardenMsgWaterToday =>
      'Chaque prière arrose un arbre. Commencez dès aujourd\'hui 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'Le jardin vous attend… votre première prière plante le premier arbre 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'Priée ✓ à $time';
  }

  @override
  String get plantStatusPrayed => 'Priée ✓';

  @override
  String get plantStatusPending => 'Son heure est entrée — pas encore notée 💧';

  @override
  String get plantStatusMissed => 'Non notée — l\'arbre a besoin d\'eau';

  @override
  String get plantStatusUpcoming => 'Son heure n\'est pas encore venue 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'Un arbre fruitier ! $streak jours d\'affilée pour $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$streak jours consécutifs pour $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'Jour $streak de votre série sur $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'Chaque prière fait grandir l\'arbre — votre assiduité est son eau 💧';

  @override
  String get plantUndo => 'Annuler';

  @override
  String get plantWaterAction => 'Je l\'ai priée — arroser l\'arbre 💧';

  @override
  String get plantStageSeed => 'Graine';

  @override
  String get plantStageSprout => 'Pousse';

  @override
  String get plantStageSapling => 'Jeune pousse';

  @override
  String get plantStageYoungTree => 'Jeune arbre';

  @override
  String get plantStageTree => 'Arbre';

  @override
  String get plantStageFruitTree => 'Arbre fruitier';

  @override
  String get treeCherryBlossom => 'Cerisier en fleur';

  @override
  String get treeDatePalm => 'Palmier dattier';

  @override
  String get treeOrangeTree => 'Oranger';

  @override
  String get treePomegranate => 'Grenadier';

  @override
  String get treeCypress => 'Cyprès';

  @override
  String get weeklySummaryTitle => 'Résumé hebdomadaire';

  @override
  String get weeklyShareAsImage => 'Partager comme image';

  @override
  String get weeklyNoPrayersLogged =>
      'Aucune prière enregistrée cette semaine. Commencez depuis votre jardin sur l\'accueil 🌱';

  @override
  String get weeklyShareYourTree => 'Partager votre arbre de la semaine';

  @override
  String get weeklyNotificationHint =>
      'Chaque vendredi soir après l\'Isha, recevez une notification avec votre résumé hebdomadaire.';

  @override
  String get weeklyImageError => 'Impossible de créer l\'image, réessayez';

  @override
  String get weeklyCardTitle => 'Mon bilan hebdomadaire';

  @override
  String get weeklyCardTreeSubtitle => 'Mon arbre de prières cette semaine 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct% de mes prières accomplies à l\'heure';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'Prière la plus assidue : $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'Moins assidue : $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 $count jours consécutifs, toutes les prières';
  }

  @override
  String get weeklyCardAppBranding => 'Boshra — Adhan, Invocations & Coran';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'Vous avez accompli $total prières sur $max';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'la plus régulière : $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'la moins régulière : $prayer';
  }

  @override
  String get amLabel => 'AM';

  @override
  String get pmLabel => 'PM';

  @override
  String get exactAlarmPermissionTitle => 'Alarmes exactes';

  @override
  String get exactAlarmPermissionDesc =>
      'Garantit le déclenchement de l\'Adhan à la seconde exacte même lorsque l\'appareil est en veille';

  @override
  String get storagePermissionTitle => 'Stockage de l\'appareil';

  @override
  String get storagePermissionDesc =>
      'Pour enregistrer les récitations du Coran téléchargées et les écouter hors ligne';

  @override
  String get notificationsPermissionFullDesc =>
      'Pour envoyer les alertes de l\'Adhan, les rappels avant la prière et les Azkar quotidiens';

  @override
  String get noCommercialTrackingDesc =>
      'Boshra est 100% sans publicité, sans traqueurs commerciaux ni monétisation ; offerte comme aumône continue (Sadaqah Jariyah).';

  @override
  String get quranRecitationsFeatureDesc =>
      'Récitations émouvantes par de grands récitateurs avec Tafsir et téléchargements hors ligne';

  @override
  String get islamicRadiosFeatureTitle => 'Radios islamiques';

  @override
  String get islamicRadiosFeatureDesc =>
      'Diffusion en direct de plus de 165 stations de radio coraniques et islamiques 24h/24';

  @override
  String get prayerTimesFeatureDesc =>
      'Horaires de prière précis avec 9 voix de Muezzin, alertes avant prière et bannière d\'arrêt';

  @override
  String get smartTasbeehFeatureTitle => 'Tasbih intelligent';

  @override
  String get smartTasbeehFeatureDesc =>
      'Compteur numérique interactif avec retour haptique et sauvegarde des invocations';

  @override
  String get visitWebsite => 'Visitez notre site web';

  @override
  String get visitWebsiteDesc =>
      'Découvrez les fonctionnalités, récitations et plus';

  @override
  String get viewMoreOnWebsite => 'En savoir plus sur notre site web';

  @override
  String get pressBackAgainToExit => 'Appuyez à nouveau pour quitter';

  @override
  String get quickZakat => 'Zakat';

  @override
  String get quickMemorise => 'Mémoriser';

  @override
  String get quickGratitude => 'Gratitude';

  @override
  String get quickTheMoon => 'La Lune';

  @override
  String get discoverTitle => 'Découvrir';

  @override
  String get prophetsCampaignsTitle => 'Les batailles du Prophète ﷺ';

  @override
  String get todaysFunTitle => 'Défis du jour';

  @override
  String get guessCompanionTitle => 'Devine le Compagnon';

  @override
  String get todaysQuestionReady => 'Question du jour';

  @override
  String missedQuestionsCount(String count) {
    return '$count manquées';
  }

  @override
  String get doneCheck => 'Terminé ✓';

  @override
  String get nameOfTheDayTitle => 'Nom du jour';

  @override
  String get fridayChestTitle => 'Coffre du vendredi';

  @override
  String get readyToOpen => 'Prêt à ouvrir !';

  @override
  String get closedStatus => 'Fermé';

  @override
  String get myQuranMarksTitle => 'Mes repères du Coran';

  @override
  String get viewAll => 'Tout voir';

  @override
  String get prayerModeIqamaTitle => 'Mode prière et Iqama';

  @override
  String get prayerModeIqamaSub =>
      'Mode silencieux auto après l’Adhan + alerte d’Iqama';

  @override
  String get vibrationLightAlertsTitle => 'Alertes par vibration et lumière';

  @override
  String get vibrationLightAlertsSub =>
      'Facultatif — pour ne pas dépendre uniquement du son';

  @override
  String get willAdhanRingTitle => 'L’Adhan va-t-il sonner ?';

  @override
  String get willAdhanRingSub =>
      'Vérification complète de tout ce qui peut bloquer l’Adhan, correction en un clic';

  @override
  String get smartTasbihTitle => 'Tasbih intelligent';

  @override
  String get smartTasbihSub =>
      'Perles tactiles • dhikr après la prière • objectif quotidien et stats';

  @override
  String get zakatCalcTitle => 'Calculateur de Zakat';

  @override
  String get zakatCalcSub =>
      'Avec les cours de l’or et de l’argent dans votre devise + rappel annuel';

  @override
  String get prayerTrackerTitle => 'Suivi des prières';

  @override
  String get prayerTrackerSub =>
      'Enregistrez vos prières et faites grandir vos arbres';

  @override
  String get myGardenTitle => 'Mon jardin';

  @override
  String get myGardenSub =>
      'Un jardin mensuel hégirien — un arbre pour chaque prière';

  @override
  String get weeklySummarySub =>
      'Vos prières cette semaine et votre arbre à partager';

  @override
  String get shukranLillahTitle => 'Choukran Lillah';

  @override
  String get shukranLillahSub =>
      'Une question chaque soir : quel bienfait avez-vous remarqué ?';

  @override
  String get letterToMyselfTitle => 'Une lettre pour moi-même';

  @override
  String get letterToMyselfSub =>
      'Scellée jusqu’à la date hégirienne de votre choix';

  @override
  String get hijriDayStoryTitle => 'Histoire du jour hégirien';

  @override
  String get hijriDayStorySub =>
      'Un événement historique ou un bienfait pour chaque jour';

  @override
  String get campaignsBetaTitle => 'Les batailles du Prophète ﷺ';

  @override
  String get campaignsBetaSub =>
      'Scènes animées sur carte — à commencer par Badr';

  @override
  String get hijrahRoadBetaTitle => 'Sur le chemin de l’Hégire (bêta)';

  @override
  String get hijrahRoadBetaSub =>
      'Simulation interactive : marchez vers la grotte de Thawr';

  @override
  String get theMoonTitle => 'La Lune';

  @override
  String get theMoonSub => 'Phase lunaire et nuit d’observation du croissant';

  @override
  String get qiblaShadowTitle => 'Ombre de la Qibla';

  @override
  String get qiblaShadowSub => 'Le jour où le soleil est au zénith de la Kaaba';

  @override
  String get ongoingCharityTitle => 'Aumône continue (Sadaqa Jariya)';

  @override
  String get ongoingCharitySub =>
      'Partagez l’application avec votre code d’invitation';

  @override
  String get seasonThemeTitle => 'Ambiance du mois';

  @override
  String get seasonThemeSub =>
      'En Rajab : ciel lunaire, carte Rajab → Ramadan et couleurs apaisantes.';

  @override
  String get openRajabJourney => 'Ouvrir le voyage de Rajab';

  @override
  String get replayRajabIntro => 'Revoir la scène du croissant de Rajab';

  @override
  String get livingThemeTitle => 'Thème vivant';

  @override
  String get livingThemeSub =>
      'Aube, lever, midi, coucher… le soleil et la lune selon votre ville.';

  @override
  String get azkarSearchHint => 'Rechercher des Azkar (ex. : voyage, pluie)...';

  @override
  String get azkarNoResults => 'Aucun résultat trouvé';

  @override
  String get azkarEmptyCategory => 'Aucun Zikr trouvé dans cette catégorie.';

  @override
  String get storageAppData => 'Données de l’app';

  @override
  String get storageBoshraLimit => 'Limite de stockage de Boshra';

  @override
  String get radioLiveBadge => 'En direct';

  @override
  String get tafsirUnavailableNow =>
      'Désolé, le Tafsir est indisponible pour le moment.';

  @override
  String get privacyStatusActive => 'Actif';

  @override
  String get privacyStatusOff => 'Désactivé';

  @override
  String get privacyHeroTitle => 'Votre vie privée est un dépôt sacré';

  @override
  String get privacyHeroBody =>
      'Boshra est 100 % gratuit pour Allah, sans publicité ni pistage. Tout reste sur votre appareil, hormis le Courrier de Boshra facultatif si vous l’activez.';

  @override
  String get privacyBadgeNoAccount => 'Sans compte';

  @override
  String get privacyBadgeLocalDefault => 'Local par défaut';

  @override
  String get privacyBadgeZeroAds => 'Zéro publicité';

  @override
  String get termsOfficialDoc => 'Conditions officielles d’utilisation';

  @override
  String get termsUpdatedDec2026 => 'Boshra • Mis à jour : décembre 2026';

  @override
  String get termsKeyPrinciples => 'Résumé des principes clés :';

  @override
  String get termsPillFree => '100 % gratuit (Waqf)';

  @override
  String get termsPillNoAds => 'Zéro publicité';

  @override
  String get termsPillPrivacy => 'Confidentialité totale';

  @override
  String get termsPillVerified => 'Contenu vérifié';

  @override
  String get termsPillPost => 'Courrier de Boshra facultatif';

  @override
  String get termsPillVoice => 'Recherche vocale facultative';

  @override
  String get termsPostRulesSub => 'Règles d’utilisation et contenu sûr';

  @override
  String get termsPostAutoModeration =>
      'Les lettres sont filtrées automatiquement pour bloquer les propos offensants, données personnelles, liens et noms. Les destinataires peuvent signaler toute lettre pour suppression immédiate.';

  @override
  String get tafsirCachedOffline => 'Enregistré hors ligne';

  @override
  String get tafsirTypeExegesis => 'Tafsir';

  @override
  String get tafsirTypeTranslation => 'Traduction du sens';

  @override
  String tafsirSourceLabel(String source) {
    return 'Source : $source';
  }

  @override
  String get tafsirLoadError =>
      'Impossible de charger le Tafsir. Vérifiez votre connexion et réessayez.';

  @override
  String get tafsirRetry => 'Réessayer';

  @override
  String get qiblaUnsupportedTitle => 'Capteur de boussole indisponible';

  @override
  String get qiblaUnsupportedDesc =>
      'Votre appareil ne dispose pas de magnétomètre. Vous pouvez tout de même trouver la Qibla grâce à l’angle exact depuis le nord géographique.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° depuis le Nord géographique';
  }

  @override
  String get qiblaUsingCachedLocation =>
      'Utilisation de la dernière position enregistrée';

  @override
  String get radioSleepTitle => 'Minuteur de sommeil';

  @override
  String get radioSleepSubtitle =>
      'La radio s’arrête automatiquement après la durée choisie';

  @override
  String get radioSleepFade => 'Fondu sonore progressif';

  @override
  String get radioSleepFadeSub => 'Le volume baisse doucement avant l’arrêt';

  @override
  String get radioSleepCancel => 'Annuler le minuteur';

  @override
  String get radioSleepAdd15 => '+15 min';

  @override
  String radioSleepLeft(String time) {
    return 'Arrêt dans $time';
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
  String get radioAdhanPause => 'Mettre en pause lors de l’Adhan';

  @override
  String get radioAdhanPauseSub => 'Se met en pause puis reprend après l’Adhan';

  @override
  String get radioAdhanPaused => 'En pause pour l’Adhan';

  @override
  String get radioLiveStream => 'Diffusion en direct';

  @override
  String get radioStationsTitle => 'Stations';

  @override
  String get radioSearchHint => 'Rechercher un récitateur ou une station…';

  @override
  String get radioFilterAll => 'Tout';

  @override
  String get radioFilterFavorites => 'Favoris';

  @override
  String get radioFilterRecent => 'Récentes';

  @override
  String get radioNoResults => 'Aucun résultat';

  @override
  String get radioNoFavorites =>
      'Appuyez sur ♥ pour ajouter une station aux favoris';

  @override
  String get radioNoRecent => 'Vous n’avez pas encore écouté de station';

  @override
  String get radioAddFavorite => 'Ajouter aux favoris';

  @override
  String get radioRemoveFavorite => 'Retirer des favoris';

  @override
  String get radioRiwayaLabel => 'Lecture';

  @override
  String get radioReconnecting => 'Reconnexion…';

  @override
  String get radioPlaybackFailed =>
      'Impossible de lire cette station pour le moment';

  @override
  String get radioContinueListening => 'Continuer l’écoute';

  @override
  String get radioTapToPlay => 'Appuyez pour écouter';

  @override
  String get radioKindQuran => 'Coran';

  @override
  String get radioKindTafsir => 'Tafsir';

  @override
  String get radioKindLectures => 'Sîra et conférences';

  @override
  String get radioKindHadith => 'Hadith et fiqh';

  @override
  String get radioKindDhikr => 'Dhikr et roqya';

  @override
  String get radioKindTranslation => 'Traductions';

  @override
  String get radioKindNasheed => 'Anachids';

  @override
  String get radioRiwayaWarsh => 'Warch';

  @override
  String get radioRiwayaQalun => 'Qaloun';

  @override
  String get radioRiwayaDuri => 'Al-Douri';

  @override
  String get radioRiwayaSusi => 'Al-Soussi';

  @override
  String get radioRiwayaShuba => 'Chou\'ba';

  @override
  String get radioRiwayaBazzi => 'Al-Bazzi';

  @override
  String get radioRiwayaQunbul => 'Qounboul';

  @override
  String get homeRamadanLetterChip => '✉️ Lettre au Ramadan';

  @override
  String get homeAtYourAgeChip => '🎂 À ton âge';

  @override
  String get homeDuaJarChip => '🫙 Bocal d’invocations';

  @override
  String get homeDailyBlessingsChip => '🌴 Bienfaits du jour';

  @override
  String get khatmaAcceptedTitle => 'Qu’Allah accepte votre khatma 🎉';

  @override
  String get khatmaStartTitle => 'Commencez votre khatma';

  @override
  String get khatmaStartSub =>
      'Un wird quotidien adapté à votre temps avec suivi de progrès.';

  @override
  String get khatmaTodayWirdTitle => 'Wird du Coran aujourd’hui';

  @override
  String khatmaStartsOn(String date) {
    return 'Commence le $date';
  }

  @override
  String get khatmaTodayDone => 'Wird du jour terminé ✓';

  @override
  String khatmaPagesLeft(String count) {
    return '$count pages restantes';
  }

  @override
  String get khatmaContinueBtn => 'Lire';

  @override
  String marksViewAllCount(String count) {
    return 'Voir tous les repères ($count)';
  }

  @override
  String get marksEmptyTitle => 'Enregistrez vos versets favoris';

  @override
  String get marksEmptyDesc =>
      'Appuyez sur un verset pendant la lecture pour ajouter un signet, un surlignage ou une note.';

  @override
  String get ayahLabel => 'Verset';

  @override
  String get unknownLabel => 'Inconnu';

  @override
  String get termsQuestionsPrompt => 'Des questions sur ces conditions ?';

  @override
  String get emailAction => 'E-mail';

  @override
  String get sadaqaTitle => 'Aumône continue';

  @override
  String get sadaqaNarratedMuslim => 'Rapporté par Mouslim';

  @override
  String get sadaqaYourInviteCode => 'Votre code d’invitation';

  @override
  String get sadaqaCodeCopied => 'Code copié';

  @override
  String get sadaqaShareApp => 'Partager l’application';

  @override
  String get sadaqaShareWhatsApp => 'Partager sur WhatsApp';

  @override
  String get sadaqaFirstSharePrompt => 'Faites votre premier partage 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'Vous avez partagé $count fois — qu’Allah l’accepte';
  }

  @override
  String get sadaqaFriendCodePrompt => 'Vous avez le code d’un ami ?';

  @override
  String get sadaqaInvalidCode => 'Code invalide (ex. BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'C’est votre propre code';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'Invitation $code enregistrée — qu’Allah le récompense';
  }

  @override
  String get gratitudeTitle => 'Merci à Allah';

  @override
  String get gratitudePrompt =>
      'Quel bienfait avez-vous remarqué aujourd’hui ? 🤍';

  @override
  String get gratitudeHint =>
      'ex. une tasse de thé au calme, un appel de ma mère…';

  @override
  String get gratitudeSavedLabel => 'Enregistré ✓ — Alhamdulillah';

  @override
  String get gratitudeNightlyTitle => 'Une question chaque soir';

  @override
  String get gratitudeNightlySub =>
      'Une notification calme une heure après Isha (ignorée si déjà écrit aujourd’hui)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'Carte de gratitude — $month $year H';
  }

  @override
  String get gratitudeMonthEmpty =>
      'Aucun bienfait écrit ce mois-ci. Votre première ligne lance la carte 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count bienfaits ce mois-ci — à la fin du mois votre carte est prête à partager.';
  }

  @override
  String get gratitudeShareCard => 'Partager la carte du mois';

  @override
  String get gratitudeHistoryTitle => 'Vos bienfaits';

  @override
  String get gratitudeDeviceOnlyNote =>
      'Tout ce que vous écrivez reste uniquement sur votre appareil.';

  @override
  String get gratitudeImageError => 'Impossible de créer l’image';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'Bienfaits de $month $year H';
  }

  @override
  String get gratitudeCardSubtitle => 'Alhamdulillah pour Ses bienfaits 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'et $count de plus…';
  }

  @override
  String get gratitudeCardFooter => 'Application Boshra';

  @override
  String get treasureTitle => 'Coffre au trésor';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ Ma collection ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'Votre coffre du vendredi est prêt !';

  @override
  String get treasureClosedTitle => 'Le coffre est fermé';

  @override
  String get treasureReadySub =>
      'Une surprise dedans : une invocation rare, un fait ou un récit';

  @override
  String treasureNextInDays(String days) {
    return 'Prochain coffre dans $days jour(s)';
  }

  @override
  String get treasureOpenBtn => 'Ouvrir le coffre';

  @override
  String get treasureLocked => 'Verrouillé';

  @override
  String get treasureKindDua => '🤲 Invocation';

  @override
  String get treasureKindFact => '💡 Savoir';

  @override
  String get treasureKindStory => '📖 Récit';

  @override
  String get treasureRarityRare => 'Rare ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'Spécial ⭐⭐';

  @override
  String get treasureRarityCommon => 'Commun ⭐';

  @override
  String get treasureNewBanner => '🎉 Nouveau trésor !';

  @override
  String get namesOfAllahTitle => 'Les Noms d’Allah';

  @override
  String get namesTestYourself => 'Testez-vous';

  @override
  String namesMemorizedProgress(String done, String total) {
    return '$done sur $total mémorisés';
  }

  @override
  String get namesFilterMemorized => 'Mémorisés';

  @override
  String get namesFilterRemaining => 'Restants';

  @override
  String get namesMemorizedCheck => 'Mémorisé ✓';

  @override
  String get namesMarkMemorized => 'Je l’ai mémorisé';

  @override
  String get namesLearnMore => 'En savoir plus';

  @override
  String namesPracticeScore(String score, String total) {
    return 'Votre score : $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'Quel Nom d’Allah signifie :';

  @override
  String get copiedToClipboard => 'Copié';

  @override
  String get copy => 'Copier';

  @override
  String get save => 'Enregistrer';

  @override
  String get back => 'Retour';

  @override
  String get adhanChooseMuadhin => 'Choisir le muezzin';

  @override
  String get adhanMuadhinDesc =>
      'Le muezzin sélectionné retentit à l’heure de la prière.';

  @override
  String get defaultLabel => 'Par défaut';

  @override
  String get placeSearchHint =>
      'Rechercher une ville, un quartier ou une adresse…';

  @override
  String get placeLocateFailed =>
      'Impossible de localiser ce lieu, essayez-en un autre';

  @override
  String placeNoResults(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get mapCurrentLocFailed =>
      'Impossible d’obtenir votre position actuelle';

  @override
  String get mapPrayerLocationLabel => 'Position des horaires de prière';

  @override
  String get mapFindingName => 'Recherche du nom…';

  @override
  String get mapPointOnMap => 'Point sur la carte';

  @override
  String get mapConfirmLocation => 'Confirmer cette position';

  @override
  String get locHelpServiceOff =>
      'Le service de localisation (GPS) est désactivé';

  @override
  String get locHelpPermissionDenied =>
      'L’autorisation de localisation n’est pas accordée';

  @override
  String get locHelpMockLocation => 'Le téléphone utilise une position fictive';

  @override
  String get locHelpTzMismatch =>
      'La position ne correspond pas au fuseau horaire de l’appareil';

  @override
  String get locHelpInaccurate => 'Impossible d’obtenir une position précise';

  @override
  String get locHelpIntro =>
      'Essayez ces étapes dans l’ordre (résout ~95 % des cas) :';

  @override
  String get locHelpStepCommon =>
      'Assurez-vous que la localisation est activée dans les réglages rapides.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'Paramètres → Localisation → activez Précision de la localisation Google.';

  @override
  String get locHelpStepAppPerm =>
      'Paramètres → Applications → Boshra → Autorisations → Position : En cours d’utilisation + Position précise.';

  @override
  String get locHelpStepBattery =>
      'Paramètres → Batterie → Boshra → autoriser l’activité en arrière-plan sans restriction.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'Paramètres → Localisation → Services de localisation → Améliorer la précision : activez Wi-Fi et Bluetooth.';

  @override
  String get locHelpStepPowerSaving =>
      'Désactivez temporairement l’économie d’énergie, appuyez sur Réessayer et attendez ~20 s près d’une fenêtre.';

  @override
  String get locHelpStepMockOff =>
      'Si une application de position fictive est activée dans les options développeur, désactivez-la.';

  @override
  String get locHelpStepHuawei =>
      'Activez : Paramètres → Localisation → Avancé → Améliorer la précision.';

  @override
  String get locHelpOpenAccuracy => 'Ouvrir les réglages de précision';

  @override
  String get locHelpOpenAppSettings => 'Paramètres de l’app (autorisations)';

  @override
  String get locHelpChooseCity =>
      'Choisir la ville manuellement (100 % fiable)';

  @override
  String get ayahSajdaNote =>
      'Ce verset est un lieu de prosternation (sajdat al-tilâwa).';

  @override
  String get ayahPlayFromHere => 'Lire à partir d’ici (suivre la récitation)';

  @override
  String get ayahMarkHighlightNote => 'Signet · surlignage · note';

  @override
  String get surahInfoFetchFailed =>
      'Désolé, impossible de récupérer les informations de cette sourate.';

  @override
  String get surahInfoServerError =>
      'Une erreur est survenue lors de la connexion au serveur.';

  @override
  String get storageOf3Gb => 'sur 3 Go';

  @override
  String get prayerLocUpdatedPrecisely =>
      'Position mise à jour avec précision ✓';

  @override
  String get prayerLocManual => 'Choisie manuellement';

  @override
  String get prayerLocDefault => 'Position par défaut (imprécise)';

  @override
  String get prayerLocNetwork =>
      'Approximative (réseau) — veuillez confirmer votre ville';

  @override
  String get prayerLocCached => 'Dernière position enregistrée';

  @override
  String get prayerLocAutoGps => 'Automatique (GPS)';

  @override
  String get prayerAlertTypeTitle => 'Type d’alerte par prière';

  @override
  String get prayerAlertTypeSub =>
      'Adhan complet / alerte courte / silencieux — avec aperçu';

  @override
  String get openAction => 'Ouvrir';

  @override
  String get checkNowAction => 'Vérifier maintenant';

  @override
  String get willAdhanWorkSub =>
      'Vérifier les autorisations, la batterie, la position et la planification';

  @override
  String get chooseYourCityAction => 'Choisir votre ville';

  @override
  String get updateMyLocationAction => 'Mettre à jour ma position';

  @override
  String get showOnMapAction => 'Afficher sur la carte';

  @override
  String get changeCityAction => 'Changer de ville';

  @override
  String get wrongLocationAction => 'Position incorrecte ?';

  @override
  String get fridayRemindersTitle => 'Rappels du vendredi';

  @override
  String get fridayRemindersSub =>
      '5 rappels : prières sur le Prophète ﷺ et sourate Al-Kahf (jeudi soir → Asr)';

  @override
  String get fridayRemindersTimes =>
      'Jeu après Isha · avant Fajr · lever du soleil · après Dhuhr · après Asr';

  @override
  String get aboutTitle => 'À propos de Boshra';

  @override
  String get aboutTagline =>
      'Votre compagnon islamique quotidien • 100 % gratuit et sans publicité';

  @override
  String get aboutMissionTitle => 'Notre mission';

  @override
  String get aboutMissionBody =>
      'Boshra a été conçu comme votre sanctuaire spirituel apaisant : horaires de prière et Adhan précis, lecture et méditation du Coran, suivi des prières via votre jardin et l’oiseau Bushra, quiz des Compagnons et les 99 Noms d’Allah — le tout sans publicité ni distraction.';

  @override
  String get aboutCoreFeatures => 'Fonctionnalités principales';

  @override
  String get aboutFeatQuranTitle => 'Saint Coran et Tafsir';

  @override
  String get aboutFeatQuranSub =>
      'Écriture othmanienne, Tafsir accessible, index des sourates et suivi de khatma.';

  @override
  String get aboutFeatAudioTitle =>
      'Récitations audio et téléchargements hors ligne';

  @override
  String get aboutFeatAudioSub =>
      'Récitations apaisantes de grands récitateurs avec téléchargement complet hors ligne.';

  @override
  String get aboutFeatPrayerTitle => 'Horaires de prière précis et Adhan';

  @override
  String get aboutFeatPrayerSub =>
      'Calcul précis, 9 voix de muezzins, bannière interactive et rappels avant la prière.';

  @override
  String get aboutFeatBirdTitle => 'L’oiseau compagnon Bushra';

  @override
  String get aboutFeatBirdSub =>
      'Un compagnon interactif qui partage vos prières, visite la mosquée et rapporte des hadiths.';

  @override
  String get aboutFeatGardenTitle => 'Jardin des prières et séries';

  @override
  String get aboutFeatGardenSub =>
      'Un jardin spirituel avec un arbre par prière qui fleurit grâce à votre assiduité.';

  @override
  String get aboutFeatQuizTitle => 'Quiz des Compagnons (365 jours)';

  @override
  String get aboutFeatQuizSub =>
      'Une question quotidienne sur la Sîra avec niveaux, points et médailles.';

  @override
  String get aboutFeatNamesTitle => 'Les 99 Noms d’Allah';

  @override
  String get aboutFeatNamesSub =>
      'Découvrez les sens, explications et méditations des 99 Noms Divins.';

  @override
  String get aboutFeatChestTitle =>
      'Coffre du vendredi et trésors hebdomadaires';

  @override
  String get aboutFeatChestSub =>
      'Cadeaux hebdomadaires du vendredi, sunnas prophétiques et rappels spirituels.';

  @override
  String get aboutFeatTasbihTitle => 'Tasbih intelligent et Azkar';

  @override
  String get aboutFeatTasbihSub =>
      'Invocations du matin et du soir, Citadelle du Musulman et tasbih numérique haptique.';

  @override
  String get aboutFeatQiblaTitle => 'Boussole précise de la Qibla';

  @override
  String get aboutFeatQiblaSub =>
      'Boussole en temps réel indiquant avec précision la direction de la Sainte Kaaba.';

  @override
  String get aboutFeatRadioTitle => '165+ radios islamiques en direct';

  @override
  String get aboutFeatRadioSub =>
      'Diffusion 24h/24 des stations de Coran, Tafsir et émissions islamiques.';

  @override
  String get aboutFeatBattlesTitle => 'Simulateurs interactifs des batailles';

  @override
  String get aboutFeatBattlesSub =>
      'Visualisation animée et récit historique des grandes batailles de l’Islam.';

  @override
  String get aboutFeatThemeTitle => 'Thème ciel vivant';

  @override
  String get aboutFeatThemeSub =>
      'Dégradés dynamiques qui s’harmonisent avec le lever, le coucher du soleil et le ciel.';

  @override
  String get aboutConnectSection => 'Partager et contacter';

  @override
  String get aboutRateTitle => 'Noter Boshra sur Google Play';

  @override
  String get aboutRateSub =>
      'Votre avis 5 étoiles aide davantage de musulmans à découvrir Boshra';

  @override
  String get aboutShareTitle => 'Partager Boshra avec vos proches';

  @override
  String get aboutShareSub =>
      'Partagez la récompense en faisant connaître l’app à vos proches';

  @override
  String get aboutShareMessage =>
      'Boshra : votre compagnon islamique quotidien avec Coran, Adhan et Azkar — 100 % gratuit et sans publicité :\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'Assistance WhatsApp';

  @override
  String get aboutWhatsappSub =>
      'Suggérez des fonctionnalités ou envoyez vos remarques';

  @override
  String get aboutEmailTitle => 'Écrire au développeur';

  @override
  String get aboutLicensesTitle => 'Licences open source';

  @override
  String get aboutLicensesSub =>
      'Bibliothèques open source utilisées dans Boshra';

  @override
  String get aboutLegalese =>
      'Boshra est un waqf gratuit pour Allah • Dédié à la Oumma';

  @override
  String get aboutDevelopedBy => 'Développé par';

  @override
  String get aboutDeveloperName => 'Ing. Mahmoud Ashraf';

  @override
  String get aboutDedicationBadge => 'Sadaqah Jariyah • En douce mémoire';

  @override
  String get aboutDedicationPerson =>
      'Veuillez prier pour la miséricorde et le pardon de la défunte :\nBoshra Mohamed';

  @override
  String get aboutDedicationDua =>
      '« Qu’Allah lui accorde Sa vaste miséricorde et Son pardon, illumine sa demeure et l’admette au plus haut Paradis (Al-Firdaws) sans jugement. »';

  @override
  String get aboutClosingDua =>
      '« Ô Allah, rends cette œuvre purement pour Ta Noble Face et une aumône continue pour moi, mes parents et tous ceux qui contribuent à la diffuser. »';

  @override
  String aboutVersionLine(String build, String version) {
    return 'Version $version (Build $build)';
  }

  @override
  String get aboutFooterLove => 'Conçu avec dévouement pour la Oumma 🤍';

  @override
  String get privacyPermsSectionTitle =>
      'Autorisations et raisons de leur utilisation';

  @override
  String get privacyPermsSectionSub =>
      'Nous demandons uniquement les autorisations essentielles aux fonctions religieuses :';

  @override
  String get privacyPermLocationTitle => 'Accès à la position (Optionnel)';

  @override
  String get privacyPermLocationReason =>
      'Optionnel — utilisé pour les horaires de prière, la Qibla (localement) et les mosquées proches. Vous pouvez refuser et choisir votre ville manuellement à tout moment.';

  @override
  String get privacyPermLocationStatus => 'Optionnel • Ville manuelle';

  @override
  String get privacyPermNotifTitle => 'Autorisation de notifications';

  @override
  String get privacyPermNotifReason =>
      'Pour diffuser l’Adhan, les rappels avant la prière, les Azkar quotidiens et les avis du Courrier de Boshra si activé.';

  @override
  String get privacyPermNotifStatus => 'Alertes Adhan';

  @override
  String get privacyPermAlarmTitle => 'Autorisation d’alarmes exactes';

  @override
  String get privacyPermAlarmReason =>
      'Requis sur Android pour déclencher l’Adhan à la seconde près, même en veille.';

  @override
  String get privacyPermAlarmStatus => 'Heure exacte';

  @override
  String get privacyPermStorageTitle => 'Accès au stockage';

  @override
  String get privacyPermStorageReason =>
      'Pour enregistrer les récitations du Coran téléchargées et les écouter hors ligne.';

  @override
  String get privacyPermStorageStatus => 'Audio hors ligne';

  @override
  String get privacyPermMicTitle => 'Microphone et recherche vocale';

  @override
  String get privacyPermMicReason =>
      'Optionnel, uniquement pour la recherche vocale dans le Coran. Votre voix n’est jamais enregistrée ni stockée.';

  @override
  String get privacyPermMicStatus => 'Optionnel • Recherche seule';

  @override
  String get privacyPermBatteryTitle => 'Exclusion de l’économie de batterie';

  @override
  String get privacyPermBatteryReason =>
      'Empêche Android de retarder ou couper les alarmes d’Adhan en arrière-plan.';

  @override
  String get privacyPermBatteryStatus => 'Arrière-plan';

  @override
  String get privacyGuaranteesTitle =>
      'Garanties de données et confidentialité';

  @override
  String get privacyGuaranteesSub =>
      'Des principes sur lesquels nous ne transigeons jamais :';

  @override
  String get privacyGuarLocalTitle => 'Vos données restent sur votre appareil';

  @override
  String get privacyGuarLocalDesc =>
      'Vos prières, votre jardin, vos points de quiz, vos khatmas et vos tasbihs restent uniquement sur votre appareil, hormis le Courrier de Boshra optionnel.';

  @override
  String get privacyGuarNoAdsTitle => '100 % non commercial et sans publicité';

  @override
  String get privacyGuarNoAdsDesc =>
      'Aucun réseau publicitaire, aucun traqueur commercial et aucune monétisation. Un waqf pur pour Allah.';

  @override
  String get privacyGuarRadioTitle => 'Flux publics et autorisés';

  @override
  String get privacyGuarRadioDesc =>
      'Les radios et audios du Coran proviennent de flux islamiques publics et fiables sans publicité.';

  @override
  String get privacyGuarExternalTitle => 'Services externes et GPS vs IP';

  @override
  String get privacyGuarExternalDesc =>
      'Boshra ne stocke pas votre position sur un serveur. Les coordonnées sont envoyées directement à AlAdhan, Open-Meteo ou Google Maps/OpenStreetMap uniquement lors de l’utilisation de ces fonctions.';

  @override
  String get privacyZeroServerTitle =>
      'Aucun contact serveur avant votre consentement';

  @override
  String get privacyZeroServerDesc =>
      'Firebase et les jetons de notification ne sont jamais initialisés ni envoyés sans votre accord explicite dans le Courrier de Boshra.';

  @override
  String get privacyManageTitle => 'Gérer les autorisations';

  @override
  String get privacyOpenAppPermsTitle =>
      'Ouvrir les paramètres d’autorisations';

  @override
  String get privacyOpenAppPermsSub =>
      'Modifier les autorisations de position, micro, stockage et notifications';

  @override
  String get privacySystemNotifTitle => 'Paramètres de notifications système';

  @override
  String get privacySystemNotifSub =>
      'Configurer les canaux, sons d’Adhan et bannières d’écran verrouillé';

  @override
  String get privacyReadTermsTitle => 'Lire les conditions générales complètes';

  @override
  String get privacyReadTermsSub =>
      'Conditions officielles d’utilisation et contenu religieux';

  @override
  String get privacyFooterNote =>
      'Nous protégeons votre vie privée et vos données comme les nôtres. Qu’Allah accepte nos bonnes œuvres.';

  @override
  String get tasbihTitle => 'Tasbih intelligent';

  @override
  String tasbihGoalReached(String goal) {
    return 'Macha Allah ! Objectif quotidien de $goal atteint 🎯';
  }

  @override
  String get tasbihNewBadge => 'Nouveau badge';

  @override
  String get tasbihYourGift => 'Votre cadeau';

  @override
  String get tasbihMayAllahAccept => 'Qu’Allah l’accepte 🤍';

  @override
  String get tasbihSeqComplete =>
      'Série terminée — qu’Allah l’accepte.\nPour compléter à 100 : « La ilaha illallah wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay’in qadir »';

  @override
  String get tasbihNextLabel => 'Suivant';

  @override
  String get tasbihRestartTitle => 'Repartir de zéro ?';

  @override
  String get tasbihRestartBody =>
      'Votre total cumulé reste conservé dans les statistiques.';

  @override
  String get tasbihRestartAction => 'Réinitialiser';

  @override
  String get tasbihSeqFixedToast =>
      'Le nombre est fixe pendant la série après la prière';

  @override
  String get tasbihEyesFreeToast => 'Mode sans regarder — appuyez n’importe où';

  @override
  String get tasbihEyesFreeTip => 'Mode sans regarder';

  @override
  String get tasbihStatsTip => 'Statistiques';

  @override
  String get tasbihSugFriday =>
      'C’est vendredi — multipliez les prières sur le Prophète ﷺ';

  @override
  String get tasbihSugMorning => 'Matin : Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugEvening => 'Soir : Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugNight => 'Terminez votre journée par l’istighfar';

  @override
  String get tasbihSugTahlil => 'Le meilleur dhikr : La ilaha illallah';

  @override
  String get tasbihEndSetTip => 'Terminer la série';

  @override
  String tasbihGoalRaised(String goal) {
    return 'Objectif quotidien porté à $goal 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count tours terminés';
  }

  @override
  String get tasbihUndoTip => 'Annuler un grain';

  @override
  String tasbihRoundPill(String count) {
    return 'Tour : $count';
  }

  @override
  String get tasbihOpenCount => 'Comptage libre';

  @override
  String get tasbihResetTip => 'Réinitialiser';

  @override
  String get tasbihGestureHint =>
      'Appuyez n’importe où · ou glissez vers le haut';

  @override
  String get tasbihExitTip => 'Quitter';

  @override
  String get tasbihTodayWord => 'aujourd’hui';

  @override
  String get tasbihMyOwnDhikr => 'Mon propre dhikr';

  @override
  String get tasbihTypeDhikrHint => 'Écrivez votre dhikr ou invocation';

  @override
  String get addAction => 'Ajouter';

  @override
  String get tasbihCustomCountTitle => 'Nombre personnalisé';

  @override
  String get tasbihCustomCountHint => 'ex. 700';

  @override
  String get doneAction => 'Terminé';

  @override
  String get tasbihChooseDhikr => 'Choisissez votre dhikr';

  @override
  String get tasbihAfterPrayerSet => 'Série après la prière';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'Aujourd’hui $today · Total $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'Supprimer ce dhikr ?';

  @override
  String get tasbihRoundSizeTitle => 'Taille du tour';

  @override
  String get tasbihOpenInfinity => 'Libre ∞';

  @override
  String get tasbihCustomLabel => 'Personnalisé';

  @override
  String get tasbihSettingsTitle => 'Paramètres du tasbih';

  @override
  String get tasbihHapticsLabel => 'Vibration à chaque grain';

  @override
  String get tasbihHapticOff => 'Désactivé';

  @override
  String get tasbihHapticSoft => 'Douce';

  @override
  String get tasbihHapticStrong => 'Forte';

  @override
  String get tasbihClickSound => 'Son de clic doux';

  @override
  String get tasbihDailyGoalLabel => 'Objectif quotidien';

  @override
  String get tasbihBeadMaterialLabel =>
      'Matière des grains — débloquée par les badges';

  @override
  String get tasbihNewTag => 'Nouveau';

  @override
  String get tasbihBadgeEarned => 'Bravo — badge obtenu ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'Récompenses de ce badge';

  @override
  String get tasbihUseItAction => 'Utiliser';

  @override
  String get tasbihStatsTitle => 'Statistiques du tasbih';

  @override
  String get tasbihLast7Days => '7 derniers jours';

  @override
  String get tasbihLast12Weeks => '12 dernières semaines';

  @override
  String get tasbihByDhikr => 'Par dhikr';

  @override
  String get tasbihYourBadges => 'Vos badges';

  @override
  String get tasbihAllTimeTitle => 'Votre total de tasbih';

  @override
  String get tasbihTitlePrefix => 'Titre';

  @override
  String get tasbihAllMilestonesPassed =>
      'Vous avez franchi tous les paliers — qu’Allah vous bénisse 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return 'Plus que $left pour atteindre $target';
  }

  @override
  String get tasbihThisWeek => 'Cette semaine';

  @override
  String get tasbihDayStreak => 'Jours de suite';

  @override
  String get tasbihBestStreak => 'Meilleure série';

  @override
  String get tasbihRoundsLabel => 'Tours faits';

  @override
  String get tasbihBestDay => 'Meilleur jour';

  @override
  String get tasbihGoalsReached => 'Objectifs atteints';

  @override
  String get tasbihSalawatLabel => 'Salawat';

  @override
  String get tasbihBadgesLabel => 'Badges';

  @override
  String get tasbihLessLabel => 'Moins';

  @override
  String get tasbihMoreLabel => 'Plus';

  @override
  String get tasbihEmptyStats =>
      'Comptez votre premier tasbih et chaque dhikr apparaîtra ici 🌱';

  @override
  String get tasbihOtherAdhkar => 'Autres adhkar';

  @override
  String get tasbihNextReward => 'Votre prochaine récompense';

  @override
  String get tasbihLeftWord => 'Reste';

  @override
  String get tasbihShareCardTitle => 'Mon tasbih sur Boshra';

  @override
  String get tasbihShareTodaySub => 'tasbih aujourd’hui';

  @override
  String get deleteAction => 'Supprimer';

  @override
  String get settingsLabel => 'Paramètres';

  @override
  String get todayLabel => 'Aujourd’hui';

  @override
  String get shareAchievementTip => 'Partager';

  @override
  String get loadingEllipsis => 'Chargement…';

  @override
  String get stopAction => 'Arrêter';

  @override
  String get readerFollowAlongTip => 'Suivre la récitation';

  @override
  String get readerRepeatTip => 'Répéter';

  @override
  String get readerRepeatEachAyah => 'Répéter chaque verset';

  @override
  String get readerRepeatEachSub => 'Idéal pour mémoriser et réviser.';

  @override
  String get readerRepeatOff => 'Non';

  @override
  String get readerRepeatEndless => 'Infini ∞';

  @override
  String get readerLoopSurah => 'Répéter la sourate';

  @override
  String get readerAutoNextSurah =>
      'Passer automatiquement à la sourate suivante';

  @override
  String get readerSleepChip => 'Sommeil';

  @override
  String get readerEndOfSurah => 'Fin de la sourate';

  @override
  String get readerAtEndOfSurah => 'À la fin de la sourate';

  @override
  String get readerBgLabel => 'Arrière-plan';

  @override
  String get readerThemeAuto => 'Auto';

  @override
  String get readerThemePaper => 'Papier chaud';

  @override
  String get readerThemeWarmNight => 'Nuit douce';

  @override
  String get readerThemeBlack => 'Noir';

  @override
  String get readerThemeSky => 'Suivre le ciel';

  @override
  String get readerThemeSkyHint =>
      'Passe automatiquement en mode nuit douce du Maghrib au Fajr selon votre position.';

  @override
  String get readerFontLabel => 'Police';

  @override
  String get readerFontSizeLabel => 'Taille du texte';

  @override
  String get readerLineSpacingLabel => 'Interligne';

  @override
  String get readerTajweedTitle => 'Couleurs de Tajwid';

  @override
  String get readerTajweedSub =>
      'Les couleurs proviennent d’un texte de Tajwid vérifié.';

  @override
  String get readerTajweedMissingTitle => 'Données de Tajwid non installées';

  @override
  String get readerTajweedMissingBody =>
      'Les données de Tajwid ne sont pas encore incluses afin de préserver la précision.';

  @override
  String get readerAutoScrollTitle => 'Défilement automatique';

  @override
  String get readerFocusModeTitle => 'Mode concentration';

  @override
  String get readerFocusModeSub =>
      'Masque les barres supérieure et inférieure. Touchez l’icône d’œil pour revenir.';

  @override
  String get okAction => 'OK';

  @override
  String get marksScreenTitle => 'Mes repères';

  @override
  String get marksNewCollection => 'Nouvelle collection';

  @override
  String get marksCollectionNameHint => 'Nom';

  @override
  String get marksCollectionLabel => 'Collection';

  @override
  String get marksHighlightColorLabel => 'Couleur de surlignage';

  @override
  String get marksNoteOptionalLabel => 'Note (optionnel)';

  @override
  String get marksDeleteCollectionTitle => 'Supprimer la collection ?';

  @override
  String get marksDeleteCollectionBody =>
      'Ses repères seront déplacés vers « Signets ».';

  @override
  String get marksEmptyScreenHint =>
      'Aucun repère pour le moment.\nAppuyez sur un verset pendant la lecture puis « Signet · surlignage · note ».';

  @override
  String get editAction => 'Modifier';

  @override
  String get marksListenAndFollow => 'Écouter et suivre';

  @override
  String get moodAyahTitle => 'Verset pour votre état';

  @override
  String get moodHowDoYouFeel => 'Comment vous sentez-vous maintenant ?';

  @override
  String get moodChooseSub =>
      'Choisissez et nous afficherons des versets adaptés.';

  @override
  String get moodWriteGratitude => 'Écrire votre gratitude du jour';

  @override
  String get moodShuffle => 'Mélanger';

  @override
  String get moodAudioError => 'Impossible de lire l’audio';

  @override
  String get readingStatsTitle => 'Mes statistiques';

  @override
  String get readingStatsTodayTime => 'Aujourd’hui';

  @override
  String get readingStatsAyahsRead => 'Versets lus/écoutés';

  @override
  String get readingStatsCalendar => 'Calendrier de lecture';

  @override
  String readingStatsYourYear(String year) {
    return 'Votre $year avec le Coran';
  }

  @override
  String get readingStatsShareSummary => 'Partager votre résumé';

  @override
  String get readingStatsShareFailed => 'Échec du partage';

  @override
  String readingStatsMyYear(String year) {
    return 'Mon $year avec le Coran';
  }

  @override
  String get readingStatsWithQuran => 'avec le Coran';

  @override
  String get readingStatsAyahsWord => 'versets';

  @override
  String get readingStatsActiveDays => 'jours actifs';

  @override
  String get readingStatsMostVisited => 'Sourate la plus lue';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'Khatmas terminées : $count';
  }

  @override
  String get khatmaPlanTitle => 'Plan de khatma';

  @override
  String get khatmaSetupHeadline =>
      'Commencez une khatma adaptée à votre rythme';

  @override
  String get khatmaSetupSub =>
      'Nous répartissons les 604 pages du Mushaf et suivons votre avancée automatiquement.';

  @override
  String get khatmaPreset30Days => 'Khatma en 30 jours';

  @override
  String get khatmaPresetRamadan => 'Khatma du Ramadan';

  @override
  String get khatmaPreset3Months => 'Khatma en 3 mois';

  @override
  String get khatmaPresetCustom => 'Durée personnalisée';

  @override
  String khatmaDaysCount(String days) {
    return '$days jours';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'Votre wird quotidien ≈ $pages pages';
  }

  @override
  String get khatmaStartDate => 'Date de début';

  @override
  String get khatmaStartFromLast => 'Reprendre là où je me suis arrêté';

  @override
  String get khatmaStartFromLastSub => 'Sinon nous commençons du début.';

  @override
  String get khatmaRemindAfterFajr => 'Me rappeler après le Fajr';

  @override
  String get khatmaAfterFajrBy => 'Après le Fajr de';

  @override
  String get khatmaStartBtn => 'Démarrer la khatma';

  @override
  String khatmaAheadBy(String pages) {
    return 'En avance de $pages pages';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'En retard de $pages pages';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'Jour $day sur $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target pages';
  }

  @override
  String get khatmaTodayWirdShort => 'Wird du jour';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'Vous avez manqué $behind pages. Lisez $remaining aujourd’hui ou répartissez-les ($perDay pages/jour).';
  }

  @override
  String get khatmaRespawnPlan => 'Réajuster le plan';

  @override
  String get khatmaOverdueNotice =>
      'La durée est écoulée avec des pages restantes. Continuer sur 7 jours ?';

  @override
  String get yesAction => 'Oui';

  @override
  String get khatmasWord => 'Khatmas';

  @override
  String get khatmaLast10NightsTitle =>
      'Rappel des dix dernières nuits du Ramadan';

  @override
  String get khatmaLast10NightsSub =>
      'Notification chaque soir après Isha mettant en avant les nuits impaires.';

  @override
  String get khatmaFinishedBtn => 'J’ai terminé';

  @override
  String get khatmaDeletePlan => 'Supprimer le plan';

  @override
  String get khatmaDeletePlanBody =>
      'Votre progression dans ce plan sera supprimée.';

  @override
  String get khatmaDuaText =>
      'Ô Allah, fais-moi miséricorde par le Coran et fais-en pour moi un guide, une lumière et une miséricorde.';

  @override
  String get khatmaStartNewBtn => 'Commencer une nouvelle khatma';

  @override
  String get quranSajdaToast =>
      '۩ Lieu de prosternation — il est recommandé de se prosterner en l’entendant.';

  @override
  String get quranCloseSurahTip => 'Fermer la sourate';

  @override
  String get quranSearchTip => 'Rechercher dans le Coran';

  @override
  String get quranSurahsListTip => 'Liste des sourates';

  @override
  String get quranShowBarsTip => 'Afficher les barres';

  @override
  String get quranSearchBarPlaceholder =>
      'Rechercher par mot, verset, thème ou voix…';

  @override
  String get quranCardKhatmaSub => 'Un wird quotidien adapté';

  @override
  String get quranCardMarksSub => 'Signets, surlignages et notes';

  @override
  String get quranCardMoodSub => 'Des versets selon votre ressenti';

  @override
  String get quranCardStatsSub => 'Votre année avec le Coran';

  @override
  String get recitationBgEnabled =>
      'Lecture en arrière-plan activée, vous pouvez verrouiller l’écran';

  @override
  String get recitationCurrentAyah => 'Verset actuel';

  @override
  String get recitationSelectReciter => 'Choisir le récitateur';

  @override
  String get searchRecitationFailed => 'Impossible de lire la récitation';

  @override
  String get searchPickSecondCompare =>
      'Choisissez un second verset puis appuyez sur « Comparer »';

  @override
  String get searchFilterResults => 'Filtrer les résultats';

  @override
  String get searchSurahLabel => 'Sourate';

  @override
  String get searchAllSurahs => 'Toutes les sourates';

  @override
  String get searchJuzLabel => 'Juz';

  @override
  String get searchAllJuz => 'Tous les juz';

  @override
  String get searchMakki => 'Mecquoise';

  @override
  String get searchMadani => 'Médinoise';

  @override
  String get clearAction => 'Effacer';

  @override
  String get applyAction => 'Appliquer';

  @override
  String get searchBoxHint => 'Rechercher : mot, verset, sourate, thème…';

  @override
  String get searchVoiceTip => 'Recherche vocale';

  @override
  String get searchFilterTip => 'Filtrer';

  @override
  String get searchPreparingIndex => 'Préparation de l’index du Coran…';

  @override
  String get searchModeAnywhere => 'Partout';

  @override
  String get searchModeStartsWith => 'Début du verset';

  @override
  String get searchModeEndsWith => 'Fin du verset';

  @override
  String get searchScopeWholeQuran => 'Tout le Coran';

  @override
  String get searchScopeSharedByMe => 'Partagés par moi';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'Comparaison avec $surah $ayah — choisissez un autre verset';
  }

  @override
  String get searchNoMarksYet => 'Aucun repère encore';

  @override
  String get searchNoSharedYet => 'Vous n’avez encore partagé aucun verset';

  @override
  String get searchScopeEmptySub =>
      'Vos versets apparaîtront ici et vous pourrez y effectuer des recherches.';

  @override
  String searchVoiceClosest(String query) {
    return 'Versets les plus proches de vos paroles : « $query »';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'Voulez-vous dire : $suggestion ?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'Pour quand vous ressentez : $mood';
  }

  @override
  String get searchDirectResult => 'Résultat direct';

  @override
  String get searchFromMarksNotes => 'Depuis vos repères et notes';

  @override
  String searchPartialResults(String count) {
    return 'Aucun verset ne contient tous les mots — $count plus proches';
  }

  @override
  String searchResultsCount(String count) {
    return '$count résultats';
  }

  @override
  String get searchNoResultsSub =>
      'Essayez un mot plus court, sans voyelles, ou ajustez les filtres.';

  @override
  String searchShowMore(String count) {
    return 'Afficher plus ($count)';
  }

  @override
  String get searchSurahWordsTip => 'Mots de la sourate';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count versets choisis';
  }

  @override
  String get searchRecentTitle => 'Recherches récentes';

  @override
  String get searchTryTyping => 'Essayez de taper…';

  @override
  String get searchByMoodTitle => 'Selon votre ressenti';

  @override
  String get searchTopicsTitle => 'Thèmes';

  @override
  String get searchVoiceTileTitle =>
      'Vous vous souvenez d’un verset ? Récitez-le';

  @override
  String get searchVoiceTileSub =>
      'Nous vous proposons les versets les plus proches';

  @override
  String get micConsentTitle => 'Recherche vocale dans le Coran';

  @override
  String get micConsentSub =>
      'Récitez un extrait du verset dont vous vous souvenez pour le trouver aussitôt';

  @override
  String get micPillNoRecord => 'Sans enregistrement';

  @override
  String get micPillInstant => 'Instantané';

  @override
  String get micPillOptional => '100 % optionnel';

  @override
  String get micRow1Title => 'Voix en texte pour la recherche uniquement';

  @override
  String get micRow1Sub =>
      'Le micro s’active uniquement quand vous appuyez sur la recherche vocale.';

  @override
  String get micRow2Title => 'Votre vie privée reste protégée';

  @override
  String get micRow2Sub =>
      'Votre voix n’est jamais enregistrée, stockée ni envoyée aux serveurs de Boshra.';

  @override
  String get micRow3Title => 'Toujours sous votre contrôle';

  @override
  String get micRow3Sub =>
      'Vous pouvez révoquer l’accès au micro à tout moment dans les réglages.';

  @override
  String get micPermDeniedBanner =>
      'L’accès au micro a été refusé. Activez-le dans les réglages de l’application.';

  @override
  String get micDeniedOnceNote =>
      'Autorisation non accordée. Vous pouvez réessayer ou utiliser la recherche écrite.';

  @override
  String get micAllowBtn => 'Autoriser la recherche vocale';

  @override
  String get micOpenSettingsBtn => 'Ouvrir les paramètres';

  @override
  String get notNowAction => 'Pas maintenant';

  @override
  String get voiceUnavailableErr =>
      'La reconnaissance vocale est indisponible ou le micro a été refusé.';

  @override
  String get voiceRecitePrompt => 'Récitez le verset dont vous vous souvenez';

  @override
  String get voiceListening => 'J’écoute…';

  @override
  String get searchContextTip => 'Contexte';

  @override
  String get searchSimilarAyahsTip => 'Versets similaires';

  @override
  String get searchCompareAction => 'Comparer';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'Apparaît $occurrences fois dans $ayahs versets de $surahs sourates';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'Mecquoise : $makki · Médinoise : $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count autres sourates';
  }

  @override
  String get searchCompareTwoTitle => 'Comparer deux versets';

  @override
  String get searchCompareDiffHint =>
      'Les mots différents sont surlignés en rouge';

  @override
  String get searchSimilarSheetTitle => 'Versets similaires à celui-ci';

  @override
  String get searchNoSimilarFound => 'Aucune correspondance proche trouvée.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'Mots les plus fréquents dans $surah';
  }

  @override
  String get searchTopWordsSub =>
      'Formes dérivées regroupées · touchez un mot pour le chercher dans la sourate';

  @override
  String get hifzSystemBtn => 'Système de mémorisation';

  @override
  String get hifzSettingsTitle => 'Paramètres de mémorisation';

  @override
  String get hifzDailyTargets => 'Objectifs quotidiens';

  @override
  String get hifzTimeLabel => 'Temps';

  @override
  String hifzDailyNewLabel(String count) {
    return 'Nouvelle mémorisation (sans objectif) : $count versets/jour';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'Portions par session de révision : $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'Intervalle maximal entre révisions : $days jours';
  }

  @override
  String get hifzWhileLearning => 'Pendant l’apprentissage';

  @override
  String hifzRepeatListen(String count) {
    return 'Répétitions de chaque verset : $count';
  }

  @override
  String get hifzHintInReviews => 'Indice lors des révisions';

  @override
  String get hifzHintInReviewsSub =>
      'Affiche les premiers mots avant de réciter.';

  @override
  String get hifzRemindersSection => 'Rappels et encouragement';

  @override
  String get hifzDailyNewReminder => 'Rappel quotidien de nouvelle portion';

  @override
  String get hifzReviewReminder => 'Rappel de révision';

  @override
  String get hifzStreakProtection =>
      'Protection de série (si vous n’avez pas révisé)';

  @override
  String get hifzComebackTitle =>
      'Messages « Vous nous manquez » après une pause';

  @override
  String get hifzComebackSub =>
      'Un rappel doux après 2, 4, 7 et 14 jours sans révision.';

  @override
  String get hifzReminderFootnote =>
      'Chaque rappel contient un hadith ou verset motivant et s’annule dès que c’est accompli.';

  @override
  String get hifzStatsTitle => 'Statistiques et succès';

  @override
  String get hifzAyahsMemorised => 'Versets mémorisés';

  @override
  String get hifzStrengthLabel => 'Solidité';

  @override
  String get hifzReviewsDone => 'Révisions faites';

  @override
  String get hifzNewThisWeek => 'Nouveaux cette semaine';

  @override
  String get hifzTotalTime => 'Temps total';

  @override
  String get hifzExamAverage => 'Moyenne aux examens';

  @override
  String get hifzLast30Days => '30 derniers jours';

  @override
  String get hifzLegendNew => 'Nouveau';

  @override
  String get hifzLegendReview => 'Révision';

  @override
  String get hifzExamsSection => 'Examens';

  @override
  String get hifzExamOral => 'Oral';

  @override
  String get hifzExamQuiz => 'Quiz';

  @override
  String get hifzAchievementsSection => 'Succès';

  @override
  String get hifzSearchSurahHint => 'Rechercher une sourate…';

  @override
  String get hifzNewAchievementTitle => 'Nouveau succès !';

  @override
  String get alhamdulillahAction => 'Alhamdulillah';

  @override
  String get hifzToReviewLabel => 'à réviser';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'Aujourd\'hui : $newAyahs nouveaux · $reviews révisions';
  }

  @override
  String get hifzBeginJourney =>
      'Commence ton parcours par une première portion 🌱';

  @override
  String get hifzReviewNowPrompt =>
      'Révise maintenant avant que cela ne s\'échappe';

  @override
  String get hifzReviewsDoneMsg => 'Révisions terminées — barakallahu fik 🌟';

  @override
  String get hifzStartReview => 'Commencer la révision';

  @override
  String get hifzLearnNewBtn => 'Apprendre';

  @override
  String get hifzYourGoalSection => 'Ton objectif';

  @override
  String get hifzSetGoalTitle => 'Définis un objectif de mémorisation';

  @override
  String get hifzSetGoalSub =>
      'Choisis quoi et pour quand — nous calculons ta part quotidienne et te la rappelons.';

  @override
  String get hifzToolsSection => 'Outils';

  @override
  String get hifzQuizTitle => 'Quiz';

  @override
  String get hifzQuizSub => 'Teste-toi';

  @override
  String get hifzOralSub => 'Pour un enseignant / parent';

  @override
  String get hifzMyMapTitle => 'Ma mémorisation';

  @override
  String get hifzMyMapSub => 'Sourates & juz';

  @override
  String get hifzLast14Days => '14 derniers jours';

  @override
  String get hifzWeakestPortions => 'Tes portions les plus faibles';

  @override
  String get hifzReviewThem => 'Les réviser';

  @override
  String get hifzGoalComplete => 'Objectif atteint — alhamdulillah 🎉';

  @override
  String get hifzGoalOverdue =>
      'Échéance dépassée — ajuste ou prolonge l\'objectif';

  @override
  String hifzGoalAhead(String amount) {
    return 'Sur la bonne voie — en avance de $amount';
  }

  @override
  String hifzGoalBehind(String amount) {
    return 'En retard de $amount — accélère un peu le rythme';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days jours d\'étude restants';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'à ton rythme $date';
  }

  @override
  String get hifzRestDayToday => 'Jour de repos aujourd\'hui 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'Aujourd\'hui : $perDay · fait $done';
  }

  @override
  String get hifzEditGoal => 'Modifier l\'objectif';

  @override
  String get hifzGoalScreenTitle => 'Objectif de mémorisation';

  @override
  String get hifzWhatToMemorise => 'Que veux-tu mémoriser ?';

  @override
  String get hifzRangeAmma => 'Juz Amma';

  @override
  String get hifzRangeJuz2930 => 'Juz 29 et 30';

  @override
  String get hifzRangeWholeQuran => 'Tout le Coran';

  @override
  String get hifzRangeJuzRange => 'Plage de juz';

  @override
  String get hifzRangeSurahRange => 'Plage de sourates';

  @override
  String get hifzFromJuz => 'Du juz';

  @override
  String get hifzToJuz => 'Au juz';

  @override
  String get hifzStartFromEnd => 'Commencer par la fin de la plage';

  @override
  String get hifzStartFromEndSub =>
      'Méthode habituelle des débutants : d\'An-Nas à An-Naba (sourates courtes d\'abord).';

  @override
  String get hifzTimeframeSection => 'Ton calendrier';

  @override
  String get hifzPickDateMode => 'Je choisis une date';

  @override
  String get hifzPickPaceMode => 'Je choisis mon rythme';

  @override
  String get hifzFinishByLabel => 'Je veux finir avant le';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'Mon rythme : $amount par jour';
  }

  @override
  String get hifzRestDaysLabel => 'Jours de repos (sans nouvelle mémorisation)';

  @override
  String get hifzDaySat => 'Sam';

  @override
  String get hifzDaySun => 'Dim';

  @override
  String get hifzDayMon => 'Lun';

  @override
  String get hifzDayTue => 'Mar';

  @override
  String get hifzDayWed => 'Mer';

  @override
  String get hifzDayThu => 'Jeu';

  @override
  String get hifzDayFri => 'Ven';

  @override
  String get hifzYourPlanSection => 'Ton plan';

  @override
  String get hifzAlreadyMemorisedRange =>
      'Tu as déjà mémorisé toute cette plage 🎉 Choisis-en une autre.';

  @override
  String get hifzPlanTotalLabel => 'Total';

  @override
  String get hifzPlanDoneLabel => 'fait';

  @override
  String get hifzPlanRemainingLabel => 'Restant';

  @override
  String get hifzPlanNewEachDay => 'Nouveau par jour';

  @override
  String get hifzPageUnit => 'page';

  @override
  String get hifzPlanFinishLabel => 'Fin';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days jours d\'étude';
  }

  @override
  String get hifzDailyTimeLabel => 'Temps quotidien';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes min (estimation)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ Rythme soutenu — nous conseillons moins de 12 versets par jour. Prolonge un peu le délai.';

  @override
  String get hifzSetGoalBtn => 'Définir l\'objectif';

  @override
  String get hifzUpdateGoalBtn => 'Mettre à jour l\'objectif';

  @override
  String get hifzGoalSavedSnack =>
      'Objectif enregistré — nous te le rappellerons chaque jour 💚';

  @override
  String get hifzRemoveGoalBtn => 'Supprimer l\'objectif';

  @override
  String get hifzAlsoSection => 'Aussi';

  @override
  String get hifzCurrentGoalLabel => 'Ton objectif actuel';

  @override
  String get hifzCompleteTag => 'Terminé 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return 'En avance de $amount';
  }

  @override
  String hifzBehindByShort(String amount) {
    return 'En retard de $amount';
  }

  @override
  String get hifzAddWhatIKnow => 'Ajouter mes acquis';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz juz complets  ·  $surahs sourates complètes';
  }

  @override
  String get hifzJuzPlural => 'Juz';

  @override
  String get hifzSurahsPlural => 'Sourates';

  @override
  String get hifzTapSurahHint => 'Appuie sur une sourate';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total versets mémorisés';
  }

  @override
  String get hifzNothingInSurahYet =>
      'Rien n\'est encore mémorisé dans cette sourate.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'Versets $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'suivant';

  @override
  String get hifzNowLabel => 'maintenant';

  @override
  String get hifzReviewAction => 'Réviser';

  @override
  String get hifzRemovePortionTitle => 'Retirer des acquis ?';

  @override
  String get hifzRemovePortionBody =>
      'Cette portion quittera le système de révision.';

  @override
  String get hifzImportTitle => 'Ajoute ce que tu connais déjà';

  @override
  String get hifzImportSub =>
      'Nous le divisons en portions et répartissons les premières révisions sur les prochains jours.';

  @override
  String hifzJuzNum(String num) {
    return 'Juz $num';
  }

  @override
  String get hifzFromPrefix => 'De';

  @override
  String get hifzToPrefix => 'À';

  @override
  String get hifzHowWellKnow => 'À quel point la connais-tu ?';

  @override
  String get hifzLevelWeak => 'Faible';

  @override
  String get hifzLevelMedium => 'Moyen';

  @override
  String get hifzLevelStrong => 'Solide';

  @override
  String get hifzAlreadyAddedRange => 'Cette plage a déjà été ajoutée.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count portions ajoutées à tes révisions 💚';
  }

  @override
  String get hifzReviewTitle => 'Révision';

  @override
  String get hifzAudioPlayError => 'Impossible de lire l\'audio';

  @override
  String get hifzAudioConnError =>
      'Impossible de lire l\'audio — vérifie ta connexion';

  @override
  String get hifzNothingToReview => 'Rien à réviser aujourd\'hui 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'Ta mémorisation est assurée. Apprends du nouveau ou passe un examen.';

  @override
  String get hifzPracticeAgain => 'Réessayer';

  @override
  String get hifzReciteThenShow =>
      'Récite toute la portion de mémoire, puis appuie sur « Afficher »';

  @override
  String get hifzHintLabel => 'Indice';

  @override
  String get hifzShowBtn => 'Afficher';

  @override
  String get hifzRepeatedNext => 'Répété — suivant';

  @override
  String get hifzHowWellRecalled => 'Comment t\'en es-tu souvenu ?';

  @override
  String get hifzGradeForgot => 'Oublié';

  @override
  String get hifzGradeHard => 'Difficile';

  @override
  String get hifzGradeGood => 'Bien';

  @override
  String get hifzGradeEasy => 'Facile';

  @override
  String get hifzSolidLabel => 'Solides';

  @override
  String get hifzSessionTime => 'Durée';

  @override
  String hifzLeftKeepGoing(String count) {
    return 'Il en reste $count — continue';
  }

  @override
  String get hifzLearnTitle => 'Nouvel apprentissage';

  @override
  String get hifzLearnIntro =>
      'Nous te guidons pas à pas : écoute, lecture, puis récitation avec de moins en moins d\'indices.';

  @override
  String get hifzSuggestedToday => 'Suggéré pour aujourd\'hui';

  @override
  String get hifzGoalShortLabel => 'objectif';

  @override
  String get hifzDayUnit => 'jour';

  @override
  String get hifzFromAyah => 'Du verset';

  @override
  String get hifzToAyah => 'Au verset';

  @override
  String get hifzLongPortionWarn =>
      'C\'est long — 15 versets ou moins sont plus faciles à maîtriser.';

  @override
  String get hifzOverlapWarn =>
      'Une partie de cette plage est déjà mémorisée. Choisis-en une autre.';

  @override
  String get hifzStartMemorising => 'Commencer à mémoriser';

  @override
  String get hifzStep1Listen => '1) Écoute';

  @override
  String hifzStep1Hint(String times) {
    return 'Écoute attentivement en suivant le texte. Répétition : $times fois.';
  }

  @override
  String get hifzStep2Read => '2) Lis à voix haute';

  @override
  String get hifzStep2Hint =>
      'Lis le verset à voix haute 3 fois en appuyant sur « Je l\'ai lu ».';

  @override
  String hifzStep3Recall(String level) {
    return '3) Récitation — niveau $level sur 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'Totalement masqué. Récite-le de mémoire, puis vérifie.';

  @override
  String get hifzStep3PartialHidden =>
      'Certains mots sont masqués. Complète le verset de mémoire, puis vérifie.';

  @override
  String get hifzStep4Chain => '4) Relie les versets';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'Récite du verset $from au $to d\'une traite de mémoire, puis vérifie.';
  }

  @override
  String get hifzKnowItTestMe => 'Je connais — teste-moi';

  @override
  String get hifzPlayBtn => 'Lire';

  @override
  String get hifzIListenedNext => 'Écouté — suivant';

  @override
  String get hifzSkipAudio => 'Passer l\'audio';

  @override
  String hifzIReadItCount(String count) {
    return 'Je l\'ai lu ($count/3)';
  }

  @override
  String get hifzGreatNext => 'Bravo — suivant';

  @override
  String get hifzCheckBtn => 'Vérifier';

  @override
  String get hifzTryAgainBtn => 'Réessayer';

  @override
  String get hifzGotItBtn => 'Réussi';

  @override
  String get hifzOverlapSaveErr =>
      'Impossible d\'enregistrer : chevauchement avec un acquis.';

  @override
  String get hifzMemorisedDoneTitle => 'Macha’Allah ! Tu l\'as mémorisé';

  @override
  String get hifzSrsReminderInfo =>
      'Nous te rappellerons de le réviser demain, puis dans 3 jours, une semaine… jusqu\'à ce qu\'il soit solide, in cha Allah.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'Aujourd\'hui : $todayNew · objectif $pct';
  }

  @override
  String get hifzLearnNextPortion => 'Apprendre la portion suivante';

  @override
  String get hifzExamTitle => 'Examen';

  @override
  String get hifzScopeMine => 'Mes acquis';

  @override
  String get hifzScopeWeakest => 'Mes plus faibles';

  @override
  String get hifzExamTooLittle =>
      'Trop peu de contenu. Mémorise davantage ou choisis une sourate/un juz.';

  @override
  String get hifzExamPrepError =>
      'Impossible de préparer des questions pour cette plage.';

  @override
  String get hifzExamTestHeading => 'Teste ta mémorisation';

  @override
  String get hifzOralExaminerTab => 'Oral (examinateur)';

  @override
  String get hifzOralDesc =>
      'Pour un enseignant ou parent : l\'élève récite, l\'examinateur suit et note sur 100.';

  @override
  String get hifzQuizDesc =>
      'Questions variées aux options volontairement proches pour révéler la vraie maîtrise.';

  @override
  String get hifzScopeSection => 'Portée';

  @override
  String get hifzNumPrompts => 'Nombre de passages';

  @override
  String get hifzNumQuestions => 'Nombre de questions';

  @override
  String get hifzOralAyahsPrompt => 'Versets à réciter après chaque amorce';

  @override
  String get hifzQuestionTypes => 'Types de questions';

  @override
  String get hifzTimedLabel => 'Chronométré (30 s par question)';

  @override
  String get hifzStartExamBtn => 'Démarrer l\'examen';

  @override
  String get hifzRecentExams => 'Examens récents';

  @override
  String get hifzPlayAgain => 'Réécouter';

  @override
  String get hifzCorrectFeedback => 'Exact ! ✓';

  @override
  String get hifzTimeUpFeedback => 'Temps écoulé ⏱';

  @override
  String get hifzRightAnswerLabel => 'La bonne réponse :';

  @override
  String get hifzSeeResultBtn => 'Voir le résultat';

  @override
  String get hifzNextBtn => 'Suivant';

  @override
  String get hifzReadToStudent => 'Lis ce verset à l\'élève :';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'Demande à l\'élève de continuer du verset $from au $to de mémoire.';
  }

  @override
  String get hifzShowAnswerExaminer => 'Afficher la réponse à l\'examinateur';

  @override
  String get hifzScoreStudent => 'Évalue la récitation de l\'élève :';

  @override
  String get hifzOralFlawless => 'Parfait';

  @override
  String get hifzOralHesitant => 'Hésitant';

  @override
  String get hifzOralMistakes => 'Erreurs';

  @override
  String get hifzOralFailed => 'Échec';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score sur $total points';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score bonnes sur $total';
  }

  @override
  String get hifzResultExcellent => 'Macha’Allah, une mémorisation solide 🌟';

  @override
  String get hifzResultGood =>
      'Bien — révise les points faibles pour les consolider.';

  @override
  String get hifzResultNeedsWork =>
      'Ce n\'est pas grave — cet examen montre ce qu\'il faut retravailler. Il reviendra bientôt.';

  @override
  String get hifzYourAverage => 'Ta moyenne';

  @override
  String hifzYourMistakesCount(String count) {
    return 'Tes erreurs ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'Les portions manquées ont été rajoutées automatiquement à la révision du jour.';

  @override
  String get hifzSpotsToRevise => 'Passages à réviser';

  @override
  String get hifzNewExamBtn => 'Nouvel examen';

  @override
  String hifzReviewNowCount(String count) {
    return 'Réviser maintenant ($count)';
  }

  @override
  String get sahabaTitle => 'Devine le Compagnon';

  @override
  String get sahabaDiffEasy => 'Facile';

  @override
  String get sahabaDiffMedium => 'Moyen';

  @override
  String get sahabaDiffHard => 'Difficile';

  @override
  String sahabaTodayDate(String date) {
    return 'Aujourd\'hui • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'Hier • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return 'Il y a 2 jours • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return 'Il y a $days jours • $date';
  }

  @override
  String get sahabaGreetMorning => 'Bonjour';

  @override
  String get sahabaGreetAfternoon => 'Bon après-midi';

  @override
  String get sahabaGreetEvening => 'Bonsoir';

  @override
  String get sahabaJourneyBeginsTitle => 'Ton aventure commence';

  @override
  String get sahabaJourneyBeginsBody =>
      'Réponds à la question du jour pour gagner ta première médaille.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'Ta série de $days jours t\'attend';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'Réponds avant minuit pour la conserver et gagner +5 points bonus.';

  @override
  String get sahabaTodayReadyBody =>
      'La question du jour est prête. Quelques minutes font toute la différence.';

  @override
  String get sahabaChestReadyTitle => 'Ton coffre est prêt !';

  @override
  String get sahabaChestReadyBody =>
      'Quêtes du jour terminées. Ouvre le coffre dans l\'Arène pour des jokers.';

  @override
  String get sahabaAlmostRankTitle => 'Bientôt un nouveau rang';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'Plus que $pts points pour atteindre « $rank ».';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'Tu as $count questions manquées';
  }

  @override
  String get sahabaMissedCountBody =>
      'Chaque bonne réponse, même ancienne, débloque une médaille.';

  @override
  String get sahabaOutstandingTitle => 'Remarquable';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'Ta précision est de $pct % jusqu\'ici. Continue !';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'Bravo aujourd\'hui';

  @override
  String get sahabaWellDoneTodayBody =>
      'Chaque question te rapproche de l\'histoire des Compagnons. À demain, in cha Allah.';

  @override
  String get sahabaSeerahRanks => 'Rangs de la Sîra';

  @override
  String get sahabaSeerahRanksSub =>
      'Chaque bonne réponse te rapproche du rang suivant';

  @override
  String get sahabaYourRankUpper => 'TON RANG';

  @override
  String get sahabaPointsUnit => 'points';

  @override
  String get sahabaPtsShort => 'pts';

  @override
  String get sahabaHighestRankReached =>
      '👑 Tu as atteint le rang le plus élevé';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$pts pts vers $rank';
  }

  @override
  String get sahabaStatAnswered => 'Répondues';

  @override
  String get sahabaStatAccuracy => 'Précision';

  @override
  String get sahabaStatMedals => 'Médailles';

  @override
  String get sahabaArenaTitle => 'Arène des Défis';

  @override
  String get sahabaArenaDefaultSub =>
      'Défi des 10 • Survie • quêtes et récompenses';

  @override
  String get sahabaArenaChestSub => '🎁 Ton coffre est prêt ! Ouvre-le';

  @override
  String get sahabaArenaDailyWaiting => 'Ton Défi des 10 t\'attend';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'Termine le Défi des 10 • $left restants';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'Ton record en survie : $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 Question du jour';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts pts';
  }

  @override
  String get sahabaWellDone => 'Bravo !';

  @override
  String get sahabaNotThisTime => 'Pas cette fois';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'Réponse : $answer';
  }

  @override
  String get sahabaDidYouKnow => 'Le savais-tu ?';

  @override
  String get sahabaNiceTry =>
      'Bel essai ! Chaque jour est une nouvelle chance 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'Question manquée ($count restantes)';
  }

  @override
  String get sahabaFinishedAll => '🎉 Tu as tout terminé';

  @override
  String get sahabaNewQuestionIn => 'Nouvelle question dans ';

  @override
  String get sahabaAcedToday => 'Tu as réussi le défi du jour !';

  @override
  String get sahabaAttemptDone => 'Essai du jour terminé';

  @override
  String get sahabaKeepStreakTomorrow =>
      'Reviens demain pour garder ta série 🔥';

  @override
  String get sahabaTomorrowNewChance =>
      'Demain est une nouvelle chance, in cha Allah';

  @override
  String get sahabaTomorrowQuestionIn => 'Question de demain dans ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'Répondre à une question manquée ($count)';
  }

  @override
  String get sahabaYourJourney => 'Ton parcours';

  @override
  String sahabaJourneySub(String days, String ok) {
    return '$days derniers jours • $ok bonnes réponses';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 Questions manquées ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'Réponds-y à tout moment pour moitié points et débloque des médailles';

  @override
  String get sahabaStartBtn => 'Commencer';

  @override
  String get sahabaShowMoreBtn => 'Voir plus';

  @override
  String get sahabaMedalsTitle => '🏅 Médailles et cadeaux';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 Tu as collecté toutes les médailles, macha’Allah !';

  @override
  String get sahabaNextMedalHint =>
      'Une bonne réponse débloque la médaille suivante';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 Encore $count bonnes réponses pour débloquer cette médaille';
  }

  @override
  String get sahabaCorrectExcl => 'Exact !';

  @override
  String get sahabaNewMedal => 'Nouvelle médaille';

  @override
  String get sahabaNewRankUnlocked => 'Nouveau rang débloqué !';

  @override
  String get sahabaThanksBtn => 'Merci !';

  @override
  String get sahabaMedalWord => 'Médaille';

  @override
  String get sahabaYouBadge => 'Toi';

  @override
  String get sahabaStartingRank => 'Rang de départ';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts points restants';
  }

  @override
  String get sahabaGotItBadge => 'Réussi';

  @override
  String get sahabaMissedBadge => 'Manqué';

  @override
  String sahabaDiffUpToast(String level) {
    return 'Difficulté augmentée : $level';
  }

  @override
  String get sahabaCombo5Toast => 'COMBO ! 5 d\'affilée';

  @override
  String get sahabaOnFire3Toast => 'En feu ! 3 d\'affilée';

  @override
  String sahabaInARowToast(String count) {
    return '$count d\'affilée, incroyable !';
  }

  @override
  String get sahabaLeaveTitle => 'Quitter le défi ?';

  @override
  String get sahabaLeaveDailyBody =>
      'La question en cours comptera comme fausse. Tu pourras continuer plus tard aujourd\'hui. Le chrono continue.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'Ta partie en cours se terminera ; ton record est déjà sauvegardé. Le chrono continue.';

  @override
  String get sahabaKeepPlaying => 'Continuer';

  @override
  String get sahabaLeaveBtn => 'Quitter';

  @override
  String get sahabaArenaSubtitle =>
      'Teste tes connaissances sur les Compagnons sous pression';

  @override
  String sahabaBestLabel(String best) {
    return 'Record $best';
  }

  @override
  String get sahabaSkipWord => 'Passer';

  @override
  String get sahabaDaily10Title => 'Défi des 10';

  @override
  String get sahabaDaily10Sub => 'Mêmes questions pour tous • un essai';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'Continuer • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'Lancer le défi';

  @override
  String get sahabaDaily10Rule =>
      '20 secondes par question. Quitter en cours compte comme faux.';

  @override
  String get sahabaNextChallengeIn => 'Prochain défi dans ';

  @override
  String get sahabaCopyChallengeFriends => 'Copie ton score et défie tes amis';

  @override
  String get sahabaSurvivalTitle => 'Survie';

  @override
  String get sahabaSurvivalDesc =>
      '3 vies et des questions de plus en plus difficiles. Jusqu\'où iras-tu ?';

  @override
  String get sahabaStartSurvivalBtn => 'Lancer la survie';

  @override
  String get sahabaDailyQuestsTitle => 'Quêtes du jour';

  @override
  String get sahabaDailyQuestsSub => 'Termine-les toutes pour ouvrir le coffre';

  @override
  String get sahabaQuestAnswerToday => 'Répondre à la question du jour';

  @override
  String get sahabaQuestFinishDaily10 => 'Terminer le Défi des 10';

  @override
  String get sahabaQuest5InRow => '5 bonnes réponses de suite';

  @override
  String get sahabaChestStreak => '🔥 Série de coffres';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • grand coffre au jour 7';
  }

  @override
  String get sahabaChestOpenedToday => 'Coffre ouvert aujourd\'hui';

  @override
  String get sahabaOpenChestBtn => 'Ouvrir le coffre (jokers gratuits)';

  @override
  String get sahabaFinishQuestsChest => 'Termine les quêtes pour débloquer';

  @override
  String get sahabaGetReady => 'Prépare-toi…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec s';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'Question $num sur $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'Question $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'Temps écoulé !';

  @override
  String get sahabaWrongAnswer => 'Mauvaise réponse';

  @override
  String get sahabaResultsBtn => 'Résultats';

  @override
  String get sahabaGradePerfect => 'Parfait !';

  @override
  String get sahabaGradeExcellent => 'Excellent !';

  @override
  String get sahabaGradeGood => 'Bien joué';

  @override
  String get sahabaGradeTomorrow => 'Demain sera meilleur';

  @override
  String get sahabaGradeNewRecord => 'Nouveau record !';

  @override
  String get sahabaGradeChampion => 'Champion de la Sîra';

  @override
  String get sahabaGradeWarrior => 'Vaillant guerrier';

  @override
  String get sahabaGradeGoodStart => 'Un bon début';

  @override
  String get sahabaDaily10ResultTitle => 'Résultat du Défi des 10';

  @override
  String get sahabaSurvivalOverTitle => 'Fin de la survie';

  @override
  String get sahabaPersonalBestBadge => 'Record personnel';

  @override
  String get sahabaCombo5TodayBadge => 'Combo ×5 aujourd\'hui';

  @override
  String get sahabaStatCorrect => 'Bonnes';

  @override
  String get sahabaStatWrong => 'Fausses';

  @override
  String get sahabaStatYourBest => 'Ton record';

  @override
  String get sahabaStatTopStage => 'Niveau max';

  @override
  String get sahabaPlayAgainBtn => 'Rejouer';

  @override
  String get sahabaBackToArena => 'Retour à l\'Arène';

  @override
  String get sahabaGrandChest => 'Grand coffre !';

  @override
  String get sahabaChestOpened => 'Coffre ouvert !';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 Série de coffres : $days jours';
  }

  @override
  String get sahabaAwesomeBtn => 'Super !';

  @override
  String get lifeUndoAction => 'Annuler';

  @override
  String get lifeRamadanTitle => 'Intentions de Ramadan';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 MachaAllah ! Tu as accompli les intentions du jour';

  @override
  String get lifeIntentionRemoved => 'Intention supprimée';

  @override
  String get lifeSealTitle => 'Scelle tes intentions 🔒';

  @override
  String get lifeSealBody =>
      'Les intentions scellées restent cachées jusqu\'au 1er Ramadan, puis s\'ouvrent pour un suivi quotidien. Tu peux toujours en ajouter de nouvelles.';

  @override
  String get lifeNotYetBtn => 'Pas encore';

  @override
  String get lifeSealBtn => 'Sceller';

  @override
  String get lifeNextRamadanTitle => 'Prochain Ramadan 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'Ton résultat ($pct %) sera sauvegardé. Reporter les $count intentions inachevées à l\'an prochain ?';
  }

  @override
  String get lifeStartFreshBtn => 'Repartir à zéro';

  @override
  String get lifeCarryOverBtn => 'Reporter';

  @override
  String get lifeNewIntention => 'Nouvelle intention';

  @override
  String get lifeEditIntention => 'Modifier l\'intention';

  @override
  String get lifeIntentionHint => 'ex. Lire tout le Coran deux fois';

  @override
  String get lifeTrackDailyTitle => 'Suivre chaque jour de Ramadan';

  @override
  String get lifeTrackDailySub => '30 cases, une à cocher par jour';

  @override
  String get lifeOneTimeGoalSub => 'Objectif ponctuel';

  @override
  String get lifeQuickIdeas => 'Idées rapides';

  @override
  String get lifeWriteFirstIntention =>
      'Écris ta première intention.\nChacune est un point à suivre et modifier.';

  @override
  String get lifeAddOneTap => 'Ajouter en un geste';

  @override
  String lifeUntilRamadan(String year) {
    return 'Jusqu\'au Ramadan $year H';
  }

  @override
  String get lifeDaysWord => 'jours';

  @override
  String get lifePrepareRamadanSub =>
      'Prépare-toi dès maintenant ; qui planifie Ramadan l\'accueille avec un cœur clair et des intentions nettes.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count intentions scellées attendent le 1er Ramadan';
  }

  @override
  String get lifeSealWrittenBtn => 'Sceller les intentions écrites';

  @override
  String get lifeRamadanKareem => 'Ramadan Moubarak 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'Jour $day sur 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 Les dix dernières nuits : redouble d\'efforts et cherche Laylat al-Qadr dans les nuits impaires.';

  @override
  String get lifeSmallDeedToday => 'Petite action du jour';

  @override
  String get lifeEidMubarakHeading => '🌙 Aïd Moubarak. Quel est le bilan ?';

  @override
  String get lifeAfterMsgGreat =>
      'MachaAllah ! Un Ramadan fructueux. Qu\'Allah t\'affermisse après lui.';

  @override
  String get lifeAfterMsgGood =>
      'De bons pas. Ce qui a manqué se rattrape par la constance après Ramadan.';

  @override
  String get lifeAfterMsgGentle =>
      'Ne t\'attriste pas ; Allah aime les œuvres petites mais constantes. Recommence au prochain Ramadan.';

  @override
  String get lifeWriteNextRamadan => 'Écrire pour le prochain Ramadan';

  @override
  String get lifeNoIntentionsThisYear =>
      'Aucune intention cette année. Commence maintenant pour le prochain Ramadan.';

  @override
  String get lifePastRamadans => 'Tes Ramadans passés';

  @override
  String lifeIntentionsCount(String count) {
    return '$count intentions';
  }

  @override
  String get lifeSealedIntention => 'Intention scellée';

  @override
  String get lifeDailyFreq => 'Quotidienne';

  @override
  String get lifeOnceFreq => 'Une fois';

  @override
  String get lifeYourAgeTitle => 'À ton âge';

  @override
  String lifeGoalAtAge(String age) {
    return 'Mon objectif à $age ans';
  }

  @override
  String get lifeGoalYearHint => 'Que veux-tu accomplir cette année ?';

  @override
  String get lifeChangeBirthDate => 'Changer la date de naissance';

  @override
  String get lifeGridTitle => 'Ta grille de vie';

  @override
  String get lifeGridSub =>
      'Chaque cercle est une année. Les dorés contiennent des récits. Touche une année.';

  @override
  String get lifeDuaFortyTitle => 'Invocation des quarante ans';

  @override
  String get lifeHadithLifespan =>
      '« La durée de vie de ma communauté est entre soixante et soixante-dix ans, peu la dépassent. » — at-Tirmidhi';

  @override
  String get lifeAgesApproxNote =>
      'Les âges sont approximatifs ; les historiens divergent sur certains.';

  @override
  String get lifeAgeIntro =>
      'Découvre ce que les Compagnons et savants ont fait à ton âge';

  @override
  String get lifePickBirthDate => 'Choisis ta date de naissance';

  @override
  String get lifeChirp1 =>
      'Chaque jour est une chance. Demande-toi : qu\'en ai-je fait ?';

  @override
  String get lifeChirp2 =>
      'Les Compagnons étaient humains comme toi ; ils ont simplement commencé tôt.';

  @override
  String get lifeChirp3 => 'Profite de ta jeunesse avant ta vieillesse.';

  @override
  String get lifeHappyBirthday =>
      '🎂 Joyeux anniversaire ! Nouvel an, nouvel objectif';

  @override
  String get lifeYouAreLabel => 'Tu as';

  @override
  String get lifeYearsUnit => 'ans';

  @override
  String get lifeDaysLived => 'jours vécus';

  @override
  String get lifePrayersPassed => 'prières passées';

  @override
  String get lifeRamadansPassed => 'Ramadans';

  @override
  String lifeDaysToBirthday(String days) {
    return '$days jours avant ton anniversaire';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'Modèle du jour · $age ans';
  }

  @override
  String get lifeSavedFilter => 'Favoris';

  @override
  String get lifeSavedStoriesTitle => '⭐ Tes récits favoris';

  @override
  String lifeAtAgeHeading(String age) {
    return 'À $age ans';
  }

  @override
  String get lifeYourAgeTag => ' (toi)';

  @override
  String get lifeNothingSavedYet =>
      'Rien enregistré encore. Touche ⭐ sur un récit.';

  @override
  String get lifeNoStoryAtAge =>
      'Aucun récit à cet âge, mais voici les plus proches :';

  @override
  String lifeAgeTagShort(String age) {
    return '$age ans';
  }

  @override
  String get lifeWhatLiesAhead => 'Ce qui t\'attend';

  @override
  String get lifeGoalThisYear => 'Mon objectif cette année';

  @override
  String get lifeWriteOneGoalHint =>
      'Écris un objectif auquel tu t\'engages à cet âge';

  @override
  String get lifeGoalYearPassed =>
      'Un an a passé. L\'as-tu atteint ? Touche pour écrire un nouvel objectif';

  @override
  String get lifeDuaJarTitle => 'Bocal de Douas';

  @override
  String get lifeJarFullSnack =>
      '🫙 Ton bocal est plein aujourd\'hui. Qu\'Allah accepte';

  @override
  String get lifeWhoPrayFor => 'Pour qui veux-tu invoquer ?';

  @override
  String get lifeNameOrDescHint => 'Un nom ou une description';

  @override
  String get lifeAddToJarBtn => 'Ajouter au bocal';

  @override
  String get lifeRemovedFromJar => 'Retiré du bocal';

  @override
  String get lifeAddSomeoneBtn => 'Ajouter quelqu\'un';

  @override
  String get lifeJarEmptyTitle => 'Ton bocal est vide';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'Invoqué pour $done sur $total';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'Meilleure série : $best';
  }

  @override
  String get lifePrayedForAllBtn => 'Invoqué pour tous 🤲';

  @override
  String get lifeTodayJarComplete => '✨ Bocal du jour complet';

  @override
  String get lifeSuggestedDuaTap => 'Doua suggérée · touche pour une autre';

  @override
  String get lifeJarEmptyBody =>
      'Ajoute tes proches et reviens chaque jour invoquer pour eux. L\'invocation pour son frère en son absence est exaucée, et un ange dit : « Amin, et pour toi de même. »';

  @override
  String lifePrayedTimes(String count) {
    return 'Invoqué $count fois';
  }

  @override
  String get lifeBlessingsTitle => 'Bienfaits du jour';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 Alhamdulillah, les 3 bienfaits du jour sont complets';

  @override
  String get lifeNoOldBlessings =>
      'Pas encore d\'anciens bienfaits. Reviens demain pour tes souvenirs.';

  @override
  String get lifeStageSeed => 'Graine de gratitude';

  @override
  String get lifeStageSprout => 'Pousse de gratitude';

  @override
  String get lifeStageTree => 'Arbre de gratitude';

  @override
  String get lifeStagePalm => 'Palmier de gratitude';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count bienfaits notés';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'Bienfaits du jour ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '« Si vous comptiez les bienfaits d\'Allah, vous ne sauriez les dénombrer. » (16:18)\nLes bienfaits d\'Allah sont innombrables ; nous en notons trois par jour pour rappeler à nos cœurs Sa grâce.';

  @override
  String get lifeAlhamdulillahForHint => 'Alhamdulillah pour…';

  @override
  String get lifeBlessingsDoneBanner =>
      'Alhamdulillah, tu as noté 3 bienfaits aujourd\'hui — et les bienfaits d\'Allah sont infinis. À demain avec un cœur reconnaissant.';

  @override
  String get lifeRemindOldBlessing => '💌 Rappelle-moi un ancien bienfait';

  @override
  String get lifePreviousDays => 'Jours précédents';

  @override
  String get ghazawatTitle => 'Campagnes du Prophète ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'Expérimental';

  @override
  String get ghazawatSoonBadge => 'Bientôt';

  @override
  String get ghazawatIntroBanner =>
      'Expérimental : scènes animées sur carte. Simulation imaginaire ; le Prophète ﷺ, les Compagnons et les anges ne sont jamais représentés.';

  @override
  String get ghazwaBadrName => 'La Bataille de Badr';

  @override
  String get ghazwaUhudName => 'La Bataille d\'Uhud';

  @override
  String get ghazwaKhandaqName => 'La Bataille du Fossé';

  @override
  String get ghazwaFathName => 'La Conquête de La Mecque';

  @override
  String get ghazwaHunaynName => 'La Bataille de Hunayn';

  @override
  String get ghazwaMuslimsSide => 'Musulmans';

  @override
  String get ghazwaQurayshSide => 'Quraïch';

  @override
  String get ghazwaConfederatesSide => 'Coalisés';

  @override
  String get ghazwaIdolsSide => 'Idoles';

  @override
  String get ghazwaMartyrsLabel => 'Martyrs';

  @override
  String get ghazwaSlainLabel => 'Tués';

  @override
  String get ghazwaCaptivesLabel => 'Captifs';

  @override
  String get ghazwaSlainKhandama => 'Tués à Khandama';

  @override
  String ghazwaSceneNum(String num) {
    return 'SCÈNE $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'Simulation imaginaire — le Prophète ﷺ, les Compagnons et les anges ne sont jamais représentés : les soldats sont des points, la lumière un symbole.';

  @override
  String get ghazwaDisclaimer2 =>
      'Simulation imaginaire — les soldats sont des points (chaque point = deux combattants), la lumière un symbole.';

  @override
  String get ghazwaBadrEndTitle => 'Victoire le 17 Ramadan';

  @override
  String get ghazwaBadrEndNote =>
      '‘Ubayda ibn al-Harith compte parmi les quatorze : il succomba à ses blessures après la bataille.';

  @override
  String get ghazwaUhudEndTitle => 'Une leçon inoubliable';

  @override
  String get ghazwaUhudArchersStat => 'archers quittèrent leur poste';

  @override
  String get ghazwaUhudEndNote =>
      'Obéir aux ordres mène à la victoire ; les délaisser renverse la situation. Uhud reste une leçon de patience et de dévouement.';

  @override
  String get ghazwaKhandaqEndTitle => 'Victoire par patience et stratégie';

  @override
  String get ghazwaKhandaqSiegeStat => 'nuits de siège';

  @override
  String get ghazwaKhandaqEndNote =>
      'Un fossé creusé, une patience qui les tint fermes, une ruse qui divisa la coalition, et un vent qui mit fin au siège.';

  @override
  String get ghazwaFathEndTitle => 'La Grande Conquête';

  @override
  String get ghazwaFathIdolsStat => 'idoles abattues';

  @override
  String get ghazwaFathDaysStat => 'jours à La Mecque';

  @override
  String get ghazwaFathEndNote =>
      'Ils entrèrent à La Mecque presque sans combat, et il dit à ses habitants : « Partez, vous êtes libres. »';

  @override
  String get weeklyShareTooltip => 'Partager en image';

  @override
  String get weeklyEmptyPrompt =>
      'Aucune prière enregistrée cette semaine. Commence depuis ton jardin à l\'accueil 🌱';

  @override
  String get weeklyShareTreeBtn => 'Partage l\'arbre de ta semaine';

  @override
  String get weeklyFridayNote =>
      'Chaque vendredi soir, tu reçois une notification avec ton résumé hebdomadaire.';

  @override
  String get ornamentScreenTitle => 'Ornement du mois';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'Ornement de $month $year H';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'Tu as illuminé $prayed sur $possible prières ce mois-ci';
  }

  @override
  String get ornamentDesc =>
      'Chaque anneau est une prière, chaque pétale un jour. Plus tu es constant, plus il brille. Partage-le ou utilise-le en fond d\'écran.';

  @override
  String get ornamentShareSaveBtn => 'Partager / enregistrer';

  @override
  String get hijriEraSuffix => 'H';
}
