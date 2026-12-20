import 'package:flutter/widgets.dart';

/// A translatable text: language code -> text. Missing languages fall back to
/// English, then Arabic. To translate the whole feature, just add keys
/// (es, fr, fa, ur, hi, it ...) to the maps — no widget or painter changes.
typedef Tr = Map<String, String>;

/// Localization helper for "Prophets of Allah".
class PL {
  PL._();

  static const langs = ['ar', 'en', 'es', 'fa', 'fr', 'hi', 'it', 'ur'];
  static const _rtl = {'ar', 'fa', 'ur'};

  static String code(BuildContext c) => Localizations.localeOf(c).languageCode;
  static bool isRtl(BuildContext c) => _rtl.contains(code(c));
  static bool rtlCode(String code) => _rtl.contains(code);

  static String pick(Tr m, String code) => m[code] ?? m['en'] ?? m['ar'] ?? '';
  static String tr(BuildContext c, Tr m) => pick(m, code(c));

  static String ui(BuildContext c, String key) {
    final row = _ui[key];
    if (row == null) return key;
    return pick(row, code(c));
  }

  static String uiCode(String key, String code) {
    final row = _ui[key];
    return row == null ? key : pick(row, code);
  }

  /// Digits in the user's script (Arabic-Indic for ar / ur, Persian for fa).
  static String num(String code, int n) {
    final s = n.toString();
    if (code == 'ar' || code == 'ur') {
      const d = '٠١٢٣٤٥٦٧٨٩';
      return s.replaceAllMapped(RegExp(r'\d'), (m) => d[int.parse(m[0]!)]);
    }
    if (code == 'fa') {
      const d = '۰۱۲۳۴۵۶۷۸۹';
      return s.replaceAllMapped(RegExp(r'\d'), (m) => d[int.parse(m[0]!)]);
    }
    return s;
  }

