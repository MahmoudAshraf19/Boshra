import '../prophets_models.dart';

/// Quiz bank for the story of Noah: two questions per scene (Arabic + English).
/// The correct option is the index passed as the 5th argument of [Quiz.of].
class NoahQuiz {
  NoahQuiz._();

  static final List<List<Quiz>> byScene = [
    // 1 — idols
    [
      Quiz.of(
        'ما أسماء الرجال الصالحين الذين تحوّلت صورهم إلى أصنام في قوم نوح؟',
        'Who were the righteous men whose likenesses later became idols among Noah’s people?',
        ['وَدّ وسُواع ويَغوث ويَعوق ونَسر', 'اللات والعزّى ومناة وهُبل وإساف', 'الشمس والقمر والنجم والنار والحجر'],
        ['Wadd, Suwa‘, Yaghuth, Ya‘uq and Nasr', 'Al-Lat, Al-‘Uzza, Manat, Hubal and Isaf', 'The sun, moon, star, fire and stone'],
        0,
        'هذه هي الأسماء الواردة في سورة نوح وفي حديث ابن عباس في صحيح البخاري.',
        'These are the names given in Surah Nuh and in Ibn ‘Abbas’s report in Sahih al-Bukhari.',
      ),
      Quiz.of(
        'كيف بدأ الشرك في قوم نوح؟',
        'How did idolatry begin among Noah’s people?',
        ['تماثيل للتذكير ثم نسي الأجيال الحقيقة فعبدوها', 'أمرهم ملكٌ بعبادتها', 'جاءهم رسولٌ يأمرهم بذلك'],
        ['Statues made as reminders; later generations forgot the truth and worshipped them', 'A king ordered them to worship them', 'A messenger came and commanded it'],
        0,
        'بدأت تذكيرًا بالصالحين، ثم نُسي العلم فتحوّلت إلى أصنام تُعبد.',
        'They began as reminders of the righteous; once the knowledge was lost they became worshipped idols.',
      ),
    ],
    // 2 — mission
    [
      Quiz.of(
        'من أول رسولٍ أُرسل إلى أهل الأرض بعد وقوع الشرك؟',
        'Who was the first messenger sent to the people of the earth after idolatry appeared?',
        ['نوح عليه السلام', 'إبراهيم عليه السلام', 'موسى عليه السلام'],
        ['Noah, peace be upon him', 'Ibrahim, peace be upon him', 'Musa, peace be upon him'],
        0,
        'جاء ذلك في حديث الشفاعة الصحيح: «يا نوح، أنت أول الرسل إلى أهل الأرض».',
        'The authentic hadith of intercession says: “O Noah, you are the first messenger to the people of the earth.”',
      ),
      Quiz.of(
        'ماذا طلب نوح من قومه مقابل دعوته؟',
        'What did Noah ask of his people in return for his call?',
        ['لا شيء؛ أجره على ربّ العالمين', 'مالًا كثيرًا', 'أن يجعلوه ملكًا عليهم'],
        ['Nothing — his reward was with the Lord of all worlds', 'A great deal of wealth', 'To make him their king'],
        0,
        '﴿إِنْ أَجْرِيَ إِلَّا عَلَىٰ رَبِّ الْعَالَمِينَ﴾.',
        '“My reward is only with the Lord of all worlds.”',
      ),
    ],
    // 3 — 950 years
    [
      Quiz.of(
        'كم لبث نوح في قومه يدعوهم؟',
        'How long did Noah remain among his people, calling them?',
        ['ألف سنة إلا خمسين عامًا (٩٥٠)', '٣٠٠ سنة', '١٢٠ سنة'],
        ['A thousand years less fifty (950)', '300 years', '120 years'],
        0,
        'سورة العنكبوت، الآية ١٤.',
        'Surah Al-‘Ankabut, verse 14.',
      ),
      Quiz.of(
        'كيف دعا نوح قومه؟',
        'How did Noah call his people?',
        ['ليلًا ونهارًا، سرًّا وجهرًا', 'بالنهار فقط', 'سرًّا فقط'],
        ['Night and day, in secret and in public', 'Only by day', 'Only in secret'],
        0,
        'استخدم كل الوسائل الممكنة لهدايتهم (سورة نوح ٥–٩).',
        'He used every means to guide them (Surah Nuh 5–9).',
      ),
    ],
    // 4 — rejection
    [
      Quiz.of(
        'ماذا فعل قوم نوح حين كان يدعوهم؟',
        'What did Noah’s people do when he called them?',
        ['وضعوا أصابعهم في آذانهم واستغشوا ثيابهم', 'رحّبوا به وآمنوا جميعًا', 'هاجروا من الأرض'],
        ['They put their fingers in their ears and covered themselves with their garments', 'They welcomed him and all believed', 'They migrated away'],
        0,
        'سورة نوح، الآية ٧.',
        'Surah Nuh, verse 7.',
      ),
      Quiz.of(
        'لماذا احتقر كبار القوم أتباع نوح؟',
        'Why did the elite look down on Noah’s followers?',
        ['لأنهم رأوهم من الضعفاء والفقراء', 'لأنهم كانوا أكثر منهم مالًا', 'لأن أتباعه كانوا ملوكًا'],
        ['Because they saw them as the weak and the poor', 'Because the followers were richer than them', 'Because the followers were kings'],
        0,
        'ورفض نوح أن يطردهم: الإيمان لا يُقاس بالمال.',
        'Noah refused to drive them away: faith is not measured by wealth.',
      ),
    ],
    // 5 — revelation
    [
      Quiz.of(
        'ماذا أوحى الله إلى نوح بعد قرون من الدعوة؟',
        'What did God reveal to Noah after centuries of calling?',
        ['أنه لن يؤمن من قومه إلا من قد آمن', 'أن يؤمن قومه جميعًا غدًا', 'أن يترك الدعوة ويعتزل'],
        ['That none of his people would believe except those who already had', 'That all his people would believe tomorrow', 'To stop calling and withdraw'],
        0,
        'سورة هود، الآية ٣٦.',
        'Surah Hud, verse 36.',
      ),
      Quiz.of(
        'ما دعاء نوح لما اشتد عليه التكذيب؟',
        'What was Noah’s prayer when the denial grew harsh?',
        ['﴿رَبِّ إِنِّي مَغْلُوبٌ فَانتَصِرْ﴾', '﴿رَبِّ زِدْنِي عِلْمًا﴾', '﴿رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً﴾'],
        ['“My Lord, I am overcome, so help me”', '“My Lord, increase me in knowledge”', '“Our Lord, give us good in this world”'],
        0,
        'سورة القمر، الآية ١٠.',
        'Surah Al-Qamar, verse 10.',
      ),
    ],
    // 6 — ark
    [
      Quiz.of(
        'ماذا أمر الله نوحًا أن يصنع؟',
        'What did God command Noah to make?',
        ['الفُلك (السفينة)', 'قصرًا عاليًا', 'سدًّا من حديد'],
        ['The ark (a ship)', 'A tall palace', 'A wall of iron'],
        0,
        '﴿وَاصْنَعِ الْفُلْكَ بِأَعْيُنِنَا وَوَحْيِنَا﴾.',
        '“Build the ark under Our eyes and Our revelation.”',
      ),
      Quiz.of(
        'كيف ردّ نوح على سخريتهم؟',
        'How did Noah answer their mockery?',
        ['﴿إِن تَسْخَرُوا مِنَّا فَإِنَّا نَسْخَرُ مِنكُمْ كَمَا تَسْخَرُونَ﴾', 'توقف عن البناء', 'ردّ عليهم بالقوة'],
        ['“If you ridicule us, we will ridicule you as you ridicule”', 'He stopped building', 'He answered them with force'],
        0,
        'استمر في البناء بثبات، وترك الحكم لله.',
        'He kept building steadily and left the judgement to God.',
      ),
    ],
    // 7 — tannur
    [
      Quiz.of(
        'ما علامة بدء الطوفان؟',
        'What was the sign that the flood had begun?',
        ['فوران التنّور', 'كسوف الشمس', 'ريحٌ شديدة'],
        ['The oven gushing forth', 'An eclipse of the sun', 'A violent wind'],
        0,
        '﴿حَتَّىٰ إِذَا جَاءَ أَمْرُنَا وَفَارَ التَّنُّورُ﴾.',
        '“Until, when Our command came and the oven gushed forth.”',
      ),
      Quiz.of(
        'من حمل نوح في السفينة؟',
        'Whom did Noah carry on the ark?',
        ['من كل زوجين اثنين، وأهله المؤمنين، ومن آمن معه', 'الأغنياء فقط', 'الحيوانات فقط'],
        ['Two of every kind, his believing family, and those who believed', 'Only the rich', 'Only animals'],
        0,
        'استُثني من سبق عليه القول من أهله.',
        'Those of his family already doomed were excepted.',
      ),
    ],
    // 8 — flood
    [
      Quiz.of(
        'كيف وصف القرآن الأمواج؟',
        'How does the Qur’an describe the waves?',
        ['كالجبال', 'هادئة صغيرة', 'كالتلال الرملية'],
        ['Like mountains', 'Small and calm', 'Like sand hills'],
        0,
        '﴿وَهِيَ تَجْرِي بِهِمْ فِي مَوْجٍ كَالْجِبَالِ﴾.',
        '“It sailed with them through waves like mountains.”',
      ),
      Quiz.of(
        'من أين جاء الماء؟',
        'Where did the water come from?',
        ['من السماء ومن عيون الأرض معًا', 'من المطر فقط', 'من فيضان نهر فقط'],
        ['From the sky and from the earth’s springs together', 'Only from rain', 'Only from a river flooding'],
        0,
        'سورة القمر ١١–١٢.',
        'Surah Al-Qamar 11–12.',
      ),
    ],
    // 9 — son
    [
      Quiz.of(
        'أين ظنّ ابن نوح أنه سيحتمي من الماء؟',
        'Where did Noah’s son think he would be safe from the water?',
        ['في جبل', 'في كهف', 'في سفينة أخرى'],
        ['On a mountain', 'In a cave', 'On another ship'],
        0,
        '﴿سَآوِي إِلَىٰ جَبَلٍ يَعْصِمُنِي مِنَ الْمَاءِ﴾.',
        '“I will take refuge on a mountain that will protect me from the water.”',
      ),
      Quiz.of(
        'ماذا أجابه نوح؟',
        'What did Noah answer him?',
        ['لا عاصم اليوم من أمر الله إلا من رحم', 'اصعد أعلى الجبل', 'سأعود إليك غدًا'],
        ['There is no protector today from God’s decree, except those He has mercy on', 'Climb higher up the mountain', 'I will return for you tomorrow'],
        0,
        'سورة هود، الآية ٤٣.',
        'Surah Hud, verse 43.',
      ),
    ],
    // 10 — judi
    [
      Quiz.of(
        'على أي جبل استقرت السفينة؟',
        'On which mountain did the ark come to rest?',
        ['الجُودي', 'أُحُد', 'سيناء'],
        ['Al-Judi', 'Uhud', 'Sinai'],
        0,
        '﴿وَاسْتَوَتْ عَلَى الْجُودِيِّ﴾.',
        '“And it settled on al-Judi.”',
      ),
      Quiz.of(
        'بماذا أُمر نوح حين هبط؟',
        'What was Noah told when he descended?',
        ['اهبط بسلامٍ منا وبركات', 'ابقَ في السفينة', 'ابنِ سفينة أخرى'],
        ['Descend in peace from Us, with blessings', 'Stay on the ark', 'Build another ship'],
        0,
        'سورة هود، الآية ٤٨.',
        'Surah Hud, verse 48.',
      ),
    ],
  ];

  static List<Quiz> get all => [for (final l in byScene) ...l];
}
