import '../engine/fath_sim.dart';
import 'badr_content.dart';

/// Chapters & captions of the Conquest of Makkah.
class FathContent {
  FathContent._();

  static const List<BadrChapter> chapters = [
    BadrChapter(0, FathT.intro, 'فتح مكة', 'The Conquest of Makkah', 'الجمعة ٢٠ رمضان ٨هـ', 'Friday, 20 Ramadan, 8 AH'),
    BadrChapter(1, FathT.c1, 'نقض الصلح والاستغاثة', 'The broken truce & the cry for help', 'الغدر في الوتير', 'The treachery at al-Watir'),
    BadrChapter(2, FathT.c2, 'محاولة أبي سفيان والتعتيم', 'Abu Sufyan’s failed mission & the secrecy', 'رسالة حاطب', 'Hatib’s letter'),
    BadrChapter(3, FathT.c3, 'خروج الجيش', 'The army marches out', 'عشرة آلاف مقاتل', 'Ten thousand men'),
    BadrChapter(4, FathT.c4, 'عشرة آلاف نار', 'Ten thousand fires', 'إسلام أبي سفيان', 'Abu Sufyan accepts Islam'),
    BadrChapter(5, FathT.c5, 'الأرتال الأربعة', 'The four columns', 'يوم المرحمة', 'The day of mercy'),
    BadrChapter(6, FathT.c6, 'الخندمة: الاشتباك الوحيد', 'al-Khandama: the only skirmish', 'خالد بن الوليد', 'Khalid ibn al-Walid'),
    BadrChapter(7, FathT.c7, 'دخول مكة', 'Entering Makkah', 'رأسٌ مطأطئ تواضعًا لله', 'A head bowed in humility'),
    BadrChapter(8, FathT.c8, 'تطهير الكعبة', 'Cleansing the Ka‘ba', 'جاء الحق وزهق الباطل', 'Truth has come'),
    BadrChapter(9, FathT.c9, 'الأذان والمفتاح', 'The adhan & the key', 'بلال فوق الكعبة', 'Bilal atop the Ka‘ba'),
    BadrChapter(10, FathT.c10, 'اذهبوا فأنتم الطلقاء', 'Go — you are free', 'العفو العام', 'The general pardon'),
    BadrChapter(11, FathT.c11, 'ما بعد الفتح', 'After the conquest', 'عام الوفود', 'The Year of Delegations'),
  ];

