import 'package:flutter/widgets.dart';

import 'kaaba_history_data.dart';

/// Localization helper for "History of the Kaaba".
/// Supports every language of the app (ar, en, es, fa, fr, hi, it, ur); falls back to English.
/// All lists follow this order: ar, en, es, fa, fr, hi, it, ur.
class KaabaI18n {
  KaabaI18n._();

  static const _langs = ['ar', 'en', 'es', 'fa', 'fr', 'hi', 'it', 'ur'];

  static int idx(BuildContext c) {
    final i = _langs.indexOf(Localizations.localeOf(c).languageCode);
    return i < 0 ? 1 : i;
  }

  /// UI string for [key] in the current language.
  static String t(BuildContext c, String key) {
    final row = _ui[key];
    if (row == null) return key;
    return row[idx(c)];
  }

  static String title(BuildContext c, KaabaEra e) => e.title[idx(c)];
  static String date(BuildContext c, KaabaEra e) => e.date[idx(c)];
  static String who(BuildContext c, KaabaEra e) => e.who[idx(c)];
  static String body(BuildContext c, KaabaEra e) => e.body[idx(c)];
  static List<String> changes(BuildContext c, KaabaEra e) {
    final i = idx(c);
    return [for (final row in e.changes) row[i]];
  }

  static String kindLabel(BuildContext c, KaabaImageKind k) => t(
        c,
        switch (k) {
          KaabaImageKind.imagined => 'kind_imagined',
          KaabaImageKind.documented => 'kind_documented',
          KaabaImageKind.photographed => 'kind_photo',
        },
      );

  static String kindNote(BuildContext c, KaabaImageKind k) => t(
        c,
        switch (k) {
          KaabaImageKind.imagined => 'note_imagined',
          KaabaImageKind.documented => 'note_documented',
          KaabaImageKind.photographed => 'note_photo',
        },
      );

