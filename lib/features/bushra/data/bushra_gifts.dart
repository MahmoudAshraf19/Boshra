import 'dart:math' as math;
import '../../quran/data/mood/mood_ayahs.dart';

/// What Bushra can bring back from her trips.
///
///  • Ayahs: only REFERENCES (surah, ayah) — the text is read from the bundled Quran, so it can never
///    be mistyped. The pool is the hand-picked, already reviewed set of `MoodAyahs`.
///  • Hadith: a short, closed list below. Each entry has its source book + number.
///
/// ⚠️ REVIEW BEFORE EVERY RELEASE: have a qualified person check the Arabic wording, the references
/// and the translations of this list. To add a hadith, add one `_Hadith(...)` row — never generate
/// religious text at runtime.
class _Hadith {
  final String key;
  final String ar;
  final String srcKey; // BushraStrings key: src_bukhari / src_muslim / src_both / src_tirmidhi
  final String ref;
  final Map<String, String> tr; // en, es, fr, it, fa, hi, ur
  const _Hadith(this.key, this.ar, this.srcKey, this.ref, this.tr);
}

class GiftContent {
  final String id; // 'a:SURAH:AYAH' or 'h:KEY'
  final bool isAyah;
  final int surah;
  final int ayah;
  final String? hadithAr;
  final String? srcKey;
  final String? ref;
  final Map<String, String>? _tr;
  const GiftContent._(this.id, this.isAyah, this.surah, this.ayah, this.hadithAr, this.srcKey, this.ref, this._tr);

  /// Translation of a hadith in [lang] (Arabic itself = the original, so null).
  String? translation(String lang) => _tr == null || lang == 'ar' ? null : (_tr[lang] ?? _tr['en']);
}

class BushraGifts {
  BushraGifts._();