  static const List<BadrCaption> captions = [
    // ── Intro
    BadrCaption(0, 'فتح مكة — الجمعة ٢٠ رمضان ٨هـ', 'The Conquest of Makkah — Friday, 20 Ramadan, 8 AH'),
    BadrCaption(3.5, 'الفتح الأعظم: ١٠٠٠٠ مسلم يدخلون مكة، وعفوٌ عام بدل الانتقام.',
        'The Greatest Conquest: 10,000 Muslims enter Makkah — and mercy takes the place of revenge.'),

    // ── 1. The broken truce
    BadrCaption(9, 'كان بين المسلمين وقريش صلح الحديبية (٦هـ) لعشر سنين، ولكل قبيلة أن تدخل في حلف من تشاء: فدخلت خزاعة في حلف النبي ﷺ، وبنو بكر في حلف قريش.',
        'The Muslims and Quraysh were bound by the treaty of al-Hudaybiyya (6 AH) for ten years, and each tribe could join the side it chose: Khuza‘a joined the Prophet ﷺ, Banu Bakr joined Quraysh.'),
    BadrCaption(19, 'في شعبان ٨هـ أغارت بنو بكر على خزاعة ليلًا وهم نيام عند ماء «الوتير»، وقتلوهم حتى بعد أن لجأوا إلى الحرم.',
        'In Sha‘ban 8 AH, Banu Bakr raided Khuza‘a by night as they slept at the water of al-Watir — and killed them even after they fled into the Sanctuary.'),
    BadrCaption(27, 'وأمدّت قريش بني بكر بالسلاح، وقاتل معهم بعض أشرافها متنكرين في ظلام الليل — صفوان وعكرمة — فنقضوا الصلح رسميًا.',
        'Quraysh supplied Banu Bakr with weapons, and some of its nobles — Safwan and ‘Ikrima — fought beside them disguised in the dark. The treaty was officially broken.'),
    BadrCaption(36, 'فانطلق عمرو بن سالم الخزاعي إلى المدينة ينشد النبي ﷺ شعرًا يستنصره، فقال له: «نُصرتَ يا عمرو بن سالم».',
        '‘Amr ibn Salim of Khuza‘a hurried to Madinah and, standing before the Prophet ﷺ, recited verses begging for help. He answered: “You are aided, ‘Amr ibn Salim.”',
        CaptionKind.quote),

    // ── 2. Abu Sufyan & secrecy
    BadrCaption(46, 'وأدركت قريش فداحة ما فعلت، فأرسلت أبا سفيان إلى المدينة لتجديد الصلح. لكن ابنته أم حبيبة، زوجة النبي ﷺ، طوت فراشه عنه: «هو فراش رسول الله وأنت رجل مشرك نجس».',
        'Quraysh realised the gravity of what they had done and sent Abu Sufyan to Madinah to renew the treaty. But his own daughter Umm Habiba, the Prophet’s wife, folded the Prophet’s bed away: “It is the Messenger’s bed — and you are an unclean polytheist.”',
        CaptionKind.quote),
    BadrCaption(58, 'ولم يجبه النبي ﷺ ولا أبو بكر ولا عمر ولا علي، فعاد إلى مكة يائسًا.',
        'Neither the Prophet ﷺ, nor Abu Bakr, ‘Umar or ‘Ali answered him — and he went back to Makkah in despair.'),
    BadrCaption(66, 'وأراد النبي ﷺ دخول مكة دون إراقة دماء، فدعا: «اللهم خذ العيون والأخبار عن قريش حتى نبغتها في بلادها»، ولم يخبر حتى أقرب أصحابه بوجهة الجيش.',
        'The Prophet ﷺ wanted to enter Makkah without bloodshed, so he prayed: “O God, take the eyes and the news from Quraysh until we take them by surprise in their own land.” He told not even his closest Companions where the army was bound.',
        CaptionKind.quote),
    BadrCaption(76, 'وأرسل سرية صغيرة بقيادة أبي قتادة إلى «بطن إضم» على طريق الشام ليوهم العيون أن وجهته نحو الشمال.',
        'He sent a small squad under Abu Qatada toward Batn Idam on the road to Syria, to make watchers think he was heading north.'),
    BadrCaption(82, 'وحاول الصحابي حاطب بن أبي بلتعة إرسال رسالة سرية مع امرأة إلى قريش يخبرهم بزحف النبي ﷺ — ليحفظ أهله وماله لا خيانةً للإسلام.',
        'The Companion Hatib ibn Abi Balta‘a tried to send a secret letter with a woman to Quraysh about the Prophet’s advance — to protect his family and property, not out of betrayal of Islam.'),
    BadrCaption(92, 'فنزل الوحي، فأرسل النبي ﷺ عليًّا والزبير فاعترضا المرأة في «روضة خاخ» وأخذا الرسالة، وعفا عن حاطب لأنه من أهل بدر.',
        'Revelation came; the Prophet ﷺ sent ‘Ali and al-Zubayr, who intercepted the woman at Rawdat Khakh and took the letter. He forgave Hatib, for he was a man of Badr.'),

    // ── 3. March
    BadrCaption(102, 'وخرج النبي ﷺ من المدينة في ١٠ رمضان ٨هـ، واستخلف عليها أبا رُهم الغفاري، ومعه ١٠٠٠٠ مقاتل — أكبر جيش إسلامي حتى ذلك اليوم.',
        'The Prophet ﷺ marched out of Madinah on 10 Ramadan, 8 AH, leaving Abu Ruhm al-Ghifari in charge, with 10,000 fighters — the largest Muslim army to that day.'),
    BadrCaption(112, 'وانضمت إليهم في الطريق قبائل سُليم ومزينة وجهينة وغفار وأسلم وأشجع. ولم يتحرك من قريش أحد، فقد كانوا في غفلة تامة.',
        'On the way Sulaym, Muzayna, Juhayna, Ghifar, Aslam and Ashja‘ joined them. Not one man of Quraysh moved — they were in complete heedlessness.'),
    BadrCaption(121, 'ووصل الجيش ليلًا إلى «مرّ الظهران» (وادي فاطمة)، على بُعد نحو ٢٢ كم شمال غرب مكة، وعسكر هناك.',
        'By night the army reached Marr al-Zahran (today’s Wadi Fatima), some 22 km north-west of Makkah, and camped.'),

    // ── 4. Ten thousand fires
    BadrCaption(129, 'وأمر النبي ﷺ كل جندي أن يوقد نارًا، فاشتعلت ١٠٠٠٠ نار في الوادي، في مشهد مهيب يكسر إرادة القتال لدى قريش.',
        'The Prophet ﷺ ordered every soldier to light a fire — and 10,000 fires blazed in the valley, a majestic sight meant to break Quraysh’s will to fight.'),
    BadrCaption(138, 'وفي تلك الليلة خرج أبو سفيان وحكيم بن حزام وبديل بن ورقاء يستطلعون الأخبار، فإذا ببحر من النيران!',
        'That night Abu Sufyan, Hakim ibn Hizam and Budayl ibn Warqa’ went out to scout — and found a sea of fire.'),
    BadrCaption(145, 'فلقيهم العباس عمّ النبي ﷺ فأركب أبا سفيان خلفه على بغلة النبي ﷺ حتى أدخله عليه.',
        'al-‘Abbas, the Prophet’s uncle, met them and seated Abu Sufyan behind him on the Prophet’s mule, bringing him before the Prophet ﷺ.'),
    BadrCaption(151, 'وفي الصباح أسلم أبو سفيان. وأعلن النبي ﷺ: «من دخل دار أبي سفيان فهو آمن، ومن أغلق عليه بابه فهو آمن، ومن دخل المسجد فهو آمن».',
        'In the morning Abu Sufyan accepted Islam. The Prophet ﷺ declared: “Whoever enters Abu Sufyan’s house is safe; whoever shuts his door is safe; whoever enters the Mosque is safe.”',
        CaptionKind.quote),
    BadrCaption(160, 'ثم أمر النبي ﷺ العباس أن يحبس أبا سفيان عند مضيق الوادي ليرى الجيش وهو يعبر: مرّت القبائل براياتها تباعًا.',
        'Then he told al-‘Abbas to hold Abu Sufyan at the narrows of the valley to watch the army pass: the tribes went by under their banners, one after another.'),
    BadrCaption(168, 'ثم مرّت «الكتيبة الخضراء» — المهاجرون والأنصار مدججين بالحديد لا يُرى منهم إلا العيون، وفي وسطهم النبي ﷺ — فقال أبو سفيان مذهولًا: «ما لأحد بهؤلاء قِبل ولا طاقة».',
        'Then came the Green Battalion — the Muhajirun and Ansar armoured in iron so that only their eyes showed, the Prophet ﷺ in their midst — and Abu Sufyan said, stunned: “No one can stand against these.”',
        CaptionKind.quote),

    // ── 5. Four columns
    BadrCaption(178, 'وانطلق مسرعًا إلى مكة يصيح في قريش بالاستسلام، فتفرّق الناس إلى بيوتهم وإلى المسجد الحرام.',
        'He raced to Makkah, crying to Quraysh to surrender; the people scattered to their houses and to the Sacred Mosque.'),
    BadrCaption(186, 'عند ذي طوى قسّم النبي ﷺ الجيش أربعة أرتال: خالد من الجنوب، والزبير من الشمال، وأبو عبيدة في الوسط، وسعد من الغرب — ولا قتال إلا لمن قاتلهم.',
        'At Dhi Tuwa the Prophet ﷺ divided the army into four columns: Khalid from the south, al-Zubayr from the north, Abu ‘Ubayda through the middle and Sa‘d ibn ‘Ubada from the west — with strict orders to fight only those who fought them.'),
    BadrCaption(196, 'لكن النبي ﷺ سمع سعدًا يقول: «اليوم يوم الملحمة، اليوم تُستحل الحرمة»، فخشي أن يبطش بأهل مكة، فأخذ الراية وأعطاها لابنه قيس: «بل اليوم يوم المرحمة، اليوم يُعز الله فيه قريشًا».',
        'But the Prophet ﷺ heard Sa‘d say: “Today is the day of slaughter; today the sanctity is violated.” Fearing he might strike the people of Makkah, he took the banner and gave it to Sa‘d’s son Qays: “No — today is the day of mercy; today God honours Quraysh.”',
        CaptionKind.quote),

    // ── 6. Khandama
    BadrCaption(208, 'وفي المحور الجنوبي تجمّع غلاة قريش عند «الخندمة» وأمطروا جيش خالد بالنبال، فاضطر خالد للرد دفاعًا عن النفس.',
        'In the southern column, die-hards of Quraysh gathered at al-Khandama and showered Khalid’s men with arrows; Khalid had to answer in self-defence.'),
    BadrCaption(214, 'قُتل ١٢ رجلًا من المشركين (وقيل ٢٨)، وهرب عكرمة نحو اليمن وصفوان نحو جدة؛ واستشهد من المسلمين كرز بن جابر وخنيس بن خالد، إذ ضلّا الطريق.',
        '12 polytheists were killed (some say 28); ‘Ikrima fled toward Yemen and Safwan toward Jeddah. Two Muslims were martyred — Kurz ibn Jabir and Khunays ibn Khalid, who had lost their way.'),

    // ── 7. Entering
    BadrCaption(224, 'ودخلت المحاور الثلاثة (الزبير وأبو عبيدة وقيس بن سعد) مكة بسلام تام دون أي مقاومة.',
        'The other three columns — al-Zubayr, Abu ‘Ubayda and Qays ibn Sa‘d — entered Makkah in complete peace, meeting no resistance.'),
    BadrCaption(230, 'ثم دخل النبي ﷺ مكة راكبًا ناقته القصواء، مطأطئًا رأسه الشريف تواضعًا لله حتى كادت لحيته تمس رحل الناقة، وهو يقرأ سورة الفتح.',
        'Then the Prophet ﷺ entered Makkah on his she-camel al-Qaswa, his noble head bowed so low in humility before God that his beard almost touched the saddle, reciting Surat al-Fath.'),

    // ── 8. Idols
    BadrCaption(240, 'وطاف النبي ﷺ بالبيت سبعًا، وحول الكعبة ٣٦٠ صنمًا.',
        'The Prophet ﷺ circled the House seven times — and around the Ka‘ba stood 360 idols.'),
    BadrCaption(246, 'فجعل يشير إليها بقوسه فتتساقط على وجوهها وهو يردد: ﴿وَقُلْ جَاءَ الْحَقُّ وَزَهَقَ الْبَاطِلُ إِنَّ الْبَاطِلَ كَانَ زَهُوقًا﴾',
        'He pointed at them with his bow and they fell on their faces as he repeated: “Say: Truth has come and falsehood has vanished — indeed falsehood is ever bound to vanish.”',
        CaptionKind.quote),
    BadrCaption(262, 'وسقط آخر صنم، وانتهى عهد الأوثان في مكة.',
        'The last idol fell — and the age of idols in Makkah was over.'),

    // ── 9. Ka'ba, key, adhan
    BadrCaption(266, 'ثم أخذ النبي ﷺ مفتاح الكعبة من سادنها عثمان بن طلحة، ودخلها وصلّى فيها ركعتين وأزال ما فيها من صور.',
        'Then he took the key of the Ka‘ba from its keeper ‘Uthman ibn Talha, entered, prayed two rak‘as inside and removed the images within.'),
    BadrCaption(276, 'وأمر بلال بن رباح فصعد فوق ظهر الكعبة وأذّن للصلاة، في مشهد هزّ وجدان أهل مكة.',
        'He ordered Bilal ibn Rabah to climb onto the roof of the Ka‘ba and call the adhan — a scene that shook the hearts of the people of Makkah.'),
    BadrCaption(285, 'ثم خرج وأعاد المفتاح لعثمان بن طلحة: «خذوها يا بني طلحة خالدة تالدة لا ينزعها منكم إلا ظالم».',
        'Then he came out and returned the key to ‘Uthman ibn Talha: “Take it, O sons of Talha, forever and ever — none will take it from you but an oppressor.”',
        CaptionKind.quote),

    // ── 10. Pardon
    BadrCaption(298, 'ووقف النبي ﷺ على باب الكعبة وأهل مكة ينتظرون مصيرهم خائفين، فقال: «يا معشر قريش، ما تظنون أني فاعل بكم؟» قالوا: «خيرًا، أخ كريم وابن أخ كريم».',
        'The Prophet ﷺ stood at the door of the Ka‘ba as the people of Makkah waited, fearful, for their fate. He said: “O Quraysh, what do you think I will do with you?” They said: “Good — a noble brother, son of a noble brother.”',
        CaptionKind.quote),
    BadrCaption(309, 'فقال كلمته الخالدة: «اذهبوا فأنتم الطلقاء».',
        'And he spoke his timeless words: “Go — you are free.”', CaptionKind.quote),
    BadrCaption(316, 'وأهدر دم نحو ٩ إلى ١٠ أشخاص فقط، وعفا عن أغلبهم لاحقًا حين جاؤوا تائبين — عكرمة وصفوان وهند — ولم يُقتل منهم سوى ٤.',
        'Only about 9 or 10 people were outlawed; most were pardoned later when they came repentant — ‘Ikrima, Safwan, Hind — and only four were put to death.'),

    // ── 11. After
    BadrCaption(326, 'وأقام النبي ﷺ في مكة ١٩ يومًا يبايع الرجال والنساء على الصفا، وعيّن عتاب بن أسيد واليًا ومعاذ بن جبل معلّمًا.',
        'The Prophet ﷺ stayed in Makkah 19 days, taking the pledge of men and women at al-Safa, appointing ‘Attab ibn Asid governor and Mu‘adh ibn Jabal teacher.'),
    BadrCaption(335, 'وأرسل سرايا لهدم أصنام المنطقة: خالد للعزّى، وعمرو بن العاص لسُواع، وسعد الأشهلي لمناة.',
        'He sent squads to break the idols of the region: Khalid to al-‘Uzza, ‘Amr ibn al-‘As to Suwa‘, and Sa‘d al-Ashhali to Manat.'),
    BadrCaption(342, 'وبعد أسبوعين خرج بجيش ١٢٠٠٠ إلى حنين لمواجهة هوازن وثقيف، وبدأت القبائل تتوافد على المدينة أفواجًا في «عام الوفود».',
        'Two weeks later he marched with 12,000 to Hunayn to meet Hawazin and Thaqif — and the tribes began to arrive in delegations in the “Year of Delegations”.'),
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
    return i + 1 < captions.length ? captions[i + 1].start : FathT.endCard;
  }
}
