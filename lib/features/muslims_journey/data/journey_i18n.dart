import 'package:flutter/widgets.dart';
import 'journey_model.dart';

/// Small localization helper for "The Journey of the Muslims".
/// Supports every language of the app (ar, en, es, fa, fr, hi, it, ur); falls back to English.
class JourneyI18n {
  JourneyI18n._();

  static const _langs = ['ar', 'en', 'es', 'fa', 'fr', 'hi', 'it', 'ur'];

  /// Index of the current language inside the 8-item lists.
  static int idx(BuildContext c) {
    final i = _langs.indexOf(Localizations.localeOf(c).languageCode);
    return i < 0 ? 1 : i;
  }

  /// UI string for [key] in the current language; `{a}` / `{b}` placeholders come from [args].
  static String t(BuildContext c, String key, [Map<String, Object> args = const {}]) {
    final row = _ui[key];
    if (row == null) return key;
    var s = row[idx(c)];
    args.forEach((k, v) => s = s.replaceAll('{$k}', '$v'));
    return s;
  }

  static String title(BuildContext c, JourneyEvent e) => e.title[idx(c)];
  static String body(BuildContext c, JourneyEvent e) => e.body[idx(c)];

  static String eraName(BuildContext c, JourneyEra era) => t(c, 'era_${era.name}');

  /// "610 CE" / "13 BH" / "1442 AH" style labels.
  static String gregorian(BuildContext c, JourneyEvent e) =>
      '${e.circa ? '≈ ' : ''}${e.year} ${t(c, 'ce')}';

  static String hijri(BuildContext c, JourneyEvent e) {
    final h = e.hijriYear;
    if (h < 0) return '${-h} ${t(c, 'bh')}';
    return '$h ${t(c, 'ah')}';
  }

  static String sourceNames(BuildContext c, String src) {
    final i = idx(c);
    return src
        .split('|')
        .map((k) => _sources[k]?[i] ?? k)
        .join(' · ');
  }

  /// Compact, localized number: 313 · 3,000 · 100,000 · 6 million · 1.7 billion.
  static String count(BuildContext c, double v) {
    if (v < 1000) return v.round().toString();
    if (v < 1e6) return _group(v.round());
    if (v < 1e9) return '${_trim(v / 1e6)} ${t(c, 'million')}';
    return '${_trim(v / 1e9)} ${t(c, 'billion')}';
  }

