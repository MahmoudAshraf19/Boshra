import '../prophets_models.dart';
import 'noah_quiz.dart';

/// The story of Noah (peace be upon him) as 10 cinematic scenes.
///
/// Every text is a [Tr] map (language code -> text). Arabic and English are
/// complete; to add a language, add its code to the maps (see Beat / Quiz).
/// Qur'anic wording is always Arabic; non-Arabic readers see the verse plus a
/// short meaning. Scene painters live in engine/noah_scenes.dart (index = order).
class NoahStory {
  NoahStory._();

  static final List<StoryScene> scenes = [
    // ───────────────────────── 1. The idols ─────────────────────────
    StoryScene(
      id: 'idols',
      title: {'ar': 'كيف بدأ الشرك؟', 'en': 'How did idol-worship begin?'},
      sub: {'ar': 'وَدّ وسُواع ويَغوث ويَعوق ونَسر', 'en': 'Wadd, Suwa‘, Yaghuth, Ya‘uq and Nasr'},
      duration: 42,
      beats: [
        Beat.n(0, 'بعد آدم عليه السلام عاشت أجيالٌ على عبادة الله، وكان بينهم رجالٌ صالحون يقتدي بهم الناس.',
            'After Adam (peace be upon him), generations lived worshipping God — and among them were righteous men whom people looked up to.'),
        Beat.n(8, 'خمسةٌ منهم اشتهروا بالصلاح: وَدّ، وسُواع، ويَغوث، ويَعوق، ونَسر.',
            'Five of them were famed for their piety: Wadd, Suwa‘, Yaghuth, Ya‘uq and Nasr.'),
        Beat.n(14, 'فلما ماتوا حزن الناس حزنًا شديدًا… فدخل الشيطان إلى قلوبهم من بابٍ يبدو حسنًا.',
            'When they died, people grieved deeply… and Satan slipped into their hearts through a door that looked good.'),
        Beat.b(19, Speaker.whisper, 'اصنعوا لهم تماثيل في مجالسهم، لتتذكّروهم وتنشطوا للعبادة إذا رأيتم صورهم.',
            'Set up statues where they used to sit, so you remember them and feel eager to worship when you see their likeness.'),
        Beat.n(26, 'في البداية كانت مجرد تذكير… لم يعبدها أحد.',
            'At first they were only reminders… nobody worshipped them.'),
        Beat.n(32, 'ثم مات الجيل الذي يعرف الحقيقة، وجاء من بعده من نسي… فبدأ عبادة الأصنام من دون الله.',
            'Then the generation that knew the truth passed away, and those after them forgot… so worship of idols besides God began.'),
        Beat.f(38, 'أصل هذه القصة في صحيح البخاري (٤٩٢٠) عن ابن عباس رضي الله عنهما.',
            'The origin of this account is in Sahih al-Bukhari (4920), from Ibn ‘Abbas (may God be pleased with him).'),
      ],
      quiz: NoahQuiz.byScene[0],
    ),

    // ───────────────────────── 2. The mission ─────────────────────────
    StoryScene(
      id: 'mission',
      title: {'ar': 'بعثة نوح', 'en': 'The mission of Noah'},
      sub: {'ar': 'أول رسول إلى أهل الأرض', 'en': 'The first messenger to the people of the earth'},
      duration: 38,
      beats: [
        Beat.n(0, 'فأرسل الله نوحًا عليه السلام، أول رسولٍ إلى أهل الأرض بعد أن انتشر الشرك.',
            'So God sent Noah (peace be upon him) — the first messenger to the people of the earth after idolatry had spread.'),
        Beat.v(7, 'إِنَّا أَرْسَلْنَا نُوحًا إِلَىٰ قَوْمِهِ أَنْ أَنذِرْ قَوْمَكَ مِن قَبْلِ أَن يَأْتِيَهُمْ عَذَابٌ أَلِيمٌ',
            'We sent Noah to his people: “Warn your people before a painful punishment comes to them.”', 'نوح ١'),
        Beat.l(15, 'رسالة نوح لقومه', 'Noah’s message to his people',
            'اعبدوا الله وحده • اتركوا الأصنام • استغفروا وتوبوا • اتقوا عذاب الله • واتبعوا الرسول.',
            'Worship God alone • leave the idols • seek forgiveness and repent • fear God’s punishment • follow the messenger.',
            ref: 'نوح ٢–٣'),
        Beat.v(24, 'وَمَا أَسْأَلُكُمْ عَلَيْهِ مِنْ أَجْرٍ ۖ إِنْ أَجْرِيَ إِلَّا عَلَىٰ رَبِّ الْعَالَمِينَ',
            '“I ask you for no reward for this; my reward is only with the Lord of all worlds.”', 'الشعراء ١٠٩'),
        Beat.n(32, 'لم يطلب مالًا ولا منصبًا… أراد لهم النجاة والهداية فقط.',
            'He asked for no wealth and no position… he only wanted them to be guided and saved.'),
      ],
      quiz: NoahQuiz.byScene[1],
    ),

    // ───────────────────────── 3. 950 years ─────────────────────────
    StoryScene(
      id: 'years',
      title: {'ar': '٩٥٠ سنة من الصبر', 'en': '950 years of patience'},
      sub: {'ar': 'ليلًا ونهارًا، سرًّا وجهرًا', 'en': 'Night and day, in secret and in public'},
      duration: 40,
      beats: [
        Beat.n(0, 'ثم بدأت أطول دعوةٍ في التاريخ.', 'Then began the longest call in history.'),
        Beat.v(5, 'فَلَبِثَ فِيهِمْ أَلْفَ سَنَةٍ إِلَّا خَمْسِينَ عَامًا فَأَخَذَهُمُ الطُّوفَانُ وَهُمْ ظَالِمُونَ',
            'He remained among them a thousand years less fifty; then the flood seized them while they were wrongdoers.', 'العنكبوت ١٤'),
        Beat.n(13, 'تسعمئة وخمسون سنة! أجيالٌ تولد وأجيالٌ تموت… وهو ثابتٌ على دعوته.',
            'Nine hundred and fifty years! Generations were born and generations died… and he stayed steadfast.'),
        Beat.b(20, Speaker.noah, 'رَبِّ إِنِّي دَعَوْتُ قَوْمِي لَيْلًا وَنَهَارًا',
            '“My Lord, I have called my people night and day.”', ref: 'نوح ٥'),
        Beat.b(26, Speaker.noah, 'ثُمَّ إِنِّي أَعْلَنتُ لَهُمْ وَأَسْرَرْتُ لَهُمْ إِسْرَارًا',
            '“Then I called them openly, and I spoke to them in public and in private.”', ref: 'نوح ٩'),
        Beat.v(32, 'اسْتَغْفِرُوا رَبَّكُمْ إِنَّهُ كَانَ غَفَّارًا ۝ يُرْسِلِ السَّمَاءَ عَلَيْكُم مِّدْرَارًا',
            '“Seek your Lord’s forgiveness — He is ever Forgiving — and He will send rain upon you in abundance.”', 'نوح ١٠–١١'),
      ],
      quiz: NoahQuiz.byScene[2],
    ),

    // ───────────────────────── 4. Rejection ─────────────────────────
    StoryScene(
      id: 'rejection',
      title: {'ar': 'التكذيب والسخرية', 'en': 'Rejection and mockery'},
      sub: {'ar': 'أغلقوا آذانهم', 'en': 'They shut their ears'},
      duration: 40,
      beats: [
        Beat.n(0, 'لكنّ كثيرًا من القوم أغلقوا آذانهم، واستكبروا.',
            'But many of the people shut their ears and grew arrogant.'),
        Beat.v(6, 'جَعَلُوا أَصَابِعَهُمْ فِي آذَانِهِمْ وَاسْتَغْشَوْا ثِيَابَهُمْ وَأَصَرُّوا وَاسْتَكْبَرُوا اسْتِكْبَارًا',
            'They put their fingers in their ears, covered themselves with their garments, persisted, and were extremely arrogant.', 'نوح ٧'),
        Beat.b(14, Speaker.chiefs, 'مَا نَرَاكَ إِلَّا بَشَرًا مِّثْلَنَا وَمَا نَرَاكَ اتَّبَعَكَ إِلَّا الَّذِينَ هُمْ أَرَاذِلُنَا',
            '“We see you only as a man like us, and we see that only the lowest among us follow you.”', ref: 'هود ٢٧'),
        Beat.b(22, Speaker.noah, 'وَمَا أَنَا بِطَارِدِ الَّذِينَ آمَنُوا ۚ إِنَّهُم مُّلَاقُو رَبِّهِمْ',
            '“I will not drive away those who believed; they will meet their Lord.”', ref: 'هود ٢٩'),
        Beat.n(29, 'لم يطرد الفقراء ليُرضي الأغنياء… فالإيمان لا يُقاس بالمال ولا بالمكانة.',
            'He would not expel the poor to please the rich… faith is not measured by wealth or status.'),
        Beat.b(34, Speaker.people, 'لَا تَذَرُنَّ آلِهَتَكُمْ وَلَا تَذَرُنَّ وَدًّا وَلَا سُوَاعًا وَلَا يَغُوثَ وَيَعُوقَ وَنَسْرًا',
            '“Do not abandon your gods — do not abandon Wadd, Suwa‘, Yaghuth, Ya‘uq or Nasr.”', ref: 'نوح ٢٣'),
      ],
      quiz: NoahQuiz.byScene[3],
    ),

    // ───────────────────────── 5. Revelation & dua ─────────────────────────
    StoryScene(
      id: 'revelation',
      title: {'ar': 'الوحي والدعاء', 'en': 'The revelation and the prayer'},
      sub: {'ar': 'بعد قرون من الصبر', 'en': 'After centuries of patience'},
      duration: 34,
      beats: [
        Beat.n(0, 'وبعد قرونٍ من الصبر، جاءه الوحي.', 'After centuries of patience, revelation came to him.'),
        Beat.l(5, 'وحيٌ إلى نوح', 'Revelation to Noah',
            'أَنَّهُ لَن يُؤْمِنَ مِن قَوْمِكَ إِلَّا مَن قَدْ آمَنَ فَلَا تَبْتَئِسْ بِمَا كَانُوا يَفْعَلُونَ',
            '“None of your people will believe except those who already have, so do not grieve over what they have been doing.”',
            ref: 'هود ٣٦'),
        Beat.n(14, 'عندها رفع نوحٌ يديه إلى ربه.', 'Then Noah raised his hands to his Lord.'),
        Beat.b(18, Speaker.noah, 'رَبِّ إِنِّي مَغْلُوبٌ فَانتَصِرْ', '“My Lord, I am overcome, so help me.”', ref: 'القمر ١٠'),
        Beat.b(24, Speaker.noah, 'رَّبِّ لَا تَذَرْ عَلَى الْأَرْضِ مِنَ الْكَافِرِينَ دَيَّارًا',
            '“My Lord, do not leave on the earth a single dwelling of the disbelievers.”', ref: 'نوح ٢٦'),
        Beat.f(29, 'جاء هذا الدعاء بعد قرونٍ من الدعوة ووضوح موقف قومه، وليس لخلافٍ عابر.',
            'This prayer came after centuries of calling and clear refusal by his people — not out of a passing quarrel.'),
      ],
      quiz: NoahQuiz.byScene[4],
    ),

    // ───────────────────────── 6. Building the ark ─────────────────────────
    StoryScene(
      id: 'ark',
      title: {'ar': 'بناء السفينة', 'en': 'Building the ark'},
      sub: {'ar': 'سفينةٌ على اليابسة!', 'en': 'A ship on dry land!'},
      duration: 42,
      beats: [
        Beat.v(0, 'وَاصْنَعِ الْفُلْكَ بِأَعْيُنِنَا وَوَحْيِنَا وَلَا تُخَاطِبْنِي فِي الَّذِينَ ظَلَمُوا ۚ إِنَّهُم مُّغْرَقُونَ',
            '“Build the ark under Our eyes and Our revelation, and do not plead with Me for the wrongdoers; they will be drowned.”', 'هود ٣٧'),
        Beat.n(10, 'فبدأ يبني سفينةً على اليابسة… ولا بحر يلوح في الأفق!',
            'So he began building a ship on dry land… with no sea in sight!'),
        Beat.v(16, 'وَكُلَّمَا مَرَّ عَلَيْهِ مَلَأٌ مِّن قَوْمِهِ سَخِرُوا مِنْهُ',
            'Whenever a group of his people passed by him, they ridiculed him.', 'هود ٣٨'),
        Beat.b(22, Speaker.noah, 'إِن تَسْخَرُوا مِنَّا فَإِنَّا نَسْخَرُ مِنكُمْ كَمَا تَسْخَرُونَ',
            '“If you ridicule us, then we will ridicule you as you ridicule.”', ref: 'هود ٣٨'),
        Beat.n(28, 'استمرّ يطرق ويبني، ولم تُوقفه سخريتهم. اضغط على المشهد لتطرق معه! 🔨',
            'He kept hammering and building; their mockery did not stop him. Tap the scene to hammer with him! 🔨'),
        Beat.f(36, 'لم يحدّد القرآن أبعاد السفينة ولا مدة بنائها؛ وما ورد في بعض الروايات لم يثبت كله.',
            'The Qur’an does not state the ark’s dimensions or how long it took to build; not everything in some narrations is verified.'),
      ],
      quiz: NoahQuiz.byScene[5],
    ),

    // ───────────────────────── 7. The oven boils ─────────────────────────
    StoryScene(
      id: 'tannur',
      title: {'ar': 'فار التنّور', 'en': 'The oven boils over'},
      sub: {'ar': 'من كل زوجين اثنين', 'en': 'Two of every kind'},
      duration: 42,
      beats: [
        Beat.n(0, 'ولما اكتمل البناء، اقترب الموعد.', 'When the building was complete, the appointed time drew near.'),
        Beat.v(5, 'حَتَّىٰ إِذَا جَاءَ أَمْرُنَا وَفَارَ التَّنُّورُ', 'Until, when Our command came and the oven gushed forth…', 'هود ٤٠'),
        Beat.l(12, 'أمرٌ إلى نوح', 'A command to Noah',
            'احْمِلْ فِيهَا مِن كُلٍّ زَوْجَيْنِ اثْنَيْنِ وَأَهْلَكَ إِلَّا مَن سَبَقَ عَلَيْهِ الْقَوْلُ وَمَنْ آمَنَ ۚ وَمَا آمَنَ مَعَهُ إِلَّا قَلِيلٌ',
            '“Load onto it two of every kind, and your family — except those already doomed — and whoever believed. And none believed with him except a few.”',
            ref: 'هود ٤٠'),
        Beat.n(22, 'صعد الأزواج إلى السفينة، وصعد المؤمنون… وكانوا قلّة.',
            'The pairs went aboard, and so did the believers… and they were few.'),
        Beat.b(29, Speaker.noah, 'ارْكَبُوا فِيهَا بِسْمِ اللَّهِ مَجْرَاهَا وَمُرْسَاهَا ۚ إِنَّ رَبِّي لَغَفُورٌ رَّحِيمٌ',
            '“Board it; in God’s name be its sailing and its anchoring. My Lord is indeed Forgiving, Merciful.”', ref: 'هود ٤١'),
        Beat.f(36, 'لم يحدّد القرآن عدد المؤمنين ولا عدد الحيوانات.',
            'The Qur’an does not give the number of believers or of animals.'),
      ],
      quiz: NoahQuiz.byScene[6],
    ),

    // ───────────────────────── 8. The flood ─────────────────────────
    StoryScene(
      id: 'flood',
      title: {'ar': 'الطوفان العظيم', 'en': 'The great flood'},
      sub: {'ar': 'موجٌ كالجبال', 'en': 'Waves like mountains'},
      duration: 38,
      beats: [
        Beat.v(0, 'فَفَتَحْنَا أَبْوَابَ السَّمَاءِ بِمَاءٍ مُّنْهَمِرٍ ۝ وَفَجَّرْنَا الْأَرْضَ عُيُونًا فَالْتَقَى الْمَاءُ عَلَىٰ أَمْرٍ قَدْ قُدِرَ',
            'We opened the gates of the sky with pouring water, and made the earth burst with springs, and the waters met for a matter already decreed.', 'القمر ١١–١٢'),
        Beat.n(11, 'لم يكن مطرًا عاديًّا ولا فيضانًا عاديًّا… كان طوفانًا بأمر الله.',
            'It was no ordinary rain, no ordinary flood… it was a flood by God’s command.'),
        Beat.v(17, 'وَهِيَ تَجْرِي بِهِمْ فِي مَوْجٍ كَالْجِبَالِ', 'And it sailed with them through waves like mountains.', 'هود ٤٢'),
        Beat.n(25, 'لا نجاة في ذلك اليوم إلا برحمة الله… والسفينة تمضي باسم الله.',
            'There was no safety that day except through God’s mercy… and the ark sailed on in God’s name.'),
        Beat.n(32, 'وفي قلب الأمواج، رأى نوحٌ أصعب مشهدٍ في حياته…',
            'And amid the waves, Noah saw the hardest sight of his life…'),
      ],
      quiz: NoahQuiz.byScene[7],
    ),

    // ───────────────────────── 9. The son ─────────────────────────
    StoryScene(
      id: 'son',
      title: {'ar': 'نوح وابنه', 'en': 'Noah and his son'},
      sub: {'ar': 'لا عاصم اليوم من أمر الله', 'en': 'No refuge today from God’s decree'},
      duration: 42,
      beats: [
        Beat.n(0, 'رأى نوحٌ ابنه بعيدًا عن المؤمنين… فناداه.', 'Noah saw his son far from the believers… and called out to him.'),
        Beat.b(6, Speaker.noah, 'يَا بُنَيَّ ارْكَب مَّعَنَا وَلَا تَكُن مَّعَ الْكَافِرِينَ',
            '“My son, board with us, and do not be with the disbelievers.”', ref: 'هود ٤٢'),
        Beat.b(12, Speaker.son, 'سَآوِي إِلَىٰ جَبَلٍ يَعْصِمُنِي مِنَ الْمَاءِ',
            '“I will take refuge on a mountain that will protect me from the water.”', ref: 'هود ٤٣'),
        Beat.b(18, Speaker.noah, 'لَا عَاصِمَ الْيَوْمَ مِنْ أَمْرِ اللَّهِ إِلَّا مَن رَّحِمَ',
            '“Today there is no protector from God’s decree, except for those He has mercy on.”', ref: 'هود ٤٣'),
        Beat.v(25, 'وَحَالَ بَيْنَهُمَا الْمَوْجُ فَكَانَ مِنَ الْمُغْرَقِينَ',
            'And the wave came between them, and he was among the drowned.', 'هود ٤٣'),
        Beat.f(31, 'لم يذكر القرآن اسم ابن نوح؛ وما ورد في بعض التفاسير من أسماء لا يصح الجزم به.',
            'The Qur’an does not name Noah’s son; names given in some commentaries cannot be affirmed with certainty.'),
        Beat.f(37, 'وزوجة نوح لم تؤمن كذلك، وخيانتها كانت في الدين لا في العِرض (التحريم ١٠).',
            'Noah’s wife did not believe either; her betrayal was in faith, not in chastity (At-Tahrim 10).'),
      ],
      quiz: NoahQuiz.byScene[8],
    ),

    // ───────────────────────── 10. Judi & new dawn ─────────────────────────
    StoryScene(
      id: 'judi',
      title: {'ar': 'الجُودي وفجرٌ جديد', 'en': 'Al-Judi and a new dawn'},
      sub: {'ar': 'اهبط بسلامٍ منا', 'en': 'Descend in peace from Us'},
      duration: 48,
      beats: [
        Beat.v(0, 'وَقِيلَ يَا أَرْضُ ابْلَعِي مَاءَكِ وَيَا سَمَاءُ أَقْلِعِي وَغِيضَ الْمَاءُ وَقُضِيَ الْأَمْرُ وَاسْتَوَتْ عَلَى الْجُودِيِّ',
            'It was said: “O earth, swallow your water! O sky, withhold!” The water subsided, the matter was decreed, and the ark settled on al-Judi.', 'هود ٤٤'),
        Beat.n(14, 'انحسر الماء… واستقرت السفينة على جبلٍ اسمه الجُودي.',
            'The water receded… and the ark came to rest on a mountain named al-Judi.'),
        Beat.f(19, 'ذكر القرآن جبل الجودي، ولم يذكر جبل أرارات.',
            'The Qur’an names al-Judi, not Mount Ararat.'),
        Beat.b(24, Speaker.noah, 'رَبِّ إِنَّ ابْنِي مِنْ أَهْلِي وَإِنَّ وَعْدَكَ الْحَقُّ',
            '“My Lord, my son is of my family, and Your promise is true.”', ref: 'هود ٤٥'),
        Beat.l(29, 'ردٌّ من الله', 'A reply from God',
            'يَا نُوحُ إِنَّهُ لَيْسَ مِنْ أَهْلِكَ ۖ إِنَّهُ عَمَلٌ غَيْرُ صَالِحٍ ۖ فَلَا تَسْأَلْنِ مَا لَيْسَ لَكَ بِهِ عِلْمٌ',
            '“O Noah, he is not of your family; his conduct was other than righteous. So do not ask Me about what you have no knowledge of.”',
            ref: 'هود ٤٦'),
        Beat.b(35, Speaker.noah, 'رَبِّ إِنِّي أَعُوذُ بِكَ أَنْ أَسْأَلَكَ مَا لَيْسَ لِي بِهِ عِلْمٌ',
            '“My Lord, I seek refuge in You from asking You what I have no knowledge of.”', ref: 'هود ٤٧'),
        Beat.l(41, 'سلامٌ وبركات', 'Peace and blessings',
            'اهْبِطْ بِسَلَامٍ مِّنَّا وَبَرَكَاتٍ عَلَيْكَ وَعَلَىٰ أُمَمٍ مِّمَّن مَّعَكَ',
            '“Descend in peace from Us, with blessings upon you and upon nations from those with you.”', ref: 'هود ٤٨'),
      ],
      quiz: NoahQuiz.byScene[9],
    ),
  ];

