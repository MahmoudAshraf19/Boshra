import 'dart:math';

enum TreasureKind { dua, fact, story }

class TreasureItem {
  final TreasureKind kind;
  final int rarity; // 1 common, 2 special, 3 rare
  final String emoji, titleAr, titleEn, textAr, textEn, noteAr, noteEn, srcAr, srcEn;
  const TreasureItem(this.kind, this.rarity, this.emoji, this.titleAr, this.titleEn, this.textAr, this.textEn, this.noteAr, this.noteEn,
      this.srcAr, this.srcEn);
}

class TreasureData {
  TreasureData._();

  /// Fixed shuffled order, so every user gets the same "surprise" sequence.
  static List<int> get order => List<int>.generate(all.length, (i) => i)..shuffle(Random(11));

  static const List<TreasureItem> all = [
    TreasureItem(TreasureKind.dua, 1, '🤲', 'دعاء الهمّ والحزن', 'Dua for worry and grief',
        'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَالْعَجْزِ وَالْكَسَلِ، وَالْبُخْلِ وَالْجُبْنِ، وَضَلَعِ الدَّيْنِ وَغَلَبَةِ الرِّجَالِ',
        'O Allah, I seek refuge in You from worry and grief, weakness and laziness, miserliness and cowardice, the burden of debt and being overpowered by men.',
        'دعاء جامع يريح القلب إذا ضاقت عليك الدنيا.', 'A complete dua that calms the heart when life feels heavy.', 'رواه البخاري', 'Narrated by al-Bukhari'),
    TreasureItem(TreasureKind.dua, 2, '🌿', 'دعاء إصلاح الأحوال', 'Dua for setting life right',
        'اللَّهُمَّ أَصْلِحْ لِي دِينِي الَّذِي هُوَ عِصْمَةُ أَمْرِي، وَأَصْلِحْ لِي دُنْيَايَ الَّتِي فِيهَا مَعَاشِي، وَأَصْلِحْ لِي آخِرَتِي الَّتِي فِيهَا مَعَادِي، وَاجْعَلِ الْحَيَاةَ زِيَادَةً لِي فِي كُلِّ خَيْرٍ، وَاجْعَلِ الْمَوْتَ رَاحَةً لِي مِنْ كُلِّ شَرٍّ',
        'O Allah, set right my religion, which is the safeguard of my affairs; set right my worldly life, in which is my livelihood; set right my Hereafter, to which is my return; make life an increase for me in every good, and death a rest from every evil.',
        'يجمع لك خير الدين والدنيا والآخرة في دعاء واحد.', 'It gathers the good of faith, this life and the next in one dua.', 'رواه مسلم', 'Narrated by Muslim'),
    TreasureItem(TreasureKind.dua, 1, '🌙', 'دعاء العفو', 'Dua for pardon',
        'اللَّهُمَّ إِنَّكَ عَفُوٌّ تُحِبُّ الْعَفْوَ فَاعْفُ عَنِّي',
        'O Allah, You are Pardoning and You love to pardon, so pardon me.',
        'علّمه النبي ﷺ لعائشة رضي الله عنها لتقوله في ليلة القدر.', 'The Prophet ﷺ taught it to Aisha to say on Laylat al-Qadr.', 'رواه الترمذي', 'Narrated by at-Tirmidhi'),
    TreasureItem(TreasureKind.dua, 2, '🧎', 'دعاء السجود', 'Dua in prostration',
        'اللَّهُمَّ اغْفِرْ لِي ذَنْبِي كُلَّهُ، دِقَّهُ وَجِلَّهُ، وَأَوَّلَهُ وَآخِرَهُ، وَعَلَانِيَتَهُ وَسِرَّهُ',
        'O Allah, forgive all my sins: the small and the great, the first and the last, the open and the hidden.',
        'قله في سجودك، فأقرب ما يكون العبد من ربه وهو ساجد.', 'Say it in sujud — the servant is closest to his Lord while prostrating.', 'رواه مسلم', 'Narrated by Muslim'),
    TreasureItem(TreasureKind.dua, 3, '🐋', 'دعوة ذي النون', 'The dua of Dhun-Nun (Yunus)',
        'لَا إِلَٰهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ',
        'There is no god but You; glory be to You. Truly, I was among the wrongdoers.',
        'دعا بها يونس عليه السلام في بطن الحوت، وجاء في الحديث أنه ما دعا بها مسلم في شيء إلا استجاب الله له.',
        'Yunus (peace be upon him) called it from inside the whale; the hadith says no Muslim calls with it for anything except Allah answers.',
        'الأنبياء ٨٧ ورواه الترمذي', 'Al-Anbiya 21:87; also at-Tirmidhi'),
    TreasureItem(TreasureKind.dua, 2, '👨‍👩‍👧', 'قرّة العين', 'Comfort of the eyes',
        'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ وَاجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا',
        'Our Lord, grant us from our spouses and offspring comfort to our eyes, and make us leaders for the righteous.',
        'دعاء جميل للأهل والأولاد والأصحاب.', 'A lovely dua for family, children and loved ones.', 'الفرقان ٧٤', 'Al-Furqan 25:74'),
    TreasureItem(TreasureKind.dua, 3, '❤️', 'ثبات القلب', 'Steadfast heart',
        'يَا مُقَلِّبَ الْقُلُوبِ ثَبِّتْ قَلْبِي عَلَى دِينِكَ',
        'O Turner of hearts, keep my heart firm upon Your religion.',
        'كان النبي ﷺ يكثر من هذا الدعاء.', 'The Prophet ﷺ made this dua often.', 'رواه الترمذي', 'Narrated by at-Tirmidhi'),
    TreasureItem(TreasureKind.dua, 2, '🕊️', 'رحمتك أرجو', 'I hope for Your mercy',
        'اللَّهُمَّ رَحْمَتَكَ أَرْجُو فَلَا تَكِلْنِي إِلَى نَفْسِي طَرْفَةَ عَيْنٍ، وَأَصْلِحْ لِي شَأْنِي كُلَّهُ، لَا إِلَهَ إِلَّا أَنْتَ',
        'O Allah, it is Your mercy I hope for, so do not leave me to myself even for the blink of an eye, and set right all my affairs. There is no god but You.',
        'من أذكار الصباح والمساء.', 'Among the morning and evening adhkar.', 'رواه أبو داود', 'Narrated by Abu Dawud'),
    TreasureItem(TreasureKind.fact, 1, '🕌', 'فضل الجمعة', 'The virtue of Friday',
        'خَيْرُ يَوْمٍ طَلَعَتْ عَلَيْهِ الشَّمْسُ يَوْمُ الْجُمُعَةِ: فِيهِ خُلِقَ آدَمُ، وَفِيهِ أُدْخِلَ الْجَنَّةَ، وَفِيهِ أُخْرِجَ مِنْهَا',
        'The best day on which the sun rises is Friday: on it Adam was created, on it he entered Paradise, and on it he was taken out of it.',
        'أكثر فيه من الصلاة على النبي ﷺ والدعاء.', 'Send lots of blessings on the Prophet ﷺ and make dua today.', 'رواه مسلم', 'Narrated by Muslim'),
    TreasureItem(TreasureKind.fact, 1, '⛰️', 'جبل يحبنا', 'A mountain that loves us',
        'أُحُدٌ جَبَلٌ يُحِبُّنَا وَنُحِبُّهُ',
        'Uhud is a mountain that loves us and we love it.',
        'قالها النبي ﷺ لما رجع من سفر ورأى المدينة.', 'The Prophet ﷺ said it, returning from a journey in view of Madinah.', 'رواه البخاري ومسلم', 'Narrated by al-Bukhari and Muslim'),
    TreasureItem(TreasureKind.fact, 1, '😊', 'ابتسامتك صدقة', 'Your smile is charity',
        'تَبَسُّمُكَ فِي وَجْهِ أَخِيكَ لَكَ صَدَقَةٌ',
        'Your smile in the face of your brother is charity for you.',
        'أسهل صدقة تقدر عليها الآن: ابتسم لمن حولك!', 'The easiest charity you can give right now: smile at someone!', 'رواه الترمذي', 'Narrated by at-Tirmidhi'),
    TreasureItem(TreasureKind.fact, 2, '🌱', 'القليل الدائم', 'Small but constant',
        'أَحَبُّ الْأَعْمَالِ إِلَى اللَّهِ أَدْوَمُهَا وَإِنْ قَلَّ',
        'The most beloved deeds to Allah are the most consistent, even if small.',
        'صفحة قرآن كل يوم أفضل من ختمة تتركها بعدها.', 'One page of Quran daily beats a burst you later abandon.', 'رواه البخاري ومسلم', 'Narrated by al-Bukhari and Muslim'),
    TreasureItem(TreasureKind.story, 1, '🐜', 'النملة وسليمان', 'The ant and Sulayman',
        'حذّرت نملةٌ قومها من جيش سليمان عليه السلام حتى لا يُحطَّموا دون قصد. فسمعها سليمان فتبسّم ضاحكًا من قولها، وشكر الله على نعمته.',
        'An ant warned her colony about the army of Sulayman (peace be upon him) so they would not be crushed unknowingly. He heard her, smiled, and thanked Allah for His blessings.',
        'العبرة: كلمة نصيحة صغيرة قد تنقذ كثيرين، والنبي الملك لم يتكبّر على نملة.', 'Lesson: a small word of advice can save many, and a king-prophet never looked down on an ant.', 'النمل ١٨–١٩', 'An-Naml 27:18–19'),
    TreasureItem(TreasureKind.story, 2, '🪨', 'أصحاب الغار', 'The people of the cave',
        'دخل ثلاثة رجال غارًا فانطبقت عليهم صخرة. فدعا كلٌّ منهم بصالح عمله: برّ الوالدين، والعفّة خوفًا من الله، وأداء حقّ الأجير. فانفرجت الصخرة وخرجوا.',
        'Three men entered a cave and a boulder sealed it. Each prayed by mentioning a good deed: kindness to parents, restraint out of fear of Allah, and giving a worker his full right. The rock moved and they walked out.',
        'العبرة: العمل الصالح الخفي ينجّيك في وقت الشدّة.', 'Lesson: a hidden good deed can rescue you in hard times.', 'رواه البخاري ومسلم', 'Narrated by al-Bukhari and Muslim'),
    TreasureItem(TreasureKind.story, 2, '🐕', 'الرجل وكلب العطشان', 'The man and the thirsty dog',
        'رأى رجلٌ كلبًا يلهث من العطش، فنزل بئرًا وملأ خُفّه ماءً وسقاه. فشكر الله له فغفر له. وقال النبي ﷺ: «في كل كبدٍ رطبةٍ أجر».',
        'A man saw a dog panting from thirst. He went down a well, filled his shoe with water and gave it to the dog. Allah thanked him and forgave him. The Prophet ﷺ said: “There is a reward in every living creature.”',
        'العبرة: الرحمة بالحيوان عبادة، ولا يوجد عمل خير صغير.', 'Lesson: kindness to animals is worship; no good deed is too small.', 'رواه البخاري ومسلم', 'Narrated by al-Bukhari and Muslim'),
    TreasureItem(TreasureKind.story, 3, '🔔', 'بلال: أحدٌ أحد', 'Bilal: “Ahad, Ahad”',
        'كان بلال بن رباح رضي الله عنه يُعذَّب على إيمانه وهو يردّد: «أحدٌ أحد». فاشتراه أبو بكر الصديق رضي الله عنه وأعتقه لله، ثم صار أول مؤذّن في الإسلام.',
        'Bilal ibn Rabah (may Allah be pleased with him) was tortured for his faith, repeating “Ahad, Ahad” (One, One). Abu Bakr bought his freedom for Allah’s sake, and Bilal became the first muezzin in Islam.',
        'العبرة: الثبات على الحق أجمل من أي ثمن، والأخوّة تصنع المعجزات.', 'Lesson: standing firm for truth is worth any price, and brotherhood works wonders.', 'من كتب السيرة', 'From the books of Seerah'),
  ];
}
