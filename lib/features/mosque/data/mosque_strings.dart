/// Every text of the "Nearest mosque" feature, in all the languages of the app.
class MosqueStrings {
  final Map<String, String> _m;
  MosqueStrings._(this._m);

  factory MosqueStrings.of(String code) => MosqueStrings._(_all[code] ?? _all['en']!);

  String get title => _m['title']!;
  String get locating => _m['locating']!;
  String get searching => _m['searching']!;
  String get nearest => _m['nearest']!;
  String get directions => _m['directions']!;
  String get retry => _m['retry']!;
  String get settings => _m['settings']!;
  String get permTitle => _m['permTitle']!;
  String get permBody => _m['permBody']!;
  String get gpsTitle => _m['gpsTitle']!;
  String get gpsBody => _m['gpsBody']!;
  String get noneTitle => _m['noneTitle']!;
  String get noneBody => _m['noneBody']!;
  String get errTitle => _m['errTitle']!;
  String get errBody => _m['errBody']!;
  String get approx => _m['approx']!;
  String get unnamed => _m['unnamed']!;
  String get approxRoute => _m['approxRoute']!;
  String get myLoc => _m['myLoc']!;
  String get refresh => _m['refresh']!;

  String count(int n) => _m['count']!.replaceAll('{n}', '$n');
  String position(int i, int n) => _m['of']!.replaceAll('{i}', '$i').replaceAll('{n}', '$n');
  String walk(int seconds) => _m['walk']!.replaceAll('{n}', '${(seconds / 60).round().clamp(1, 999)}');

  String distance(double meters) {
    if (meters < 1000) {
      final v = meters >= 100 ? (meters / 10).round() * 10 : meters.round();
      return _m['m']!.replaceAll('{n}', '$v');
    }
    final km = (meters / 1000).toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
    return _m['km']!.replaceAll('{n}', km);
  }

