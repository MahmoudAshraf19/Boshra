// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Boshra';

  @override
  String get onboarding1Title => 'Bushra... Tu compañero en el camino del bien';

  @override
  String get onboarding1Desc =>
      'Haz que tu día esté más cerca de Allah, con pasos simples.';

  @override
  String get onboarding2Title =>
      'Todo lo que necesitas para tu adoración, en un solo lugar';

  @override
  String get onboarding2Desc =>
      'Corán, tiempos de oración, Adhkar, Qibla y súplicas.';

  @override
  String get onboarding3Title =>
      'Un pequeño paso cada día... hace un gran impacto';

  @override
  String get onboarding3Desc =>
      'Construye tus hábitos de fe y aprovecha los momentos de tu día.';

  @override
  String get startJourney => 'Comienza tu viaje';

  @override
  String get next => 'Siguiente';

  @override
  String get skip => 'Omitir';

  @override
  String get navHome => 'Inicio';

  @override
  String get navQuran => 'Corán';

  @override
  String get navAzkar => 'Azkar';

  @override
  String get navQibla => 'Qibla';

  @override
  String get navRadio => 'Radio';

  @override
  String get navMore => 'Más';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'Hasta $prayerName';
  }

  @override
  String get greeting => 'As-salamu alaykum👋';

  @override
  String get surahs => 'Suras';

  @override
  String get juzs => 'Juzs';

  @override
  String get prayerSettingsTitle => 'Ajustes de Oración y Adhan';

  @override
  String get prePrayerAlertTitle => 'Alerta antes de la Oración';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes minutos antes del Adhan';
  }

  @override
  String get enablePrayerAlertsTitle => 'Activar Alertas de Oración';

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
  String get ayahOfTheDay => 'Aleya del Día';

  @override
  String get listen => 'Escuchar';

  @override
  String get tafseer => 'Tafsir';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • Aleya $verseNumber';
  }

  @override
  String get dailyWird => 'Completa tu Wird diario';

  @override
  String get morningAzkar => 'Azkar de la mañana';

  @override
  String get eveningAzkar => 'Azkar de la tarde';

  @override
  String get continueReading => 'Continuar';

  @override
  String get morningAzkarNotificationTitle => 'Azkar de la Mañana 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'Comienza tu día con el recuerdo de Allah';

  @override
  String get eveningAzkarNotificationTitle => 'Azkar de la Tarde 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'Termina tu día con el recuerdo de Allah';

  @override
  String get quickAccess => 'Acceso Rápido';

  @override
  String get qibla => 'Qibla';

  @override
  String get recitation => 'Recitación';

  @override
  String get quran => 'Corán';

  @override
  String get quranRadio => 'Radio del Corán';

  @override
  String get azkar => 'Azkar';

  @override
  String get continueReadingCardTitle => 'Continuar Leyendo';

  @override
  String surahName(String surahName) {
    return 'Sura $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'Aleya $number';
  }

  @override
  String get selectedRecitationTitle => 'Recitación Seleccionada';

  @override
  String get live => 'En vivo';

  @override
  String get quranScreenTitle => 'El Sagrado Corán';

  @override
  String get startQuranJourney => 'Comienza tu viaje con el Corán';

  @override
  String get openSurahAndRead => 'Abre una Sura y comienza a leer';

  @override
  String get browseSurahs => 'Explorar Suras';

  @override
  String get searchSurah => 'Buscar una Sura...';

  @override
  String get tabSurahs => 'Suras';

  @override
  String get tabJuzs => 'Juzs';

  @override
  String get tabHizbs => 'Hizbs';

  @override
  String get meccan => 'Mequinense';

  @override
  String get medinan => 'Medinense';

  @override
  String ayahsCount(Object count) {
    return '$count Versos';
  }

  @override
  String get tafsirOption => 'Tafsir';

  @override
  String get recitationOption => 'Recitación';

  @override
  String get downloadOption => 'Descargar';

  @override
  String get shareOption => 'Compartir';

  @override
  String get infoOption => 'Información';

  @override
  String get copyOption => 'Copiar';

  @override
  String get copiedSuccessfully => 'Versículo copiado al portapapeles';

  @override
  String get azkarScreenTitle => 'Azkar';

  @override
  String get azkarScreenSubtitle => 'Cerca de Allah… en cada momento';

  @override
  String get azkarCategoryMorning => 'Azkar de la mañana';

  @override
  String get azkarCategoryMorningSub => 'Invocaciones para la mañana';

  @override
  String get azkarCategoryEvening => 'Azkar de la tarde';

  @override
  String get azkarCategoryEveningSub => 'Invocaciones para la tarde';

  @override
  String get azkarCategoryPrayer => 'Después de la oración';

  @override
  String get azkarCategoryPrayerSub => 'Invocaciones tras la oración';

  @override
  String get azkarCategorySleep => 'Azkar para dormir';

  @override
  String get azkarCategorySleepSub => 'Invocaciones antes de dormir';

  @override
  String get azkarCategoryProtection => 'Azkar de protección';

  @override
  String get azkarCategoryProtectionSub => 'Para protección y serenidad';

  @override
  String get azkarCategoryDaily => 'Azkar diarios';

  @override
  String get azkarCategoryDailySub => 'Diversas invocaciones para el día';

  @override
  String get azkarAllCategories => 'Todas las categorías';

  @override
  String get quranMessageNotificationTitle => 'Mensaje del Corán 🌿';

  @override
  String get saveBookmark => 'Guardar Marcador';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'Marcador guardado en Sura $surahName Aleya $ayahNumber';
  }

  @override
  String get qiblaDirection => 'Dirección de la Qibla';

  @override
  String get qiblaAccurate => 'Qibla exacta';

  @override
  String get youAreFacingQibla => 'Ahora estás frente a la Qibla';

  @override
  String get qiblaCalibration => 'Calibración de la Qibla';

  @override
  String get qiblaCalibrationDesc =>
      'Mueva su teléfono lentamente en forma de 8 para calibrar la brújula.';

  @override
  String get findingLocation => 'Buscando ubicación...';

  @override
  String get locationPermissionError =>
      'No se puede acceder a la ubicación. Habilite el GPS.';

  @override
  String get locationPermissionTitle => 'Permitir acceso a la ubicación';

  @override
  String get locationPermissionDesc =>
      'Necesitamos tu ubicación para calcular con precisión la dirección de la Qibla desde tu posición actual.';

  @override
  String get preciseQibla => 'Qibla precisa';

  @override
  String get exactLocation => 'Tu ubicación exacta';

  @override
  String get alwaysUpToDate => 'Siempre al día';

  @override
  String get allowLocationBtn => 'Permitir acceso';

  @override
  String get notNow => 'Ahora no';

  @override
  String get startupLocationTitle => 'Acceso a la ubicación';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'Necesitamos tu ubicación para ofrecer horarios de oración y dirección de la Qibla precisos.\n\nSi no la permites, usaremos tu última ubicación guardada: $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'Necesitamos tu ubicación para ofrecer horarios de oración y dirección de la Qibla precisos.\n\nSi no la permites, usaremos la ubicación predeterminada: La Meca, Arabia Saudita.';

  @override
  String get moreScreenTitle => 'Más';

  @override
  String get generalSettings => 'General';

  @override
  String get appearance => 'Apariencia';

  @override
  String get systemDefault => 'Predeterminado';

  @override
  String get appLanguage => 'Idioma de la App';

  @override
  String get alertsSettings => 'Alertas';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get adhanAndReminders => 'Adhan y Recordatorios';

  @override
  String get dataAndStorage => 'Datos y Almacenamiento';

  @override
  String get storage => 'Almacenamiento';

  @override
  String get storageDesc => 'Gestionar Suras descargadas';

  @override
  String get infoAndSupport => 'Info y Soporte';

  @override
  String get privacyAndPermissions => 'Privacidad y Permisos';

  @override
  String get aboutBoshra => 'Acerca de Boshra';

  @override
  String get downloadedOption => 'Descargado';

  @override
  String get totalUsed => 'Total Utilizado';

  @override
  String get systemApp => 'Sistema (App)';

  @override
  String get downloadedSurahs => 'Suras Descargadas';

  @override
  String get cache => 'Caché';

  @override
  String get manageDownloads => 'Gestionar Descargas';

  @override
  String get clearCache => 'Borrar Caché';

  @override
  String get clearAllDownloads => 'Borrar todas las descargas';

  @override
  String get clearWarning => 'Esto eliminará todo el contenido descargado.';

  @override
  String get notEnoughSpace =>
      'No hay suficiente espacio (límite de 3GB alcanzado).';

  @override
  String get clearCacheWarning =>
      '¿Estás seguro? Esto eliminará datos temporales.';

  @override
  String get clearAllData => 'Borrar todos los datos';

  @override
  String get clearDataWarning =>
      '¿Estás seguro? Esto devolverá la app a su estado inicial.';

  @override
  String get yesClear => 'Sí, Borrar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get yourPrivacyMatters => 'Tu privacidad es importante para nosotros.';

  @override
  String get privacyRequestsDesc =>
      'Boshra solicita únicamente los permisos necesarios para ofrecer sus funciones.';

  @override
  String get permissions => 'Permisos';

  @override
  String get locationPermDesc =>
      'Se utiliza para calcular los horarios de oración con precisión y determinar la dirección de la Qibla según tu ubicación.';

  @override
  String get statusAllowed => 'Permitido';

  @override
  String get statusDenied => 'Denegado';

  @override
  String get notificationsPermDesc =>
      'Se utilizan para enviar horarios de oración, alertas del Adhan y recordatorios de Azkar.';

  @override
  String get yourData => 'Tus datos';

  @override
  String get yourDataDesc1 =>
      'Boshra no requiere una cuenta ni inicio de sesión.';

  @override
  String get yourDataDesc2 =>
      'Tus preferencias, contenido descargado y configuraciones locales pueden almacenarse en tu dispositivo para proporcionar las funciones de la aplicación.';

  @override
  String get privacy => 'Privacidad';

  @override
  String get privacyPolicyDesc =>
      'Consulta cómo Boshra recopila, utiliza, almacena y protege la información.';

  @override
  String get termsAndConditions => 'Términos y condiciones';

  @override
  String get termsDesc => 'Consulta los términos que regulan el uso de Boshra.';

  @override
  String get dataAndPrivacy => 'Datos y privacidad';

  @override
  String get dataPrivacyDesc =>
      'Obtén información sobre los datos procesados por Boshra y tus opciones de privacidad.';

  @override
  String get permissionManagement => 'Gestión de permisos';

  @override
  String get manageLocationPerm => 'Gestionar permiso de ubicación';

  @override
  String get manageLocationDesc =>
      'Abre los ajustes del dispositivo para cambiar el acceso a la ubicación.';

  @override
  String get manageNotificationsPerm => 'Gestionar permiso de notificaciones';

  @override
  String get manageNotificationsDesc =>
      'Abre los ajustes del dispositivo para cambiar el acceso a las notificaciones.';

  @override
  String get localData => 'Datos locales';

  @override
  String get clearLocalDataDesc =>
      'Elimina los datos locales de Boshra almacenados en este dispositivo.';

  @override
  String get clearDownloadsDesc =>
      'Elimina las recitaciones del Corán y otros contenidos descargados para su uso sin conexión.';

  @override
  String get privacyNote => 'Nota de privacidad';

  @override
  String get privacyNoteDesc =>
      'Boshra utiliza la ubicación únicamente para funciones que la necesitan, como los horarios de oración y la dirección de la Qibla.';

  @override
  String get boshraTagline =>
      'Tu compañero diario para el Corán, la oración y el recuerdo de Allah.';

  @override
  String get boshraAboutDesc =>
      'Boshra es una aplicación islámica diseñada para hacer que tu adoración diaria sea más sencilla, tranquila y accesible.';

  @override
  String get whatYouCanDo => 'Lo que puedes hacer con Boshra';

  @override
  String get quranDesc => 'Lee el Corán con una experiencia clara y cómoda.';

  @override
  String get quranRecitation => 'Recitación del Corán';

  @override
  String get quranRecitationDesc =>
      'Escucha las recitaciones de tu recitador favorito.';

  @override
  String get azkarDesc =>
      'Mantén tus recuerdos diarios organizados y fáciles de usar.';

  @override
  String get prayerTimesDesc =>
      'Consulta horarios de oración precisos según tu ubicación.';

  @override
  String get qiblaDesc =>
      'Encuentra la dirección de la Kaaba mediante la ubicación y la brújula de tu dispositivo.';

  @override
  String get reminders => 'Recordatorios';

  @override
  String get remindersDesc =>
      'Recibe recordatorios oportunos para mantener tus prácticas durante el día.';

  @override
  String get appInfo => 'Información de la aplicación';

  @override
  String get version => 'Versión';

  @override
  String get buildNumber => 'Compilación';

  @override
  String get moreOptions => 'Más';

  @override
  String get rateBoshra => 'Valorar Boshra';

  @override
  String get rateBoshraDesc => 'Apoya Boshra dejando una valoración.';

  @override
  String get shareBoshra => 'Compartir Boshra';

  @override
  String get shareBoshraDesc => 'Comparte Boshra con familiares y amigos.';

  @override
  String get contactUs => 'Contactarnos';

  @override
  String get contactUsDesc => 'Ponte en contacto con Mahmoud Ashraf.';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String get openSourceDesc =>
      'Consulta las licencias del software de código abierto utilizado por Boshra.';

  @override
  String get madeWithCare =>
      'Creado con cuidado para quienes buscan una conexión más cercana con el Corán y el recuerdo de Allah.';

  @override
  String get locationText => 'Ubicación';

  @override
  String get privacyPolicyText => 'Política de Privacidad';

  @override
  String get clearLocalDataText => 'Borrar datos locales';

  @override
  String get prayerTimesText => 'Tiempos de oración';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeLightDesc => 'Interfaz clara y cálida';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeDarkDesc => 'Interfaz oscura y profunda';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeSystemDesc => 'Seguir ajustes del dispositivo';

  @override
  String get soundType => 'Tipo de notificación';

  @override
  String get soundSilent => 'Silencio (sin sonido)';

  @override
  String get soundShort => 'Tono corto';

  @override
  String get soundAdhan => 'Adhan completo';

  @override
  String get prePrayerAlertDesc => 'Avisarme antes del Adhan';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'Es hora de la oración de $prayerName';
  }

  @override
  String get prayerNotifBody => 'Acude a la oración';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return 'La oración de $prayerName se acerca';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return 'Faltan $minutes minutos para el Adhan';
  }

  @override
  String get notifDisabledTitle => 'Las notificaciones están desactivadas';

  @override
  String get notifDisabledDesc =>
      'Activa las notificaciones para recibir el Adhan y los recordatorios a tiempo.';

  @override
  String get exactAlarmTitle => 'Las alarmas exactas están desactivadas';

  @override
  String get exactAlarmDesc =>
      'Permite «Alarmas y recordatorios» para que el Adhan llegue a la hora exacta.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get retry => 'Reintentar';

  @override
  String get errorGeneric => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get errorNoInternet =>
      'Sin conexión a internet. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get errorLoadFailed => 'No se pudo cargar el contenido.';

  @override
  String get downloadingProgress => 'Descargando…';

  @override
  String get downloadSuccess => 'Descarga completada';

  @override
  String get downloadFailed => 'La descarga falló. Inténtalo de nuevo.';

  @override
  String get shareFailed => 'No se pudo crear la imagen. Inténtalo de nuevo.';

  @override
  String get audioLoadFailed =>
      'No se pudo reproducir el audio. Revisa tu conexión.';

  @override
  String get radioLoadFailed => 'No se pudieron cargar las emisoras';

  @override
  String get continueReadingBtn => 'Continuar leyendo';

  @override
  String get permSetupTitle => 'No pierdas ninguna oración';

  @override
  String get permSetupSubtitle =>
      'Concede unos permisos una sola vez para que el Adhan y los recordatorios lleguen siempre a tiempo, incluso con la app cerrada.';

  @override
  String get permNotifTitle => 'Notificaciones';

  @override
  String get permNotifDesc =>
      'Para mostrar el Adhan, recordatorios de oración, Azkar y mensajes del Corán.';

  @override
  String get permExactTitle => 'Alarmas y recordatorios';

  @override
  String get permExactDesc =>
      'Permite que Android emita el Adhan en el minuto exacto.';

  @override
  String get permBatteryTitle => 'Batería sin restricciones';

  @override
  String get permBatteryDesc =>
      'Evita que el sistema suspenda la app y descarte notificaciones.';

  @override
  String get permAutostartTitle => 'Inicio automático y segundo plano';

  @override
  String permAutostartDesc(String brand) {
    return 'Tu teléfono ($brand) puede bloquear apps en segundo plano. Permite que Boshra se inicie sola y funcione en segundo plano.';
  }

  @override
  String get permChannelsTitle => 'Categorías de notificación y sonido';

  @override
  String get permChannelsDesc =>
      'Algunas categorías de notificación están desactivadas. Actívalas para oír el Adhan.';

  @override
  String get permAllowAll => 'Permitir todo';

  @override
  String get permAllow => 'Permitir';

  @override
  String get permGranted => 'Permitido';

  @override
  String get permContinue => 'Continuar';

  @override
  String get permLater => 'Más tarde';

  @override
  String get permAllSet =>
      '¡Todo listo! Las notificaciones llegarán de forma fiable.';

  @override
  String get permMissingNote =>
      'Algunos permisos siguen desactivados. Las notificaciones pueden retrasarse o no llegar.';

  @override
  String get permFix => 'Arreglar ahora';

  @override
  String get adhanStopAction => 'Detener el adhan';

  @override
  String get adhanBannerTitle => 'Banner del adhan';

  @override
  String get adhanBannerDesc =>
      'Aparece en la parte superior de la pantalla y en la pantalla de bloqueo a la hora del adhan, con un botón para detenerlo.';

  @override
  String get adhanBannerPreview => 'Vista previa del banner';

  @override
  String get adhanBannerVerse =>
      'En verdad, la oración es una obligación prescrita para los creyentes en tiempos determinados.';

  @override
  String get notifSettingsTitle => 'Notificaciones y Adhan';

  @override
  String get modeSilent => 'Silencioso';

  @override
  String get modeShort => 'Aviso corto';

  @override
  String get modeAdhan => 'Adhan completo';

  @override
  String get modeSilentDesc => 'Notificación sin sonido';

  @override
  String get modeShortDesc => 'Sonido de notificación normal';

  @override
  String get modeAdhanDesc => 'Adhan completo con botón de detener';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get remindersSection => 'Recordatorios diarios';

  @override
  String afterFajrDesc(int minutes) {
    return '$minutes min después del Fajr';
  }

  @override
  String afterAsrDesc(int minutes) {
    return '$minutes min después del Asr (antes del atardecer)';
  }

  @override
  String get ayahReminderTitle => 'Aleya del día';

  @override
  String get ayahReminderDesc =>
      'Un versículo nuevo cada día a la hora que elijas';

  @override
  String get reminderTime => 'Hora';

  @override
  String get muadhinTitle => 'Muecín';

  @override
  String get atAdhanTime => 'A la hora del Adhan';

  @override
  String get advancedSection => 'Precisión y cálculo';

  @override
  String get calcMethodTitle => 'Método de cálculo';

  @override
  String get calcMethodAuto => 'Automático (según tu ubicación)';

  @override
  String get asrSchoolTitle => 'Cálculo del Asr';

  @override
  String get asrStandard => 'Estándar (shafií, maliki, hanbalí)';

  @override
  String get asrHanafi => 'Hanafí';

  @override
  String get adjustTimesTitle => 'Ajuste fino de horarios (minutos)';

  @override
  String get testAdhanButton => 'Probar el Adhan ahora';

  @override
  String get locationFallbackWarning =>
      'Tu ubicación no está disponible; los horarios se calculan para La Meca. Activa la ubicación para horarios precisos.';

  @override
  String get sadaqaJariyaTitle => 'Caridad continua (Sadaqa Yariya)';

  @override
  String get sadaqaHadith =>
      '«Quien guía hacia el bien tendrá una recompensa como la de quien lo hace.»';

  @override
  String get narratedByMuslim => 'Transmitido por Muslim';

  @override
  String get yourInviteCode => 'Tu código de invitación';

  @override
  String get codeCopied => 'Código copiado';

  @override
  String get shareAppButton => 'Compartir la aplicación';

  @override
  String get shareViaWhatsApp => 'Compartir por WhatsApp';

  @override
  String get startFirstShare => 'Haz tu primer envío 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'Has compartido la app $count vez/veces — que Alá lo acepte';
  }

  @override
  String get haveFriendCode => '¿Tienes el código de invitación de un amigo?';

  @override
  String recordedInviteFrom(Object code) {
    return 'Invitación registrada de $code — que Alá le recompense';
  }

  @override
  String get invalidInviteCode => 'Código no válido (ej: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'Ese es tu propio código 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'Uso la aplicación «Boshra» para el Adhan, el Corán y las Súplicas — te la recomiendo 🌙\nCompártela como caridad continua — «Quien guía hacia el bien tendrá una recompensa como la de quien lo hace.»\n\n$link\nCódigo de invitación: $code';
  }

  @override
  String get diagTitle => '¿Sonará el Adhán?';

  @override
  String get diagAllGood =>
      'Todo en orden — el Adhán sonará a tiempo insha\'Allah';

  @override
  String diagCanImprove(Object count) {
    return 'El Adhán debería sonar, pero hay $count punto(s) a mejorar';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count problema(s) pueden impedir el Adhán — corrígelos abajo';
  }

  @override
  String get diagFix => 'Corregir';

  @override
  String get diagTestAdhanNow => 'Probar Adhán ahora';

  @override
  String get diagReschedule => 'Reprogramar';

  @override
  String get diagRecentEvents => 'Eventos recientes';

  @override
  String get diagNoEvents => 'Aún no hay eventos';

  @override
  String get diagCopyReport => 'Copiar informe para soporte';

  @override
  String get diagReportCopied => 'Informe de soporte copiado';

  @override
  String get diagNotifications => 'Notificaciones';

  @override
  String get diagNotifEnabled => 'Activadas';

  @override
  String get diagNotifBlocked => 'Bloqueadas — el Adhán no podrá mostrarse';

  @override
  String get diagEnable => 'Activar';

  @override
  String get diagChannels => 'Canales de notificación';

  @override
  String get diagChannelsAllEnabled => 'Todos activados';

  @override
  String get diagChannelMuted =>
      'Un canal está silenciado en los ajustes del sistema';

  @override
  String get diagOpenSettings => 'Abrir ajustes';

  @override
  String get diagExactAlarms => 'Alarmas exactas';

  @override
  String get diagExactAlarmsAllowed =>
      'Permitido — el Adhán suena al segundo exacto';

  @override
  String get diagExactAlarmsNotAllowed =>
      'No permitido — el Adhán podría retrasarse';

  @override
  String get diagAllow => 'Permitir';

  @override
  String get diagBattery => 'Optimización de batería';

  @override
  String get diagBatteryExempt => 'Aplicación excluida';

  @override
  String get diagBatteryMayKill =>
      'El sistema podría detener la aplicación en segundo plano';

  @override
  String get diagExempt => 'Excluir';

  @override
  String get diagPrayerMode => 'Modo oración';

  @override
  String get diagPrayerModeFullSilence =>
      'Silencio total listo (permiso No Molestar concedido)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'Sin acceso a «No molestar», solo podemos activar la vibración';

  @override
  String get diagGrantPermission => 'Conceder permiso';

  @override
  String get diagAutostart => 'Inicio automático';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'Configurado ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return 'Los dispositivos $brand cierran apps en segundo plano — activa el inicio automático';
  }

  @override
  String get diagOpen => 'Abrir';

  @override
  String get diagLocation => 'Ubicación';

  @override
  String diagLocationManual(Object city) {
    return 'Ciudad manual: $city';
  }

  @override
  String get diagLocationApprox => 'Aproximada';

  @override
  String get diagLocationUnknown =>
      'Desconocida — usando ciudad predeterminada';

  @override
  String get diagLocationGpsOff =>
      'El servicio de ubicación (GPS) está apagado';

  @override
  String get diagLocationDenied => 'Permiso de ubicación denegado';

  @override
  String get diagLocationPermanentlyDenied =>
      'Permiso denegado permanentemente — abre ajustes';

  @override
  String get diagLocationNoFix =>
      'No se pudo determinar la ubicación (señal débil)';

  @override
  String get diagLocationMock => 'Ubicación simulada activa — ignorada';

  @override
  String get diagLocationTzMismatch =>
      'La posición contradice la zona horaria del dispositivo';

  @override
  String get diagFixLocation => 'Corregir ubicación';

  @override
  String get diagSetLocation => 'Establecer';

  @override
  String get diagLastScheduling => 'Última programación';

  @override
  String get diagNeverScheduled => 'Aún no se ha programado';

  @override
  String get diagScheduleNow => 'Programar ahora';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count alertas';
  }

  @override
  String get diagScheduleIncomplete => 'incompleto (cálculo sin conexión)';

  @override
  String get diagScheduleError => 'error';

  @override
  String get diagNextAdhan => 'Próximo Adhán';

  @override
  String get diagAllPrayersSilent =>
      'Todas las oraciones están en silencio o tono corto';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count Adhán programados en el sistema';
  }

  @override
  String get diagNoAdhanArmed =>
      '¡No hay ningún Adhán programado! Pulsa programar';

  @override
  String get diagOfflineMode => 'Modo sin conexión';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count meses en caché — funciona sin internet';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'Solo $count mes en caché (se completará con conexión)';
  }

  @override
  String get diagInternet => 'Internet';

  @override
  String get diagInternetConnected => 'Conectado al servidor de horarios';

  @override
  String get diagInternetUnavailable =>
      'No disponible ahora — los horarios guardados bastan';

  @override
  String get diagTestAdhanTitle => 'Prueba del Adhán';

  @override
  String get diagTestAdhanBody =>
      'Si escuchas esto, todo funciona correctamente';

  @override
  String get diagStop => 'Detener';

  @override
  String get diagAgoJustNow => 'ahora mismo';

  @override
  String diagAgoMinutes(Object m) {
    return 'hace $m min';
  }

  @override
  String diagAgoHours(Object h) {
    return 'hace $h h';
  }

  @override
  String diagAgoDays(Object d) {
    return 'hace $d d';
  }

  @override
  String get zakatCalculatorTitle => 'Calculadora de Zakat';

  @override
  String get zakatCurrency => 'Moneda';

  @override
  String get zakatTodayPricesGram => 'Precios de hoy (por gramo)';

  @override
  String get zakatRefresh => 'Actualizar';

  @override
  String get zakatEditManually => 'Editar manualmente';

  @override
  String get zakatCouldNotLoadPrices =>
      'No se pudieron cargar los precios (sin conexión). Pulsa ✏️ para introducirlos manualmente.';

  @override
  String get zakatGold24 => 'Oro de 24 quilates';

  @override
  String get zakatGold21 => 'Oro de 21 quilates';

  @override
  String get zakatGold18 => 'Oro de 18 quilates';

  @override
  String get zakatSilver => 'Plata';

  @override
  String get zakatGram => 'g';

  @override
  String get zakatUsingManualPrices => '✏️ Usando tus precios manuales';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'Precio global × tipo de cambio — actualizado $date';
  }

  @override
  String get zakatPriceOld => ' (antiguo)';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatGoldNisab => 'Oro (85 g)';

  @override
  String get zakatSilverNisab => 'Plata (595 g)';

  @override
  String get zakatNisabExplanation =>
      'Usa el nisab recomendado por las autoridades académicas de tu confianza. El nisab de plata es menor, beneficiando a más necesitados.';

  @override
  String get zakatYourWealth => 'Tus bienes';

  @override
  String get zakatCashSavings => 'Efectivo, ahorros y cuentas bancarias';

  @override
  String get zakatSharesInvestments => 'Acciones, inversiones y fondos';

  @override
  String get zakatTradeGoods => 'Mercancías de comercio (valor de mercado)';

  @override
  String get zakatMoneyOwedToYou => 'Dinero que te deben (de cobro seguro)';

  @override
  String get zakatDebtsDue => 'Deudas inmediatas que debes (a deducir)';

  @override
  String get zakatJewelleryNote =>
      'Los eruditos difieren sobre las joyas de uso personal; déjalas vacías si sigues la opinión de exención.';

  @override
  String get zakatTotalZakatableWealth => 'Total de bienes sujetos a Zakat';

  @override
  String get zakatEnterPriceForNisab =>
      'Introduce el precio del oro/plata para calcular el nisab';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'Nisab: $amount $cur';
  }

  @override
  String get zakatDue25 => 'Zakat a pagar (2,5%)';

  @override
  String get zakatHawlCondition =>
      'Siempre que haya transcurrido un año lunar completo (Hawl).';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'Por debajo del nisab (faltan $amount $cur) — no corresponde Zakat ahora.';
  }

  @override
  String get zakatCopyResult => 'Copiar resultado';

  @override
  String get zakatResultCopied => 'Resultado copiado';

  @override
  String get zakatYearlyReminder => 'Recordatorio anual de Zakat';

  @override
  String get zakatReminderExplanation =>
      'Elige la fecha en que tu riqueza alcanzó el nisab. Te avisaremos una semana antes y el día que se cumpla el año lunar.';

  @override
  String get zakatSetDate => 'Fijar fecha';

  @override
  String zakatNextDue(Object date) {
    return 'Próximo vencimiento: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'Aviso: guía general. Para casos específicos (acciones, empresas, bienes raíces comerciales...), consulta a un sabio.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'Precios locales manuales ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'El precio local de joyería puede variar del precio global. Introduce tu precio por gramo o déjalo vacío para usar el automático.';

  @override
  String get zakatGold24PerGram => 'Oro 24k por gramo';

  @override
  String get zakatSilverPerGram => 'Plata por gramo';

  @override
  String get zakatPickHawlHelp => 'Fecha en que alcanzaste el nisab';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'Zakat — Boshra\nBienes sujetos a Zakat: $total $cur\nNisab ($nisabType): $nisabVal $cur\nZakat debida (2,5%): $due $cur';
  }

  @override
  String get trackerTitle => 'Seguimiento de oraciones';

  @override
  String get trackerTimeNotStarted =>
      'Aún no ha entrado la hora de esta oración 🌙';

  @override
  String get trackerLearningHabits => '🧠 Aprendiendo tus hábitos';

  @override
  String get trackerLearningDesc =>
      'Registra tus oraciones durante al menos 5 días y te sugeriremos mejoras personalizadas (análisis solo en tu dispositivo).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 Se te pasa el Fáyr: $missed de los últimos $days días';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'Tu recordatorio de acostarte temprano está activo a las $time cada noche 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'Perderse el Fáyr suele deberse a trasnochar. ¿Deseas un recordatorio nocturno para dormir temprano?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'Activar ($time)';
  }

  @override
  String get trackerNotNow => 'Ahora no';

  @override
  String get trackerChangeTime => 'Cambiar hora';

  @override
  String get trackerTurnOff => 'Desactivar';

  @override
  String get trackerPickAnotherTime => 'Elegir otra hora';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer suele rezarse cerca del final de su hora';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'El recordatorio suave para $prayer llegará antes (a mitad del tiempo).';
  }

  @override
  String get trackerGreatConsistency => '✨ Excelente constancia';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 Oración que más descuidas: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'Ninguna oración se te escapa habitualmente. ¡Sigue así!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'Perdida $missed veces en los últimos $days días. El recordatorio suave te ayudará.';
  }

  @override
  String get trackerTurnOffNudge => 'Desactivar recordatorio suave';

  @override
  String get trackerTurnOnNudge => 'Activar recordatorio suave';

  @override
  String get trackerStopLearning => 'Dejar de aprender mis hábitos';

  @override
  String get trackerStartLearning => 'Aprender mis hábitos';

  @override
  String get trackerStartStreakToday => 'Empieza tu racha hoy';

  @override
  String trackerStreakDays(Object count) {
    return 'Racha de $count días, las cinco oraciones';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'Mejor racha: $best — esta semana: $pct%';
  }

  @override
  String get trackerToday => 'Hoy';

  @override
  String get trackerYesterday => 'Ayer';

  @override
  String get trackerYourGarden => 'Tu jardín 🌳';

  @override
  String get trackerGardenDesc =>
      'Cada oración tiene un árbol que crece cada día que eres constante';

  @override
  String get trackerDayUnit => 'd';

  @override
  String get trackerTodayPrayers => 'Oraciones de hoy';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'Oraciones del $date';
  }

  @override
  String get trackerPrayedMark => 'Rezată ✓';

  @override
  String get trackerNotMarked => 'No marcada';

  @override
  String get trackerThisWeek => 'Esta semana';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'Total registrado: $count oraciones';
  }

  @override
  String get gardenTitle => 'Mi jardín';

  @override
  String get gardenHomeCardTitle => 'Tu jardín de oraciones 🌳';

  @override
  String get gardenEnterFull => 'Entrar a tu jardín completo 🌿';

  @override
  String get gardenTooEarlySeed => 'Demasiado pronto… la semilla espera 🌱';

  @override
  String get gardenChooseMonth => 'Elegir el mes';

  @override
  String get gardenOf => 'Jardín de';

  @override
  String get gardenHijriSuffix => 'H';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count días perfectos';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'Mejor racha $count';
  }

  @override
  String get gardenBlessedForest => 'Un bosque bendito';

  @override
  String gardenWeekNumber(Object num) {
    return 'Semana $num';
  }

  @override
  String get gardenMsgFlourishing =>
      '¡Masha Allah! Un jardín floreciente 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'Un hermoso jardín — sigue así y se convertirá en un bosque 🌿';

  @override
  String get gardenMsgWaterToday =>
      'Cada oración riega un árbol. Empieza hoy 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'El jardín espera… tu primera oración planta el primer árbol 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'Rezată ✓ a las $time';
  }

  @override
  String get plantStatusPrayed => 'Rezată ✓';

  @override
  String get plantStatusPending => 'Ya es su hora — aún no registrada 💧';

  @override
  String get plantStatusMissed => 'No registrada — el árbol necesita agua';

  @override
  String get plantStatusUpcoming => 'Aún no es la hora 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return '¡Árbol frutal! $streak días seguidos en $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$streak días seguidos en $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'Día $streak de tu racha en $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'Cada oración hace crecer el árbol — tu constancia es su agua 💧';

  @override
  String get plantUndo => 'Deshacer';

  @override
  String get plantWaterAction => 'La he rezado — regar el árbol 💧';

  @override
  String get plantStageSeed => 'Semilla';

  @override
  String get plantStageSprout => 'Brote';

  @override
  String get plantStageSapling => 'Plántula';

  @override
  String get plantStageYoungTree => 'Árbol joven';

  @override
  String get plantStageTree => 'Árbol';

  @override
  String get plantStageFruitTree => 'Árbol frutal';

  @override
  String get treeCherryBlossom => 'Cerezo en flor';

  @override
  String get treeDatePalm => 'Palmera datilera';

  @override
  String get treeOrangeTree => 'Naranjo';

  @override
  String get treePomegranate => 'Granado';

  @override
  String get treeCypress => 'Ciprés';

  @override
  String get weeklySummaryTitle => 'Resumen semanal';

  @override
  String get weeklyShareAsImage => 'Compartir como imagen';

  @override
  String get weeklyNoPrayersLogged =>
      'Aún no has registrado oraciones esta semana. Comienza desde tu jardín en el inicio 🌱';

  @override
  String get weeklyShareYourTree => 'Comparte tu árbol semanal';

  @override
  String get weeklyNotificationHint =>
      'Cada viernes después de Isha recibes una notificación con tu resumen semanal.';

  @override
  String get weeklyImageError =>
      'No se pudo generar la imagen, inténtalo de nuevo';

  @override
  String get weeklyCardTitle => 'Mi resumen semanal';

  @override
  String get weeklyCardTreeSubtitle => 'Mi árbol de oraciones esta semana 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct% de mis oraciones cumplidas a tiempo';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'Oración más constante: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'Menos constante: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 Racha de $count días, todas las oraciones';
  }

  @override
  String get weeklyCardAppBranding => 'Boshra — Adhán, Súplicas y Corán';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'Has rezado $total de $max';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'tu más constante: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'y la menos constante: $prayer';
  }

  @override
  String get amLabel => 'AM';

  @override
  String get pmLabel => 'PM';

  @override
  String get exactAlarmPermissionTitle => 'Alarmas exactas';

  @override
  String get exactAlarmPermissionDesc =>
      'Garantiza que el Adhan suene en el segundo exacto incluso con la pantalla apagada o en reposo';

  @override
  String get storagePermissionTitle => 'Almacenamiento del dispositivo';

  @override
  String get storagePermissionDesc =>
      'Para guardar recitaciones del Corán descargadas para su reproducción sin conexión';

  @override
  String get notificationsPermissionFullDesc =>
      'Para enviar alertas oportunas del Adhan, recordatorios previos y súplicas diarias';

  @override
  String get noCommercialTrackingDesc =>
      'Boshra está 100% libre de anuncios, rastreadores comerciales o monetización; proporcionada como caridad continua (Sadaqah Jariyah).';

  @override
  String get quranRecitationsFeatureDesc =>
      'Recitaciones emotivas por recitadores destacados con Tafsir y descargas sin conexión';

  @override
  String get islamicRadiosFeatureTitle => 'Radios islámicas';

  @override
  String get islamicRadiosFeatureDesc =>
      'Transmisión en vivo de más de 165 estaciones de radio coránicas e islámicas las 24 horas';

  @override
  String get prayerTimesFeatureDesc =>
      'Horarios precisos con 9 opciones de Muecín, alertas previas y banner para detener el Adhan';

  @override
  String get smartTasbeehFeatureTitle => 'Tasbih inteligente';

  @override
  String get smartTasbeehFeatureDesc =>
      'Contador interactivo de Tasbih con respuesta háptica y guardado de conteos';

  @override
  String get visitWebsite => 'Visite nuestro sitio web';

  @override
  String get visitWebsiteDesc =>
      'Explore funciones, descargue recitaciones y más';

  @override
  String get viewMoreOnWebsite => 'Ver más en nuestro sitio web';

  @override
  String get pressBackAgainToExit => 'Pulsa atrás de nuevo para salir';

  @override
  String get quickZakat => 'Zakat';

  @override
  String get quickMemorise => 'Memorizar';

  @override
  String get quickGratitude => 'Gratitud';

  @override
  String get quickTheMoon => 'La Luna';

  @override
  String get discoverTitle => 'Descubrir';

  @override
  String get prophetsCampaignsTitle => 'Campañas del Profeta ﷺ';

  @override
  String get todaysFunTitle => 'Retos de hoy';

  @override
  String get guessCompanionTitle => 'Adivina el Compañero';

  @override
  String get todaysQuestionReady => 'Pregunta de hoy';

  @override
  String missedQuestionsCount(String count) {
    return '$count pendientes';
  }

  @override
  String get doneCheck => 'Hecho ✓';

  @override
  String get nameOfTheDayTitle => 'Nombre del día';

  @override
  String get fridayChestTitle => 'Cofre del viernes';

  @override
  String get readyToOpen => '¡Listo para abrir!';

  @override
  String get closedStatus => 'Cerrado';

  @override
  String get myQuranMarksTitle => 'Mis marcadores del Corán';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get prayerModeIqamaTitle => 'Modo oración e Iqama';

  @override
  String get prayerModeIqamaSub =>
      'Silencio automático tras el Adhán + aviso de Iqama';

  @override
  String get vibrationLightAlertsTitle => 'Alertas de vibración y luz';

  @override
  String get vibrationLightAlertsSub =>
      'Opcional: para quienes prefieren no depender del sonido';

  @override
  String get willAdhanRingTitle => '¿Sonará el Adhán?';

  @override
  String get willAdhanRingSub =>
      'Comprobación rápida de todo lo que pueda silenciar el Adhán';

  @override
  String get smartTasbihTitle => 'Tasbih inteligente';

  @override
  String get smartTasbihSub =>
      'Cuentas táctiles • dhikr tras la oración • meta diaria y estadísticas';

  @override
  String get zakatCalcTitle => 'Calculadora de Zakat';

  @override
  String get zakatCalcSub =>
      'Con precios actuales de oro y plata en tu moneda + recordatorio anual';

  @override
  String get prayerTrackerTitle => 'Seguimiento de oraciones';

  @override
  String get prayerTrackerSub =>
      'Registra tus oraciones y haz crecer tus árboles';

  @override
  String get myGardenTitle => 'Mi jardín';

  @override
  String get myGardenSub =>
      'Un jardín mensual según el calendario islámico: un árbol por cada oración';

  @override
  String get weeklySummarySub =>
      'Tus oraciones de esta semana y tu árbol para compartir';

  @override
  String get shukranLillahTitle => 'Shukran Lillah';

  @override
  String get shukranLillahSub =>
      'Una pregunta cada noche: ¿qué bendición notaste hoy?';

  @override
  String get letterToMyselfTitle => 'Una carta para mí';

  @override
  String get letterToMyselfSub => 'Sellada hasta la fecha islámica que elijas';

  @override
  String get hijriDayStoryTitle => 'Historia del día islámico';

  @override
  String get hijriDayStorySub => 'Un hecho histórico o enseñanza para cada día';

  @override
  String get campaignsBetaTitle => 'Campañas del Profeta ﷺ';

  @override
  String get campaignsBetaSub =>
      'Escenas animadas en el mapa, comenzando por Badr';

  @override
  String get hijrahRoadBetaTitle => 'En el camino de la Hégira (beta)';

  @override
  String get hijrahRoadBetaSub =>
      'Simulación interactiva: camina hacia la cueva de Zawr';

  @override
  String get theMoonTitle => 'La Luna';

  @override
  String get theMoonSub =>
      'Fase lunar y noche de observación de la luna creciente';

  @override
  String get qiblaShadowTitle => 'Sombra de la Qibla';

  @override
  String get qiblaShadowSub => 'El día en que el sol está justo sobre la Kaaba';

  @override
  String get ongoingCharityTitle => 'Caridad continua';

  @override
  String get ongoingCharitySub => 'Comparte la app con tu código de invitación';

  @override
  String get seasonThemeTitle => 'Ambiente del mes';

  @override
  String get seasonThemeSub =>
      'En Rayab: cielo lunar, tarjeta del camino a Ramadán y colores serenos.';

  @override
  String get openRajabJourney => 'Abrir el viaje de Rayab';

  @override
  String get replayRajabIntro => 'Volver a ver la escena de la luna de Rayab';

  @override
  String get livingThemeTitle => 'Tema vivo';

  @override
  String get livingThemeSub =>
      'Alba, amanecer, mediodía, atardecer… el sol y la luna según tu ciudad.';

  @override
  String get azkarSearchHint => 'Buscar Azkar (ej.: viaje, lluvia)...';

  @override
  String get azkarNoResults => 'No se encontraron resultados';

  @override
  String get azkarEmptyCategory => 'No hay Azkar en esta categoría.';

  @override
  String get storageAppData => 'Datos de la app';

  @override
  String get storageBoshraLimit => 'Límite de almacenamiento de Boshra';

  @override
  String get radioLiveBadge => 'En directo';

  @override
  String get tafsirUnavailableNow =>
      'Lo sentimos, el Tafsir no está disponible ahora.';

  @override
  String get privacyStatusActive => 'Activo';

  @override
  String get privacyStatusOff => 'Desactivado';

  @override
  String get privacyHeroTitle => 'Tu privacidad es nuestra confianza sagrada';

  @override
  String get privacyHeroBody =>
      'Boshra es 100% gratuito por Allah, sin anuncios ni rastreo. Todo permanece en tu dispositivo, salvo el Correo de Boshra opcional si decides activarlo.';

  @override
  String get privacyBadgeNoAccount => 'Sin cuenta';

  @override
  String get privacyBadgeLocalDefault => 'Local por defecto';

  @override
  String get privacyBadgeZeroAds => 'Sin anuncios';

  @override
  String get termsOfficialDoc => 'Términos oficiales de uso';

  @override
  String get termsUpdatedDec2026 => 'Boshra • Actualizado: diciembre de 2026';

  @override
  String get termsKeyPrinciples => 'Resumen de principios clave:';

  @override
  String get termsPillFree => '100% gratuito';

  @override
  String get termsPillNoAds => 'Cero anuncios siempre';

  @override
  String get termsPillPrivacy => 'Privacidad completa';

  @override
  String get termsPillVerified => 'Contenido verificado';

  @override
  String get termsPillPost => 'Correo de Boshra opcional';

  @override
  String get termsPillVoice => 'Búsqueda por voz opcional';

  @override
  String get termsPostRulesSub => 'Normas de uso y contenido seguro';

  @override
  String get termsPostAutoModeration =>
      'Las cartas se revisan automáticamente para bloquear lenguaje ofensivo, datos personales, enlaces y nombres. El destinatario puede denunciar cualquier carta para eliminarla al instante.';

  @override
  String get tafsirCachedOffline => 'Guardado sin conexión';

  @override
  String get tafsirTypeExegesis => 'Tafsir';

  @override
  String get tafsirTypeTranslation => 'Traducción del significado';

  @override
  String tafsirSourceLabel(String source) {
    return 'Fuente: $source';
  }

  @override
  String get tafsirLoadError =>
      'No se pudo cargar el Tafsir. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get tafsirRetry => 'Reintentar';

  @override
  String get qiblaUnsupportedTitle => 'Sensor de brújula no disponible';

  @override
  String get qiblaUnsupportedDesc =>
      'Tu dispositivo no dispone de magnetómetro. Aún puedes orientarte hacia la Qibla usando el ángulo exacto desde el norte geográfico.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° desde el Norte geográfico';
  }

  @override
  String get qiblaUsingCachedLocation => 'Usando la última ubicación guardada';

  @override
  String get radioSleepTitle => 'Temporizador de apagado';

  @override
  String get radioSleepSubtitle =>
      'La radio se detiene automáticamente tras el tiempo elegido';

  @override
  String get radioSleepFade => 'Desvanecimiento gradual';

  @override
  String get radioSleepFadeSub =>
      'El volumen baja suavemente antes de detenerse';

  @override
  String get radioSleepCancel => 'Cancelar temporizador';

  @override
  String get radioSleepAdd15 => '+15 min';

  @override
  String radioSleepLeft(String time) {
    return 'Se detiene en $time';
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
  String get radioAdhanPause => 'Pausar la radio en el Adhán';

  @override
  String get radioAdhanPauseSub =>
      'Se pausa temporalmente y se reanuda tras el Adhán';

  @override
  String get radioAdhanPaused => 'En pausa por el Adhán';

  @override
  String get radioLiveStream => 'Transmisión en vivo';

  @override
  String get radioStationsTitle => 'Emisoras';

  @override
  String get radioSearchHint => 'Buscar un recitador o emisora…';

  @override
  String get radioFilterAll => 'Todas';

  @override
  String get radioFilterFavorites => 'Favoritas';

  @override
  String get radioFilterRecent => 'Recientes';

  @override
  String get radioNoResults => 'Sin resultados';

  @override
  String get radioNoFavorites => 'Toca ♥ para añadir una emisora a favoritas';

  @override
  String get radioNoRecent => 'Aún no has escuchado ninguna emisora';

  @override
  String get radioAddFavorite => 'Añadir a favoritas';

  @override
  String get radioRemoveFavorite => 'Quitar de favoritas';

  @override
  String get radioRiwayaLabel => 'Lectura';

  @override
  String get radioReconnecting => 'Reconectando…';

  @override
  String get radioPlaybackFailed => 'No se pudo reproducir esta emisora ahora';

  @override
  String get radioContinueListening => 'Seguir escuchando';

  @override
  String get radioTapToPlay => 'Toca para reproducir';

  @override
  String get radioKindQuran => 'Corán';

  @override
  String get radioKindTafsir => 'Tafsir';

  @override
  String get radioKindLectures => 'Sira y charlas';

  @override
  String get radioKindHadith => 'Hadiz y fiqh';

  @override
  String get radioKindDhikr => 'Dhikr y ruqyah';

  @override
  String get radioKindTranslation => 'Traducciones';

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
  String get homeRamadanLetterChip => '✉️ Carta a Ramadán';

  @override
  String get homeAtYourAgeChip => '🎂 A tu edad';

  @override
  String get homeDuaJarChip => '🫙 Frasco de súplicas';

  @override
  String get homeDailyBlessingsChip => '🌴 Bendiciones diarias';

  @override
  String get khatmaAcceptedTitle => 'Que Allah acepte tu jatma 🎉';

  @override
  String get khatmaStartTitle => 'Comienza tu jatma';

  @override
  String get khatmaStartSub =>
      'Un wird diario adaptado a tu tiempo; seguimos tu progreso.';

  @override
  String get khatmaTodayWirdTitle => 'Wird del Corán de hoy';

  @override
  String khatmaStartsOn(String date) {
    return 'Comienza el $date';
  }

  @override
  String get khatmaTodayDone => 'Wird de hoy completado ✓';

  @override
  String khatmaPagesLeft(String count) {
    return 'Quedan $count páginas';
  }

  @override
  String get khatmaContinueBtn => 'Leer';

  @override
  String marksViewAllCount(String count) {
    return 'Ver todas las marcas ($count)';
  }

  @override
  String get marksEmptyTitle => 'Guarda tus aleyas favoritas';

  @override
  String get marksEmptyDesc =>
      'Toca cualquier aleya al leer para añadir un marcador, resaltado o nota y volver aquí rápido.';

  @override
  String get ayahLabel => 'Aleya';

  @override
  String get unknownLabel => 'Desconocido';

  @override
  String get termsQuestionsPrompt => '¿Tienes dudas sobre estos términos?';

  @override
  String get emailAction => 'Correo';

  @override
  String get sadaqaTitle => 'Caridad continua';

  @override
  String get sadaqaNarratedMuslim => 'Narrado por Muslim';

  @override
  String get sadaqaYourInviteCode => 'Tu código de invitación';

  @override
  String get sadaqaCodeCopied => 'Código copiado';

  @override
  String get sadaqaShareApp => 'Compartir la app';

  @override
  String get sadaqaShareWhatsApp => 'Compartir por WhatsApp';

  @override
  String get sadaqaFirstSharePrompt => 'Haz tu primera recomendación 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'Has compartido $count vez/veces — que Allah lo acepte';
  }

  @override
  String get sadaqaFriendCodePrompt => '¿Tienes el código de un amigo?';

  @override
  String get sadaqaInvalidCode => 'Código no válido (ej. BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'Ese es tu propio código';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'Invitación $code registrada — que Allah le recompense';
  }

  @override
  String get gratitudeTitle => 'Gracias a Allah';

  @override
  String get gratitudePrompt => '¿Qué bendición notaste hoy? 🤍';

  @override
  String get gratitudeHint =>
      'ej. una taza de té en calma, una llamada de mi madre…';

  @override
  String get gratitudeSavedLabel => 'Guardado ✓ — Alhamdulillah';

  @override
  String get gratitudeNightlyTitle => 'Una pregunta cada noche';

  @override
  String get gratitudeNightlySub =>
      'Un aviso tranquilo una hora tras Isha (se omite si ya escribiste hoy)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'Tarjeta de gratitud — $month $year H';
  }

  @override
  String get gratitudeMonthEmpty =>
      'Aún no has escrito bendiciones este mes. Tu primera línea inicia la tarjeta 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count bendiciones este mes — al final del mes tu tarjeta estará lista para compartir.';
  }

  @override
  String get gratitudeShareCard => 'Compartir tarjeta del mes';

  @override
  String get gratitudeHistoryTitle => 'Tus bendiciones';

  @override
  String get gratitudeDeviceOnlyNote =>
      'Todo lo que escribes se guarda solo en tu dispositivo.';

  @override
  String get gratitudeImageError => 'No se pudo crear la imagen';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'Bendiciones de $month $year H';
  }

  @override
  String get gratitudeCardSubtitle => 'Alhamdulillah por Sus bendiciones 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'y $count más…';
  }

  @override
  String get gratitudeCardFooter => 'App Boshra';

  @override
  String get treasureTitle => 'Cofre del tesoro';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ Mi colección ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => '¡Tu cofre del viernes está listo!';

  @override
  String get treasureClosedTitle => 'El cofre está cerrado';

  @override
  String get treasureReadySub =>
      'Una sorpresa dentro: una súplica, un dato o una historia breve';

  @override
  String treasureNextInDays(String days) {
    return 'Próximo cofre en $days día(s)';
  }

  @override
  String get treasureOpenBtn => 'Abrir el cofre';

  @override
  String get treasureLocked => 'Bloqueado';

  @override
  String get treasureKindDua => '🤲 Súplica';

  @override
  String get treasureKindFact => '💡 Dato';

  @override
  String get treasureKindStory => '📖 Historia';

  @override
  String get treasureRarityRare => 'Raro ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'Especial ⭐⭐';

  @override
  String get treasureRarityCommon => 'Común ⭐';

  @override
  String get treasureNewBanner => '🎉 ¡Nuevo tesoro!';

  @override
  String get namesOfAllahTitle => 'Nombres de Allah';

  @override
  String get namesTestYourself => 'Ponte a prueba';

  @override
  String namesMemorizedProgress(String done, String total) {
    return 'Memorizados $done de $total';
  }

  @override
  String get namesFilterMemorized => 'Memorizados';

  @override
  String get namesFilterRemaining => 'Restantes';

  @override
  String get namesMemorizedCheck => 'Memorizado ✓';

  @override
  String get namesMarkMemorized => 'Lo memoricé';

  @override
  String get namesLearnMore => 'Saber más';

  @override
  String namesPracticeScore(String score, String total) {
    return 'Tu puntuación: $score / $total';
  }

  @override
  String get namesPracticeQuestion => '¿Qué Nombre de Allah significa:';

  @override
  String get copiedToClipboard => 'Copiado';

  @override
  String get copy => 'Copiar';

  @override
  String get save => 'Guardar';

  @override
  String get back => 'Volver';

  @override
  String get adhanChooseMuadhin => 'Elegir almuédano';

  @override
  String get adhanMuadhinDesc =>
      'El almuédano seleccionado sonará al llegar la hora de la oración.';

  @override
  String get defaultLabel => 'Predeterminado';

  @override
  String get placeSearchHint => 'Busca una ciudad, barrio o dirección…';

  @override
  String get placeLocateFailed => 'No se pudo ubicar ese lugar, prueba otro';

  @override
  String placeNoResults(String query) {
    return 'Sin resultados para «$query»';
  }

  @override
  String get mapCurrentLocFailed => 'No se pudo obtener tu ubicación actual';

  @override
  String get mapPrayerLocationLabel => 'Ubicación para los horarios de oración';

  @override
  String get mapFindingName => 'Buscando el nombre…';

  @override
  String get mapPointOnMap => 'Punto en el mapa';

  @override
  String get mapConfirmLocation => 'Confirmar esta ubicación';

  @override
  String get locHelpServiceOff =>
      'El servicio de ubicación (GPS) está desactivado';

  @override
  String get locHelpPermissionDenied =>
      'El permiso de ubicación no está concedido';

  @override
  String get locHelpMockLocation => 'El dispositivo usa una ubicación simulada';

  @override
  String get locHelpTzMismatch =>
      'La ubicación no coincide con la zona horaria del dispositivo';

  @override
  String get locHelpInaccurate => 'No se pudo obtener una ubicación precisa';

  @override
  String get locHelpIntro =>
      'Prueba estos pasos en orden (resuelve ~95 % de los casos):';

  @override
  String get locHelpStepCommon =>
      'Asegúrate de que la Ubicación esté activada en ajustes rápidos.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'Ajustes → Ubicación → activa Precisión de ubicación de Google.';

  @override
  String get locHelpStepAppPerm =>
      'Ajustes → Aplicaciones → Boshra → Permisos → Ubicación: Mientras se usa + Ubicación precisa.';

  @override
  String get locHelpStepBattery =>
      'Ajustes → Batería → Boshra → permitir actividad en segundo plano sin restricciones.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'Ajustes → Ubicación → Servicios de ubicación → Mejorar precisión: activa búsqueda Wi-Fi y Bluetooth.';

  @override
  String get locHelpStepPowerSaving =>
      'Desactiva el ahorro de batería temporalmente, pulsa Reintentar y espera ~20 s cerca de una ventana.';

  @override
  String get locHelpStepMockOff =>
      'Si hay una app de ubicación simulada en opciones de desarrollador, desactívala.';

  @override
  String get locHelpStepHuawei =>
      'Activa: Ajustes → Ubicación → Avanzado → Mejorar precisión de ubicación.';

  @override
  String get locHelpOpenAccuracy => 'Abrir ajustes de precisión de ubicación';

  @override
  String get locHelpOpenAppSettings => 'Ajustes de la app (permisos)';

  @override
  String get locHelpChooseCity => 'Elegir ciudad manualmente (100 % fiable)';

  @override
  String get ayahSajdaNote =>
      'Esta aleya es un lugar de postración (sajdat al-tilawah).';

  @override
  String get ayahPlayFromHere => 'Reproducir desde aquí (seguir la recitación)';

  @override
  String get ayahMarkHighlightNote => 'Marcador · resaltado · nota';

  @override
  String get surahInfoFetchFailed =>
      'Lo sentimos, no se pudo obtener información de esta sura.';

  @override
  String get surahInfoServerError =>
      'Ocurrió un error al conectar con el servidor.';

  @override
  String get storageOf3Gb => 'de 3 GB';

  @override
  String get prayerLocUpdatedPrecisely =>
      'Ubicación actualizada con precisión ✓';

  @override
  String get prayerLocManual => 'Elegida manualmente';

  @override
  String get prayerLocDefault => 'Ubicación predeterminada (no precisa)';

  @override
  String get prayerLocNetwork => 'Aproximada (red) — confirma tu ciudad';

  @override
  String get prayerLocCached => 'Última ubicación guardada';

  @override
  String get prayerLocAutoGps => 'Automática (GPS)';

  @override
  String get prayerAlertTypeTitle => 'Tipo de aviso por oración';

  @override
  String get prayerAlertTypeSub =>
      'Adhán completo / aviso corto / silencio — con vista previa';

  @override
  String get openAction => 'Abrir';

  @override
  String get checkNowAction => 'Comprobar ahora';

  @override
  String get willAdhanWorkSub =>
      'Revisa permisos, batería, ubicación y última programación';

  @override
  String get chooseYourCityAction => 'Elige tu ciudad';

  @override
  String get updateMyLocationAction => 'Actualizar mi ubicación';

  @override
  String get showOnMapAction => 'Ver en el mapa';

  @override
  String get changeCityAction => 'Cambiar ciudad';

  @override
  String get wrongLocationAction => '¿Ubicación incorrecta?';

  @override
  String get fridayRemindersTitle => 'Recordatorios del viernes';

  @override
  String get fridayRemindersSub =>
      '5 avisos: bendiciones sobre el Profeta ﷺ y Sura Al-Kahf (noche del jueves → Asr)';

  @override
  String get fridayRemindersTimes =>
      'Jue tras Isha · antes de Fajr · amanecer · tras Dhuhr · tras Asr';

  @override
  String get aboutTitle => 'Acerca de Boshra';

  @override
  String get aboutTagline =>
      'Tu compañero islámico diario • 100 % gratis y sin anuncios';

  @override
  String get aboutMissionTitle => 'Nuestra misión';

  @override
  String get aboutMissionBody =>
      'Boshra fue creado como tu refugio espiritual sereno: combina horarios de oración y Adhán precisos, lectura y reflexión del Corán, seguimiento de hábitos con tu jardín de oraciones y el ave Bushra, junto al concurso de los Sahaba y los 99 Nombres de Allah, todo sin anuncios ni distracciones.';

  @override
  String get aboutCoreFeatures => 'Funciones principales';

  @override
  String get aboutFeatQuranTitle => 'Sagrado Corán y Tafsir';

  @override
  String get aboutFeatQuranSub =>
      'Escritura utmaní, Tafsir sencillo, índice de suras y planes de jatma.';

  @override
  String get aboutFeatAudioTitle => 'Recitaciones y descargas sin conexión';

  @override
  String get aboutFeatAudioSub =>
      'Recitaciones conmovedoras de grandes recitadores con descarga completa sin conexión.';

  @override
  String get aboutFeatPrayerTitle => 'Horarios de oración precisos y Adhán';

  @override
  String get aboutFeatPrayerSub =>
      'Cálculo preciso, 9 voces de almuédanos, banner interactivo y avisos previos.';

  @override
  String get aboutFeatBirdTitle => 'El ave compañera Bushra';

  @override
  String get aboutFeatBirdSub =>
      'Un compañero interactivo que comparte tus oraciones, visita la mezquita y trae hadices.';

  @override
  String get aboutFeatGardenTitle => 'Jardín de oraciones y rachas';

  @override
  String get aboutFeatGardenSub =>
      'Un jardín espiritual con un árbol por oración que florece con tu constancia diaria.';

  @override
  String get aboutFeatQuizTitle => 'Concurso de los Sahaba (365 días)';

  @override
  String get aboutFeatQuizSub =>
      'Una pregunta diaria de la Sira con niveles, puntos y medallas honoríficas.';

  @override
  String get aboutFeatNamesTitle => '99 Nombres de Allah';

  @override
  String get aboutFeatNamesSub =>
      'Explora los significados, explicaciones y reflexiones de los 99 Nombres Divinos.';

  @override
  String get aboutFeatChestTitle => 'Cofre del viernes y tesoros semanales';

  @override
  String get aboutFeatChestSub =>
      'Regalos semanales de los viernes, sunnas proféticas y recordatorios espirituales.';

  @override
  String get aboutFeatTasbihTitle => 'Tasbih inteligente y Azkar';

  @override
  String get aboutFeatTasbihSub =>
      'Azkar de mañana y tarde, Fortaleza del Musulmán y tasbih digital con vibración.';

  @override
  String get aboutFeatQiblaTitle => 'Brújula precisa de la Qibla';

  @override
  String get aboutFeatQiblaSub =>
      'Brújula en tiempo real que señala con precisión hacia la Sagrada Kaaba.';

  @override
  String get aboutFeatRadioTitle => 'Más de 165 radios islámicas en vivo';

  @override
  String get aboutFeatRadioSub =>
      'Transmisión 24/7 de emisoras del Corán, Tafsir y programas islámicos.';

  @override
  String get aboutFeatBattlesTitle => 'Simuladores interactivos de batallas';

  @override
  String get aboutFeatBattlesSub =>
      'Visualización animada y resumen histórico de las grandes batallas del islam.';

  @override
  String get aboutFeatThemeTitle => 'Tema vivo del cielo';

  @override
  String get aboutFeatThemeSub =>
      'Colores dinámicos que se adaptan al amanecer, atardecer y cielo de tu ciudad.';

  @override
  String get aboutConnectSection => 'Conectar y apoyar';

  @override
  String get aboutRateTitle => 'Calificar Boshra en Google Play';

  @override
  String get aboutRateSub =>
      'Tu valoración de 5 estrellas ayuda a que más personas descubran Boshra';

  @override
  String get aboutShareTitle => 'Compartir Boshra con tus seres queridos';

  @override
  String get aboutShareSub =>
      'Comparte la recompensa difundiendo la app entre familiares y amigos';

  @override
  String get aboutShareMessage =>
      'Boshra: tu compañero islámico diario con Corán, Adhán y Azkar — 100 % gratis y sin anuncios:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'Soporte por WhatsApp';

  @override
  String get aboutWhatsappSub =>
      'Sugiere nuevas funciones o envíanos tus comentarios';

  @override
  String get aboutEmailTitle => 'Escribir al desarrollador';

  @override
  String get aboutLicensesTitle => 'Licencias de código abierto';

  @override
  String get aboutLicensesSub =>
      'Bibliotecas de código abierto utilizadas en Boshra';

  @override
  String get aboutLegalese =>
      'Boshra es un waqf gratuito por la causa de Allah • Dedicado a la Umma';

  @override
  String get aboutDevelopedBy => 'Desarrollado por';

  @override
  String get aboutDeveloperName => 'Ing. Mahmoud Ashraf';

  @override
  String get aboutDedicationBadge => 'Sadaqah Jariyah • En memoria amorosa';

  @override
  String get aboutDedicationPerson =>
      'Por favor, reza por la misericordia y el perdón de la difunta:\nBoshra Mohamed';

  @override
  String get aboutDedicationDua =>
      '«Que Allah le conceda Su inmensa misericordia y perdón, ilumine su morada y la admita en el Paraíso más alto (Al-Firdaws) sin rendición de cuentas.»';

  @override
  String get aboutClosingDua =>
      '«Oh Allah, haz que esta obra sea puramente por Tu Noble Rostro y una caridad continua por mí, mis padres y todos los que contribuyeron a difundirla.»';

  @override
  String aboutVersionLine(String build, String version) {
    return 'Versión $version (Compilación $build)';
  }

  @override
  String get aboutFooterLove => 'Hecho con devoción para la Umma 🤍';

  @override
  String get privacyPermsSectionTitle => 'Permisos y por qué son necesarios';

  @override
  String get privacyPermsSectionSub =>
      'Solo pedimos los permisos esenciales para las funciones religiosas:';

  @override
  String get privacyPermLocationTitle => 'Acceso a ubicación (Opcional)';

  @override
  String get privacyPermLocationReason =>
      'Opcional: se usa para calcular horarios de oración, dirección de la Qibla (localmente) y mezquitas cercanas. Puedes denegarlo y elegir tu ciudad manualmente en cualquier momento.';

  @override
  String get privacyPermLocationStatus => 'Opcional • Ciudad manual';

  @override
  String get privacyPermNotifTitle => 'Permiso de notificaciones';

  @override
  String get privacyPermNotifReason =>
      'Para reproducir el Adhán, avisos previos, Azkar diarios y avisos del Correo de Boshra si lo activas.';

  @override
  String get privacyPermNotifStatus => 'Avisos de Adhán';

  @override
  String get privacyPermAlarmTitle => 'Permiso de alarmas exactas';

  @override
  String get privacyPermAlarmReason =>
      'Necesario en Android para lanzar el Adhán en el segundo exacto, incluso en reposo.';

  @override
  String get privacyPermAlarmStatus => 'Hora exacta';

  @override
  String get privacyPermStorageTitle => 'Acceso al almacenamiento';

  @override
  String get privacyPermStorageReason =>
      'Para guardar las recitaciones del Corán descargadas y escucharlas sin conexión.';

  @override
  String get privacyPermStorageStatus => 'Audio sin conexión';

  @override
  String get privacyPermMicTitle => 'Micrófono y búsqueda por voz';

  @override
  String get privacyPermMicReason =>
      'Opcional, solo al tocar búsqueda por voz en el Corán. Tu voz nunca se graba ni se guarda.';

  @override
  String get privacyPermMicStatus => 'Opcional • Solo búsqueda';

  @override
  String get privacyPermBatteryTitle => 'Exclusión del ahorro de batería';

  @override
  String get privacyPermBatteryReason =>
      'Evita que Android retrase o detenga las alarmas del Adhán en segundo plano.';

  @override
  String get privacyPermBatteryStatus => 'Segundo plano';

  @override
  String get privacyGuaranteesTitle => 'Garantías de datos y privacidad';

  @override
  String get privacyGuaranteesSub => 'Principios que nunca comprometemos:';

  @override
  String get privacyGuarLocalTitle => 'Tus datos permanecen en tu dispositivo';

  @override
  String get privacyGuarLocalDesc =>
      'Tus oraciones, jardín, puntos del concurso, jatma y tasbih se guardan solo localmente. La única excepción es el Correo de Boshra opcional.';

  @override
  String get privacyGuarNoAdsTitle =>
      '100 % sin fines comerciales y sin anuncios';

  @override
  String get privacyGuarNoAdsDesc =>
      'Sin redes publicitarias, sin rastreadores comerciales y sin monetización. Un waqf puro por Allah.';

  @override
  String get privacyGuarRadioTitle => 'Emisoras públicas y autorizadas';

  @override
  String get privacyGuarRadioDesc =>
      'Las radios y el audio del Corán provienen de fuentes islámicas públicas y confiables sin anuncios.';

  @override
  String get privacyGuarExternalTitle => 'Servicios externos y GPS frente a IP';

  @override
  String get privacyGuarExternalDesc =>
      'Boshra no almacena tu ubicación en ningún servidor. Las coordenadas se envían solo a AlAdhan, Open-Meteo o Google Maps/OpenStreetMap cuando usas esas funciones. Si rechazas el GPS, puede usarse solo la IP para una ciudad aproximada.';

  @override
  String get privacyZeroServerTitle =>
      'Sin contacto con servidores antes de tu consentimiento';

  @override
  String get privacyZeroServerDesc =>
      'Firebase y los tokens de notificación nunca se inicializan ni envían salvo que aceptes expresamente el Correo de Boshra.';

  @override
  String get privacyManageTitle => 'Gestionar permisos';

  @override
  String get privacyOpenAppPermsTitle => 'Abrir ajustes de permisos de la app';

  @override
  String get privacyOpenAppPermsSub =>
      'Modificar permisos de ubicación, micrófono, almacenamiento y notificaciones';

  @override
  String get privacySystemNotifTitle => 'Ajustes de notificaciones del sistema';

  @override
  String get privacySystemNotifSub =>
      'Configura canales, sonidos de Adhán y avisos en pantalla de bloqueo';

  @override
  String get privacyReadTermsTitle => 'Leer términos y condiciones completos';

  @override
  String get privacyReadTermsSub =>
      'Directrices oficiales de uso y términos del contenido religioso';

  @override
  String get privacyFooterNote =>
      'Valoramos tu privacidad y seguridad como la nuestra. Que Allah acepte nuestras buenas obras.';

  @override
  String get tasbihTitle => 'Tasbih inteligente';

  @override
  String tasbihGoalReached(String goal) {
    return '¡Masha Allah! Meta diaria de $goal alcanzada 🎯';
  }

  @override
  String get tasbihNewBadge => 'Nueva insignia';

  @override
  String get tasbihYourGift => 'Tu regalo';

  @override
  String get tasbihMayAllahAccept => 'Que Allah lo acepte 🤍';

  @override
  String get tasbihSeqComplete =>
      'Serie completada — que Allah la acepte.\nPara llegar a 100: «La ilaha illallah wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ala kulli shay’in qadir»';

  @override
  String get tasbihNextLabel => 'Siguiente';

  @override
  String get tasbihRestartTitle => '¿Reiniciar el contador desde cero?';

  @override
  String get tasbihRestartBody =>
      'Tu total histórico permanece en las estadísticas.';

  @override
  String get tasbihRestartAction => 'Reiniciar';

  @override
  String get tasbihSeqFixedToast =>
      'El tamaño de la ronda es fijo en la serie tras la oración';

  @override
  String get tasbihEyesFreeToast => 'Modo sin mirar — toca en cualquier lugar';

  @override
  String get tasbihEyesFreeTip => 'Modo sin mirar';

  @override
  String get tasbihStatsTip => 'Estadísticas';

  @override
  String get tasbihSugFriday =>
      'Es viernes — envía muchas bendiciones al Profeta ﷺ';

  @override
  String get tasbihSugMorning => 'Mañana: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugEvening => 'Tarde: Subhan Allah wa bihamdih ×100';

  @override
  String get tasbihSugNight => 'Cierra tu día con istighfar';

  @override
  String get tasbihSugTahlil => 'El mejor dhikr: La ilaha illallah';

  @override
  String get tasbihEndSetTip => 'Terminar la serie';

  @override
  String tasbihGoalRaised(String goal) {
    return 'Meta diaria aumentada a $goal 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count rondas completadas';
  }

  @override
  String get tasbihUndoTip => 'Deshacer una cuenta';

  @override
  String tasbihRoundPill(String count) {
    return 'Ronda: $count';
  }

  @override
  String get tasbihOpenCount => 'Conteo libre';

  @override
  String get tasbihResetTip => 'Reiniciar';

  @override
  String get tasbihGestureHint =>
      'Toca en cualquier lugar · o desliza hacia arriba';

  @override
  String get tasbihExitTip => 'Salir';

  @override
  String get tasbihTodayWord => 'hoy';

  @override
  String get tasbihMyOwnDhikr => 'Mi propio dhikr';

  @override
  String get tasbihTypeDhikrHint => 'Escribe tu dhikr o súplica';

  @override
  String get addAction => 'Añadir';

  @override
  String get tasbihCustomCountTitle => 'Número personalizado';

  @override
  String get tasbihCustomCountHint => 'ej. 700';

  @override
  String get doneAction => 'Listo';

  @override
  String get tasbihChooseDhikr => 'Elige tu dhikr';

  @override
  String get tasbihAfterPrayerSet => 'Serie tras la oración';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'Hoy $today · Total $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => '¿Eliminar este dhikr?';

  @override
  String get tasbihRoundSizeTitle => 'Tamaño de la ronda';

  @override
  String get tasbihOpenInfinity => 'Libre ∞';

  @override
  String get tasbihCustomLabel => 'Personalizado';

  @override
  String get tasbihSettingsTitle => 'Ajustes del tasbih';

  @override
  String get tasbihHapticsLabel => 'Vibración en cada cuenta';

  @override
  String get tasbihHapticOff => 'Desactivado';

  @override
  String get tasbihHapticSoft => 'Suave';

  @override
  String get tasbihHapticStrong => 'Fuerte';

  @override
  String get tasbihClickSound => 'Sonido de clic suave';

  @override
  String get tasbihDailyGoalLabel => 'Meta diaria';

  @override
  String get tasbihBeadMaterialLabel =>
      'Material de las cuentas — se desbloquea con logros';

  @override
  String get tasbihNewTag => 'Nuevo';

  @override
  String get tasbihBadgeEarned => '¡Felicidades — insignia obtenida ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'Regalos de esta insignia';

  @override
  String get tasbihUseItAction => 'Usar';

  @override
  String get tasbihStatsTitle => 'Estadísticas del tasbih';

  @override
  String get tasbihLast7Days => 'Últimos 7 días';

  @override
  String get tasbihLast12Weeks => 'Últimas 12 semanas';

  @override
  String get tasbihByDhikr => 'Por dhikr';

  @override
  String get tasbihYourBadges => 'Tus insignias';

  @override
  String get tasbihAllTimeTitle => 'Tu tasbih total';

  @override
  String get tasbihTitlePrefix => 'Título';

  @override
  String get tasbihAllMilestonesPassed =>
      'Superaste todas las metas — que Allah te bendiga 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return 'Faltan $left para llegar a $target';
  }

  @override
  String get tasbihThisWeek => 'Esta semana';

  @override
  String get tasbihDayStreak => 'Racha diaria';

  @override
  String get tasbihBestStreak => 'Mejor racha';

  @override
  String get tasbihRoundsLabel => 'Rondas';

  @override
  String get tasbihBestDay => 'Mejor día';

  @override
  String get tasbihGoalsReached => 'Metas logradas';

  @override
  String get tasbihSalawatLabel => 'Salawat';

  @override
  String get tasbihBadgesLabel => 'Insignias';

  @override
  String get tasbihLessLabel => 'Menos';

  @override
  String get tasbihMoreLabel => 'Más';

  @override
  String get tasbihEmptyStats =>
      'Haz tu primer tasbih y cada dhikr aparecerá aquí 🌱';

  @override
  String get tasbihOtherAdhkar => 'Otros adhkar';

  @override
  String get tasbihNextReward => 'Tu próxima recompensa';

  @override
  String get tasbihLeftWord => 'Faltan';

  @override
  String get tasbihShareCardTitle => 'Mi tasbih en Boshra';

  @override
  String get tasbihShareTodaySub => 'tasbih hoy';

  @override
  String get deleteAction => 'Eliminar';

  @override
  String get settingsLabel => 'Ajustes';

  @override
  String get todayLabel => 'Hoy';

  @override
  String get shareAchievementTip => 'Compartir';

  @override
  String get loadingEllipsis => 'Cargando…';

  @override
  String get stopAction => 'Detener';

  @override
  String get readerFollowAlongTip => 'Seguir la recitación';

  @override
  String get readerRepeatTip => 'Repetir';

  @override
  String get readerRepeatEachAyah => 'Repetir cada aleya';

  @override
  String get readerRepeatEachSub => 'Ideal para memorizar y repasar.';

  @override
  String get readerRepeatOff => 'No';

  @override
  String get readerRepeatEndless => 'Continuo ∞';

  @override
  String get readerLoopSurah => 'Repetir la sura';

  @override
  String get readerAutoNextSurah => 'Pasar automáticamente a la siguiente sura';

  @override
  String get readerSleepChip => 'Dormir';

  @override
  String get readerEndOfSurah => 'Fin de la sura';

  @override
  String get readerAtEndOfSurah => 'Al terminar la sura';

  @override
  String get readerBgLabel => 'Fondo';

  @override
  String get readerThemeAuto => 'Auto';

  @override
  String get readerThemePaper => 'Papel cálido';

  @override
  String get readerThemeWarmNight => 'Noche cálida';

  @override
  String get readerThemeBlack => 'Negro';

  @override
  String get readerThemeSky => 'Seguir el cielo';

  @override
  String get readerThemeSkyHint =>
      'Cambia a un fondo nocturno cálido desde el Magrib hasta el Fajr según tu ubicación.';

  @override
  String get readerFontLabel => 'Fuente';

  @override
  String get readerFontSizeLabel => 'Tamaño de fuente';

  @override
  String get readerLineSpacingLabel => 'Interlineado';

  @override
  String get readerTajweedTitle => 'Colores de Tajweed';

  @override
  String get readerTajweedSub =>
      'Los colores provienen de un texto verificado de Tajweed.';

  @override
  String get readerTajweedMissingTitle => 'Datos de Tajweed no instalados';

  @override
  String get readerTajweedMissingBody =>
      'Los datos de colores de Tajweed aún no están incluidos para preservar la exactitud.';

  @override
  String get readerAutoScrollTitle => 'Desplazamiento automático';

  @override
  String get readerFocusModeTitle => 'Modo concentración';

  @override
  String get readerFocusModeSub =>
      'Oculta las barras superior e inferior. Toca el icono del ojo para volver.';

  @override
  String get okAction => 'Aceptar';

  @override
  String get marksScreenTitle => 'Mis marcadores';

  @override
  String get marksNewCollection => 'Nueva colección';

  @override
  String get marksCollectionNameHint => 'Nombre';

  @override
  String get marksCollectionLabel => 'Colección';

  @override
  String get marksHighlightColorLabel => 'Color de resaltado';

  @override
  String get marksNoteOptionalLabel => 'Nota (opcional)';

  @override
  String get marksDeleteCollectionTitle => '¿Eliminar colección?';

  @override
  String get marksDeleteCollectionBody =>
      'Sus marcadores pasarán a «Marcadores».';

  @override
  String get marksEmptyScreenHint =>
      'Aún no hay marcadores.\nToca cualquier aleya al leer y elige «Marcador · resaltado · nota».';

  @override
  String get editAction => 'Editar';

  @override
  String get marksListenAndFollow => 'Escuchar y seguir';

  @override
  String get moodAyahTitle => 'Aleya para tu ánimo';

  @override
  String get moodHowDoYouFeel => '¿Cómo te sientes ahora?';

  @override
  String get moodChooseSub => 'Elige y te mostraremos aleyas para tu momento.';

  @override
  String get moodWriteGratitude => 'Escribe tu gratitud de hoy';

  @override
  String get moodShuffle => 'Mezclar';

  @override
  String get moodAudioError => 'No se pudo reproducir el audio';

  @override
  String get readingStatsTitle => 'Mis estadísticas';

  @override
  String get readingStatsTodayTime => 'Hoy';

  @override
  String get readingStatsAyahsRead => 'Aleyas leídas/oídas';

  @override
  String get readingStatsCalendar => 'Calendario de lectura';

  @override
  String readingStatsYourYear(String year) {
    return 'Tu $year con el Corán';
  }

  @override
  String get readingStatsShareSummary => 'Compartir tu resumen';

  @override
  String get readingStatsShareFailed => 'No se pudo compartir';

  @override
  String readingStatsMyYear(String year) {
    return 'Mi $year con el Corán';
  }

  @override
  String get readingStatsWithQuran => 'con el Corán';

  @override
  String get readingStatsAyahsWord => 'aleyas';

  @override
  String get readingStatsActiveDays => 'días activos';

  @override
  String get readingStatsMostVisited => 'Sura más leída';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'Jatmas completadas: $count';
  }

  @override
  String get khatmaPlanTitle => 'Plan de jatma';

  @override
  String get khatmaSetupHeadline => 'Empieza una jatma a tu medida';

  @override
  String get khatmaSetupSub =>
      'Distribuimos las 604 páginas del Corán y seguimos tu avance mientras lees.';

  @override
  String get khatmaPreset30Days => 'Jatma en 30 días';

  @override
  String get khatmaPresetRamadan => 'Jatma de Ramadán';

  @override
  String get khatmaPreset3Months => 'Jatma en 3 meses';

  @override
  String get khatmaPresetCustom => 'Duración personalizada';

  @override
  String khatmaDaysCount(String days) {
    return '$days días';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'Tu wird diario ≈ $pages páginas';
  }

  @override
  String get khatmaStartDate => 'Fecha de inicio';

  @override
  String get khatmaStartFromLast => 'Empezar donde lo dejé';

  @override
  String get khatmaStartFromLastSub =>
      'De lo contrario empezamos desde el principio.';

  @override
  String get khatmaRemindAfterFajr => 'Recordarme tras el Fajr';

  @override
  String get khatmaAfterFajrBy => 'Después del Fajr:';

  @override
  String get khatmaStartBtn => 'Iniciar jatma';

  @override
  String khatmaAheadBy(String pages) {
    return 'Adelantado por $pages páginas';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'Atrasado por $pages páginas';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'Día $day de $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target páginas';
  }

  @override
  String get khatmaTodayWirdShort => 'Wird de hoy';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'Te faltan $behind páginas. Lee $remaining hoy para ponerte al día o repártelas ($perDay páginas al día).';
  }

  @override
  String get khatmaRespawnPlan => 'Redistribuir el plan';

  @override
  String get khatmaOverdueNotice =>
      'El plazo terminó con páginas pendientes. ¿Seguir con un plan de 7 días?';

  @override
  String get yesAction => 'Sí';

  @override
  String get khatmasWord => 'Jatmas';

  @override
  String get khatmaLast10NightsTitle =>
      'Recordatorio de las últimas 10 noches de Ramadán';

  @override
  String get khatmaLast10NightsSub =>
      'Aviso cada noche tras Isha destacando las noches impares.';

  @override
  String get khatmaFinishedBtn => 'La terminé';

  @override
  String get khatmaDeletePlan => 'Eliminar plan';

  @override
  String get khatmaDeletePlanBody => 'Se eliminará tu progreso en este plan.';

  @override
  String get khatmaDuaText =>
      'Oh Allah, ten misericordia de mí por el Corán y hazlo para mí guía, luz y misericordia.';

  @override
  String get khatmaStartNewBtn => 'Iniciar una nueva jatma';

  @override
  String get quranSajdaToast =>
      '۩ Lugar de postración — se recomienda postrarse al escucharla.';

  @override
  String get quranCloseSurahTip => 'Cerrar sura';

  @override
  String get quranSearchTip => 'Buscar en el Corán';

  @override
  String get quranSurahsListTip => 'Lista de suras';

  @override
  String get quranShowBarsTip => 'Mostrar barras';

  @override
  String get quranSearchBarPlaceholder =>
      'Busca por palabra, aleya, tema o voz…';

  @override
  String get quranCardKhatmaSub => 'Un wird diario para ti';

  @override
  String get quranCardMarksSub => 'Marcadores, resaltados y notas';

  @override
  String get quranCardMoodSub => 'Aleyas para cómo te sientes';

  @override
  String get quranCardStatsSub => 'Tu año con el Corán';

  @override
  String get recitationBgEnabled =>
      'Reproducción en segundo plano activada; puedes bloquear la pantalla';

  @override
  String get recitationCurrentAyah => 'Aleya actual';

  @override
  String get recitationSelectReciter => 'Seleccionar recitador';

  @override
  String get searchRecitationFailed => 'No se pudo reproducir la recitación';

  @override
  String get searchPickSecondCompare =>
      'Elige una segunda aleya y pulsa «Comparar»';

  @override
  String get searchFilterResults => 'Filtrar resultados';

  @override
  String get searchSurahLabel => 'Sura';

  @override
  String get searchAllSurahs => 'Todas las suras';

  @override
  String get searchJuzLabel => 'Yuz';

  @override
  String get searchAllJuz => 'Todos los yuz';

  @override
  String get searchMakki => 'Mequí';

  @override
  String get searchMadani => 'Mediní';

  @override
  String get clearAction => 'Limpiar';

  @override
  String get applyAction => 'Aplicar';

  @override
  String get searchBoxHint => 'Buscar: palabra, aleya, sura, tema…';

  @override
  String get searchVoiceTip => 'Búsqueda por voz';

  @override
  String get searchFilterTip => 'Filtrar';

  @override
  String get searchPreparingIndex => 'Preparando el índice del Corán…';

  @override
  String get searchModeAnywhere => 'En cualquier lugar';

  @override
  String get searchModeStartsWith => 'Empieza con';

  @override
  String get searchModeEndsWith => 'Termina con';

  @override
  String get searchScopeWholeQuran => 'Todo el Corán';

  @override
  String get searchScopeSharedByMe => 'Compartidas por mí';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'Comparando con $surah $ayah — elige otra aleya';
  }

  @override
  String get searchNoMarksYet => 'Sin marcadores aún';

  @override
  String get searchNoSharedYet => 'Aún no has compartido ninguna aleya';

  @override
  String get searchScopeEmptySub =>
      'Aparecerán aquí y podrás buscar dentro de ellas.';

  @override
  String searchVoiceClosest(String query) {
    return 'Aleyas más cercanas a lo que dijiste: «$query»';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return '¿Quisiste decir: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'Para cuando sientes: $mood';
  }

  @override
  String get searchDirectResult => 'Resultado directo';

  @override
  String get searchFromMarksNotes => 'De tus marcadores y notas';

  @override
  String searchPartialResults(String count) {
    return 'Ninguna aleya tiene todas las palabras — $count más cercanas';
  }

  @override
  String searchResultsCount(String count) {
    return '$count resultados';
  }

  @override
  String get searchNoResultsSub =>
      'Prueba una palabra más corta, sin diacríticos, o cambia los filtros.';

  @override
  String searchShowMore(String count) {
    return 'Mostrar más ($count)';
  }

  @override
  String get searchSurahWordsTip => 'Palabras de la sura';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count aleyas seleccionadas';
  }

  @override
  String get searchRecentTitle => 'Búsquedas recientes';

  @override
  String get searchTryTyping => 'Prueba escribir…';

  @override
  String get searchByMoodTitle => 'Según cómo te sientas';

  @override
  String get searchTopicsTitle => 'Temas';

  @override
  String get searchVoiceTileTitle => '¿Recuerdas parte de una aleya? Recítala';

  @override
  String get searchVoiceTileSub => 'Te sugerimos las aleyas más cercanas';

  @override
  String get micConsentTitle => 'Búsqueda por voz en el Corán';

  @override
  String get micConsentSub =>
      'Recita parte de una aleya que recuerdes y encuéntrala al instante';

  @override
  String get micPillNoRecord => 'Sin grabación';

  @override
  String get micPillInstant => 'Instantáneo';

  @override
  String get micPillOptional => '100 % opcional';

  @override
  String get micRow1Title => 'Voz a texto solo para buscar';

  @override
  String get micRow1Sub =>
      'El micrófono se activa solo cuando tocas la búsqueda por voz.';

  @override
  String get micRow2Title => 'Tu privacidad está protegida';

  @override
  String get micRow2Sub =>
      'Tu voz nunca se graba, guarda ni envía a los servidores de Boshra.';

  @override
  String get micRow3Title => 'Siempre bajo tu control';

  @override
  String get micRow3Sub =>
      'Puedes revocar el permiso del micrófono en cualquier momento desde los ajustes.';

  @override
  String get micPermDeniedBanner =>
      'El acceso al micrófono fue denegado. Actívalo en los ajustes de la app.';

  @override
  String get micDeniedOnceNote =>
      'No se concedió el permiso. Puedes intentarlo de nuevo o buscar escribiendo.';

  @override
  String get micAllowBtn => 'Permitir búsqueda por voz';

  @override
  String get micOpenSettingsBtn => 'Abrir ajustes de la app';

  @override
  String get notNowAction => 'Ahora no';

  @override
  String get voiceUnavailableErr =>
      'El reconocimiento de voz no está disponible o se denegó el micrófono.';

  @override
  String get voiceRecitePrompt => 'Recita la aleya que recuerdas';

  @override
  String get voiceListening => 'Escuchando…';

  @override
  String get searchContextTip => 'Contexto';

  @override
  String get searchSimilarAyahsTip => 'Aleyas similares';

  @override
  String get searchCompareAction => 'Comparar';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'Aparece $occurrences veces en $ayahs aleyas de $surahs suras';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'Mequí: $makki · Mediní: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count suras más';
  }

  @override
  String get searchCompareTwoTitle => 'Comparar dos aleyas';

  @override
  String get searchCompareDiffHint =>
      'Las palabras diferentes están resaltadas en rojo';

  @override
  String get searchSimilarSheetTitle => 'Aleyas similares a esta';

  @override
  String get searchNoSimilarFound =>
      'No se encontraron coincidencias cercanas.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'Palabras más repetidas en $surah';
  }

  @override
  String get searchTopWordsSub =>
      'Formas derivadas agrupadas · toca una palabra para buscarla en la sura';

  @override
  String get hifzSystemBtn => 'Sistema de memorización';

  @override
  String get hifzSettingsTitle => 'Ajustes de memorización';

  @override
  String get hifzDailyTargets => 'Objetivos diarios';

  @override
  String get hifzTimeLabel => 'Tiempo';

  @override
  String hifzDailyNewLabel(String count) {
    return 'Nueva memorización (sin meta): $count aleyas/día';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'Porciones por sesión de repaso: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'Mayor intervalo entre repasos: $days días';
  }

  @override
  String get hifzWhileLearning => 'Durante el aprendizaje';

  @override
  String hifzRepeatListen(String count) {
    return 'Repeticiones por aleya: $count';
  }

  @override
  String get hifzHintInReviews => 'Pista en los repasos';

  @override
  String get hifzHintInReviewsSub =>
      'Muestra las primeras palabras antes de recitar.';

  @override
  String get hifzRemindersSection => 'Recordatorios y ánimo';

  @override
  String get hifzDailyNewReminder => 'Recordatorio diario de nueva porción';

  @override
  String get hifzReviewReminder => 'Recordatorio de repaso';

  @override
  String get hifzStreakProtection =>
      'Protección de racha (si no has practicado)';

  @override
  String get hifzComebackTitle => 'Mensajes «Te extrañamos» tras una pausa';

  @override
  String get hifzComebackSub =>
      'Un aviso amable tras 2, 4, 7 y 14 días sin repasar.';

  @override
  String get hifzReminderFootnote =>
      'Cada aviso incluye un hadiz o aleya motivadora y se cancela si ya lo cumpliste.';

  @override
  String get hifzStatsTitle => 'Estadísticas y logros';

  @override
  String get hifzAyahsMemorised => 'Aleyas memorizadas';

  @override
  String get hifzStrengthLabel => 'Fuerza';

  @override
  String get hifzReviewsDone => 'Repasos hechos';

  @override
  String get hifzNewThisWeek => 'Nuevas esta semana';

  @override
  String get hifzTotalTime => 'Tiempo total';

  @override
  String get hifzExamAverage => 'Promedio de exámenes';

  @override
  String get hifzLast30Days => 'Últimos 30 días';

  @override
  String get hifzLegendNew => 'Nuevo';

  @override
  String get hifzLegendReview => 'Repaso';

  @override
  String get hifzExamsSection => 'Exámenes';

  @override
  String get hifzExamOral => 'Oral';

  @override
  String get hifzExamQuiz => 'Cuestionario';

  @override
  String get hifzAchievementsSection => 'Logros';

  @override
  String get hifzSearchSurahHint => 'Buscar una sura…';

  @override
  String get hifzNewAchievementTitle => '¡Nuevo logro!';

  @override
  String get alhamdulillahAction => 'Alhamdulillah';

  @override
  String get hifzToReviewLabel => 'por repasar';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'Hoy: $newAyahs nuevas · $reviews repasos';
  }

  @override
  String get hifzBeginJourney => 'Comienza tu camino con tu primer tramo 🌱';

  @override
  String get hifzReviewNowPrompt => 'Repasa ahora antes de que se olvide';

  @override
  String get hifzReviewsDoneMsg => 'Repasos completados — barakallahu feek 🌟';

  @override
  String get hifzStartReview => 'Iniciar repaso';

  @override
  String get hifzLearnNewBtn => 'Aprender nuevo';

  @override
  String get hifzYourGoalSection => 'Tu meta';

  @override
  String get hifzSetGoalTitle => 'Fija una meta de memorización';

  @override
  String get hifzSetGoalSub =>
      'Elige qué y para cuándo; calculamos tu cuota diaria y te lo recordamos.';

  @override
  String get hifzToolsSection => 'Herramientas';

  @override
  String get hifzQuizTitle => 'Cuestionario';

  @override
  String get hifzQuizSub => 'Ponte a prueba';

  @override
  String get hifzOralSub => 'Para maestro o padre';

  @override
  String get hifzMyMapTitle => 'Mi memorización';

  @override
  String get hifzMyMapSub => 'Suras y juz';

  @override
  String get hifzLast14Days => 'Últimos 14 días';

  @override
  String get hifzWeakestPortions => 'Tus tramos más débiles';

  @override
  String get hifzReviewThem => 'Repasarlas';

  @override
  String get hifzGoalComplete => 'Meta cumplida — alhamdulillah 🎉';

  @override
  String get hifzGoalOverdue => 'Plazo vencido — ajusta o amplía la meta';

  @override
  String hifzGoalAhead(String amount) {
    return 'En camino — adelantado por $amount';
  }

  @override
  String hifzGoalBehind(String amount) {
    return 'Atrasado por $amount — acelera un poco el ritmo';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return '$days días de estudio restantes';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'a tu ritmo $date';
  }

  @override
  String get hifzRestDayToday => 'Hoy es día de descanso 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'Hoy: $perDay · hechas $done';
  }

  @override
  String get hifzEditGoal => 'Editar meta';

  @override
  String get hifzGoalScreenTitle => 'Meta de memorización';

  @override
  String get hifzWhatToMemorise => '¿Qué quieres memorizar?';

  @override
  String get hifzRangeAmma => 'Juz Amma';

  @override
  String get hifzRangeJuz2930 => 'Juz 29 y 30';

  @override
  String get hifzRangeWholeQuran => 'Todo el Corán';

  @override
  String get hifzRangeJuzRange => 'Rango de juz';

  @override
  String get hifzRangeSurahRange => 'Rango de suras';

  @override
  String get hifzFromJuz => 'Desde juz';

  @override
  String get hifzToJuz => 'Hasta juz';

  @override
  String get hifzStartFromEnd => 'Empezar desde el final del rango';

  @override
  String get hifzStartFromEndSub =>
      'Camino habitual para principiantes: de An-Nas a An-Naba (suras cortas primero).';

  @override
  String get hifzTimeframeSection => 'Tu plazo';

  @override
  String get hifzPickDateMode => 'Elijo una fecha';

  @override
  String get hifzPickPaceMode => 'Elijo mi ritmo diario';

  @override
  String get hifzFinishByLabel => 'Quiero terminar para';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'Mi ritmo: $amount al día';
  }

  @override
  String get hifzRestDaysLabel => 'Días de descanso (sin memorización nueva)';

  @override
  String get hifzDaySat => 'Sáb';

  @override
  String get hifzDaySun => 'Dom';

  @override
  String get hifzDayMon => 'Lun';

  @override
  String get hifzDayTue => 'Mar';

  @override
  String get hifzDayWed => 'Mié';

  @override
  String get hifzDayThu => 'Jue';

  @override
  String get hifzDayFri => 'Vie';

  @override
  String get hifzYourPlanSection => 'Tu plan';

  @override
  String get hifzAlreadyMemorisedRange =>
      'Ya memorizaste todo este rango 🎉 Elige otro.';

  @override
  String get hifzPlanTotalLabel => 'Total';

  @override
  String get hifzPlanDoneLabel => 'hecho';

  @override
  String get hifzPlanRemainingLabel => 'Restante';

  @override
  String get hifzPlanNewEachDay => 'Nuevo cada día';

  @override
  String get hifzPageUnit => 'página';

  @override
  String get hifzPlanFinishLabel => 'Fin';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days días de estudio';
  }

  @override
  String get hifzDailyTimeLabel => 'Tiempo diario';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes min (estimado)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ Es un ritmo alto — recomendamos menos de 12 aleyas al día. Considera un plazo más largo.';

  @override
  String get hifzSetGoalBtn => 'Establecer meta';

  @override
  String get hifzUpdateGoalBtn => 'Actualizar meta';

  @override
  String get hifzGoalSavedSnack =>
      'Meta guardada — te la recordaremos cada día 💚';

  @override
  String get hifzRemoveGoalBtn => 'Eliminar meta';

  @override
  String get hifzAlsoSection => 'También';

  @override
  String get hifzCurrentGoalLabel => 'Tu meta actual';

  @override
  String get hifzCompleteTag => 'Completo 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return 'Adelantado por $amount';
  }

  @override
  String hifzBehindByShort(String amount) {
    return 'Atrasado por $amount';
  }

  @override
  String get hifzAddWhatIKnow => 'Añadir lo que sé';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz juz completos  ·  $surahs suras completas';
  }

  @override
  String get hifzJuzPlural => 'Juz';

  @override
  String get hifzSurahsPlural => 'Suras';

  @override
  String get hifzTapSurahHint => 'Toca una sura';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total aleyas memorizadas';
  }

  @override
  String get hifzNothingInSurahYet =>
      'Aún no hay nada memorizado en esta sura.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'Aleyas $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'próximo';

  @override
  String get hifzNowLabel => 'ahora';

  @override
  String get hifzReviewAction => 'Repasar';

  @override
  String get hifzRemovePortionTitle => '¿Quitar de memorizados?';

  @override
  String get hifzRemovePortionBody =>
      'Este tramo saldrá del sistema de repaso.';

  @override
  String get hifzImportTitle => 'Añade lo que ya sabes';

  @override
  String get hifzImportSub =>
      'Lo dividimos en tramos y repartimos los primeros repasos en los próximos días para que no se acumulen.';

  @override
  String hifzJuzNum(String num) {
    return 'Juz $num';
  }

  @override
  String get hifzFromPrefix => 'De';

  @override
  String get hifzToPrefix => 'A';

  @override
  String get hifzHowWellKnow => '¿Qué tan bien la sabes?';

  @override
  String get hifzLevelWeak => 'Débil';

  @override
  String get hifzLevelMedium => 'Medio';

  @override
  String get hifzLevelStrong => 'Fuerte';

  @override
  String get hifzAlreadyAddedRange => 'Este rango ya estaba añadido.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count tramos añadidos a tus repasos 💚';
  }

  @override
  String get hifzReviewTitle => 'Repaso';

  @override
  String get hifzAudioPlayError => 'No se pudo reproducir el audio';

  @override
  String get hifzAudioConnError =>
      'No se pudo reproducir el audio — revisa tu conexión';

  @override
  String get hifzNothingToReview => 'Nada que repasar hoy 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'Tu memorización está segura. Aprende algo nuevo o haz un examen.';

  @override
  String get hifzPracticeAgain => 'Practicar de nuevo';

  @override
  String get hifzReciteThenShow =>
      'Recita todo el tramo de memoria y luego toca «Mostrar»';

  @override
  String get hifzHintLabel => 'Pista';

  @override
  String get hifzShowBtn => 'Mostrar';

  @override
  String get hifzRepeatedNext => 'Repetido — siguiente';

  @override
  String get hifzHowWellRecalled => '¿Qué tan bien lo recordaste?';

  @override
  String get hifzGradeForgot => 'Olvidé';

  @override
  String get hifzGradeHard => 'Difícil';

  @override
  String get hifzGradeGood => 'Bien';

  @override
  String get hifzGradeEasy => 'Fácil';

  @override
  String get hifzSolidLabel => 'Sólidas';

  @override
  String get hifzSessionTime => 'Tiempo';

  @override
  String hifzLeftKeepGoing(String count) {
    return 'Quedan $count — sigue adelante';
  }

  @override
  String get hifzLearnTitle => 'Aprender nuevo';

  @override
  String get hifzLearnIntro =>
      'Te guiamos paso a paso: escucha, lee y recita con cada vez menos pistas.';

  @override
  String get hifzSuggestedToday => 'Sugerido para hoy';

  @override
  String get hifzGoalShortLabel => 'meta';

  @override
  String get hifzDayUnit => 'día';

  @override
  String get hifzFromAyah => 'Desde aleya';

  @override
  String get hifzToAyah => 'Hasta aleya';

  @override
  String get hifzLongPortionWarn =>
      'Es largo — hasta 15 aleyas es más fácil de dominar.';

  @override
  String get hifzOverlapWarn =>
      'Parte de este rango ya está memorizada. Elige otro rango.';

  @override
  String get hifzStartMemorising => 'Empezar a memorizar';

  @override
  String get hifzStep1Listen => '1) Escucha';

  @override
  String hifzStep1Hint(String times) {
    return 'Escucha atentamente siguiendo el texto. Se repetirá $times veces.';
  }

  @override
  String get hifzStep2Read => '2) Lee en voz alta';

  @override
  String get hifzStep2Hint =>
      'Lee la aleya en voz alta 3 veces y toca «La leí» cada vez.';

  @override
  String hifzStep3Recall(String level) {
    return '3) Recitación — nivel $level de 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'Totalmente oculta. Recítala de memoria y comprueba.';

  @override
  String get hifzStep3PartialHidden =>
      'Algunas palabras están ocultas. Completa la aleya de memoria y comprueba.';

  @override
  String get hifzStep4Chain => '4) Enlaza las aleyas';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'Recita de la aleya $from a la $to de corrido de memoria y comprueba.';
  }

  @override
  String get hifzKnowItTestMe => 'La sé — ponme a prueba';

  @override
  String get hifzPlayBtn => 'Reproducir';

  @override
  String get hifzIListenedNext => 'La escuché — siguiente';

  @override
  String get hifzSkipAudio => 'Omitir audio';

  @override
  String hifzIReadItCount(String count) {
    return 'La leí ($count/3)';
  }

  @override
  String get hifzGreatNext => 'Genial — siguiente';

  @override
  String get hifzCheckBtn => 'Comprobar';

  @override
  String get hifzTryAgainBtn => 'Reintentar';

  @override
  String get hifzGotItBtn => 'Lo logré';

  @override
  String get hifzOverlapSaveErr =>
      'No se pudo guardar: se superpone con algo ya memorizado.';

  @override
  String get hifzMemorisedDoneTitle => '¡Masha’Allah! Lo memorizaste';

  @override
  String get hifzSrsReminderInfo =>
      'Te recordaremos repasarlo mañana, luego en 3 días, en una semana… hasta que quede firme, in sha Allah.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'Hoy: $todayNew · avance de meta $pct';
  }

  @override
  String get hifzLearnNextPortion => 'Aprender el siguiente tramo';

  @override
  String get hifzExamTitle => 'Examen';

  @override
  String get hifzScopeMine => 'Mi memorización';

  @override
  String get hifzScopeWeakest => 'Lo más débil';

  @override
  String get hifzExamTooLittle =>
      'Muy poco material. Memoriza más o elige una sura/juz.';

  @override
  String get hifzExamPrepError =>
      'No se pudieron preparar preguntas para este rango.';

  @override
  String get hifzExamTestHeading => 'Pon a prueba tu memorización';

  @override
  String get hifzOralExaminerTab => 'Oral (examinador)';

  @override
  String get hifzOralDesc =>
      'Para maestro o padre: el estudiante recita y el examinador puntúa sobre 100.';

  @override
  String get hifzQuizDesc =>
      'Preguntas variadas con opciones deliberadamente parecidas para revelar la memorización real.';

  @override
  String get hifzScopeSection => 'Alcance';

  @override
  String get hifzNumPrompts => 'Número de tramos';

  @override
  String get hifzNumQuestions => 'Número de preguntas';

  @override
  String get hifzOralAyahsPrompt => 'Aleyas a recitar tras cada pista';

  @override
  String get hifzQuestionTypes => 'Tipos de preguntas';

  @override
  String get hifzTimedLabel => 'Con tiempo (30 s por pregunta)';

  @override
  String get hifzStartExamBtn => 'Iniciar examen';

  @override
  String get hifzRecentExams => 'Exámenes recientes';

  @override
  String get hifzPlayAgain => 'Escuchar de nuevo';

  @override
  String get hifzCorrectFeedback => '¡Correcto! ✓';

  @override
  String get hifzTimeUpFeedback => 'Se acabó el tiempo ⏱';

  @override
  String get hifzRightAnswerLabel => 'La respuesta correcta:';

  @override
  String get hifzSeeResultBtn => 'Ver resultado';

  @override
  String get hifzNextBtn => 'Siguiente';

  @override
  String get hifzReadToStudent => 'Lee esta aleya al estudiante:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'Pide al estudiante que continúe de la aleya $from a la $to de memoria.';
  }

  @override
  String get hifzShowAnswerExaminer => 'Mostrar respuesta al examinador';

  @override
  String get hifzScoreStudent => 'Califica la recitación del estudiante:';

  @override
  String get hifzOralFlawless => 'Impecable';

  @override
  String get hifzOralHesitant => 'Dudoso';

  @override
  String get hifzOralMistakes => 'Errores';

  @override
  String get hifzOralFailed => 'No supo';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score de $total puntos';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score correctas de $total';
  }

  @override
  String get hifzResultExcellent => 'Masha’Allah, una memorización sólida 🌟';

  @override
  String get hifzResultGood =>
      'Bien — repasa los puntos débiles para fijarlos.';

  @override
  String get hifzResultNeedsWork =>
      'No pasa nada — este examen muestra qué reforzar. Volverá pronto.';

  @override
  String get hifzYourAverage => 'Tu promedio';

  @override
  String hifzYourMistakesCount(String count) {
    return 'Tus errores ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'Los tramos fallados se añadieron automáticamente al repaso de hoy.';

  @override
  String get hifzSpotsToRevise => 'Puntos por repasar';

  @override
  String get hifzNewExamBtn => 'Nuevo examen';

  @override
  String hifzReviewNowCount(String count) {
    return 'Repasar ahora ($count)';
  }

  @override
  String get sahabaTitle => 'Adivina el Compañero';

  @override
  String get sahabaDiffEasy => 'Fácil';

  @override
  String get sahabaDiffMedium => 'Medio';

  @override
  String get sahabaDiffHard => 'Difícil';

  @override
  String sahabaTodayDate(String date) {
    return 'Hoy • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'Ayer • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return 'Hace 2 días • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return 'Hace $days días • $date';
  }

  @override
  String get sahabaGreetMorning => 'Buenos días';

  @override
  String get sahabaGreetAfternoon => 'Buenas tardes';

  @override
  String get sahabaGreetEvening => 'Buenas noches';

  @override
  String get sahabaJourneyBeginsTitle => 'Tu camino empieza ahora';

  @override
  String get sahabaJourneyBeginsBody =>
      'Responde la pregunta de hoy para ganar tu primera medalla.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'Tu racha de $days días te espera';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'Responde antes de medianoche para mantenerla y ganar +5 puntos extra.';

  @override
  String get sahabaTodayReadyBody =>
      'La pregunta de hoy está lista. Unos minutos marcan la diferencia.';

  @override
  String get sahabaChestReadyTitle => '¡Tu cofre está listo!';

  @override
  String get sahabaChestReadyBody =>
      'Misiones diarias listas. Abre el cofre en la Arena para ayudas gratis.';

  @override
  String get sahabaAlmostRankTitle => 'Casi un nuevo rango';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'Solo faltan $pts puntos para llegar a «$rank».';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'Tienes $count preguntas pendientes';
  }

  @override
  String get sahabaMissedCountBody =>
      'Cada respuesta correcta, incluso antigua, desbloquea una nueva medalla.';

  @override
  String get sahabaOutstandingTitle => 'Sobresaliente';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'Tu precisión es del $pct% hasta ahora. ¡Sigue así!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'Bien hecho hoy';

  @override
  String get sahabaWellDoneTodayBody =>
      'Cada pregunta te acerca a las historias de los Compañeros. Hasta mañana, insha’Allah.';

  @override
  String get sahabaSeerahRanks => 'Rangos de la Sira';

  @override
  String get sahabaSeerahRanksSub =>
      'Cada respuesta correcta te acerca al siguiente rango';

  @override
  String get sahabaYourRankUpper => 'TU RANGO';

  @override
  String get sahabaPointsUnit => 'puntos';

  @override
  String get sahabaPtsShort => 'pts';

  @override
  String get sahabaHighestRankReached => '👑 Alcanzaste el rango más alto';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$pts pts para $rank';
  }

  @override
  String get sahabaStatAnswered => 'Respondidas';

  @override
  String get sahabaStatAccuracy => 'Precisión';

  @override
  String get sahabaStatMedals => 'Medallas';

  @override
  String get sahabaArenaTitle => 'Arena de Desafío';

  @override
  String get sahabaArenaDefaultSub =>
      '10 Diarios • Supervivencia • misiones y premios';

  @override
  String get sahabaArenaChestSub => '🎁 ¡Tu cofre está listo! Ábrelo ahora';

  @override
  String get sahabaArenaDailyWaiting => 'Tu Desafío de 10 te espera';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'Completa los 10 Diarios • faltan $left';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'Tu récord en supervivencia: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 Pregunta del día';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts pts';
  }

  @override
  String get sahabaWellDone => '¡Bien hecho!';

  @override
  String get sahabaNotThisTime => 'Esta vez no';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'Respuesta: $answer';
  }

  @override
  String get sahabaDidYouKnow => '¿Sabías que...?';

  @override
  String get sahabaNiceTry =>
      '¡Buen intento! Cada día es una nueva oportunidad 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'Pregunta pendiente ($count restantes)';
  }

  @override
  String get sahabaFinishedAll => '🎉 Completaste todo lo disponible';

  @override
  String get sahabaNewQuestionIn => 'Nueva pregunta en ';

  @override
  String get sahabaAcedToday => '¡Superaste el reto de hoy!';

  @override
  String get sahabaAttemptDone => 'Intento de hoy completado';

  @override
  String get sahabaKeepStreakTomorrow =>
      'Vuelve mañana para mantener tu racha 🔥';

  @override
  String get sahabaTomorrowNewChance =>
      'Mañana es una nueva oportunidad, insha’Allah';

  @override
  String get sahabaTomorrowQuestionIn => 'Pregunta de mañana en ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'Responder una pregunta pendiente ($count)';
  }

  @override
  String get sahabaYourJourney => 'Tu recorrido';

  @override
  String sahabaJourneySub(String days, String ok) {
    return 'Últimos $days días • $ok correctas';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 Preguntas pendientes ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'Respóndelas cuando quieras por la mitad de puntos y gana medallas';

  @override
  String get sahabaStartBtn => 'Empezar';

  @override
  String get sahabaShowMoreBtn => 'Ver más';

  @override
  String get sahabaMedalsTitle => '🏅 Medallas y premios';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 ¡Conseguiste todas las medallas, masha’Allah!';

  @override
  String get sahabaNextMedalHint =>
      'Una respuesta correcta desbloquea la siguiente medalla';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 $count respuestas correctas más para desbloquear esta medalla';
  }

  @override
  String get sahabaCorrectExcl => '¡Correcto!';

  @override
  String get sahabaNewMedal => 'Nueva medalla';

  @override
  String get sahabaNewRankUnlocked => '¡Nuevo rango desbloqueado!';

  @override
  String get sahabaThanksBtn => '¡Gracias!';

  @override
  String get sahabaMedalWord => 'Medalla';

  @override
  String get sahabaYouBadge => 'Tú';

  @override
  String get sahabaStartingRank => 'Rango inicial';

  @override
  String sahabaPointsToGo(String pts) {
    return 'Faltan $pts puntos';
  }

  @override
  String get sahabaGotItBadge => 'Acertaste';

  @override
  String get sahabaMissedBadge => 'Fallaste';

  @override
  String sahabaDiffUpToast(String level) {
    return 'Dificultad subida: $level';
  }

  @override
  String get sahabaCombo5Toast => '¡COMBO! 5 seguidas';

  @override
  String get sahabaOnFire3Toast => '¡En racha! 3 seguidas';

  @override
  String sahabaInARowToast(String count) {
    return '¡$count seguidas, increíble!';
  }

  @override
  String get sahabaLeaveTitle => '¿Salir del desafío?';

  @override
  String get sahabaLeaveDailyBody =>
      'La pregunta actual contará como fallada. Puedes seguir el resto hoy. El reloj no se detiene.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'Terminará tu partida actual; tu récord ya está guardado. El reloj no se detiene.';

  @override
  String get sahabaKeepPlaying => 'Seguir jugando';

  @override
  String get sahabaLeaveBtn => 'Salir';

  @override
  String get sahabaArenaSubtitle =>
      'Pon a prueba tu conocimiento de los Compañeros bajo presión';

  @override
  String sahabaBestLabel(String best) {
    return 'Mejor $best';
  }

  @override
  String get sahabaSkipWord => 'Saltar';

  @override
  String get sahabaDaily10Title => '10 Diarios';

  @override
  String get sahabaDaily10Sub => 'Mismas preguntas para todos • un intento';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'Continuar • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'Iniciar desafío';

  @override
  String get sahabaDaily10Rule =>
      '20 segundos por pregunta. Salir en medio cuenta como fallo.';

  @override
  String get sahabaNextChallengeIn => 'Próximo desafío en ';

  @override
  String get sahabaCopyChallengeFriends => 'Copia tu resultado y reta a amigos';

  @override
  String get sahabaSurvivalTitle => 'Supervivencia';

  @override
  String get sahabaSurvivalDesc =>
      '3 vidas y preguntas cada vez más difíciles. ¿Hasta dónde llegarás?';

  @override
  String get sahabaStartSurvivalBtn => 'Iniciar supervivencia';

  @override
  String get sahabaDailyQuestsTitle => 'Misiones diarias';

  @override
  String get sahabaDailyQuestsSub => 'Complétalas todas para abrir el cofre';

  @override
  String get sahabaQuestAnswerToday => 'Responde la pregunta de hoy';

  @override
  String get sahabaQuestFinishDaily10 => 'Completa los 10 Diarios';

  @override
  String get sahabaQuest5InRow => '5 aciertos seguidos';

  @override
  String get sahabaChestStreak => '🔥 Racha de cofres';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • gran cofre el día 7';
  }

  @override
  String get sahabaChestOpenedToday => 'Cofre abierto hoy';

  @override
  String get sahabaOpenChestBtn => 'Abrir cofre (ayudas gratis)';

  @override
  String get sahabaFinishQuestsChest =>
      'Completa las misiones para abrir el cofre';

  @override
  String get sahabaGetReady => 'Prepárate…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec s';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'Pregunta $num de $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'Pregunta $num';
  }

  @override
  String get sahabaTimeIsUpExcl => '¡Se acabó el tiempo!';

  @override
  String get sahabaWrongAnswer => 'Respuesta incorrecta';

  @override
  String get sahabaResultsBtn => 'Resultados';

  @override
  String get sahabaGradePerfect => '¡Perfecto!';

  @override
  String get sahabaGradeExcellent => '¡Excelente!';

  @override
  String get sahabaGradeGood => 'Buen trabajo';

  @override
  String get sahabaGradeTomorrow => 'Mañana irá mejor';

  @override
  String get sahabaGradeNewRecord => '¡Nuevo récord!';

  @override
  String get sahabaGradeChampion => 'Campeón de la Sira';

  @override
  String get sahabaGradeWarrior => 'Guerrero valiente';

  @override
  String get sahabaGradeGoodStart => 'Un buen comienzo';

  @override
  String get sahabaDaily10ResultTitle => 'Resultado de los 10 Diarios';

  @override
  String get sahabaSurvivalOverTitle => 'Fin de supervivencia';

  @override
  String get sahabaPersonalBestBadge => 'Récord personal';

  @override
  String get sahabaCombo5TodayBadge => 'Combo ×5 hoy';

  @override
  String get sahabaStatCorrect => 'Correctas';

  @override
  String get sahabaStatWrong => 'Incorrectas';

  @override
  String get sahabaStatYourBest => 'Tu récord';

  @override
  String get sahabaStatTopStage => 'Nivel máximo';

  @override
  String get sahabaPlayAgainBtn => 'Jugar de nuevo';

  @override
  String get sahabaBackToArena => 'Volver a la Arena';

  @override
  String get sahabaGrandChest => '¡Gran cofre!';

  @override
  String get sahabaChestOpened => '¡Cofre abierto!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 Racha de cofres: $days días';
  }

  @override
  String get sahabaAwesomeBtn => '¡Genial!';

  @override
  String get lifeUndoAction => 'Deshacer';

  @override
  String get lifeRamadanTitle => 'Intenciones de Ramadán';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 ¡MashaAllah! Completaste las intenciones de hoy';

  @override
  String get lifeIntentionRemoved => 'Intención eliminada';

  @override
  String get lifeSealTitle => 'Sella tus intenciones 🔒';

  @override
  String get lifeSealBody =>
      'Las intenciones selladas quedan ocultas hasta el 1 de Ramadán y luego se abren para seguirlas día a día. Puedes añadir nuevas después.';

  @override
  String get lifeNotYetBtn => 'Todavía no';

  @override
  String get lifeSealBtn => 'Sellar';

  @override
  String get lifeNextRamadanTitle => 'Próximo Ramadán 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'Tu resultado ($pct%) se guardará en tu historial. ¿Llevar las $count intenciones pendientes al próximo año?';
  }

  @override
  String get lifeStartFreshBtn => 'Empezar de cero';

  @override
  String get lifeCarryOverBtn => 'Llevar pendientes';

  @override
  String get lifeNewIntention => 'Nueva intención';

  @override
  String get lifeEditIntention => 'Editar intención';

  @override
  String get lifeIntentionHint => 'ej. Completar el Corán dos veces';

  @override
  String get lifeTrackDailyTitle => 'Seguirla cada día de Ramadán';

  @override
  String get lifeTrackDailySub => '30 casillas, marca una cada día';

  @override
  String get lifeOneTimeGoalSub => 'Meta de una sola vez';

  @override
  String get lifeQuickIdeas => 'Ideas rápidas';

  @override
  String get lifeWriteFirstIntention =>
      'Escribe tu primera intención.\nCada una es un punto que puedes seguir y editar.';

  @override
  String get lifeAddOneTap => 'Añadir con un toque';

  @override
  String lifeUntilRamadan(String year) {
    return 'Falta para Ramadán $year H';
  }

  @override
  String get lifeDaysWord => 'días';

  @override
  String get lifePrepareRamadanSub =>
      'Prepárate ahora; quien planifica Ramadán lo recibe con corazón sereno e intenciones claras.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count intenciones selladas esperan el 1 de Ramadán';
  }

  @override
  String get lifeSealWrittenBtn => 'Sellar intenciones escritas';

  @override
  String get lifeRamadanKareem => 'Ramadán Kareem 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'Día $day de 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 Las últimas diez noches: esfuérzate y busca Laylat al-Qadr en las noches impares.';

  @override
  String get lifeSmallDeedToday => 'Pequeña obra para hoy';

  @override
  String get lifeEidMubarakHeading => '🌙 Eid Mubarak. ¿Cómo te fue?';

  @override
  String get lifeAfterMsgGreat =>
      '¡MashaAllah! Un Ramadán fructífero. Que Allah te mantenga firme después.';

  @override
  String get lifeAfterMsgGood =>
      'Buenos pasos. Lo que faltó se compensa con constancia después de Ramadán.';

  @override
  String get lifeAfterMsgGentle =>
      'No te entristezcas; Allah ama las obras pequeñas y constantes. Empieza de nuevo el próximo Ramadán.';

  @override
  String get lifeWriteNextRamadan => 'Escribir para el próximo Ramadán';

  @override
  String get lifeNoIntentionsThisYear =>
      'Sin intenciones este año. Empieza ahora para el próximo Ramadán.';

  @override
  String get lifePastRamadans => 'Tus Ramadanes pasados';

  @override
  String lifeIntentionsCount(String count) {
    return '$count intenciones';
  }

  @override
  String get lifeSealedIntention => 'Intención sellada';

  @override
  String get lifeDailyFreq => 'Diaria';

  @override
  String get lifeOnceFreq => 'Una vez';

  @override
  String get lifeYourAgeTitle => 'A tu edad';

  @override
  String lifeGoalAtAge(String age) {
    return 'Mi meta a los $age años';
  }

  @override
  String get lifeGoalYearHint => '¿Qué quieres lograr este año?';

  @override
  String get lifeChangeBirthDate => 'Cambiar fecha de nacimiento';

  @override
  String get lifeGridTitle => 'Tu cuadrícula de vida';

  @override
  String get lifeGridSub =>
      'Cada círculo es un año. Los dorados guardan historias. Toca cualquier año.';

  @override
  String get lifeDuaFortyTitle => 'Súplica al cumplir cuarenta';

  @override
  String get lifeHadithLifespan =>
      '«La edad de mi Ummah está entre sesenta y setenta años, y pocos la superan.» — al-Tirmidhi';

  @override
  String get lifeAgesApproxNote =>
      'Las edades son aproximadas; los historiadores difieren en algunas.';

  @override
  String get lifeAgeIntro =>
      'Descubre qué hicieron los Compañeros y sabios a tu edad';

  @override
  String get lifePickBirthDate => 'Elige tu fecha de nacimiento';

  @override
  String get lifeChirp1 =>
      'Cada día es una oportunidad. Pregúntate: ¿qué hice con él?';

  @override
  String get lifeChirp2 =>
      'Los Compañeros eran humanos como tú; simplemente empezaron temprano.';

  @override
  String get lifeChirp3 => 'Aprovecha tu juventud antes de la vejez.';

  @override
  String get lifeHappyBirthday => '🎂 ¡Feliz cumpleaños! Nuevo año, nueva meta';

  @override
  String get lifeYouAreLabel => 'Tienes';

  @override
  String get lifeYearsUnit => 'años';

  @override
  String get lifeDaysLived => 'días vividos';

  @override
  String get lifePrayersPassed => 'oraciones';

  @override
  String get lifeRamadansPassed => 'Ramadanes';

  @override
  String lifeDaysToBirthday(String days) {
    return 'Faltan $days días para tu cumpleaños';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'Ejemplo del día · $age años';
  }

  @override
  String get lifeSavedFilter => 'Guardadas';

  @override
  String get lifeSavedStoriesTitle => '⭐ Tus historias guardadas';

  @override
  String lifeAtAgeHeading(String age) {
    return 'A los $age años';
  }

  @override
  String get lifeYourAgeTag => ' (tú)';

  @override
  String get lifeNothingSavedYet =>
      'Aún no hay nada guardado. Toca ⭐ en cualquier historia.';

  @override
  String get lifeNoStoryAtAge =>
      'No hay historia registrada a esta edad, pero estas son las más cercanas:';

  @override
  String lifeAgeTagShort(String age) {
    return '$age años';
  }

  @override
  String get lifeWhatLiesAhead => 'Lo que viene delante';

  @override
  String get lifeGoalThisYear => 'Mi meta para este año';

  @override
  String get lifeWriteOneGoalHint =>
      'Escribe una meta con la que te comprometas a esta edad';

  @override
  String get lifeGoalYearPassed =>
      'Pasó un año. ¿Lo lograste? Toca para escribir una nueva meta';

  @override
  String get lifeDuaJarTitle => 'Tarro de Súplicas';

  @override
  String get lifeJarFullSnack => '🫙 Tu tarro está lleno hoy. Que Allah acepte';

  @override
  String get lifeWhoPrayFor => '¿Por quién quieres suplicar?';

  @override
  String get lifeNameOrDescHint => 'Un nombre o descripción';

  @override
  String get lifeAddToJarBtn => 'Añadir al tarro';

  @override
  String get lifeRemovedFromJar => 'Quitado del tarro';

  @override
  String get lifeAddSomeoneBtn => 'Añadir a alguien';

  @override
  String get lifeJarEmptyTitle => 'Tu tarro está vacío';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'Suplicaste por $done de $total';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'Mejor racha: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'Supliqué por todos 🤲';

  @override
  String get lifeTodayJarComplete => '✨ Tarro de hoy completo';

  @override
  String get lifeSuggestedDuaTap => 'Súplica sugerida · toca para otra';

  @override
  String get lifeJarEmptyBody =>
      'Añade personas queridas y vuelve cada día a suplicar por ellas. La súplica en ausencia es respondida y un ángel dice: «Amén, y para ti lo mismo.»';

  @override
  String lifePrayedTimes(String count) {
    return 'Suplicado $count veces';
  }

  @override
  String get lifeBlessingsTitle => 'Bendiciones diarias';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 Alhamdulillah, completaste las 3 bendiciones de hoy';

  @override
  String get lifeNoOldBlessings =>
      'Aún no hay bendiciones anteriores. Vuelve mañana para ver recuerdos.';

  @override
  String get lifeStageSeed => 'Semilla de gratitud';

  @override
  String get lifeStageSprout => 'Brote de gratitud';

  @override
  String get lifeStageTree => 'Árbol de gratitud';

  @override
  String get lifeStagePalm => 'Palmera de gratitud';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count bendiciones contadas';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'Bendiciones de hoy ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '«Si intentarais contar las bendiciones de Allah, no podríais enumerarlas.» (16:18)\nSus bendiciones son innumerables; anotamos tres cada día solo para recordarlas y sentir Su gracia.';

  @override
  String get lifeAlhamdulillahForHint => 'Alhamdulillah por…';

  @override
  String get lifeBlessingsDoneBanner =>
      'Alhamdulillah, anotaste 3 bendiciones hoy — y las de Allah nunca terminan. Hasta mañana con corazón agradecido.';

  @override
  String get lifeRemindOldBlessing => '💌 Recuérdame una bendición pasada';

  @override
  String get lifePreviousDays => 'Días anteriores';

  @override
  String get ghazawatTitle => 'Campañas del Profeta ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'Experimental';

  @override
  String get ghazawatSoonBadge => 'Pronto';

  @override
  String get ghazawatIntroBanner =>
      'Experimental: escenas animadas en mapa. Simulación imaginaria; nunca se representa al Profeta ﷺ, a los Compañeros ni a los ángeles.';

  @override
  String get ghazwaBadrName => 'La Batalla de Badr';

  @override
  String get ghazwaUhudName => 'La Batalla de Uhud';

  @override
  String get ghazwaKhandaqName => 'La Batalla de la Trinchera';

  @override
  String get ghazwaFathName => 'La Conquista de La Meca';

  @override
  String get ghazwaHunaynName => 'La Batalla de Hunayn';

  @override
  String get ghazwaMuslimsSide => 'Musulmanes';

  @override
  String get ghazwaQurayshSide => 'Quraish';

  @override
  String get ghazwaConfederatesSide => 'Confederados';

  @override
  String get ghazwaIdolsSide => 'Ídolos';

  @override
  String get ghazwaMartyrsLabel => 'Mártires';

  @override
  String get ghazwaSlainLabel => 'Caídos';

  @override
  String get ghazwaCaptivesLabel => 'Cautivos';

  @override
  String get ghazwaSlainKhandama => 'Caídos en Khandama';

  @override
  String ghazwaSceneNum(String num) {
    return 'ESCENA $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'Simulación imaginaria: nunca se representa al Profeta ﷺ, a los Compañeros ni a los ángeles; los soldados son puntos y la luz un símbolo.';

  @override
  String get ghazwaDisclaimer2 =>
      'Simulación imaginaria: los soldados son puntos (cada punto = dos combatientes) y la luz es un símbolo.';

  @override
  String get ghazwaBadrEndTitle => 'Victoria el 17 de Ramadán';

  @override
  String get ghazwaBadrEndNote =>
      '‘Ubayda ibn al-Harith se cuenta entre los catorce: falleció por sus heridas tras la batalla.';

  @override
  String get ghazwaUhudEndTitle => 'Una lección inolvidable';

  @override
  String get ghazwaUhudArchersStat => 'arqueros dejaron su puesto';

  @override
  String get ghazwaUhudEndNote =>
      'Cumplir las órdenes trae victoria; abandonarlas, incluso por botín, cambia el rumbo. Uhud sigue siendo lección de paciencia.';

  @override
  String get ghazwaKhandaqEndTitle => 'Victoria con paciencia y estrategia';

  @override
  String get ghazwaKhandaqSiegeStat => 'noches de asedio';

  @override
  String get ghazwaKhandaqEndNote =>
      'Una trinchera que cavaron, paciencia que los sostuvo, astucia que dividió la coalición y un viento que puso fin al asedio.';

  @override
  String get ghazwaFathEndTitle => 'La Gran Conquista';

  @override
  String get ghazwaFathIdolsStat => 'ídolos derribados';

  @override
  String get ghazwaFathDaysStat => 'días en La Meca';

  @override
  String get ghazwaFathEndNote =>
      'Entraron en La Meca casi sin combate y dijo a sus habitantes: «Idos, sois libres.»';

  @override
  String get weeklyShareTooltip => 'Compartir como imagen';

  @override
  String get weeklyEmptyPrompt =>
      'Aún no registraste oraciones esta semana. Empieza desde tu jardín en Inicio 🌱';

  @override
  String get weeklyShareTreeBtn => 'Comparte tu árbol semanal';

  @override
  String get weeklyFridayNote =>
      'Cada viernes por la noche recibirás una notificación con tu resumen semanal.';

  @override
  String get ornamentScreenTitle => 'Ornamento del mes';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'Ornamento de $month $year H';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'Iluminaste $prayed de $possible oraciones este mes';
  }

  @override
  String get ornamentDesc =>
      'Cada anillo es una oración y cada pétalo un día. Cuanto más constante seas, más brilla. Compártelo o guárdalo como fondo de pantalla.';

  @override
  String get ornamentShareSaveBtn => 'Compartir / guardar imagen';

  @override
  String get hijriEraSuffix => 'H';
}
