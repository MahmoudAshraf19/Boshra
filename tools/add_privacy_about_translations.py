import json
import glob

translations = {
    'en': {
        'exactAlarmPermissionTitle': 'Exact Alarms',
        'exactAlarmPermissionDesc': 'Ensures Adhan triggers at the exact second even when the device is idle or screen is locked',
        'storagePermissionTitle': 'Device Storage',
        'storagePermissionDesc': 'To store downloaded Quran recitations locally for offline playback',
        'notificationsPermissionFullDesc': 'To deliver timely Adhan prayer alerts, pre-prayer alerts, and daily Azkar reminders',
        'noCommercialTrackingDesc': 'Boshra is 100% ad-free with zero commercial trackers, profit analytics, or data monetization; provided purely as a continuous charity (Sadaqah Jariyah).',
        'quranRecitationsFeatureDesc': 'Soulful recitations by renowned reciters with Tafsir, verse repetitions, and offline downloads',
        'islamicRadiosFeatureTitle': 'Islamic Radios',
        'islamicRadiosFeatureDesc': 'Live streaming of 165+ Quran and Islamic radio stations available 24/7',
        'prayerTimesFeatureDesc': 'Accurate prayer times with 9 renowned Muadhin voices, pre-prayer alerts, and dismissible banners',
        'smartTasbeehFeatureTitle': 'Smart Tasbeeh',
        'smartTasbeehFeatureDesc': 'Interactive digital Tasbeeh counter with haptic feedback, presets, and history tracking',
    },
    'ar': {
        'exactAlarmPermissionTitle': 'المنبهات الدقيقة',
        'exactAlarmPermissionDesc': 'لضمان انطلاق صوت الأذان في التوقيت الفعلي الدقيق بالثانية حتى عند قفل الشاشة أو سكون الهاتف',
        'storagePermissionTitle': 'ذاكرة التخزين',
        'storagePermissionDesc': 'لحفظ تلاوات السور القرآنية المحملة على هاتفك لتشغيلها والاستماع إليها دون اتصال بالإنترنت',
        'notificationsPermissionFullDesc': 'لإرسال تنبيهات الأذان، تنبيهات ما قبل الصلاة، والأذكار اليومية في أوقاتها المحددة بدقة',
        'noCommercialTrackingDesc': 'تطبيق بشرى خالٍ تماماً من الإعلانات ومن أي أدوات تتبع تجارية أو تحليلات ربحية؛ التطبيق صدقة جارية ولوجه الله تعالى.',
        'quranRecitationsFeatureDesc': 'تلاوات خاشعة لكبار القراء (المنشاوي، عبد الباسط، الحصري...) مع التفسير والتحميل بلا إنترنت',
        'islamicRadiosFeatureTitle': 'الإذاعات الإسلامية',
        'islamicRadiosFeatureDesc': 'بث مباشر لأكثر من 165 محطة إذاعية قرآنية وإسلامية على مدار 24 ساعة',
        'prayerTimesFeatureDesc': 'مواقيت دقيقة مع 9 مؤذنين، وتنبيهات قبل الصلاة، وبانر تفاعلي لإيقاف الأذان',
        'smartTasbeehFeatureTitle': 'السبحة الإلكترونية',
        'smartTasbeehFeatureDesc': 'عداد تسبيح ذكي مع تفاعل اهتزازي، أذكار مسبقة، وحفظ عدد التسبيحات تلقائياً',
    },
    'es': {
        'exactAlarmPermissionTitle': 'Alarmas exactas',
        'exactAlarmPermissionDesc': 'Garantiza que el Adhan suene en el segundo exacto incluso con la pantalla apagada o en reposo',
        'storagePermissionTitle': 'Almacenamiento del dispositivo',
        'storagePermissionDesc': 'Para guardar recitaciones del Corán descargadas para su reproducción sin conexión',
        'notificationsPermissionFullDesc': 'Para enviar alertas oportunas del Adhan, recordatorios previos y súplicas diarias',
        'noCommercialTrackingDesc': 'Boshra está 100% libre de anuncios, rastreadores comerciales o monetización; proporcionada como caridad continua (Sadaqah Jariyah).',
        'quranRecitationsFeatureDesc': 'Recitaciones emotivas por recitadores destacados con Tafsir y descargas sin conexión',
        'islamicRadiosFeatureTitle': 'Radios islámicas',
        'islamicRadiosFeatureDesc': 'Transmisión en vivo de más de 165 estaciones de radio coránicas e islámicas las 24 horas',
        'prayerTimesFeatureDesc': 'Horarios precisos con 9 opciones de Muecín, alertas previas y banner para detener el Adhan',
        'smartTasbeehFeatureTitle': 'Tasbih inteligente',
        'smartTasbeehFeatureDesc': 'Contador interactivo de Tasbih con respuesta háptica y guardado de conteos',
    },
    'fr': {
        'exactAlarmPermissionTitle': 'Alarmes exactes',
        'exactAlarmPermissionDesc': 'Garantit le déclenchement de l\'Adhan à la seconde exacte même lorsque l\'appareil est en veille',
        'storagePermissionTitle': 'Stockage de l\'appareil',
        'storagePermissionDesc': 'Pour enregistrer les récitations du Coran téléchargées et les écouter hors ligne',
        'notificationsPermissionFullDesc': 'Pour envoyer les alertes de l\'Adhan, les rappels avant la prière et les Azkar quotidiens',
        'noCommercialTrackingDesc': 'Boshra est 100% sans publicité, sans traqueurs commerciaux ni monétisation ; offerte comme aumône continue (Sadaqah Jariyah).',
        'quranRecitationsFeatureDesc': 'Récitations émouvantes par de grands récitateurs avec Tafsir et téléchargements hors ligne',
        'islamicRadiosFeatureTitle': 'Radios islamiques',
        'islamicRadiosFeatureDesc': 'Diffusion en direct de plus de 165 stations de radio coraniques et islamiques 24h/24',
        'prayerTimesFeatureDesc': 'Horaires de prière précis avec 9 voix de Muezzin, alertes avant prière et bannière d\'arrêt',
        'smartTasbeehFeatureTitle': 'Tasbih intelligent',
        'smartTasbeehFeatureDesc': 'Compteur numérique interactif avec retour haptique et sauvegarde des invocations',
    },
    'it': {
        'exactAlarmPermissionTitle': 'Sveglie esatte',
        'exactAlarmPermissionDesc': 'Garantisce che l\'Adhan si attivi al secondo esatto anche quando lo schermo è bloccato o a riposo',
        'storagePermissionTitle': 'Memoria del dispositivo',
        'storagePermissionDesc': 'Per salvare le recitazioni del Corano scaricate per l\'ascolto offline',
        'notificationsPermissionFullDesc': 'Per inviare puntualmente gli avvisi dell\'Adhan, promemoria prima della preghiera e Azkar quotidiani',
        'noCommercialTrackingDesc': 'Boshra è al 100% priva di pubblicità, tracker commerciali o monetizzazione; offerta come carità continua (Sadaqah Jariyah).',
        'quranRecitationsFeatureDesc': 'Recitazioni toccanti di celebri recitatori con Tafsir e download offline',
        'islamicRadiosFeatureTitle': 'Radio islamiche',
        'islamicRadiosFeatureDesc': 'Streaming live di oltre 165 stazioni radio coraniche e islamiche 24/7',
        'prayerTimesFeatureDesc': 'Orari di preghiera accurati con 9 voci di Muadhin, avvisi pre-preghiera e banner di arresto',
        'smartTasbeehFeatureTitle': 'Tasbeeh intelligente',
        'smartTasbeehFeatureDesc': 'Contatore interattivo di Tasbeeh con feedback aptico e salvataggio dei conteggi',
    },
    'fa': {
        'exactAlarmPermissionTitle': 'هشدارهای دقیق',
        'exactAlarmPermissionDesc': 'تضمین پخش اذان در ثانیه دقیق حتی هنگام قفل بودن صفحه یا حالت خواب گوشی',
        'storagePermissionTitle': 'حافظه دستگاه',
        'storagePermissionDesc': 'برای ذخیره تلاوت‌های دانلود شده قرآن جهت پخش و گوش دادن آفلاین',
        'notificationsPermissionFullDesc': 'برای ارسال به موقع هشدارهای اذان، یادآوری‌های پیش از نماز و اذکار روزانه',
        'noCommercialTrackingDesc': 'بشری کاملاً بدون تبلیغات و بدون هرگونه ردیاب تجاری یا درآمدزایی است؛ وقف به عنوان صدقه جاریه.',
        'quranRecitationsFeatureDesc': 'تلاوت‌های دلنشین قاریان برجسته همراه با تفسیر و دانلود آفلاین',
        'islamicRadiosFeatureTitle': 'رادیوهای اسلامی',
        'islamicRadiosFeatureDesc': 'پخش زنده بیش از ۱۶۵ ایستگاه رادیویی قرآن و برنامه‌های اسلامی به صورت ۲۴ ساعته',
        'prayerTimesFeatureDesc': 'اوقات دقیق شرعی با ۹ مؤذن، هشدارهای قبل از نماز و اعلان توقف اذان',
        'smartTasbeehFeatureTitle': 'تسبیح هوشمند',
        'smartTasbeehFeatureDesc': 'صلوات‌شمار دیجیتال تعاملی با ویبره و ثبت و ذخیره خودکار ذکرها',
    },
    'ur': {
        'exactAlarmPermissionTitle': 'درست اور بروقت الارم',
        'exactAlarmPermissionDesc': 'یقینی بناتا ہے کہ اذان عین سیکنڈ پر شروع ہو چاہے فون سلیپ موڈ یا اسکرین بند ہو',
        'storagePermissionTitle': 'ڈیوائس اسٹوریج',
        'storagePermissionDesc': 'آف لائن تلاوت سننے کے لیے ڈاؤن لوڈ کردہ سورتوں کو محفوظ کرنے کے لیے',
        'notificationsPermissionFullDesc': 'بروقت اذان، نماز سے پہلے کی یاددہانیوں اور روزانہ کے اذکار کے الرٹ بھیجنے کے لیے',
        'noCommercialTrackingDesc': 'بشریٰ ایپ اشتہارات اور تجارتی ٹریکرز سے مکمل پاک ہے؛ خالصتاً صدقہ جاریہ کے طور پر پیش کی گئی ہے۔',
        'quranRecitationsFeatureDesc': 'معروف قراء کی دلکش تلاوتیں، تفسیر اور آف لائن ڈاؤن لوڈ کی سہولت کے ساتھ',
        'islamicRadiosFeatureTitle': 'اسلامی ریڈیوز',
        'islamicRadiosFeatureDesc': '165 سے زائد قرآنی اور اسلامی ریڈیو اسٹیشنز کی 24 گھنٹے براہ راست نشریات',
        'prayerTimesFeatureDesc': '9 مؤذنین، نماز سے پہلے کے الرٹس اور اذان روکنے کے بینر کے ساتھ نماز کے درست اوقات',
        'smartTasbeehFeatureTitle': 'اسمارٹ تسبیح',
        'smartTasbeehFeatureDesc': 'ہپٹک وائبریشن اور گنتی محفوظ کرنے کے ساتھ انٹرایکٹو تسبیح کاؤنٹر',
    },
    'hi': {
        'exactAlarmPermissionTitle': 'सटीक अलार्म',
        'exactAlarmPermissionDesc': 'यह सुनिश्चित करता है कि स्क्रीन लॉक होने पर भी अज़ान बिल्कुल सटीक सेकंड पर शुरू हो',
        'storagePermissionTitle': 'डिवाइस स्टोरेज',
        'storagePermissionDesc': 'ऑफ़लाइन सुनने के लिए डाउनलोड की गई सूरह की तिलावतों को सुरक्षित रखने के लिए',
        'notificationsPermissionFullDesc': 'समय पर अज़ान, नमाज़ से पहले के अलर्ट और दैनिक अज़कार भेजने के लिए',
        'noCommercialTrackingDesc': 'बुशरा पूरी तरह विज्ञापनों और व्यावसायिक ट्रैकर्स से मुक्त है; इसे सदक़ा-ए-जारिया के रूप में पेश किया गया है।',
        'quranRecitationsFeatureDesc': 'प्रमुख क़ारियों की भावपूर्ण तिलावतें, तफ़सीर और ऑफ़लाइन डाउनलोड के साथ',
        'islamicRadiosFeatureTitle': 'इस्लामिक रेडियो',
        'islamicRadiosFeatureDesc': '165+ क़ुरआनी और इस्लामिक रेडियो स्टेशनों का 24/7 लाइव प्रसारण',
        'prayerTimesFeatureDesc': '9 मुअज़्ज़िन, नमाज़ पूर्व अलर्ट और अज़ान रोकने के बैनر के साथ सटीक नमाज़ समय',
        'smartTasbeehFeatureTitle': 'स्मार्ट तस्बीह',
        'smartTasbeehFeatureDesc': 'हैप्टिक फीडबैक और गिनती सहेजने के साथ इंटरैक्टिव डिजिटल तस्बीह',
    }
}

for lang, data in translations.items():
    path = f'D:/Boshra/lib/l10n/app_{lang}.arb'
    try:
        with open(path, 'r', encoding='utf-8') as f:
            arb = json.load(f)
        arb.update(data)
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(arb, f, ensure_ascii=False, indent=2)
        print(f'Updated {lang} with {len(data)} keys.')
    except Exception as e:
        print(f'Error updating {lang}: {e}')