  static String _group(int n) {
    final s = n.toString();
    final out = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) out.write(',');
      out.write(s[i]);
    }
    return out.toString();
  }

  static String _trim(double x) {
    if (x >= 100) return x.round().toString();
    final s = x.toStringAsFixed(1);
    return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
  }

  static String kindLabel(BuildContext c, CountKind k) => switch (k) {
        CountKind.estimate => t(c, 'k_est'),
        CountKind.reported => t(c, 'k_rep'),
        CountKind.stat => t(c, 'k_stat'),
      };

  // ───────────────────────── sources ─────────────────────────
  static const Map<String, List<String>> _sources = {
    'quran': ['القرآن الكريم', 'The Qur’an', 'El Corán', 'قرآن کریم', 'Le Coran', 'क़ुरआन', 'Il Corano', 'قرآن مجید'],
    'bukhari': ['صحيح البخاري', 'Sahih al-Bukhari', 'Sahih al-Bujari', 'صحیح بخاری', 'Sahih al-Boukhari', 'सहीह बुख़ारी', 'Sahih al-Bukhari', 'صحیح بخاری'],
    'muslim': ['صحيح مسلم', 'Sahih Muslim', 'Sahih Muslim', 'صحیح مسلم', 'Sahih Muslim', 'सहीह मुस्लिम', 'Sahih Muslim', 'صحیح مسلم'],
    'ibnhisham': ['سيرة ابن هشام', 'Sirat Ibn Hisham', 'Sira de Ibn Hisham', 'سیرهٔ ابن هشام', 'Sîra d’Ibn Hichâm', 'सीरत इब्न हिशाम', 'Sira di Ibn Hisham', 'سیرت ابن ہشام'],
    'ibnsad': ['طبقات ابن سعد', 'Tabaqat Ibn Sa‘d', 'Tabaqat de Ibn Sa‘d', 'طبقات ابن سعد', 'Tabaqât d’Ibn Sa‘d', 'तबक़ात इब्न सअद', 'Tabaqat di Ibn Sa‘d', 'طبقات ابن سعد'],
    'tabari': ['تاريخ الطبري', 'Tarikh al-Tabari', 'Tarij de al-Tabari', 'تاریخ طبری', 'Tarikh d’al-Tabari', 'तारीख़ अल-तबरी', 'Tarikh di al-Tabari', 'تاریخ طبری'],
    'ibnkathir': ['البداية والنهاية', 'Al-Bidaya wa’l-Nihaya', 'Al-Bidaya wa-l-Nihaya', 'البدایه و النهایه', 'Al-Bidaya wa-l-Nihaya', 'अल-बिदाया वन-निहाया', 'Al-Bidaya wa’l-Nihaya', 'البدایہ والنہایہ'],
    'kettani': [
      'تقديرات ديموغرافية (كتّاني)',
      'Demographic estimates (Kettani)',
      'Estimaciones demográficas (Kettani)',
      'برآوردهای جمعیتی (کتانی)',
      'Estimations démographiques (Kettani)',
      'जनसांख्यिकीय अनुमान (केत्तानी)',
      'Stime demografiche (Kettani)',
      'آبادیاتی اندازے (کتانی)',
    ],
    'pew': ['مركز بيو للأبحاث', 'Pew Research Center', 'Pew Research Center', 'مرکز پژوهشی پیو', 'Pew Research Center', 'प्यू रिसर्च सेंटर', 'Pew Research Center', 'پیو ریسرچ سینٹر'],
  };

  // ───────────────────────── UI strings ─────────────────────────
  // Order: ar, en, es, fa, fr, hi, it, ur
  static const Map<String, List<String>> _ui = {
    'menu_title': [
      'رحلة المسلمين عبر الزمن',
      'The Muslims’ Journey Through Time',
      'El viaje de los musulmanes a través del tiempo',
      'سفر مسلمانان در گذر زمان',
      'Le voyage des musulmans à travers le temps',
      'समय के साथ मुसलमानों का सफ़र',
      'Il viaggio dei musulmani attraverso il tempo',
      'وقت کے ساتھ مسلمانوں کا سفر',
    ],
    'menu_sub': [
      'كم كان عددهم من غار حراء إلى اليوم؟ خطوة بخطوة وبالرسومات',
      'How many were they, from the cave of Hira to today? Step by step, with drawings',
      '¿Cuántos eran, de la cueva de Hira a hoy? Paso a paso, con dibujos',
      'از غار حرا تا امروز چند نفر بودند؟ گام‌به‌گام و با تصویر',
      'Combien étaient-ils, de la grotte de Hira à aujourd’hui ? Pas à pas, en dessins',
      'हिरा की गुफा से आज तक कितने थे? क़दम-दर-क़दम, चित्रों के साथ',
      'Quanti erano, dalla grotta di Hira a oggi? Passo dopo passo, con disegni',
      'غارِ حرا سے آج تک کتنے تھے؟ قدم بہ قدم، تصویروں کے ساتھ',
    ],
    'era_makkah': ['مكة: بداية الدعوة', 'Makkah: the call begins', 'La Meca: comienza la llamada', 'مکه: آغاز دعوت', 'La Mecque : le début de l’appel', 'मक्का: दावत की शुरुआत', 'La Mecca: inizia l’invito', 'مکہ: دعوت کا آغاز'],
    'era_hijra': ['الهجرة', 'The Hijrah', 'La Hégira', 'هجرت', 'L’Hégire', 'हिजरत', 'L’Egira', 'ہجرت'],
    'era_madinah': ['المدينة والفتح', 'Madinah and the Conquest', 'Medina y la Conquista', 'مدینه و فتح', 'Médine et la Conquête', 'मदीना और फ़तह', 'Medina e la Conquista', 'مدینہ اور فتح'],
    'era_rashidun': ['الخلفاء الراشدون', 'The Rightly-Guided Caliphs', 'Los califas bien guiados', 'خلفای راشدین', 'Les califes bien guidés', 'ख़ुलफ़ा-ए-राशिदीन', 'I califfi ben guidati', 'خلفائے راشدین'],
    'era_ages': ['عبر القرون إلى اليوم', 'Through the centuries to today', 'A través de los siglos hasta hoy', 'در گذر قرن‌ها تا امروز', 'À travers les siècles jusqu’à aujourd’hui', 'सदियों से आज तक', 'Attraverso i secoli fino a oggi', 'صدیوں سے آج تک'],
    'ce': ['م', 'CE', 'd. C.', 'میلادی', 'apr. J.-C.', 'ईस्वी', 'd.C.', 'عیسوی'],
    'ah': ['هـ', 'AH', 'H', 'هجری', 'H', 'हिजरी', 'E.', 'ہجری'],
    'bh': ['ق.هـ', 'BH', 'a. H.', 'پیش از هجرت', 'av. H.', 'हिजरत से पहले', 'a.E.', 'قبل ہجرت'],
    'million': ['مليون', 'million', 'millones', 'میلیون', 'millions', 'मिलियन', 'milioni', 'ملین'],
    'billion': ['مليار', 'billion', 'mil millones', 'میلیارد', 'milliards', 'अरब', 'miliardi', 'ارب'],
    'muslims': ['مسلم', 'Muslims', 'musulmanes', 'مسلمان', 'musulmans', 'मुसलमान', 'musulmani', 'مسلمان'],
    'k_est': [
      'تقدير تقريبي لعدد المسلمين',
      'Rough estimate of all Muslims',
      'Estimación aproximada de todos los musulmanes',
      'برآورد تقریبی شمار مسلمانان',
      'Estimation approximative de tous les musulmans',
      'सभी मुसलमानों का मोटा अनुमान',
      'Stima approssimativa di tutti i musulmani',
      'تمام مسلمانوں کا موٹا اندازہ',
    ],
    'k_rep': [
      'العدد المروي في هذا الحدث',
      'Number reported for this event',
      'Cifra transmitida para este suceso',
      'شمار نقل‌شده برای این رویداد',
      'Chiffre rapporté pour cet événement',
      'इस घटना के लिए रिवायत की गई संख्या',
      'Numero riportato per questo evento',
      'اس واقعے کے لیے روایت شدہ تعداد',
    ],
    'k_stat': [
      'إحصاء / تقدير ديموغرافي منشور',
      'Published demographic figure',
      'Cifra demográfica publicada',
      'آمار جمعیتی منتشرشده',
      'Chiffre démographique publié',
      'प्रकाशित जनसांख्यिकीय आँकड़ा',
      'Dato demografico pubblicato',
      'شائع شدہ آبادیاتی اعداد',
    ],
    'sources': ['المصادر', 'Sources', 'Fuentes', 'منابع', 'Sources', 'स्रोत', 'Fonti', 'ماخذ'],
    'step_of': ['المحطة {a} من {b}', 'Station {a} of {b}', 'Parada {a} de {b}', 'ایستگاه {a} از {b}', 'Étape {a} sur {b}', 'पड़ाव {a} / {b}', 'Tappa {a} di {b}', 'مرحلہ {a} از {b}'],
    'chart_title': [
      'منحنى نموّ عدد المسلمين (مقياس لوغاريتمي)',
      'Growth in the number of Muslims (logarithmic scale)',
      'Crecimiento del número de musulmanes (escala logarítmica)',
      'نمودار رشد شمار مسلمانان (مقیاس لگاریتمی)',
      'Croissance du nombre de musulmans (échelle logarithmique)',
      'मुसलमानों की संख्या का ग्राफ़ (लघुगणकीय पैमाना)',
      'Crescita del numero di musulmani (scala logaritmica)',
      'مسلمانوں کی تعداد کا گراف (لوگارتھمی پیمانہ)',
    ],
    'chart_hint': [
      'المقياس اللوغاريتمي يجعل البداية الصغيرة ظاهرة. اضغط على أي نقطة للانتقال إليها.',
      'The logarithmic scale keeps the small beginning visible. Tap any point to jump to it.',
      'La escala logarítmica hace visible el pequeño comienzo. Toca un punto para ir a él.',
      'مقیاس لگاریتمی آغاز کوچک را دیدنی می‌کند. روی هر نقطه بزنید تا به آن بروید.',
      'L’échelle logarithmique rend visible le petit début. Touchez un point pour y aller.',
      'लघुगणकीय पैमाने से छोटी शुरुआत भी दिखती है। किसी भी बिंदु पर टैप करके वहाँ जाएँ।',
      'La scala logaritmica rende visibile il piccolo inizio. Tocca un punto per andarci.',
      'لوگارتھمی پیمانہ چھوٹے آغاز کو بھی نمایاں کرتا ہے۔ کسی نقطے پر ٹیپ کر کے وہاں جائیں۔',
    ],
    'lights_note': [
      'كل نورٍ في الأسفل يمثّل مجموعة من المسلمين؛ كلما كثروا زادت الأنوار.',
      'Each light below stands for a group of Muslims; the more they are, the more lights.',
      'Cada luz de abajo representa un grupo de musulmanes; cuantos más son, más luces.',
      'هر نور در پایین نمایندهٔ گروهی از مسلمانان است؛ هرچه بیشتر شوند، نورها بیشتر می‌شود.',
      'Chaque lumière en bas représente un groupe de musulmans ; plus ils sont nombreux, plus il y a de lumières.',
      'नीचे की हर रोशनी मुसलमानों के एक समूह को दिखाती है; जितने ज़्यादा लोग, उतनी ज़्यादा रोशनियाँ।',
      'Ogni luce in basso rappresenta un gruppo di musulmani; più sono, più luci ci sono.',
      'نیچے ہر روشنی مسلمانوں کے ایک گروہ کو ظاہر کرتی ہے؛ جتنے زیادہ لوگ، اتنی زیادہ روشنیاں۔',
    ],
    'play': ['تشغيل الرحلة', 'Play the journey', 'Reproducir el viaje', 'پخش سفر', 'Lancer le voyage', 'सफ़र चलाएँ', 'Avvia il viaggio', 'سفر چلائیں'],
    'pause': ['إيقاف مؤقت', 'Pause', 'Pausa', 'توقف', 'Pause', 'रोकें', 'Pausa', 'روکیں'],
    'next': ['التالي', 'Next', 'Siguiente', 'بعدی', 'Suivant', 'अगला', 'Avanti', 'اگلا'],
    'prev': ['السابق', 'Previous', 'Anterior', 'قبلی', 'Précédent', 'पिछला', 'Indietro', 'پچھلا'],
    'share': ['شارك هذه المحطة', 'Share this station', 'Compartir esta parada', 'اشتراک‌گذاری این ایستگاه', 'Partager cette étape', 'यह पड़ाव शेयर करें', 'Condividi questa tappa', 'یہ مرحلہ شیئر کریں'],
    'swipe': [
      'اسحب الصورة للتنقّل بين المحطات',
      'Swipe the picture to move between stations',
      'Desliza la imagen para moverte entre paradas',
      'برای جابه‌جایی میان ایستگاه‌ها تصویر را بکشید',
      'Glissez l’image pour passer d’une étape à l’autre',
      'पड़ावों के बीच जाने के लिए तस्वीर को स्वाइप करें',
      'Scorri l’immagine per spostarti tra le tappe',
      'مراحل کے درمیان جانے کے لیے تصویر کو سوائپ کریں',
    ],
    'info_title': ['قبل أن تبدأ', 'Before you begin', 'Antes de empezar', 'پیش از آغاز', 'Avant de commencer', 'शुरू करने से पहले', 'Prima di iniziare', 'شروع کرنے سے پہلے'],
    'info_body': [
      'هذه رحلة مصوّرة مبسّطة لتقريب المعنى وأخذ العبرة، يستمتع بها الصغار والكبار.\n\n'
          '• لا تُصوَّر فيها ذاتُ النبي ﷺ ولا أحدٌ من الصحابة رضي الله عنهم؛ المشاهد رموز ولوحات من وحي الخيال، لا تدّعي الدقة التاريخية أو الجغرافية.\n'
          '• النصوص على أشهر ما ورد في كتب السيرة والتاريخ، وقد يختلف المؤرخون في بعض التفاصيل.\n'
          '• الأعداد: ما رُوي في المصادر (كجيوش الغزوات) يُذكر كما هو، أما غيره فتقدير تقريبي من الباحثين وليس إحصاءً رسميًا، وتتفاوت التقديرات خاصةً في القرون الأولى.\n'
          '• التواريخ الهجرية والميلادية تقريبية في بعضها.\n\n'
          'للتوسّع راجع كتب السيرة وأهل العلم.',
      'This is a simplified illustrated journey to bring the meaning closer and draw the lesson, for young and old.\n\n'
          '• The Prophet ﷺ and the Companions (may Allah be pleased with them) are never depicted; the scenes are symbolic, imaginary paintings and make no claim to historical or geographical accuracy.\n'
          '• The texts follow the best-known accounts in the books of Sirah and history; historians may differ on some details.\n'
          '• Numbers: figures reported in the sources (such as the armies of the battles) are given as reported; all others are rough scholarly estimates, not an official census, and estimates differ especially for the early centuries.\n'
          '• Some Hijri and Gregorian dates are approximate.\n\n'
          'To go deeper, consult the books of Sirah and people of knowledge.',
      'Este es un viaje ilustrado y simplificado para acercar el significado y extraer la enseñanza, para pequeños y mayores.\n\n'
          '• Nunca se representa al Profeta ﷺ ni a los Compañeros (que Allah esté complacido con ellos); las escenas son pinturas simbólicas e imaginarias, sin pretensión de exactitud histórica o geográfica.\n'
          '• Los textos siguen los relatos más conocidos de los libros de la Sira y la historia; los historiadores pueden diferir en algunos detalles.\n'
          '• Cifras: las que transmiten las fuentes (como los ejércitos de las batallas) se dan tal cual; las demás son estimaciones aproximadas de investigadores, no un censo oficial, y varían sobre todo en los primeros siglos.\n'
          '• Algunas fechas hégiras y gregorianas son aproximadas.\n\n'
          'Para profundizar, consulta los libros de la Sira y a las personas de conocimiento.',
      'این سفری تصویری و ساده است برای نزدیک‌تر کردن معنا و گرفتن درس، برای کوچک و بزرگ.\n\n'
          '• پیامبر ﷺ و یاران (رضی‌الله‌عنهم) هرگز تصویر نمی‌شوند؛ صحنه‌ها نقاشی‌هایی نمادین و خیالی‌اند و ادعای دقت تاریخی یا جغرافیایی ندارند.\n'
          '• متن‌ها بر مشهورترین روایت‌های کتاب‌های سیره و تاریخ استوارند و مورخان در برخی جزئیات اختلاف دارند.\n'
          '• اعداد: آنچه منابع نقل کرده‌اند (مانند سپاه‌های غزوات) همان‌گونه آمده؛ بقیه برآوردهای تقریبی پژوهشگران است نه سرشماری رسمی، و برآوردها به‌ویژه برای سده‌های نخست متفاوت است.\n'
          '• برخی تاریخ‌های هجری و میلادی تقریبی‌اند.\n\n'
          'برای مطالعهٔ بیشتر به کتاب‌های سیره و اهل علم مراجعه کنید.',
      'Ceci est un voyage illustré et simplifié pour rapprocher le sens et en tirer la leçon, pour petits et grands.\n\n'
          '• Le Prophète ﷺ et les Compagnons (qu’Allah soit satisfait d’eux) ne sont jamais représentés ; les scènes sont des tableaux symboliques et imaginaires, sans prétention d’exactitude historique ou géographique.\n'
          '• Les textes suivent les récits les plus connus des livres de la Sîra et d’histoire ; les historiens peuvent diverger sur certains détails.\n'
          '• Chiffres : ceux rapportés par les sources (comme les armées des batailles) sont donnés tels quels ; les autres sont des estimations approximatives de chercheurs, pas un recensement officiel, et varient surtout pour les premiers siècles.\n'
          '• Certaines dates hégiriennes et grégoriennes sont approximatives.\n\n'
          'Pour approfondir, consultez les livres de la Sîra et les gens de science.',
      'यह एक सरल, सचित्र सफ़र है जो बात को क़रीब लाने और सबक़ लेने के लिए है, बच्चों और बड़ों दोनों के लिए।\n\n'
          '• नबी ﷺ और सहाबा (रज़ि.) की तस्वीर कभी नहीं बनाई जाती; दृश्य प्रतीकात्मक और काल्पनिक चित्र हैं और ऐतिहासिक या भौगोलिक सटीकता का दावा नहीं करते।\n'
          '• लेख सीरत और इतिहास की किताबों के मशहूर बयानों पर आधारित हैं; कुछ तफ़सीलात में इतिहासकारों में फ़र्क़ है।\n'
          '• संख्याएँ: स्रोतों में रिवायत की गई संख्याएँ (जैसे जंगों की फ़ौजें) वैसी ही दी गई हैं; बाक़ी शोधकर्ताओं के मोटे अनुमान हैं, सरकारी जनगणना नहीं, और ख़ासकर शुरुआती सदियों के अनुमानों में फ़र्क़ है।\n'
          '• कुछ हिजरी और ईस्वी तारीख़ें लगभग हैं।\n\n'
          'ज़्यादा जानने के लिए सीरत की किताबें और अहले-इल्म देखें।',
      'Questo è un viaggio illustrato e semplificato per avvicinare il significato e trarne l’insegnamento, per grandi e piccoli.\n\n'
          '• Il Profeta ﷺ e i Compagni (che Allah sia soddisfatto di loro) non sono mai raffigurati; le scene sono dipinti simbolici e immaginari, senza pretesa di esattezza storica o geografica.\n'
          '• I testi seguono i racconti più noti dei libri di Sira e di storia; gli storici possono divergere su alcuni dettagli.\n'
          '• Numeri: quelli riportati dalle fonti (come gli eserciti delle battaglie) sono dati così come sono; gli altri sono stime approssimative di studiosi, non un censimento ufficiale, e variano soprattutto per i primi secoli.\n'
          '• Alcune date dell’Egira e gregoriane sono approssimative.\n\n'
          'Per approfondire, consulta i libri di Sira e le persone di scienza.',
      'یہ ایک سادہ، تصویری سفر ہے تاکہ بات قریب ہو اور سبق ملے، بچوں اور بڑوں دونوں کے لیے۔\n\n'
          '• نبی ﷺ اور صحابہ رضی اللہ عنہم کی تصویر کبھی نہیں بنائی جاتی؛ مناظر علامتی اور خیالی تصویریں ہیں اور تاریخی یا جغرافیائی درستی کا دعویٰ نہیں کرتے۔\n'
          '• تحریریں سیرت اور تاریخ کی کتابوں کے مشہور ترین بیانات پر مبنی ہیں؛ بعض تفصیلات میں مؤرخین کا اختلاف ہے۔\n'
          '• اعداد: ذرائع میں روایت شدہ اعداد (جیسے جنگوں کے لشکر) جوں کے توں دیے گئے ہیں؛ باقی محققین کے موٹے اندازے ہیں، سرکاری مردم شماری نہیں، اور خاص طور پر ابتدائی صدیوں کے اندازوں میں فرق ہے۔\n'
          '• کچھ ہجری اور عیسوی تاریخیں اندازاً ہیں۔\n\n'
          'مزید جاننے کے لیے سیرت کی کتابیں اور اہلِ علم سے رجوع کریں۔',
    ],
    'close': ['حسنًا', 'OK', 'Entendido', 'باشه', 'D’accord', 'ठीक है', 'OK', 'ٹھیک ہے'],
    'start': ['ابدأ من البداية', 'Start over', 'Empezar de nuevo', 'از ابتدا', 'Recommencer', 'शुरू से', 'Ricomincia', 'شروع سے'],
    'today': ['اليوم', 'Today', 'Hoy', 'امروز', 'Aujourd’hui', 'आज', 'Oggi', 'آج'],
  };
}
