import '../engine/khandaq_sim.dart';
import 'badr_content.dart';

/// Chapters & captions of the Battle of the Trench (al-Ahzab).
class KhandaqContent {
  KhandaqContent._();

  static const List<BadrChapter> chapters = [
    BadrChapter(0, KhT.intro, 'غزوة الأحزاب (الخندق)', 'The Battle of the Trench (al-Ahzab)', 'شوال ٥هـ', 'Shawwal, 5 AH'),
    BadrChapter(1, KhT.c1, 'التحريض وتشكيل التحالف', 'Incitement & the coalition', 'وفد بني النضير', 'The Banu al-Nadir delegation'),
    BadrChapter(2, KhT.c2, 'الشورى وحفر الخندق', 'Consultation & digging the trench', 'سلمان الفارسي', 'Salman al-Farisi'),
    BadrChapter(3, KhT.c3, 'وصول الأحزاب والصدمة', 'The Ahzab arrive — and are stunned', 'مكيدة ما عرفتها العرب', 'A stratagem the Arabs never knew'),
    BadrChapter(4, KhT.c4, 'الحصار ومحاولات الاقتحام', 'The siege & the attempts to cross', 'النبال عبر الخندق', 'Arrows across the trench'),
    BadrChapter(5, KhT.c5, 'مبارزة عمرو بن عبد ودّ', 'The duel with ‘Amr ibn ‘Abd Wudd', 'عليّ في مواجهة ألف فارس', '‘Ali against a thousand horsemen'),
    BadrChapter(6, KhT.c6, 'الخيانة الكبرى', 'The great betrayal', 'نقض بني قريظة للعهد', 'Banu Qurayza break the pact'),
    BadrChapter(7, KhT.c7, 'نعيم بن مسعود: الدهاء الاستراتيجي', 'Nu‘aym ibn Mas‘ud: strategic cunning', 'الحرب خدعة', 'War is deception'),
    BadrChapter(8, KhT.c8, 'الريح العاتية', 'The howling wind', 'حذيفة في معسكر قريش', 'Hudhayfa in Quraysh’s camp'),
    BadrChapter(9, KhT.c9, 'انسحاب الأحزاب', 'The Ahzab depart', 'خلت الساحة', 'The field is empty'),
  ];