  // ───────────────────────── Finale content ─────────────────────────

  static final List<Map<String, String>> lessons = [
    {'ar': 'الصبر لا يُقاس بالنتائج السريعة؛ فنوح دعا ٩٥٠ سنة ولم يستسلم.',
      'en': 'Patience is not measured by quick results — Noah called for 950 years and never gave up.'},
    {'ar': 'الهداية بيد الله؛ قد تبذل كل ما تستطيع لمن تحب ثم لا يهتدي.',
      'en': 'Guidance is in God’s hands; you may do everything for someone you love and they still may not be guided.'},
    {'ar': 'لا قيمة للمال ولا للنسب دون الإيمان.',
      'en': 'Wealth and lineage mean nothing without faith.'},
    {'ar': 'لا تحتقر إنسانًا لفقره؛ فقد نصر الله المؤمنين الضعفاء.',
      'en': 'Never look down on anyone for being poor; God gave victory to the humble believers.'},
    {'ar': 'لا تغترّ بقوتك؛ فالجبل لم يحمِ الابن حين جاء أمر الله.',
      'en': 'Do not be fooled by your own strength; the mountain could not protect the son once God’s decree came.'},
    {'ar': 'التوبة والاستغفار من أسباب الخير والبركة والرزق.',
      'en': 'Repentance and seeking forgiveness bring goodness, blessing and provision.'},
    {'ar': 'القرب من الصالحين لا يغني عن الإيمان والعمل الصالح.',
      'en': 'Being close to the righteous is no substitute for your own faith and good deeds.'},
  ];