  static const _hadith = <_Hadith>[
    _Hadith('niyyah', 'إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ', 'src_both', 'البخاري 1 · مسلم 1907', {'en': 'Actions are judged only by intentions.', 'es': 'Las acciones valen según las intenciones.', 'fr': 'Les actes ne valent que par les intentions.', 'it': 'Le azioni valgono solo in base alle intenzioni.', 'fa': 'ارزش کارها تنها به نیت‌هاست.', 'hi': 'कर्मों का दारोमदार नीयतों पर है।', 'ur': 'اعمال کا دارومدار نیتوں پر ہے۔'}),
    _Hadith('kind_word', 'وَالكَلِمَةُ الطَّيِّبَةُ صَدَقَةٌ', 'src_both', 'البخاري 2989 · مسلم 1009', {'en': 'A good word is charity.', 'es': 'Una buena palabra es caridad.', 'fr': 'Une bonne parole est une aumône.', 'it': 'Una buona parola è carità.', 'fa': 'سخن نیک صدقه است.', 'hi': 'अच्छी बात कहना सदक़ा है।', 'ur': 'اچھی بات کہنا صدقہ ہے۔'}),
    _Hadith('smile', 'تَبَسُّمُكَ فِي وَجْهِ أَخِيكَ لَكَ صَدَقَةٌ', 'src_tirmidhi', 'الترمذي 1956', {'en': 'Your smile in the face of your brother is charity.', 'es': 'Tu sonrisa ante tu hermano es caridad.', 'fr': 'Ton sourire au visage de ton frère est une aumône.', 'it': 'Il tuo sorriso al volto di tuo fratello è carità.', 'fa': 'لبخندت به روی برادرت صدقه است.', 'hi': 'अपने भाई के सामने मुस्कुराना तुम्हारे लिए सदक़ा है।', 'ur': 'اپنے بھائی کے سامنے مسکرانا تمہارے لیے صدقہ ہے۔'}),
    _Hadith('consistent', 'أَحَبُّ الأَعْمَالِ إِلَى اللَّهِ أَدْوَمُهَا وَإِنْ قَلَّ', 'src_both', 'البخاري 6464 · مسلم 783', {'en': 'The most beloved deeds to Allah are the most consistent, even if small.', 'es': 'Las obras más queridas por Allah son las más constantes, aunque sean pocas.', 'fr': 'Les actes les plus aimés d’Allah sont les plus réguliers, même s’ils sont petits.', 'it': 'Le azioni più amate da Allah sono le più costanti, anche se piccole.', 'fa': 'محبوب‌ترین کارها نزد خدا پایدارترین آنهاست، هرچند اندک باشد.', 'hi': 'अल्लाह को सबसे प्रिय वह अमल है जो लगातार हो, चाहे थोड़ा ही क्यों न हो।', 'ur': 'اللہ کو سب سے پسندیدہ عمل وہ ہے جو ہمیشہ کیا جائے، چاہے تھوڑا ہو۔'}),
    _Hadith('quran_best', 'خَيْرُكُمْ مَنْ تَعَلَّمَ القُرْآنَ وَعَلَّمَهُ', 'src_bukhari', 'البخاري 5027', {'en': 'The best of you are those who learn the Quran and teach it.', 'es': 'Los mejores de vosotros son quienes aprenden el Corán y lo enseñan.', 'fr': 'Les meilleurs d’entre vous sont ceux qui apprennent le Coran et l’enseignent.', 'it': 'I migliori tra voi sono coloro che imparano il Corano e lo insegnano.', 'fa': 'بهترین شما کسی است که قرآن را بیاموزد و بیاموزاند.', 'hi': 'तुम में सबसे बेहतर वह है जो क़ुरआन सीखे और सिखाए।', 'ur': 'تم میں بہترین وہ ہے جو قرآن سیکھے اور سکھائے۔'}),
    _Hadith('love_brother', 'لاَ يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لأَخِيهِ مَا يُحِبُّ لِنَفْسِهِ', 'src_both', 'البخاري 13 · مسلم 45', {'en': 'None of you truly believes until he loves for his brother what he loves for himself.', 'es': 'Ninguno de vosotros cree de verdad hasta que desea para su hermano lo que desea para sí.', 'fr': 'Nul d’entre vous ne croit vraiment tant qu’il n’aime pas pour son frère ce qu’il aime pour lui-même.', 'it': 'Nessuno di voi crede davvero finché non desidera per suo fratello ciò che desidera per sé.', 'fa': 'هیچ‌یک از شما ایمان نمی‌آورد تا آنچه برای خود می‌پسندد برای برادرش بپسندد.', 'hi': 'तुम में से कोई ईमान वाला नहीं हो सकता जब तक अपने भाई के लिए वही न चाहे जो अपने लिए चाहता है।', 'ur': 'تم میں سے کوئی مومن نہیں ہو سکتا جب تک اپنے بھائی کے لیے وہی نہ چاہے جو اپنے لیے چاہتا ہے۔'}),
    _Hadith('safe_tongue', 'المُسْلِمُ مَنْ سَلِمَ المُسْلِمُونَ مِنْ لِسَانِهِ وَيَدِهِ', 'src_both', 'البخاري 10 · مسلم 40', {'en': 'A Muslim is the one from whose tongue and hand people are safe.', 'es': 'Musulmán es aquel de cuya lengua y mano están a salvo los demás.', 'fr': 'Le musulman est celui dont la langue et la main épargnent les gens.', 'it': 'Il musulmano è colui dalla cui lingua e dalla cui mano gli altri sono al sicuro.', 'fa': 'مسلمان کسی است که مردم از زبان و دستش در امان باشند.', 'hi': 'मुसलमान वह है जिसकी ज़ुबान और हाथ से दूसरे मुसलमान सुरक्षित रहें।', 'ur': 'مسلمان وہ ہے جس کی زبان اور ہاتھ سے دوسرے مسلمان محفوظ رہیں۔'}),
    _Hadith('naseeha', 'الدِّينُ النَّصِيحَةُ', 'src_muslim', 'مسلم 55', {'en': 'The religion is sincere advice.', 'es': 'La religión es sinceridad en el consejo.', 'fr': 'La religion, c’est le conseil sincère.', 'it': 'La religione è consiglio sincero.', 'fa': 'دین، خیرخواهی است.', 'hi': 'दीन ख़ैरख़्वाही का नाम है।', 'ur': 'دین خیرخواہی کا نام ہے۔'}),
    _Hadith('mercy', 'مَنْ لاَ يَرْحَمْ لاَ يُرْحَمْ', 'src_both', 'البخاري 5997 · مسلم 2318', {'en': 'Whoever does not show mercy will not be shown mercy.', 'es': 'Quien no tiene misericordia no recibirá misericordia.', 'fr': 'Celui qui n’est pas miséricordieux ne recevra pas de miséricorde.', 'it': 'Chi non mostra misericordia non riceverà misericordia.', 'fa': 'هر که مهربانی نکند، مورد مهربانی قرار نگیرد.', 'hi': 'जो रहम नहीं करता उस पर रहम नहीं किया जाता।', 'ur': 'جو رحم نہیں کرتا اس پر رحم نہیں کیا جاتا۔'}),
    _Hadith('ease', 'يَسِّرُوا وَلاَ تُعَسِّرُوا، وَبَشِّرُوا وَلاَ تُنَفِّرُوا', 'src_both', 'البخاري 69 · مسلم 1734', {'en': 'Make things easy, not hard; give glad tidings, do not drive people away.', 'es': 'Facilitad y no dificultéis; dad buenas noticias y no ahuyentéis.', 'fr': 'Facilitez et ne compliquez pas ; annoncez de bonnes nouvelles et ne faites pas fuir.', 'it': 'Facilitate e non rendete difficile; date buone notizie e non allontanate.', 'fa': 'آسان بگیرید و سخت نگیرید؛ مژده دهید و دور نکنید.', 'hi': 'आसानी करो, सख़्ती न करो; ख़ुशख़बरी दो, नफ़रत न दिलाओ।', 'ur': 'آسانی کرو، تنگی نہ کرو؛ خوشخبری دو، نفرت نہ دلاؤ۔'}),
  ];

  static List<String>? _ids;

  /// Stable pseudo-random order (same on every device) → no gift repeats until all were given.
  static List<String> get ids {
    final cached = _ids;
    if (cached != null) return cached;
    final seen = <String>{};
    final all = <String>[];
    for (final m in MoodAyahs.all) {
      for (final (s, a) in m.ayahs) {
        final id = 'a:$s:$a';
        if (seen.add(id)) all.add(id);
      }
    }
    for (final h in _hadith) {
      all.add('h:${h.key}');
    }
    all.shuffle(math.Random(1447));
    return _ids = all;
  }

  static String pick(int counter) => ids[counter % ids.length];

  static GiftContent? byId(String id) {
    final p = id.split(':');
    if (p.length == 3 && p[0] == 'a') {
      final s = int.tryParse(p[1]), a = int.tryParse(p[2]);
      if (s == null || a == null) return null;
      return GiftContent._(id, true, s, a, null, null, null, null);
    }
    if (p.length == 2 && p[0] == 'h') {
      for (final h in _hadith) {
        if (h.key == p[1]) return GiftContent._(id, false, 0, 0, h.ar, h.srcKey, h.ref, h.tr);
      }
    }
    return null;
  }
}
