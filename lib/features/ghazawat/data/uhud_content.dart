import '../engine/uhud_sim.dart';
import 'badr_content.dart';

/// Chapters & captions of the Battle of Uhud (reuses the Badr caption types).
class UhudContent {
  UhudContent._();

  static const List<BadrChapter> chapters = [
    BadrChapter(0, UhudT.intro, 'غزوة أُحُد', 'The Battle of Uhud', 'السبت ٧ شوال ٣هـ', 'Saturday, 7 Shawwal, 3 AH'),
    BadrChapter(1, UhudT.c1, 'الإنذار وحشد قريش', 'The warning & Quraysh’s muster', 'رسالة العباس السرية', 'al-‘Abbas’s secret letter'),
    BadrChapter(2, UhudT.c2, 'الشورى والخروج', 'Consultation & the march out', 'انسحاب ابن أبيّ بثلاثمئة', 'Ibn Ubayy withdraws with 300'),
    BadrChapter(3, UhudT.c3, 'التموضع وجبل الرماة', 'Positions & the archers’ hill', 'الجبل خلف ظهورهم', 'The mountain at their backs'),
    BadrChapter(4, UhudT.c4, 'المبارزات والهجوم الكاسح', 'The duels & the sweeping charge', 'سقوط لواء قريش', 'The fall of Quraysh’s banner'),
    BadrChapter(5, UhudT.c5, 'الكارثة: نزول الرماة', 'The disaster: the archers leave', 'التفاف خالد بن الوليد', 'Khalid’s flanking move'),
    BadrChapter(6, UhudT.c6, 'استشهاد حمزة ومصعب', 'The martyrdom of Hamza & Mus‘ab', 'أسد الله', 'The Lion of God'),
    BadrChapter(7, UhudT.c7, 'الشائعة والدرع البشري', 'The rumour & the human shield', 'الفداء حول النبي ﷺ', 'Devotion around the Prophet ﷺ'),
    BadrChapter(8, UhudT.c8, 'الشِّعب ونداء الثبات', 'The glen & the call to stand firm', 'يا معشر المسلمين، أبشروا', 'O Muslims, rejoice'),
    BadrChapter(9, UhudT.c9, 'ما بعد المعركة', 'After the battle', 'الشهداء وحمراء الأسد', 'The martyrs & Hamra’ al-Asad'),
  ];