  static final List<Map<String, String>> duas = [
    {'ar': 'رَبِّ إِنِّي مَغْلُوبٌ فَانتَصِرْ', 'ref': 'القمر ١٠'},
    {'ar': 'رَّبِّ اغْفِرْ لِي وَلِوَالِدَيَّ وَلِمَن دَخَلَ بَيْتِيَ مُؤْمِنًا وَلِلْمُؤْمِنِينَ وَالْمُؤْمِنَاتِ', 'ref': 'نوح ٢٨'},
    {'ar': 'رَبِّ إِنِّي أَعُوذُ بِكَ أَنْ أَسْأَلَكَ مَا لَيْسَ لِي بِهِ عِلْمٌ ۖ وَإِلَّا تَغْفِرْ لِي وَتَرْحَمْنِي أَكُن مِّنَ الْخَاسِرِينَ', 'ref': 'هود ٤٧'},
    {'ar': 'رَّبِّ أَنزِلْنِي مُنزَلًا مُّبَارَكًا وَأَنتَ خَيْرُ الْمُنزِلِينَ', 'ref': 'المؤمنون ٢٩'},
  ];

  /// "What is known — and what is not" (each row: topic ar/en, answer ar/en).
  static final List<Map<String, String>> knowns = [
    {'k_ar': 'مدة دعوته', 'k_en': 'Length of his call', 'v_ar': '٩٥٠ سنة بنص القرآن', 'v_en': '950 years, per the Qur’an'},
    {'k_ar': 'مكان استقرار السفينة', 'k_en': 'Where the ark settled', 'v_ar': 'جبل الجودي', 'v_en': 'Mount al-Judi'},
    {'k_ar': 'عدد المؤمنين', 'k_en': 'Number of believers', 'v_ar': 'قليل، والعدد غير محدد', 'v_en': 'Few; the number is not given'},
    {'k_ar': 'اسم ابنه الذي غرق', 'k_en': 'Name of his drowned son', 'v_ar': 'غير مذكور', 'v_en': 'Not mentioned'},
    {'k_ar': 'اسم زوجته', 'k_en': 'Name of his wife', 'v_ar': 'غير مذكور', 'v_en': 'Not mentioned'},
    {'k_ar': 'أبعاد السفينة ومدة بنائها', 'k_en': 'Ark’s size and build time', 'v_ar': 'غير محددة', 'v_en': 'Not specified'},
    {'k_ar': 'عدد الحيوانات', 'k_en': 'Number of animals', 'v_ar': 'غير محدد', 'v_en': 'Not specified'},
    {'k_ar': 'تاريخ الطوفان وحدوده الجغرافية', 'k_en': 'Date and exact geography of the flood', 'v_ar': 'غير معروف', 'v_en': 'Unknown'},
  ];