  static const List<BadrCaption> captions = [
    // ── Intro
    BadrCaption(0, 'غزوة الأحزاب (الخندق) — شوال ٥هـ', 'The Battle of the Trench (al-Ahzab) — Shawwal, 5 AH'),
    BadrCaption(3.5, '١٠٠٠٠ من الأحزاب أمام ٣٠٠٠ مسلم، وبينهما خندق لم تعرفه العرب.',
        '10,000 of the Confederates face 3,000 Muslims — with a trench between them the Arabs had never seen.'),

    // ── 1. Incitement
    BadrCaption(9, 'بعد أن أجلى النبي ﷺ يهود بني النضير عن المدينة (السنة ٤هـ) لمحاولتهم اغتياله، استقر زعماؤهم في خيبر وقرروا الانتقام.',
        'After the Prophet ﷺ expelled Banu al-Nadir from Madinah (year 4) for plotting to kill him, their chiefs settled at Khaybar and resolved on revenge.'),
    BadrCaption(18, 'فخرج وفد منهم — حيي بن أخطب وسلام بن أبي الحقيق وكنانة بن الربيع — إلى مكة وحرّضوا قريشًا على غزو المدينة، وشهدوا أن دين الأصنام خير من دين محمد ﷺ.',
        'A delegation — Huyayy ibn Akhtab, Sallam ibn Abi al-Huqayq and Kinana ibn al-Rabi‘ — went to Makkah, urged Quraysh to invade Madinah, and swore their idol-worship beat Muhammad’s religion.'),
    BadrCaption(29, 'وأغروا غطفان بنصف ثمار خيبر عامًا، وانضمت سُليم وأسد وفزارة وأشجع ومرة، فتشكّل أكبر جيش عربي عرفته الجزيرة.',
        'They tempted Ghatafan with half of Khaybar’s dates for a year; Sulaym, Asad, Fazara, Ashja‘ and Murra joined — forming the largest united Arab army Arabia had known.'),
    BadrCaption(36, 'وبلغت الأخبار النبي ﷺ عبر خزاعة، حلفاء المسلمين، قبل وصول الجيش بأيام كافية.',
        'News reached the Prophet ﷺ through Khuza‘a, the Muslims’ allies, days before the army arrived.'),

    // ── 2. Consultation & digging
    BadrCaption(42, 'استشار النبي ﷺ أصحابه: كان من المستحيل مواجهة ١٠٠٠٠ مقاتل في سهل مفتوح. فأشار سلمان الفارسي بفكرة لم تعرفها العرب: «إنا كنا بأرض فارس إذا حوصرنا خندقنا علينا».',
        'The Prophet ﷺ consulted his Companions: facing 10,000 men in open ground was impossible. Salman al-Farisi proposed something the Arabs had never known: “In Persia, when we were besieged, we dug a trench around us.”',
        CaptionKind.quote),
    BadrCaption(52, 'كانت المدينة محصّنة من ثلاث جهات: حرّتان بركانيتان شرقًا وغربًا، وبساتين ونخيل ومساكن بني قريظة جنوبًا — ولم تبقَ إلا ثغرة واحدة مكشوفة في الشمال بين الحرّتين.',
        'Madinah was naturally guarded on three sides: two lava fields east and west, and orchards, palms and the homes of Banu Qurayza to the south. Only one open gap remained — in the north, between the two lava fields.'),
    BadrCaption(62, 'قسّم النبي ﷺ العمل: كل عشرة رجال يحفرون أربعين ذراعًا. وشارك بنفسه في الحفر ونقل التراب، وربط الحجر على بطنه من شدة الجوع.',
        'The Prophet ﷺ divided the work: every ten men dug forty cubits. He himself dug and carried earth, tying a stone to his belly against hunger.'),
    BadrCaption(74, 'بلغ طول الخندق نحو ٥٫٥ كم، وعرضه ٤٫٥ إلى ٥ أمتار فلا تقفز فوقه الخيل، وعمقه نحو ٣٫٥ أمتار.',
        'The trench ran about 5.5 km, 4.5–5 m wide so that horses could not leap it, and some 3.5 m deep.'),
    BadrCaption(84, 'وأتمّ المسلمون الحفر في وقت قياسي (بين ٦ و١٥ يومًا) قبل وصول جيش الأحزاب.',
        'The Muslims finished in record time — between 6 and 15 days — before the Confederate army arrived.'),

    // ── 3. Arrival
    BadrCaption(92, 'عسكر النبي ﷺ بالمسلمين وجعل جبل سلع خلف ظهره والخندق أمامه، ووضع النساء والذراري في الآطام، وأمّر ابن أم مكتوم على المدينة.',
        'The Prophet ﷺ camped the army with Mount Sal‘ at its back and the trench in front. Women and children were sheltered in the fortified houses, with Ibn Umm Maktum in charge of Madinah.'),
    BadrCaption(102, 'ووصلت طلائع الأحزاب: قريش وحلفاؤها عند مجمع الأسيال شمال غرب المدينة، وغطفان ومن معها عند ذنب نقمى إلى جانب جبل أحد.',
        'The Confederates arrived: Quraysh and their allies at Majma‘ al-Asyal, north-west of Madinah; Ghatafan and those with them at Dhanab Naqma beside Mount Uhud.'),
    BadrCaption(110, 'فصُدمت قريش بالخندق وقالوا: «إنها لمكيدة ما كانت العرب تكيدها».',
        'Quraysh were stunned: “This is a stratagem the Arabs have never used.”', CaptionKind.quote),

    // ── 4. Siege
    BadrCaption(116, 'وتحوّلت المعركة إلى حصار ومناوشات بالنبال، فالخيالة لا تقدر على العبور؛ وراح فرسان الأحزاب يبحثون عن أضيق نقطة.',
        'The battle became a siege of skirmishes and arrows: cavalry could not cross, and the Confederate horsemen searched for the narrowest point.'),
    BadrCaption(128, 'وتكررت محاولات الاقتحام ليلًا ونهارًا، وتناوب أبو سفيان وخالد وعكرمة على الضغط.',
        'Attempts to storm the trench recurred by night and by day, with Abu Sufyan, Khalid and ‘Ikrima taking turns to press.'),
    BadrCaption(136, 'حتى شغل المشركون المسلمين عن صلاة العصر يومًا كاملًا، فدعا عليهم النبي ﷺ.',
        'Until the polytheists kept the Muslims from the ‘Asr prayer for a whole day — and the Prophet ﷺ invoked God against them.'),
    BadrCaption(144, 'وصمد المسلمون في شتاء قارس وجوع شديد، وكل ليلة يخشون اقتحامًا جديدًا.',
        'The Muslims held on through bitter winter and hard hunger, fearing a new assault each night.'),

    // ── 5. 'Amr
    BadrCaption(152, 'بحث فرسان قريش عن أضيق نقطة، فقفز عمرو بن عبد ودّ — الذي يُعدّ بألف فارس — ومعه عكرمة وضرار بخيولهم عبر ثغرة ضيقة.',
        'Quraysh’s horsemen hunted for the narrowest point — and ‘Amr ibn ‘Abd Wudd, reckoned equal to a thousand riders, leapt it with ‘Ikrima and Dirar on a narrow gap.'),
    BadrCaption(164, 'وطلب عمرو المبارزة، فخرج إليه عليّ بن أبي طالب.',
        '‘Amr called for a duel — and ‘Ali ibn Abi Talib stepped out to meet him.'),
    BadrCaption(170, 'ودارت بينهما مبارزة شرسة، انتهت بمقتل عمرو.',
        'A fierce duel followed, ending with ‘Amr’s death.'),
    BadrCaption(180, 'ففرّ عكرمة ومن معه قافزين بخيولهم إلى الضفة الأخرى من الخندق.',
        '‘Ikrima and his companions fled, leaping their horses back across to the far bank.'),
    BadrCaption(188, 'وصدّ المسلمون كل محاولة، لكن الأخطر كان قادمًا من الداخل…',
        'The Muslims repelled every attempt — but the gravest danger was coming from within…'),

    // ── 6. Betrayal
    BadrCaption(196, 'وفي ذروة الحصار تسلّل حيي بن أخطب إلى حصون بني قريظة، المتحالفين مع النبي ﷺ بعهد وميثاق في جنوب المدينة.',
        'At the height of the siege Huyayy ibn Akhtab slipped into the forts of Banu Qurayza — allies of the Prophet ﷺ by solemn pact, south of Madinah.'),
    BadrCaption(205, 'وأقنع زعيمهم كعب بن أسد بأن محمدًا قد انتهى لا محالة، فمزّق كعب الصحيفة ونقض العهد.',
        'He convinced their chief Ka‘b ibn Asad that Muhammad was finished — and Ka‘b tore up the document and broke the pact.'),
    BadrCaption(212, 'فصار المسلمون في وضع كارثي: ١٠٠٠٠ من الشمال، ونحو ٧٠٠ من بني قريظة خلف ظهورهم حيث النساء والأطفال.',
        'The Muslims were now in dire straits: 10,000 to the north, and about 700 of Banu Qurayza at their backs, where the women and children were.'),
    BadrCaption(219, 'والمنافقون يثيرون الذعر ويستأذنون في العودة لبيوتهم بحجة أنها عورة.',
        'The hypocrites spread panic and asked leave to go home, claiming their houses were exposed.'),
    BadrCaption(226, '﴿إِذْ جَاءُوكُم مِّن فَوْقِكُمْ وَمِنْ أَسْفَلَ مِنكُمْ وَإِذْ زَاغَتِ الْأَبْصَارُ وَبَلَغَتِ الْقُلُوبُ الْحَنَاجِرَ﴾',
        '“When they came upon you from above you and from below you, and when eyes turned away and hearts reached the throats.”',
        CaptionKind.quote),
    BadrCaption(232, 'وأرسل النبي ﷺ ٥٠٠ مقاتل بقيادة سلمة بن أسلم وزيد بن حارثة لحراسة المدينة وحصون النساء، يكبّرون ليلًا لإرهاب بني قريظة.',
        'The Prophet ﷺ sent 500 men under Salama ibn Aslam and Zayd ibn Haritha to guard Madinah and the women’s forts, shouting takbir at night to cow Banu Qurayza.'),

    // ── 7. Nu'aym
    BadrCaption(240, 'وفكّر النبي ﷺ في مصالحة غطفان على ثلث ثمار المدينة لينسحبوا، لكن سعد بن معاذ وسعد بن عبادة رفضا: «لا نعطيهم إلا السيف»، فمزّق النبي ﷺ الصحيفة.',
        'The Prophet ﷺ considered buying off Ghatafan with a third of Madinah’s dates; but Sa‘d ibn Mu‘adh and Sa‘d ibn ‘Ubada refused — “we give them only the sword” — and he tore up the document.',
        CaptionKind.quote),
    BadrCaption(250, 'وفي تلك اللحظة جاء نعيم بن مسعود الغطفاني وأعلن إسلامه سرًّا: «إن قومي لم يعلموا بإسلامي فمرني بما شئت». فقال ﷺ: «إنما أنت فينا رجل واحد، فخذّل عنا إن استطعت، فإن الحرب خدعة».',
        'Then Nu‘aym ibn Mas‘ud of Ghatafan came and declared his Islam in secret: “My people don’t know I have accepted Islam — command me as you wish.” The Prophet ﷺ said: “You are one man among us. Make them abandon us if you can — for war is deception.”',
        CaptionKind.quote),
    BadrCaption(262, 'فذهب نعيم إلى بني قريظة وحذّرهم: إن لم تنتصر قريش وغطفان انسحبتا وتركتاكم وحدكم، فلا تقاتلوا معهم إلا برهائن من أشرافهم.',
        'Nu‘aym went to Banu Qurayza and warned: if Quraysh and Ghatafan do not win they will withdraw and leave you alone — so fight with them only against hostages from their nobles.'),
    BadrCaption(270, 'ثم ذهب إلى قريش وغطفان: إن قريظة ندمت وستسلّمكم رهائن لمحمد ليضرب أعناقهم، فلا تعطوهم أحدًا.',
        'Then he went to Quraysh and Ghatafan: Qurayza regret it and will hand your nobles to Muhammad as hostages to be beheaded — so give them no one.'),
    BadrCaption(278, 'وفي ليلة السبت طلبت قريش من قريظة الهجوم الشامل، فاشترطت الرهائن أولًا، فانهارت الثقة تمامًا وتجمّد الهجوم المشترك.',
        'On Friday night Quraysh asked Qurayza for an all-out attack; they demanded hostages first — and trust collapsed completely, freezing the joint assault.'),

    // ── 8. The wind
    BadrCaption(286, 'وبعد قرابة شهر من الحصار، ومع نفاد المؤن وعلف الخيول وتفكك التحالف، أرسل الله في ليلة شديدة البرودة والظلمة ريحًا صرصرًا على معسكر الأحزاب.',
        'After about a month, with provisions and fodder gone and the alliance in pieces, God sent a bitterly cold, pitch-dark night and a howling wind upon the camp of the Confederates.'),
    BadrCaption(296, 'قلعت الريح خيامهم، وكفأت قدورهم، وأطفأت نيرانهم، وملأت أعينهم بالتراب. وأرسل النبي ﷺ حذيفة بن اليمان ليتسلل إلى معسكر قريش.',
        'The wind uprooted their tents, overturned their pots, put out their fires and filled their eyes with dust. The Prophet ﷺ sent Hudhayfa ibn al-Yaman to creep into Quraysh’s camp.'),
    BadrCaption(306, 'فرأى أبا سفيان يصيح: «يا معشر قريش، ما أصبحتم بدار مقام، هلك الكراع والخف، وأخلفتنا بنو قريظة، ولقينا من الريح ما ترون، فارتحلوا فإني مرتحل».',
        'He saw Abu Sufyan cry: “O Quraysh, you are not in a place to stay — horses and camels have perished, Qurayza has failed us, and you see the wind we endure. Depart, for I am departing.”',
        CaptionKind.quote),

    // ── 9. Departure
    BadrCaption(316, 'وقفز أبو سفيان على جمله وهو معقول من شدة الرعب، وانطلقت قريش عائدة إلى مكة، وتبعتها غطفان وبقية القبائل.',
        'Abu Sufyan leapt onto his camel — still hobbled in his terror — and Quraysh set off for Makkah, followed by Ghatafan and the other tribes.'),
    BadrCaption(326, 'وأصبح المسلمون صباحًا وقد خلت الساحة تمامًا من العدو.',
        'At dawn the Muslims woke to find the field entirely empty of the enemy.'),
    BadrCaption(332, 'استشهد ٦ من المسلمين وقُتل ٣ إلى ٤ من الأحزاب — لكنّ الحصار الأخطر كان اختبارًا للإيمان والصبر والدهاء.',
        'Six Muslims were martyred and three or four of the Confederates killed — yet the gravest siege was a test of faith, patience and cunning.'),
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
    return i + 1 < captions.length ? captions[i + 1].start : KhT.endCard;
  }
}