  static const List<BadrCaption> captions = [
    // ── Intro
    BadrCaption(0, 'غزوة أُحُد — السبت ٧ شوال ٣هـ', 'The Battle of Uhud — Saturday, 7 Shawwal, 3 AH'),
    BadrCaption(3.5, '٧٠٠ مسلم أمام ٣٠٠٠ من قريش. جبل أحد خلف المسلمين، وجبل الرماة هو الثغرة الوحيدة.',
        '700 Muslims face 3,000 of Quraysh. Mount Uhud is at the Muslims’ back — and the archers’ hill is the only gap.'),

    // ── 1. Warning & muster
    BadrCaption(9, 'لم تهدأ ثائرة قريش بعد بدر: موّلت جيشًا من أرباح قافلة أبي سفيان (نحو ٥٠ ألف دينار) وحشدت كنانة والأحابيش.',
        'Quraysh could not forget Badr: they funded an army from the profits of Abu Sufyan’s caravan (about 50,000 dinars) and mustered Kinana and the Ahabish.'),
    BadrCaption(17, '٣٠٠٠ مقاتل، منهم ٢٠٠ فارس و٧٠٠ دِرع و٣٠٠٠ بعير، وخرجت معهم ١٥ امرأة على رأسهن هند بنت عتبة لإثارة الحماسة.',
        '3,000 fighters — 200 horsemen, 700 coats of mail, 3,000 camels — and 15 women led by Hind bint ‘Utba to stir their fervour.'),
    BadrCaption(25, 'وبعث العباس بن عبد المطلب من مكة رسالة سرّية مستعجلة مع رجل من بني غفار؛ وصلت المدينة في ٣ أيام وسلّمها للنبي ﷺ وهو في قباء.',
        'From Makkah, al-‘Abbas sent an urgent secret letter with a man of Banu Ghifar; in three days it reached the Prophet ﷺ at Quba’ — giving the Muslims time to prepare.'),

    // ── 2. Consultation & march
    BadrCaption(34, 'الشورى (الجمعة ٦ شوال): رأى النبي ﷺ البقاء في المدينة وقتال العدو في طرقها الضيقة، ووافقه عبد الله بن أبي، وتحمّس الشباب الذين لم يشهدوا بدرًا للخروج.',
        'Consultation (Friday, 6 Shawwal): the Prophet ﷺ favoured staying in Madinah to fight in its narrow streets, and Ibn Ubayy agreed — but the youths who missed Badr were eager to march out.'),
    BadrCaption(44, 'فدخل النبي ﷺ بيته ولبس لأمته، فندم الصحابة وقالوا: «إن شئت فاقعد»، فقال: «ما ينبغي لنبي إذا لبس لأمته أن يضعها حتى يقاتل».',
        'He entered his house and put on his armour. The Companions regretted pressing him: “Stay, if you wish.” He said: “It is not for a prophet, once he has put on his armour, to lay it down until he fights.”',
        CaptionKind.quote),
    BadrCaption(56, 'وفي الطريق عند «الشوط» تمرّد عبد الله بن أبي وانسحب بثلاثمئة من أتباعه: «أطاعهم وعصاني، علام نقتل أنفسنا؟»',
        'On the road at al-Shawt, ‘Abd Allah ibn Ubayy rebelled and withdrew with 300 followers: “He obeyed them and disobeyed me — why should we get ourselves killed?”',
        CaptionKind.quote),
    BadrCaption(66, 'فتراجع جيش المسلمين إلى ٧٠٠ في مواجهة ٣٠٠٠، وسلك النبي ﷺ طريقًا وعرة عبر بساتين حارثة حتى بلغ سفح أحد آمنًا من خلف جيش العدو.',
        'The army shrank to 700 against 3,000. The Prophet ﷺ took a rugged path through the orchards of Haritha until he reached the foot of Uhud, safe behind the enemy’s army.'),

    // ── 3. Positions
    BadrCaption(80, 'وصل المسلمون سفح أحد فجر السبت ٧ شوال، وجعلوا الجبل خلف ظهورهم والمدينة أمامهم.',
        'At dawn on Saturday the Muslims reached the foot of Uhud, placing the mountain at their backs and Madinah before them.'),
    BadrCaption(88, 'نظّم النبي ﷺ الصفوف: الزبير بن العوام على جناح، والمنذر بن عمرو على الآخر، وحامل اللواء مصعب بن عمير.',
        'The Prophet ﷺ arranged the ranks: al-Zubayr on one wing, al-Mundhir ibn ‘Amr on the other, and Mus‘ab ibn ‘Umayr bearing the banner.'),
    BadrCaption(95, 'وعسكرت قريش قبالتهم: القيادة لأبي سفيان، وخالد بن الوليد على الميمنة وعكرمة على الميسرة.',
        'Quraysh camped opposite: Abu Sufyan in command, Khalid ibn al-Walid on one wing and ‘Ikrima on the other.'),
    BadrCaption(101, 'وجبل الرماة هو الثغرة الوحيدة للالتفاف، فوضع عليه النبي ﷺ ٥٠ رامياً بقيادة عبد الله بن جبير: «انضحوا الخيل عنا بالنبل، وإن كانت لنا أو علينا فاثبتوا مكانكم، لا نؤتين من قبلكم».',
        'The archers’ hill was the only gap to outflank them, so the Prophet ﷺ stationed 50 archers under ‘Abd Allah ibn Jubayr: “Keep the horses off us with arrows. Whether it goes for us or against us, hold your place — let us not be attacked from your side.”',
        CaptionKind.quote),

    // ── 4. Duels & charge
    BadrCaption(112, 'بدأت المعركة بالمبارزات: برز طلحة بن أبي طلحة، حامل لواء قريش، فجندله عليّ بن أبي طالب بضربة واحدة.',
        'The battle opened with duels: Talha ibn Abi Talha, Quraysh’s standard-bearer, stepped out — and ‘Ali ibn Abi Talib felled him with a single blow.'),
    BadrCaption(119, 'وتتابع فرسان بني عبد الدار على حمل اللواء، فقتلهم عليّ وحمزة وعاصم بن ثابت واحدًا تلو الآخر حتى سقط اللواء ولم يجرؤ أحد على رفعه.',
        'The sons of ‘Abd al-Dar took up the banner one after another, and ‘Ali, Hamza and ‘Asim ibn Thabit cut them down — until the banner fell and no one dared lift it.'),
    BadrCaption(128, 'وحاول خالد بن الوليد الالتفاف ثلاث مرات من خلف جبل الرماة، فأمطرهم الرماة بالنبال وردّوهم.',
        'Khalid ibn al-Walid tried three times to sweep round behind the archers’ hill; the archers showered his horsemen with arrows and drove them back.'),
    BadrCaption(134, 'فاندفع المسلمون بهجوم كاسح، وقاد أبو دجانة — الذي أخذ سيف النبي ﷺ وعصب رأسه بعصابة حمراء — مع حمزة هجومًا زلزل صفوف المشركين.',
        'The Muslims surged forward. Abu Dujana — who had taken the Prophet’s sword and tied a red band on his head — led the charge with Hamza that shook the polytheists’ ranks.'),

    // ── 5. The disaster
    BadrCaption(142, 'انهارت صفوف قريش وفرّوا تاركين نساءهم وغنائمهم. فرأى معظم الرماة ذلك فصاحوا: «الغنيمة! الغنيمة!» ونسوا أمر النبي ﷺ.',
        'Quraysh’s lines collapsed; they fled, leaving their women and spoils. Most of the archers saw it and cried, “The spoils! The spoils!” — forgetting the Prophet’s order.'),
    BadrCaption(150, 'وذكّرهم ابن جبير بالعهد، لكن ٤٠ رامياً نزلوا ولم يبق معه إلا تسعة.',
        'Ibn Jubayr reminded them of their pledge — but 40 archers went down, leaving him with only nine.'),
    BadrCaption(155, 'ولمح خالد بن الوليد خلوّ الجبل، فالتفّ بفرسانه وصعد التلّ وقضى على من بقي من الرماة، ثم انقضّ على مؤخرة المسلمين.',
        'Khalid saw the hill stand empty. He wheeled his horsemen round, climbed it, cut down the remaining archers, and fell upon the Muslims’ rear.'),
    BadrCaption(164, 'ورفعت عمرة بنت علقمة اللواء الساقط فتجمّع المشركون حوله، وصار المسلمون بين فكّي كماشة، واختلطت الصفوف حتى قُتل اليمان والد حذيفة خطأً.',
        '‘Amra bint ‘Alqama raised the fallen banner and the polytheists rallied to it. The Muslims were caught in a pincer; ranks blurred until al-Yaman, Hudhayfa’s father, was killed by mistake.'),

    // ── 6. Hamza & Mus'ab
    BadrCaption(172, 'حنظلة بن أبي عامر خرج جُنبًا ليلحق بالجهاد، فاندفع نحو أبي سفيان حتى استُشهد — وهو الذي سُمّي «غسيل الملائكة».',
        'Handhala ibn Abi ‘Amir rushed out still in a state of major impurity so as not to miss the jihad. He charged toward Abu Sufyan until he fell — he who is called “the one washed by the angels”.'),
    BadrCaption(180, 'وكان حمزة بن عبد المطلب — أسد الله — يقاتل في قلب المعركة، ووحشيٌّ يتربّص به خلف صخرة، وقد وُعد بالحرية إن قتله.',
        'Hamza ibn ‘Abd al-Muttalib — the Lion of God — fought in the heart of the battle, while Wahshi lay in wait behind a rock, promised his freedom if he killed him.'),
    BadrCaption(188, 'فرمى وحشيٌّ حربته، وسقط أسد الله حمزة شهيدًا.',
        'Wahshi hurled his spear — and the Lion of God, Hamza, fell a martyr.', CaptionKind.quote),
    BadrCaption(198, 'واستُشهد مصعب بن عمير حامل اللواء، وكان يشبه النبي ﷺ في ملامحه، فأخذ اللواء عليّ.',
        'Mus‘ab ibn ‘Umayr, the banner-bearer, was martyred. He resembled the Prophet ﷺ in his features — and ‘Ali took up the banner.'),

    // ── 7. Rumour & shield
    BadrCaption(204, 'وصرخ صارخ: «إن محمدًا قد قُتل!» فانهارت معنويات كثير من المسلمين.',
        'Someone cried out: “Muhammad has been killed!” Many Muslims lost heart.',
        CaptionKind.quote),
    BadrCaption(208, 'فصاح أنس بن النضر: «قوموا فموتوا على ما مات عليه!» واندفع يقاتل حتى استُشهد وبه أكثر من ٨٠ طعنة ورمية.',
        'Anas ibn al-Nadr cried: “Rise and die for what he died for!” and fought until he was martyred, bearing more than eighty wounds.',
        CaptionKind.quote),
    BadrCaption(216, 'وتركّز الهجوم على النبي ﷺ: رماه عتبة بن أبي وقاص بالحجارة فكسر رباعيته وشجّ وجهه الشريف.',
        'The assault now focused on the Prophet ﷺ: ‘Utba ibn Abi Waqqas struck him with stones, breaking his tooth and wounding his blessed face.'),
    BadrCaption(224, 'والتفّ حوله نفر قليل يفدونه بأنفسهم: أبو دجانة ترّس عليه بظهره والنبل يقع فيه، وطلحة يصدّ الضربات بيده حتى شُلّت.',
        'A small band closed around him to shield him with their lives: Abu Dujana covered him with his back as arrows struck it, and Talha warded off blows with his hand until it was crippled.'),
    BadrCaption(232, 'ونسيبة بنت كعب تذود عنه بالسيف، وسعد بن أبي وقاص يرمي والنبي ﷺ يناوله السهام: «ارمِ فداك أبي وأمي».',
        'Nusayba bint Ka‘b fought for him with the sword, and Sa‘d ibn Abi Waqqas shot while the Prophet ﷺ handed him arrows: “Shoot — may my father and mother be your ransom.”',
        CaptionKind.quote),

    // ── 8. The glen
    BadrCaption(240, 'وأدرك كعب بن مالك أن النبي ﷺ حيّ، فنادى: «يا معشر المسلمين أبشروا، هذا رسول الله!» فاشتدّت عزائمهم وتراجعوا محيطين به، وصعد به طلحة إلى شِعب أحد.',
        'Ka‘b ibn Malik realised the Prophet ﷺ was alive and cried: “O Muslims, rejoice — this is the Messenger of God!” Their resolve returned; they fell back around him and Talha carried him up into the glen of Uhud.',
        CaptionKind.quote),
    BadrCaption(250, 'حاول خالد وأبو سفيان الصعود إليهم، فرماهم عمر بن الخطاب ومعه نفر من الصحابة بالحجارة والسهام حتى نزلوا.',
        'Khalid and Abu Sufyan tried to climb up to them, but ‘Umar ibn al-Khattab and a few Companions pelted them with stones and arrows until they came down.'),
    BadrCaption(258, 'ثم نادى أبو سفيان: «أفيكم محمد؟» فلم يجبه أحد بأمر النبي ﷺ، فصاح: «اعْلُ هُبَل!» فأمر النبي ﷺ عمر أن يرد: «الله أعلى وأجلّ».',
        'Abu Sufyan called: “Is Muhammad among you?” No one answered, by the Prophet’s order. He shouted: “Exalted be Hubal!” and the Prophet ﷺ told ‘Umar to reply: “God is higher and more majestic.”',
        CaptionKind.quote),
    BadrCaption(266, 'فقال: «يوم بيوم بدر، والحرب سجال». فردّ عمر: «لا سواء؛ قتلانا في الجنة وقتلاكم في النار».',
        'He said: “A day for the day of Badr — war goes by turns.” ‘Umar answered: “Not equal — our dead are in Paradise, yours in the Fire.”',
        CaptionKind.quote),

    // ── 9. After
    BadrCaption(272, 'أدركت قريش أن غزو المدينة أو إبادة المسلمين في معقلهم الجبلي مستحيل ومرهق، فاكتفت بما حققته من ثأر وانصرفت نحو مكة.',
        'Quraysh realised that invading Madinah, or destroying the Muslims in their mountain stronghold, was impossible and exhausting. Content with their revenge, they turned back toward Makkah.'),
    BadrCaption(282, 'وتفقّد النبي ﷺ القتلى، وحزن حزنًا شديدًا لم يشهد مثله قط حين رأى جثمان عمّه حمزة وقد مُثّل بجسده.',
        'The Prophet ﷺ went among the dead and grieved as never before when he saw the body of his uncle Hamza, which had been mutilated.'),
    BadrCaption(294, 'استُشهد من المسلمين ٧٠ صحابيًا — منهم حمزة ومصعب بن عمير وحنظلة وسعد بن الربيع — ودُفنوا في مواضعهم، وقُتل من قريش ٢٢.',
        '70 Companions were martyred — among them Hamza, Mus‘ab ibn ‘Umayr, Handhala and Sa‘d ibn al-Rabi‘ — and buried where they fell. Quraysh lost 22.'),
    BadrCaption(306, 'وفي الغد (الأحد ٨ شوال) أمر النبي ﷺ بمطاردة العدو في «حمراء الأسد» ليُظهر القوة، فخافت قريش ومضت إلى مكة. وبقي الدرس خالدًا: عاقبة مخالفة الأمر والحرص على الدنيا.',
        'The next day (Sunday, 8 Shawwal) the Prophet ﷺ ordered a pursuit to Hamra’ al-Asad to show strength; Quraysh took fright and went on to Makkah. The lesson endures: the cost of disobeying orders and clinging to the world.'),
  ];

  static BadrChapter chapterAt(double t) {
    var c = chapters.first;
    for (final ch in chapters) {
      if (t >= ch.start) c = ch;
    }
    return c;
  }

  static BadrCaption? captionAt(double t) {
    BadrCaption? c;
    for (final cp in captions) {
      if (t >= cp.start) c = cp;
    }
    return c;
  }

  static double captionEnd(BadrCaption c) {
    final i = captions.indexOf(c);
    return i + 1 < captions.length ? captions[i + 1].start : UhudT.endCard;
  }
}