  static final Map<String, Tr> _ui = {
    'menu_title': {
      'ar': 'قصص الأنبياء (تفاعلي)',
      'en': 'Stories of the Prophets',
      'es': 'Historias de los Profetas',
      'fa': 'داستان پیامبران',
      'fr': 'Récits des Prophètes',
      'hi': 'पैगंबरों की कहानियाँ',
      'it': 'Storie dei Profeti',
      'ur': 'انبیاء کے قصے',
    },
    'menu_sub': {
      'ar': 'مشاهد سينمائية وتحديات وجوائز — تبدأ بسيدنا نوح',
      'en': 'Cinematic scenes, challenges and rewards — starting with Noah',
      'es': 'Escenas cinematográficas, retos y premios: empezamos con Noé',
      'fa': 'صحنه‌های سینمایی، چالش و جایزه — با نوح آغاز می‌شود',
      'fr': 'Scènes cinématographiques, défis et récompenses — dès Noé',
      'hi': 'सिनेमाई दृश्य, चुनौतियाँ और इनाम — नूह से शुरुआत',
      'it': 'Scene cinematografiche, sfide e premi: si parte da Noè',
      'ur': 'فلمی مناظر، چیلنج اور انعامات — نوح علیہ السلام سے آغاز',
    },
    'hub_title': {
      'ar': 'أنبياء الله',
      'en': 'Prophets of Allah',
      'es': 'Profetas de Dios',
      'fa': 'پیامبران خدا',
      'fr': 'Prophètes de Dieu',
      'hi': 'अल्लाह के पैगंबर',
      'it': 'Profeti di Dio',
      'ur': 'اللہ کے انبیاء',
    },
    'imagined_badge': {
      'ar': 'مشهد تخيّلي',
      'en': 'Imaginary scene',
      'es': 'Escena imaginaria',
      'fa': 'صحنهٔ خیالی',
      'fr': 'Scène imaginaire',
      'hi': 'काल्पनिक दृश्य',
      'it': 'Scena immaginaria',
      'ur': 'تخیلی منظر',
    },
    'imagined_note': {
      'ar': 'كل المشاهد تخيّلية للتوضيح فقط. لا تُصوَّر ملامح الأنبياء؛ يظهر نبيّ الله نوح عليه السلام جسدَ نورٍ بلا ملامح.',
      'en': 'All scenes are imaginary illustrations. Prophets are never depicted with faces — Noah (peace be upon him) appears only as a body of light.',
      'es': 'Todas las escenas son ilustraciones imaginarias. Los profetas no se representan con rostro: Noé (la paz sea con él) aparece solo como un cuerpo de luz.',
      'fa': 'همهٔ صحنه‌ها تصویرسازی خیالی‌اند. پیامبران بدون چهره نشان داده می‌شوند؛ نوح (ع) فقط پیکری از نور است.',
      'fr': 'Toutes les scènes sont des illustrations imaginaires. Les prophètes n’ont jamais de visage : Noé (paix sur lui) n’apparaît que comme un corps de lumière.',
      'hi': 'सभी दृश्य केवल काल्पनिक चित्रण हैं। पैगंबरों का चेहरा नहीं दिखाया जाता; नूह (अलैहिस्सलाम) केवल नूर के रूप में दिखते हैं।',
      'it': 'Tutte le scene sono illustrazioni immaginarie. I profeti non hanno mai un volto: Noè (la pace sia su di lui) appare solo come un corpo di luce.',
      'ur': 'تمام مناظر محض تخیلی تصویریں ہیں۔ انبیاء کے چہرے نہیں دکھائے جاتے؛ نوح علیہ السلام صرف نور کے پیکر کے طور پر نظر آتے ہیں۔',
    },
    'noah': {
      'ar': 'نوح عليه السلام',
      'en': 'Noah (peace be upon him)',
      'es': 'Noé (la paz sea con él)',
      'fa': 'نوح (ع)',
      'fr': 'Noé (paix sur lui)',
      'hi': 'नूह (अलैहिस्सलाम)',
      'it': 'Noè (la pace sia su di lui)',
      'ur': 'نوح علیہ السلام',
    },
    'noah_tag': {
      'ar': 'أول رسول إلى أهل الأرض',
      'en': 'The first messenger to the people of the earth',
      'es': 'El primer mensajero a los habitantes de la tierra',
      'fa': 'نخستین رسول به مردم زمین',
      'fr': 'Le premier messager aux habitants de la terre',
      'hi': 'धरती वालों की ओर पहला रसूल',
      'it': 'Il primo messaggero agli abitanti della terra',
      'ur': 'اہلِ زمین کی طرف پہلے رسول',
    },
    'start': {
      'ar': 'ابدأ القصة',
      'en': 'Start the story',
      'es': 'Empezar la historia',
      'fa': 'شروع داستان',
      'fr': 'Commencer le récit',
      'hi': 'कहानी शुरू करें',
      'it': 'Inizia la storia',
      'ur': 'قصہ شروع کریں',
    },
    'resume': {
      'ar': 'أكمل القصة',
      'en': 'Continue the story',
      'es': 'Continuar la historia',
      'fa': 'ادامهٔ داستان',
      'fr': 'Reprendre le récit',
      'hi': 'कहानी जारी रखें',
      'it': 'Continua la storia',
      'ur': 'قصہ جاری رکھیں',
    },
    'soon': {
      'ar': 'قريبًا',
      'en': 'Soon',
      'es': 'Pronto',
      'fa': 'به‌زودی',
      'fr': 'Bientôt',
      'hi': 'जल्द',
      'it': 'Presto',
      'ur': 'جلد',
    },
    'locked_msg': {
      'ar': 'مقفولة حاليًا — ستُفتح قريبًا بإذن الله',
      'en': 'Locked for now — opening soon, God willing',
      'es': 'Bloqueado por ahora: se abrirá pronto, si Dios quiere',
      'fa': 'فعلاً قفل است — به‌زودی، اگر خدا بخواهد',
      'fr': 'Verrouillé pour l’instant — bientôt, si Dieu le veut',
      'hi': 'फ़िलहाल बंद — जल्द खुलेगा, इन शा अल्लाह',
      'it': 'Bloccato per ora: presto, a Dio piacendo',
      'ur': 'فی الحال بند — جلد کھلے گا، ان شاء اللہ',
    },
    'stars': {
      'ar': 'النجوم', 'en': 'Stars', 'es': 'Estrellas', 'fa': 'ستاره‌ها',
      'fr': 'Étoiles', 'hi': 'सितारे', 'it': 'Stelle', 'ur': 'ستارے',
    },
    'xp': {
      'ar': 'النقاط', 'en': 'Points', 'es': 'Puntos', 'fa': 'امتیاز',
      'fr': 'Points', 'hi': 'अंक', 'it': 'Punti', 'ur': 'پوائنٹس',
    },
    'level': {
      'ar': 'المستوى', 'en': 'Level', 'es': 'Nivel', 'fa': 'سطح',
      'fr': 'Niveau', 'hi': 'स्तर', 'it': 'Livello', 'ur': 'درجہ',
    },
    'badges': {
      'ar': 'الأوسمة', 'en': 'Badges', 'es': 'Insignias', 'fa': 'نشان‌ها',
      'fr': 'Badges', 'hi': 'बैज', 'it': 'Distintivi', 'ur': 'تمغے',
    },
    'prophets': {
      'ar': 'الأنبياء', 'en': 'Prophets', 'es': 'Profetas', 'fa': 'پیامبران',
      'fr': 'Prophètes', 'hi': 'पैगंबर', 'it': 'Profeti', 'ur': 'انبیاء',
    },
    'scene': {
      'ar': 'المشهد', 'en': 'Scene', 'es': 'Escena', 'fa': 'صحنه',
      'fr': 'Scène', 'hi': 'दृश्य', 'it': 'Scena', 'ur': 'منظر',
    },
    'chapters': {
      'ar': 'مشاهد القصة', 'en': 'Story scenes', 'es': 'Escenas', 'fa': 'صحنه‌ها',
      'fr': 'Scènes', 'hi': 'दृश्य', 'it': 'Scene', 'ur': 'مناظر',
    },
    'challenge': {
      'ar': 'تحدّي المشهد',
      'en': 'Scene challenge',
      'es': 'Reto de la escena',
      'fa': 'چالش صحنه',
      'fr': 'Défi de la scène',
      'hi': 'दृश्य की चुनौती',
      'it': 'Sfida della scena',
      'ur': 'منظر کا چیلنج',
    },
    'next_scene': {
      'ar': 'المشهد التالي', 'en': 'Next scene', 'es': 'Siguiente escena',
      'fa': 'صحنهٔ بعد', 'fr': 'Scène suivante', 'hi': 'अगला दृश्य',
      'it': 'Scena successiva', 'ur': 'اگلا منظر',
    },
    'replay': {
      'ar': 'أعد المشهد', 'en': 'Replay', 'es': 'Repetir', 'fa': 'پخش دوباره',
      'fr': 'Revoir', 'hi': 'फिर से देखें', 'it': 'Rivedi', 'ur': 'دوبارہ دیکھیں',
    },
    'finish': {
      'ar': 'أنهِ القصة', 'en': 'Finish the story', 'es': 'Terminar la historia',
      'fa': 'پایان داستان', 'fr': 'Terminer le récit', 'hi': 'कहानी पूरी करें',
      'it': 'Concludi la storia', 'ur': 'قصہ مکمل کریں',
    },
    'locked_scene': {
      'ar': 'أكمل المشهد السابق أولًا',
      'en': 'Finish the previous scene first',
      'es': 'Termina antes la escena anterior',
      'fa': 'ابتدا صحنهٔ قبل را تمام کنید',
      'fr': 'Terminez d’abord la scène précédente',
      'hi': 'पहले पिछला दृश्य पूरा करें',
      'it': 'Prima completa la scena precedente',
      'ur': 'پہلے پچھلا منظر مکمل کریں',
    },
    'did_you_know': {
      'ar': 'هل تعلم؟', 'en': 'Did you know?', 'es': '¿Sabías que…?',
      'fa': 'می‌دانستید؟', 'fr': 'Le saviez-vous ?', 'hi': 'क्या आप जानते हैं?',
      'it': 'Lo sapevi?', 'ur': 'کیا آپ جانتے ہیں؟',
    },
    'verse': {
      'ar': 'قال تعالى', 'en': 'God says', 'es': 'Dice Dios', 'fa': 'خداوند می‌فرماید',
      'fr': 'Dieu dit', 'hi': 'अल्लाह फ़रमाता है', 'it': 'Dio dice', 'ur': 'اللہ فرماتا ہے',
    },
    'meaning': {
      'ar': 'المعنى', 'en': 'Meaning', 'es': 'Significado', 'fa': 'مفهوم',
      'fr': 'Sens', 'hi': 'भावार्थ', 'it': 'Significato', 'ur': 'مفہوم',
    },
    'tap_hammer': {
      'ar': 'اضغط على المشهد لتطرق مع نوح 🔨',
      'en': 'Tap the scene to hammer with Noah 🔨',
      'es': 'Toca la escena para martillar con Noé 🔨',
      'fa': 'روی صحنه بزنید تا با نوح چکش بزنید 🔨',
      'fr': 'Touchez la scène pour marteler avec Noé 🔨',
      'hi': 'नूह के साथ हथौड़ा चलाने के लिए दृश्य पर टैप करें 🔨',
      'it': 'Tocca la scena per martellare con Noè 🔨',
      'ur': 'نوح کے ساتھ ہتھوڑا چلانے کے لیے منظر پر ٹیپ کریں 🔨',
    },
    'years': {
      'ar': 'سنة', 'en': 'years', 'es': 'años', 'fa': 'سال',
      'fr': 'ans', 'hi': 'वर्ष', 'it': 'anni', 'ur': 'سال',
    },
    'quiz_of': {
      'ar': 'السؤال', 'en': 'Question', 'es': 'Pregunta', 'fa': 'پرسش',
      'fr': 'Question', 'hi': 'प्रश्न', 'it': 'Domanda', 'ur': 'سوال',
    },
    'correct': {
      'ar': 'أحسنت! إجابة صحيحة', 'en': 'Well done! Correct', 'es': '¡Bien! Correcto',
      'fa': 'آفرین! درست است', 'fr': 'Bravo ! Exact', 'hi': 'शाबाश! सही उत्तर',
      'it': 'Bravo! Esatto', 'ur': 'شاباش! درست جواب',
    },
    'wrong': {
      'ar': 'ليست هذه الإجابة', 'en': 'Not quite', 'es': 'No exactamente',
      'fa': 'نه، این نبود', 'fr': 'Pas tout à fait', 'hi': 'यह सही नहीं',
      'it': 'Non proprio', 'ur': 'یہ جواب درست نہیں',
    },
    'next': {
      'ar': 'التالي', 'en': 'Next', 'es': 'Siguiente', 'fa': 'بعدی',
      'fr': 'Suivant', 'hi': 'अगला', 'it': 'Avanti', 'ur': 'اگلا',
    },
    'see_result': {
      'ar': 'اعرف نتيجتك', 'en': 'See my result', 'es': 'Ver mi resultado',
      'fa': 'دیدن نتیجه', 'fr': 'Voir mon résultat', 'hi': 'नतीजा देखें',
      'it': 'Vedi il risultato', 'ur': 'نتیجہ دیکھیں',
    },
    'score': {
      'ar': 'النتيجة', 'en': 'Score', 'es': 'Puntuación', 'fa': 'نتیجه',
      'fr': 'Score', 'hi': 'स्कोर', 'it': 'Punteggio', 'ur': 'نتیجہ',
    },
    'earned_badge': {
      'ar': 'وسام جديد!', 'en': 'New badge!', 'es': '¡Nueva insignia!',
      'fa': 'نشان جدید!', 'fr': 'Nouveau badge !', 'hi': 'नया बैज!',
      'it': 'Nuovo distintivo!', 'ur': 'نیا تمغہ!',
    },
    'done': {
      'ar': 'تم', 'en': 'Done', 'es': 'Hecho', 'fa': 'تمام',
      'fr': 'Terminé', 'hi': 'हो गया', 'it': 'Fatto', 'ur': 'مکمل',
    },
    'final_quiz': {
      'ar': 'التحدّي الختامي', 'en': 'Final challenge', 'es': 'Reto final',
      'fa': 'چالش پایانی', 'fr': 'Défi final', 'hi': 'अंतिम चुनौती',
      'it': 'Sfida finale', 'ur': 'آخری چیلنج',
    },
    'final_quiz_sub': {
      'ar': '١٠ أسئلة من كل القصة',
      'en': '10 questions from the whole story',
      'es': '10 preguntas de toda la historia',
      'fa': '۱۰ پرسش از کل داستان',
      'fr': '10 questions sur tout le récit',
      'hi': 'पूरी कहानी से 10 प्रश्न',
      'it': '10 domande su tutta la storia',
      'ur': 'پورے قصے سے ۱۰ سوال',
    },
    'pairs_game': {
      'ar': 'لعبة الأزواج', 'en': 'Pairs game', 'es': 'Juego de parejas',
      'fa': 'بازی جفت‌ها', 'fr': 'Jeu des paires', 'hi': 'जोड़ियों का खेल',
      'it': 'Gioco delle coppie', 'ur': 'جوڑوں کا کھیل',
    },
    'pairs_sub': {
      'ar': '«من كل زوجين اثنين» — اجمع الأزواج قبل الطوفان',
      'en': '“Two of every kind” — match the pairs before the flood',
      'es': '«De cada especie, dos»: une las parejas antes del diluvio',
      'fa': '«از هر نوع دو تا» — جفت‌ها را پیش از طوفان پیدا کنید',
      'fr': '« Deux de chaque espèce » — trouvez les paires avant le déluge',
      'hi': '«हर जोड़े में से दो» — तूफ़ान से पहले जोड़ियाँ मिलाएँ',
      'it': '«Due per ogni specie»: abbina le coppie prima del diluvio',
      'ur': '«ہر جوڑے میں سے دو» — طوفان سے پہلے جوڑے ملائیں',
    },
    'moves': {
      'ar': 'المحاولات', 'en': 'Moves', 'es': 'Movimientos', 'fa': 'حرکت‌ها',
      'fr': 'Coups', 'hi': 'चालें', 'it': 'Mosse', 'ur': 'چالیں',
    },
    'best': {
      'ar': 'أفضل نتيجة', 'en': 'Best', 'es': 'Mejor', 'fa': 'بهترین',
      'fr': 'Meilleur', 'hi': 'सर्वश्रेष्ठ', 'it': 'Migliore', 'ur': 'بہترین',
    },
    'lessons': {
      'ar': 'دروس من القصة', 'en': 'Lessons from the story', 'es': 'Lecciones de la historia',
      'fa': 'درس‌های داستان', 'fr': 'Leçons du récit', 'hi': 'कहानी से सीख',
      'it': 'Lezioni dalla storia', 'ur': 'قصے کے اسباق',
    },
    'duas': {
      'ar': 'أدعية سيدنا نوح', 'en': 'Prayers of Noah', 'es': 'Súplicas de Noé',
      'fa': 'دعاهای نوح', 'fr': 'Invocations de Noé', 'hi': 'नूह की दुआएँ',
      'it': 'Invocazioni di Noè', 'ur': 'نوح علیہ السلام کی دعائیں',
    },
    'facts': {
      'ar': 'ما نعرفه وما لم يُحدَّد', 'en': 'What is known — and what is not',
      'es': 'Lo que se sabe y lo que no', 'fa': 'آنچه می‌دانیم و آنچه معلوم نیست',
      'fr': 'Ce que l’on sait — et ce qui n’est pas précisé', 'hi': 'क्या ज्ञात है और क्या नहीं',
      'it': 'Ciò che si sa e ciò che non è precisato', 'ur': 'کیا معلوم ہے اور کیا نہیں',
    },
    'story_done': {
      'ar': 'أتممتَ قصة نوح عليه السلام', 'en': 'You completed the story of Noah',
      'es': 'Completaste la historia de Noé', 'fa': 'داستان نوح را تمام کردید',
      'fr': 'Vous avez terminé le récit de Noé', 'hi': 'आपने नूह की कहानी पूरी की',
      'it': 'Hai completato la storia di Noè', 'ur': 'آپ نے نوح علیہ السلام کا قصہ مکمل کیا',
    },
    'next_prophet': {
      'ar': 'النبي التالي سيُفتح قريبًا بإذن الله',
      'en': 'The next prophet opens soon, God willing',
      'es': 'El siguiente profeta se abrirá pronto, si Dios quiere',
      'fa': 'پیامبر بعدی به‌زودی گشوده می‌شود، ان‌شاءالله',
      'fr': 'Le prochain prophète s’ouvrira bientôt, si Dieu le veut',
      'hi': 'अगले पैगंबर जल्द खुलेंगे, इन शा अल्लाह',
      'it': 'Il prossimo profeta si aprirà presto, a Dio piacendo',
      'ur': 'اگلے نبی جلد کھلیں گے، ان شاء اللہ',
    },
    'back_hub': {
      'ar': 'العودة للأنبياء', 'en': 'Back to prophets', 'es': 'Volver a los profetas',
      'fa': 'بازگشت به پیامبران', 'fr': 'Retour aux prophètes', 'hi': 'पैगंबरों पर वापस',
      'it': 'Torna ai profeti', 'ur': 'انبیاء پر واپس',
    },
    'sources_note': {
      'ar': 'المصادر: القرآن الكريم وصحيح البخاري، مع الاستئناس بتفسير ابن كثير والطبري. ما لم يثبت لم نذكره كحقيقة.',
      'en': 'Sources: the Qur’an and Sahih al-Bukhari, with Ibn Kathir and al-Tabari for context. Unverified details are not presented as fact.',
      'es': 'Fuentes: el Corán y Sahih al-Bujari, con Ibn Kazir y al-Tabari como contexto. Los detalles no verificados no se presentan como hechos.',
      'fa': 'منابع: قرآن کریم و صحیح بخاری، با بهره از تفسیر ابن کثیر و طبری. جزئیات ثابت‌نشده به‌عنوان حقیقت ذکر نشده‌اند.',
      'fr': 'Sources : le Coran et Sahih al-Boukhari, avec Ibn Kathir et al-Tabari pour le contexte. Les détails non vérifiés ne sont pas présentés comme des faits.',
      'hi': 'स्रोत: क़ुरआन और सहीह बुख़ारी, संदर्भ के लिए इब्न कसीर और तबरी। अप्रमाणित विवरण तथ्य के रूप में नहीं दिए गए हैं।',
      'it': 'Fonti: il Corano e Sahih al-Bukhari, con Ibn Kathir e al-Tabari per il contesto. I dettagli non verificati non sono presentati come fatti.',
      'ur': 'مآخذ: قرآنِ کریم اور صحیح بخاری، سیاق کے لیے تفسیر ابنِ کثیر اور طبری۔ غیر ثابت شدہ تفصیلات کو حقیقت کے طور پر بیان نہیں کیا گیا۔',
    },
    'quizzes': {
      'ar': 'الاختبارات', 'en': 'Quizzes', 'es': 'Cuestionarios', 'fa': 'آزمون‌ها',
      'fr': 'Quiz', 'hi': 'प्रश्नोत्तरी', 'it': 'Quiz', 'ur': 'امتحانات',
    },
    'quizzes_sub': {
      'ar': 'اختبر معلوماتك عن كل مشهد',
      'en': 'Test what you learned from each scene',
      'es': 'Pon a prueba lo aprendido en cada escena',
      'fa': 'آموخته‌هایتان را از هر صحنه بسنجید',
      'fr': 'Testez ce que vous avez retenu de chaque scène',
      'hi': 'हर दृश्य से सीखा हुआ परखें',
      'it': 'Metti alla prova ciò che hai imparato da ogni scena',
      'ur': 'ہر منظر سے سیکھا ہوا آزمائیں',
    },
    'play_scene_first': {
      'ar': 'شاهد المشهد أولًا', 'en': 'Watch the scene first', 'es': 'Mira primero la escena',
      'fa': 'ابتدا صحنه را ببینید', 'fr': 'Regardez d’abord la scène', 'hi': 'पहले दृश्य देखें',
      'it': 'Guarda prima la scena', 'ur': 'پہلے منظر دیکھیں',
    },
    'speed': {
      'ar': 'السرعة', 'en': 'Speed', 'es': 'Velocidad', 'fa': 'سرعت',
      'fr': 'Vitesse', 'hi': 'गति', 'it': 'Velocità', 'ur': 'رفتار',
    },
  };
}