  // Badges (icons are resolved by id in the UI layer).
  static final List<BadgeDef> badges = [
    BadgeDef('first', {'ar': 'بداية الرحلة', 'en': 'The journey begins'},
        {'ar': 'أنهِ أول مشهد', 'en': 'Finish the first scene'}),
    BadgeDef('patient', {'ar': 'الصابر', 'en': 'The patient one'},
        {'ar': 'أنهِ مشهد الـ٩٥٠ سنة', 'en': 'Finish the 950-years scene'}),
    BadgeDef('builder', {'ar': 'بنّاء السفينة', 'en': 'Ark builder'},
        {'ar': 'اطرق ٢٠ مرة في مشهد السفينة', 'en': 'Hammer 20 times in the ark scene'}),
    BadgeDef('pairs', {'ar': 'ماهر الأزواج', 'en': 'Pairs master'},
        {'ar': 'أكمل لعبة الأزواج', 'en': 'Complete the pairs game'}),
    BadgeDef('scholar', {'ar': 'العالِم الصغير', 'en': 'Little scholar'},
        {'ar': '٨ من ١٠ في التحدي الختامي', 'en': '8 out of 10 in the final challenge'}),
    BadgeDef('stars', {'ar': 'جامع النجوم', 'en': 'Star collector'},
        {'ar': 'اجمع ٢٠ نجمة', 'en': 'Collect 20 stars'}),
    BadgeDef('done', {'ar': 'أتممتُ القصة', 'en': 'Story complete'},
        {'ar': 'أنهِ كل المشاهد العشرة', 'en': 'Finish all ten scenes'}),
  ];
}