  static const _all = <String, Map<String, String>>{
    'ar': {
      'title': 'أقرب مسجد',
      'locating': 'جارٍ تحديد موقعك…',
      'searching': 'جارٍ البحث عن المساجد القريبة…',
      'count': 'المساجد القريبة · {n}',
      'nearest': 'الأقرب',
      'walk': '{n} د مشيًا',
      'm': '{n} م',
      'km': '{n} كم',
      'directions': 'الاتجاهات',
      'retry': 'حاول مرة أخرى',
      'settings': 'فتح الإعدادات',
      'permTitle': 'نحتاج إذن الموقع',
      'permBody': 'اسمح بالوصول للموقع لنعرض لك أقرب المساجد.',
      'gpsTitle': 'الموقع متوقف',
      'gpsBody': 'شغّل خدمة الموقع لعرض المساجد القريبة منك.',
      'noneTitle': 'لا توجد مساجد قريبة',
      'noneBody': 'لم نجد مساجد ضمن 10 كم من موقعك.',
      'errTitle': 'تعذّر تحميل المساجد',
      'errBody': 'تأكد من اتصالك بالإنترنت وحاول مرة أخرى.',
      'approx': 'نستخدم موقعك التقريبي',
      'unnamed': 'مسجد',
      'approxRoute': 'مسار تقريبي',
      'myLoc': 'موقعي',
      'refresh': 'تحديث',
      'of': '{i} من {n}',
    },
    'en': {
      'title': 'Nearest mosque',
      'locating': 'Finding your location…',
      'searching': 'Looking for mosques near you…',
      'count': 'Nearby mosques · {n}',
      'nearest': 'Nearest',
      'walk': '{n} min walk',
      'm': '{n} m',
      'km': '{n} km',
      'directions': 'Directions',
      'retry': 'Try again',
      'settings': 'Open settings',
      'permTitle': 'Location permission needed',
      'permBody': 'Allow location access to find the mosques closest to you.',
      'gpsTitle': 'Location is turned off',
      'gpsBody': 'Turn on location services to find nearby mosques.',
      'noneTitle': 'No mosques found nearby',
      'noneBody': 'We couldn’t find any mosque within 10 km of you.',
      'errTitle': 'Couldn’t load mosques',
      'errBody': 'Check your connection and try again.',
      'approx': 'Using your approximate location',
      'unnamed': 'Mosque',
      'approxRoute': 'Approximate route',
      'myLoc': 'My location',
      'refresh': 'Refresh',
      'of': '{i} of {n}',
    },
    'es': {
      'title': 'Mezquita más cercana',
      'locating': 'Buscando tu ubicación…',
      'searching': 'Buscando mezquitas cerca de ti…',
      'count': 'Mezquitas cercanas · {n}',
      'nearest': 'La más cercana',
      'walk': '{n} min a pie',
      'm': '{n} m',
      'km': '{n} km',
      'directions': 'Cómo llegar',
      'retry': 'Reintentar',
      'settings': 'Abrir ajustes',
      'permTitle': 'Se necesita permiso de ubicación',
      'permBody': 'Permite el acceso a tu ubicación para encontrar las mezquitas más cercanas.',
      'gpsTitle': 'La ubicación está desactivada',
      'gpsBody': 'Activa los servicios de ubicación para ver mezquitas cercanas.',
      'noneTitle': 'No hay mezquitas cercanas',
      'noneBody': 'No encontramos mezquitas a menos de 10 km de ti.',
      'errTitle': 'No se pudieron cargar las mezquitas',
      'errBody': 'Comprueba tu conexión e inténtalo de nuevo.',
      'approx': 'Usando tu ubicación aproximada',
      'unnamed': 'Mezquita',
      'approxRoute': 'Ruta aproximada',
      'myLoc': 'Mi ubicación',
      'refresh': 'Actualizar',
      'of': '{i} de {n}',
    },
    'fr': {
      'title': 'Mosquée la plus proche',
      'locating': 'Recherche de votre position…',
      'searching': 'Recherche de mosquées près de vous…',
      'count': 'Mosquées à proximité · {n}',
      'nearest': 'La plus proche',
      'walk': '{n} min à pied',
      'm': '{n} m',
      'km': '{n} km',
      'directions': 'Itinéraire',
      'retry': 'Réessayer',
      'settings': 'Ouvrir les réglages',
      'permTitle': 'Autorisation de localisation requise',
      'permBody': 'Autorisez l’accès à votre position pour trouver les mosquées les plus proches.',
      'gpsTitle': 'La localisation est désactivée',
      'gpsBody': 'Activez la localisation pour voir les mosquées proches.',
      'noneTitle': 'Aucune mosquée à proximité',
      'noneBody': 'Nous n’avons trouvé aucune mosquée à moins de 10 km.',
      'errTitle': 'Impossible de charger les mosquées',
      'errBody': 'Vérifiez votre connexion et réessayez.',
      'approx': 'Position approximative utilisée',
      'unnamed': 'Mosquée',
      'approxRoute': 'Itinéraire approximatif',
      'myLoc': 'Ma position',
      'refresh': 'Actualiser',
      'of': '{i} sur {n}',
    },
    'it': {
      'title': 'Moschea più vicina',
      'locating': 'Ricerca della tua posizione…',
      'searching': 'Ricerca di moschee vicino a te…',
      'count': 'Moschee nelle vicinanze · {n}',
      'nearest': 'La più vicina',
      'walk': '{n} min a piedi',
      'm': '{n} m',
      'km': '{n} km',
      'directions': 'Indicazioni',
      'retry': 'Riprova',
      'settings': 'Apri impostazioni',
      'permTitle': 'Serve il permesso di posizione',
      'permBody': 'Consenti l’accesso alla posizione per trovare le moschee più vicine.',
      'gpsTitle': 'La posizione è disattivata',
      'gpsBody': 'Attiva la localizzazione per vedere le moschee vicine.',
      'noneTitle': 'Nessuna moschea nelle vicinanze',
      'noneBody': 'Non abbiamo trovato moschee entro 10 km da te.',
      'errTitle': 'Impossibile caricare le moschee',
      'errBody': 'Controlla la connessione e riprova.',
      'approx': 'Uso della tua posizione approssimativa',
      'unnamed': 'Moschea',
      'approxRoute': 'Percorso approssimativo',
      'myLoc': 'La mia posizione',
      'refresh': 'Aggiorna',
      'of': '{i} di {n}',
    },
    'fa': {
      'title': 'نزدیک‌ترین مسجد',
      'locating': 'در حال یافتن موقعیت شما…',
      'searching': 'در حال جستجوی مساجد نزدیک شما…',
      'count': 'مساجد اطراف · {n}',
      'nearest': 'نزدیک‌ترین',
      'walk': '{n} دقیقه پیاده',
      'm': '{n} متر',
      'km': '{n} کیلومتر',
      'directions': 'مسیریابی',
      'retry': 'تلاش دوباره',
      'settings': 'باز کردن تنظیمات',
      'permTitle': 'دسترسی به موقعیت لازم است',
      'permBody': 'برای یافتن نزدیک‌ترین مساجد، دسترسی به موقعیت مکانی را مجاز کنید.',
      'gpsTitle': 'موقعیت مکانی خاموش است',
      'gpsBody': 'برای دیدن مساجد اطراف، سرویس موقعیت را روشن کنید.',
      'noneTitle': 'مسجدی در اطراف یافت نشد',
      'noneBody': 'مسجدی در شعاع 10 کیلومتری شما پیدا نکردیم.',
      'errTitle': 'بارگذاری مساجد ممکن نشد',
      'errBody': 'اتصال اینترنت را بررسی کرده و دوباره تلاش کنید.',
      'approx': 'از موقعیت تقریبی شما استفاده می‌شود',
      'unnamed': 'مسجد',
      'approxRoute': 'مسیر تقریبی',
      'myLoc': 'موقعیت من',
      'refresh': 'بازخوانی',
      'of': '{i} از {n}',
    },
    'hi': {
      'title': 'सबसे नज़दीकी मस्जिद',
      'locating': 'आपकी लोकेशन ढूँढी जा रही है…',
      'searching': 'आपके पास की मस्जिदें खोजी जा रही हैं…',
      'count': 'आस-पास की मस्जिदें · {n}',
      'nearest': 'सबसे नज़दीक',
      'walk': '{n} मिनट पैदल',
      'm': '{n} मी',
      'km': '{n} किमी',
      'directions': 'रास्ता देखें',
      'retry': 'फिर कोशिश करें',
      'settings': 'सेटिंग्स खोलें',
      'permTitle': 'लोकेशन की अनुमति चाहिए',
      'permBody': 'सबसे नज़दीकी मस्जिदें दिखाने के लिए लोकेशन की अनुमति दें।',
      'gpsTitle': 'लोकेशन बंद है',
      'gpsBody': 'आस-पास की मस्जिदें देखने के लिए लोकेशन सेवा चालू करें।',
      'noneTitle': 'आस-पास कोई मस्जिद नहीं मिली',
      'noneBody': 'आपके 10 किमी के दायरे में कोई मस्जिद नहीं मिली।',
      'errTitle': 'मस्जिदें लोड नहीं हो सकीं',
      'errBody': 'अपना कनेक्शन जाँचें और फिर कोशिश करें।',
      'approx': 'आपकी अनुमानित लोकेशन इस्तेमाल हो रही है',
      'unnamed': 'मस्जिद',
      'approxRoute': 'अनुमानित रास्ता',
      'myLoc': 'मेरी लोकेशन',
      'refresh': 'रीफ़्रेश',
      'of': '{i} / {n}',
    },
    'ur': {
      'title': 'قریب ترین مسجد',
      'locating': 'آپ کا مقام تلاش کیا جا رہا ہے…',
      'searching': 'آپ کے قریب مساجد تلاش کی جا رہی ہیں…',
      'count': 'قریبی مساجد · {n}',
      'nearest': 'سب سے قریب',
      'walk': '{n} منٹ پیدل',
      'm': '{n} میٹر',
      'km': '{n} کلومیٹر',
      'directions': 'راستہ',
      'retry': 'دوبارہ کوشش کریں',
      'settings': 'سیٹنگز کھولیں',
      'permTitle': 'مقام کی اجازت درکار ہے',
      'permBody': 'قریب ترین مساجد دکھانے کے لیے مقام تک رسائی کی اجازت دیں۔',
      'gpsTitle': 'مقام بند ہے',
      'gpsBody': 'قریبی مساجد دیکھنے کے لیے لوکیشن سروس آن کریں۔',
      'noneTitle': 'قریب کوئی مسجد نہیں ملی',
      'noneBody': 'آپ کے 10 کلومیٹر کے اندر کوئی مسجد نہیں ملی۔',
      'errTitle': 'مساجد لوڈ نہیں ہو سکیں',
      'errBody': 'اپنا انٹرنیٹ چیک کریں اور دوبارہ کوشش کریں۔',
      'approx': 'آپ کا تقریبی مقام استعمال ہو رہا ہے',
      'unnamed': 'مسجد',
      'approxRoute': 'تقریبی راستہ',
      'myLoc': 'میرا مقام',
      'refresh': 'ریفریش',
      'of': '{i} / {n}',
    },
  };
}
