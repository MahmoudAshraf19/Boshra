/// One narration card shown at a point of the walk.
class HijraCard {
  final String id;
  final double at; // distance along the path at which the card appears
  final bool pause; // stop walking while it is shown (so it can be read)
  final bool quran; // styled as a verse
  final String titleAr, titleEn, bodyAr, bodyEn;
  final String sourceAr, sourceEn;

  const HijraCard({
    required this.id,
    required this.at,
    required this.titleAr,
    required this.titleEn,
    required this.bodyAr,
    required this.bodyEn,
    required this.sourceAr,
    required this.sourceEn,
    this.pause = false,
    this.quran = false,
  });
}

/// ⚠️ Texts follow the commonly cited accounts ("على أشهر الأقوال") — NO invented content.
/// Details differ between historians, and every scene here is an imaginary, simplified drawing.
/// Have all of it reviewed by a scholar before publishing.
class HijraContent {
  HijraContent._();

  static const String disclaimerTitleAr = 'قبل أن تبدأ';
  static const String disclaimerTitleEn = 'Before you begin';

  static const String disclaimerAr =
      'هذه محاكاة تخيّلية مبسّطة لـ«السير في طريق الهجرة»، غرضها تقريب المعنى وأخذ العبرة.\n\n'
      'أنت هنا تمشي في الطريق الذي سلكه النبي ﷺ وصاحبه أبو بكر رضي الله عنه، ولستَ في مكانهما الحقيقي؛ '
      'فلا تُصوَّر فيها ذاته الشريفة ﷺ ولا أحدٌ من الصحابة رضي الله عنهم، ولا تُمثّل الأماكنُ بدقة تاريخية أو جغرافية، '
      'وإن اعتمدنا في الأبعاد والأوصاف على ما ورد في المصادر المذكورة في كل بطاقة.\n\n'
      'المشاهد من وحي الخيال، أما النصوص فمأخوذة عن كتب السيرة والصحيح، وتُراجَع قبل النشر.';

  static const String disclaimerEn =
      'This is a simplified, imaginary simulation of “walking the road of the Hijrah”, meant to bring the meaning closer and draw the lesson.\n\n'
      'You are walking the route that the Prophet ﷺ and his companion Abu Bakr (may Allah be pleased with him) took — you are not in their actual place. '
      'The Prophet ﷺ and the Companions (may Allah be pleased with them) are never depicted, and the places are not shown with historical or geographical accuracy, '
      'even though sizes and descriptions follow the sources named on each card.\n\n'
      'The scenes are imagination; the texts come from the books of Sirah and Hadith and are to be reviewed before publishing.';

  static const String chipAr = 'محاكاة تخيّلية لطريق الهجرة';
  static const String chipEn = 'Imaginary simulation of the Hijrah road';
}