  // Order: ar, en, es, fa, fr, hi, it, ur
  static const Map<String, List<String>> _ui = {
    'menu_title': [
      'تاريخ الكعبة',
      'History of the Kaaba',
      'Historia de la Kaaba',
      'تاریخ کعبه',
      'Histoire de la Kaaba',
      'काबा का इतिहास',
      'Storia della Kaaba',
      'تاریخِ کعبہ',
    ],
    'menu_sub': [
      'من إبراهيم ﵇ إلى 2026 — تصوّرات فنية وصور موثّقة',
      'From Ibrahim to 2026 — artistic imaginations and documented images',
      'De Ibrahim a 2026: recreaciones artísticas e imágenes documentadas',
      'از ابراهیم تا ۲۰۲۶ — تصویرسازی هنری و تصاویر مستند',
      'D’Ibrahim à 2026 : reconstitutions artistiques et images documentées',
      'इब्राहीम से 2026 तक — कलात्मक कल्पनाएँ और प्रलेखित चित्र',
      'Da Ibrahim al 2026: ricostruzioni artistiche e immagini documentate',
      'ابراہیم سے 2026ء تک — فنی تصورات اور مستند تصاویر',
    ],
    'intro': [
      'لم تحتفظ الكعبة بالهيئة نفسها طوال تاريخها؛ فقد أُعيد بناؤها وترميمها مرات عدة مع بقاء مكانها ومكانتها. تعرض هذه الشاشة كل مرحلة مع نوع صورتها: تخيّلية أم موثّقة.',
      'The Kaaba has not kept the same form throughout its history; it was rebuilt and restored many times while its place and status remained. Each stage below shows what kind of image it has: imagined or documented.',
      'La Kaaba no ha conservado la misma forma a lo largo de su historia: fue reconstruida y restaurada varias veces, aunque su lugar y su rango permanecieron. Cada etapa indica qué tipo de imagen tiene: imaginada o documentada.',
      'کعبه در طول تاریخ همیشه یک شکل نداشته است؛ بارها بازسازی و مرمت شده، در حالی که جایگاه و منزلتش ثابت مانده است. هر مرحله نشان می‌دهد تصویرش خیالی است یا مستند.',
      'La Kaaba n’a pas gardé la même forme tout au long de son histoire : elle a été rebâtie et restaurée plusieurs fois, son emplacement et son rang demeurant. Chaque étape indique le type d’image : imaginée ou documentée.',
      'काबा का रूप पूरे इतिहास में एक जैसा नहीं रहा; उसकी जगह और हैसियत वही रही, पर उसे कई बार दोबारा बनाया और सँवारा गया। हर पड़ाव बताता है कि उसकी तस्वीर कल्पना है या प्रलेखित।',
      'La Kaaba non ha mantenuto la stessa forma nel corso della storia: è stata ricostruita e restaurata più volte, mentre luogo e rango sono rimasti. Ogni tappa indica il tipo di immagine: immaginata o documentata.',
      'کعبہ کی شکل پوری تاریخ میں ایک جیسی نہیں رہی؛ اس کی جگہ اور مقام وہی رہا مگر اسے کئی بار ازسرِنو بنایا اور سنوارا گیا۔ ہر مرحلہ بتاتا ہے کہ اس کی تصویر تخیلی ہے یا مستند۔',
    ],
    'kind_imagined': [
      'تصوّر فنّي تخيّلي',
      'Artistic imagination',
      'Recreación artística',
      'تصویرسازی خیالی',
      'Reconstitution imaginaire',
      'कलात्मक कल्पना',
      'Ricostruzione immaginaria',
      'فنی تخیل',
    ],
    'kind_documented': [
      'موثّق برسوم تاريخية',
      'Historical depictions',
      'Representaciones históricas',
      'مستند به نگاره‌های تاریخی',
      'Représentations historiques',
      'ऐतिहासिक चित्रण',
      'Raffigurazioni storiche',
      'تاریخی تصاویر پر مبنی',
    ],
    'kind_photo': [
      'حقيقي — توجد صور فوتوغرافية',
      'Real — photographs exist',
      'Real: existen fotografías',
      'واقعی — عکس موجود است',
      'Réel : des photographies existent',
      'असली — तस्वीरें मौजूद हैं',
      'Reale: esistono fotografie',
      'حقیقی — تصاویر موجود ہیں',
    ],
    'note_imagined': [
      'لا توجد صور أو رسومات معاصرة لهذه المرحلة؛ الرسم أدناه إعادة تخيّل توضيحية وليس دليلًا أثريًا.',
      'No contemporary images or drawings exist for this stage; the picture is an illustrative reimagining, not archaeological evidence.',
      'No existen imágenes ni dibujos de la época; la imagen es una recreación ilustrativa, no una prueba arqueológica.',
      'برای این مرحله تصویر یا نقشهٔ معاصر وجود ندارد؛ این تصویر بازآفرینی توضیحی است، نه سند باستان‌شناختی.',
      'Il n’existe aucune image ni dessin d’époque ; l’image est une recréation illustrative, pas une preuve archéologique.',
      'इस दौर की कोई समकालीन तस्वीर या चित्र नहीं है; यह चित्र केवल समझाने के लिए कल्पना है, पुरातात्विक सबूत नहीं।',
      'Non esistono immagini o disegni d’epoca; l’immagine è una ricostruzione illustrativa, non una prova archeologica.',
      'اس دور کی کوئی ہم عصر تصویر یا خاکہ موجود نہیں؛ یہ تصویر محض وضاحتی تخیل ہے، آثارِ قدیمہ کا ثبوت نہیں۔',
    ],
    'note_documented': [
      'توجد رسوم ونقوش ومنمنمات تاريخية لهذه المرحلة؛ الرسم أدناه توضيحي مبنيّ عليها.',
      'Historical drawings, engravings and miniatures exist for this stage; the picture is an illustration based on them.',
      'Existen dibujos, grabados y miniaturas históricos de esta etapa; la imagen es una ilustración basada en ellos.',
      'برای این مرحله نقاشی، نقش و مینیاتور تاریخی هست؛ این تصویر توضیحی بر پایهٔ آن‌هاست.',
      'Des dessins, gravures et miniatures historiques existent ; l’image est une illustration fondée sur eux.',
      'इस दौर के ऐतिहासिक चित्र, नक़्श और लघुचित्र मौजूद हैं; यह चित्र उन पर आधारित चित्रण है।',
      'Esistono disegni, incisioni e miniature storici; l’immagine è un’illustrazione basata su di essi.',
      'اس دور کی تاریخی تصاویر، نقوش اور منی ایچرز موجود ہیں؛ یہ تصویر ان پر مبنی وضاحتی خاکہ ہے۔',
    ],
    'note_photo': [
      'توجد صور فوتوغرافية حقيقية لهذه المرحلة؛ الرسم أدناه توضيحي مبسّط.',
      'Real photographs exist for this stage; the picture below is a simplified illustration.',
      'Existen fotografías reales de esta etapa; la imagen es una ilustración simplificada.',
      'برای این مرحله عکس‌های واقعی وجود دارد؛ تصویر زیر یک نگارهٔ ساده‌شده است.',
      'Il existe de vraies photographies de cette étape ; l’image ci-dessous est une illustration simplifiée.',
      'इस दौर की असली तस्वीरें मौजूद हैं; नीचे का चित्र एक सरल चित्रण है।',
      'Esistono fotografie reali di questa tappa; l’immagine qui sotto è un’illustrazione semplificata.',
      'اس دور کی حقیقی تصاویر موجود ہیں؛ نیچے کی تصویر ایک سادہ وضاحتی خاکہ ہے۔',
    ],
    'cap_photo': [
      'صورة حقيقية',
      'Real photograph',
      'Fotografía real',
      'عکس واقعی',
      'Photographie réelle',
      'असली तस्वीर',
      'Fotografia reale',
      'حقیقی تصویر',
    ],
    'cap_ai': [
      'تنبيه: صورة تخيّلية مولَّدة بالذكاء الاصطناعي — ليست صورة حقيقية',
      'Notice: AI-generated imagination — not a real image',
      'Aviso: imaginación generada por IA — no es una imagen real',
      'توجه: تصویر خیالی ساخته‌شده با هوش مصنوعی — عکس واقعی نیست',
      'Avis : image imaginaire générée par IA — pas une image réelle',
      'सूचना: एआई से बनी काल्पनिक छवि — असली तस्वीर नहीं',
      'Avviso: immagine immaginaria generata dall’IA — non è un’immagine reale',
      'انتباہ: مصنوعی ذہانت سے بنی تخیلی تصویر — حقیقی تصویر نہیں',
    ],
    'cap_imagined': [
      'تنبيه: رسم تخيّلي لا يمثّل صورة حقيقية — لا توجد صور لهذه المرحلة',
      'Notice: imaginary artwork, not a real image — no photographs exist for this stage',
      'Aviso: ilustración imaginaria, no una imagen real — no existen fotografías de esta etapa',
      'توجه: نگارهٔ خیالی است نه تصویر واقعی — برای این مرحله عکسی وجود ندارد',
      'Avis : illustration imaginaire, pas une image réelle — aucune photo n’existe pour cette étape',
      'सूचना: काल्पनिक चित्र, असली तस्वीर नहीं — इस दौर की कोई तस्वीर मौजूद नहीं',
      'Avviso: illustrazione immaginaria, non un’immagine reale — non esistono fotografie di questa tappa',
      'انتباہ: تخیلی خاکہ، حقیقی تصویر نہیں — اس دور کی کوئی تصویر موجود نہیں',
    ],
    'illustration': [
      'رسم توضيحي',
      'Illustration',
      'Ilustración',
      'تصویر توضیحی',
      'Illustration',
      'चित्रण',
      'Illustrazione',
      'وضاحتی خاکہ',
    ],
    'who': [
      'من بناها؟',
      'Who built it?',
      '¿Quién la construyó?',
      'سازنده',
      'Qui l’a construite ?',
      'किसने बनाया?',
      'Chi la costruì?',
      'کس نے بنایا؟',
    ],
    'changes': [
      'أبرز ما تغيّر',
      'What changed',
      'Qué cambió',
      'تغییرات مهم',
      'Ce qui a changé',
      'क्या बदला',
      'Cosa cambiò',
      'کیا بدلا',
    ],
    'filter_all': [
      'الكل',
      'All',
      'Todo',
      'همه',
      'Tout',
      'सब',
      'Tutto',
      'سب',
    ],
    'sources_title': [
      'المصادر والتنبيه',
      'Sources & note',
      'Fuentes y nota',
      'منابع و تذکر',
      'Sources et remarque',
      'स्रोत और ध्यान दें',
      'Fonti e nota',
      'ماخذ اور نوٹ',
    ],
    'sources_body': [
      'القرآن الكريم، صحيحا البخاري ومسلم، سيرة ابن هشام، تاريخ الطبري، أخبار مكة للأزرقي، وموسوعة السعودية، والمكتبة الوطنية القطرية.',
      'The Qur’an, Sahih al-Bukhari and Sahih Muslim, Sirat Ibn Hisham, Tarikh al-Tabari, Akhbar Makka by al-Azraqi, Saudipedia and the Qatar National Library.',
      'El Corán, Sahih al-Bujari y Sahih Muslim, la Sira de Ibn Hisham, Tarij de al-Tabari, Ajbar Makka de al-Azraqi, Saudipedia y la Biblioteca Nacional de Catar.',
      'قرآن کریم، صحیح بخاری و صحیح مسلم، سیرهٔ ابن هشام، تاریخ طبری، اخبار مکه ازرقی، سعودی‌پدیا و کتابخانهٔ ملی قطر.',
      'Le Coran, Sahih al-Boukhari et Sahih Muslim, la Sîra d’Ibn Hichâm, Tarikh d’al-Tabari, Akhbar Makka d’al-Azraqi, Saudipedia et la Bibliothèque nationale du Qatar.',
      'क़ुरआन, सहीह बुख़ारी व सहीह मुस्लिम, सीरत इब्न हिशाम, तारीख़ अल-तबरी, अज़रक़ी की अख़बार मक्का, सऊदीपीडिया और क़तर नेशनल लाइब्रेरी।',
      'Il Corano, Sahih al-Bukhari e Sahih Muslim, la Sira di Ibn Hisham, Tarikh di al-Tabari, Akhbar Makka di al-Azraqi, Saudipedia e la Biblioteca Nazionale del Qatar.',
      'قرآنِ مجید، صحیح بخاری و صحیح مسلم، سیرتِ ابن ہشام، تاریخِ طبری، ازرقی کی اخبارِ مکہ، سعودی پیڈیا اور قطر نیشنل لائبریری۔',
    ],
    'disclaimer': [
      'النصوص على أشهر الأقوال، وتواريخ ما قبل الإسلام تقريبية. يُنصح بمراجعتها عند أهل العلم.',
      'Texts follow the commonly cited accounts, and pre-Islamic dates are approximate. Scholarly review is recommended.',
      'Los textos siguen los relatos más difundidos y las fechas preislámicas son aproximadas. Se recomienda la revisión por parte de especialistas.',
      'متن‌ها بر پایهٔ مشهورترین روایت‌هاست و تاریخ‌های پیش از اسلام تقریبی است. بازبینی توسط اهل علم توصیه می‌شود.',
      'Les textes suivent les récits les plus courants et les dates préislamiques sont approximatives. Une relecture par des spécialistes est recommandée.',
      'पाठ सबसे प्रचलित रिवायतों पर आधारित हैं और इस्लाम-पूर्व तारीख़ें अनुमानित हैं। विद्वानों से जाँच करवाना उचित है।',
      'I testi seguono i resoconti più diffusi e le date preislamiche sono approssimative. Si raccomanda la revisione di esperti.',
      'متن مشہور ترین روایات پر مبنی ہے اور اسلام سے پہلے کی تاریخیں تقریبی ہیں۔ اہلِ علم سے جانچ کروانا مناسب ہے۔',
    ],
  };
}
