import '../engine/badr_sim.dart';

enum CaptionKind { narration, quote, instruction }

class BadrChapter {
  final int index;
  final double start;
  final String ar, en;
  final String subAr, subEn;
  const BadrChapter(this.index, this.start, this.ar, this.en, this.subAr, this.subEn);
}

class BadrCaption {
  final double start;
  final String ar, en;
  final CaptionKind kind;
  const BadrCaption(this.start, this.ar, this.en, [this.kind = CaptionKind.narration]);
}

class BadrContent {
  BadrContent._();

  static const List<BadrChapter> chapters = [
    BadrChapter(0, BadrT.intro, 'غزوة بدر الكبرى', 'The Battle of Badr', 'الجمعة ١٧ رمضان ٢هـ', 'Friday, 17 Ramadan, 2 AH'),
    BadrChapter(1, BadrT.c1, 'التموضع التكتيكي والسيطرة على الماء', 'Positioning & control of the water',
        'الحُباب بن المنذر والعريش والمطر', 'Al-Hubab, the command post & the rain'),
    BadrChapter(2, BadrT.c2, 'وصول جيش قريش واستطلاع الميدان', 'Quraysh arrive & scout the field',
        'العدوة القصوى', 'The far bank'),
    BadrChapter(3, BadrT.c3, 'تنظيم الصفوف', 'Forming the ranks', 'تكتيك «الصف» والدعاء', 'The “line” tactic & the supplication'),
    BadrChapter(4, BadrT.c4, 'الشرارة الأولى: المبارزات', 'The first spark: the duels',
        'أول قطرة دم', 'The first blood'),
    BadrChapter(5, BadrT.c5, 'الالتحام الشامل', 'The full clash', 'السهام ثم «شدّوا!»', 'Arrows, then “Charge!”'),
    BadrChapter(6, BadrT.c6, 'لحظات الحسم', 'The decisive moments', 'أبو جهل وأمية بن خلف', 'Abu Jahl & Umayya ibn Khalaf'),
    BadrChapter(7, BadrT.c7, 'الفرار ونهاية المعركة', 'The rout & the end', 'الأسرى والقليب والعودة', 'Captives, the Qalib & the return'),
  ];

  static const List<BadrCaption> captions = [
    // ── Intro
    BadrCaption(0, 'غزوة بدر الكبرى — ١٧ رمضان ٢هـ', 'The Great Battle of Badr — 17 Ramadan, 2 AH'),
    BadrCaption(3, '٣١٣ مسلمًا أمام نحو ٩٥٠ من قريش. العدوة الدنيا للمسلمين، والقصوى لقريش، وبينهما آبار بدر.',
        '313 Muslims face about 950 of Quraysh. The near bank is the Muslims’, the far bank Quraysh’s — and between them, the wells of Badr.'),

    // ── 1. Positioning & water
    BadrCaption(8, 'خرج المسلمون من المدينة، ونزلوا عند أول بئر صادفهم في «العدوة الدنيا».',
        'The Muslims march out of Madinah and halt at the first well they meet on the near bank.'),
    BadrCaption(16, 'هنا تقدّم الصحابي الحُباب بن المنذر وسأل النبي ﷺ:',
        'Al-Hubab ibn al-Mundhir steps forward and asks the Prophet ﷺ:'),
    BadrCaption(20, '«أهذا منزلٌ أنزلكه الله أم هو الرأي والحرب والمكيدة؟»',
        '“Is this a place God has ordered you to take, or is it opinion, war and strategy?”', CaptionKind.quote),
    BadrCaption(24, 'فلما أخبره أنه الرأي والحرب أشار بخطة ذكية: التقدّم إلى أقرب بئر من جهة قريش…',
        'Told it was opinion and war, he proposed a clever plan: advance to the well nearest Quraysh…'),
    BadrCaption(30, '…وبناء حوض عليه يملؤونه بالماء…', '…build a basin there and fill it with water…'),
    BadrCaption(34, '…ثم ردم الآبار التي خلفه، فأصبح الماء في يد المسلمين وحدهم.',
        '…then bury every well behind it — the water is now in Muslim hands alone.'),
    BadrCaption(38, 'وأشار سعد بن معاذ ببناء «عريش» — مقرّ قيادة — على تلّ يُشرف على الميدان، وحرسه سعد مع الأنصار.',
        'Sa‘d ibn Mu‘adh proposes a command post, the ‘arish, on a hill overlooking the field — guarded by Sa‘d and the Ansar.'),
    BadrCaption(44, 'ثم نزل المطر ليلًا: ثبّت الرمل تحت أقدام المسلمين، وجعل أرض قريش طينًا ووحلًا أعاق حركتهم. ونام المسلمون في سكينة تامة.',
        'Rain falls in the night: it firms the sand under the Muslims’ feet and turns Quraysh’s ground to hindering mud. The Muslims sleep in perfect calm.'),
    BadrCaption(52, 'وطلع فجر الجمعة ١٧ رمضان.', 'Dawn breaks on Friday, 17 Ramadan.'),

    // ── 2. Quraysh arrive
    BadrCaption(56, 'في صباح الجمعة، أقبل جيش قريش من خلف الكثيب الرملي في «العدوة القصوى» بقيادة أبي جهل.',
        'Friday morning: the army of Quraysh appears from behind the sand dune on the far bank, led by Abu Jahl.'),
    BadrCaption(64.5, 'وأرسلوا عُمير بن وهب على فرسه لاستطلاع جيش المسلمين.',
        'They send ‘Umayr ibn Wahb on horseback to scout the Muslim army.'),
    BadrCaption(70.5, 'فعاد بقلق: «هم نحو ثلاثمئة، ليس معهم مدد ولا كمين… قوم ليس لهم منعة إلا سيوفهم، والله ما أرى أن يُقتل رجل منهم حتى يقتل رجلًا منكم».',
        'He returns uneasy: “About three hundred, no reinforcements, no ambush… men with no refuge but their swords — I do not see one of them dying before he kills one of you.”',
        CaptionKind.quote),
    BadrCaption(81, 'دبّ الخلاف في قريش: حاول عتبة بن ربيعة إقناعهم بالعودة حقنًا للدماء، فاتهمه أبو جهل بالجبن واستفزّه، فأصرّ على القتال.',
        'Quraysh split: ‘Utba ibn Rabi‘a urges them to turn back and spare blood, but Abu Jahl brands him a coward and provokes him — so ‘Utba insists on fighting.'),

    // ── 3. Ranks
    BadrCaption(88, 'خرج النبي ﷺ يُسوّي الصفوف بقدح في يده، وطبّق تكتيكًا جديدًا: القتال بالصفوف المتراصّة بدلًا من «الكرّ والفرّ».',
        'The Prophet ﷺ straightens the lines with an arrow shaft — a new tactic: fighting in tight ranks instead of “charge and retreat”.'),
    BadrCaption(93.5, 'التعليمات: لا تبدؤوا حتى آمركم • ارموهم بالسهام ووفّروها • ولا تسلّوا السيوف إلا إذا التحموا بكم.',
        'Orders: do not begin until I command • shoot them when they near — and save your arrows • draw swords only when they close in.',
        CaptionKind.instruction),
    BadrCaption(99.5, 'ثم عاد ﷺ إلى العريش مع أبي بكر الصدّيق يدعو بإلحاح حتى سقط رداؤه: «اللهم إن تهلك هذه العصابة اليوم لا تُعبد في الأرض».',
        'He returns to the ‘arish with Abu Bakr and prays so earnestly his cloak slips: “O God, if this band perishes today, You will not be worshipped on earth.”',
        CaptionKind.quote),
    BadrCaption(107.5, 'فأخذ أبو بكر رداءه ووضعه على كتفيه: «حسبك يا رسول الله، إن الله منجزٌ لك ما وعدك».',
        'Abu Bakr lays the cloak back on his shoulders: “Enough, O Messenger of God — God will fulfil what He promised you.”',
        CaptionKind.quote),

    // ── 4. Duels
    BadrCaption(114, 'أول قطرة دم: اندفع الأسود بن عبد الأسد مُقسمًا ليشربنّ من حوض المسلمين أو ليهدمه، فقطع حمزة ساقه، فزحف نحو الحوض ليبرّ بقسمه، فأجهز عليه حمزة داخله.',
        'First blood: al-Aswad ibn ‘Abd al-Asad charges, swearing to drink from the Muslims’ basin or wreck it. Hamza cuts off his leg; he crawls toward the basin to keep his oath, and Hamza finishes him there.'),
    BadrCaption(123.5, 'ثم خرج عتبة وأخوه شيبة وابنه الوليد للمبارزة، فخرج لهم ثلاثة من الأنصار فرفضوا وطلبوا أكفاءً من قريش.',
        'Then ‘Utba, his brother Shayba and his son al-Walid step out to duel. Three of the Ansar answer — but they refuse, demanding peers from Quraysh.'),
    BadrCaption(129.5, 'فأخرج لهم النبي ﷺ: حمزة، وعليًّا، وعبيدة بن الحارث.',
        'So the Prophet ﷺ sends Hamza, ‘Ali and ‘Ubayda ibn al-Harith.'),
    BadrCaption(133.5, 'حمزة قتل شيبة سريعًا، وعليّ قتل الوليد، وتبادل عبيدة وعتبة ضربتين أصابتا كليهما.',
        'Hamza kills Shayba swiftly, ‘Ali kills al-Walid, and ‘Ubayda and ‘Utba trade blows that wound them both.'),
    BadrCaption(138, 'فاندفع حمزة وعليّ فأجهزا على عتبة وحملا عبيدة جريحًا (واستُشهد لاحقًا). مقتل الثلاثة في دقائق هزّ معنويات قريش قبل الالتحام.',
        'Hamza and ‘Ali rush in and finish ‘Utba, carrying the wounded ‘Ubayda back (he later died of his wounds). Three champions down in minutes shakes Quraysh’s morale before the clash.'),

    // ── 5. Clash
    BadrCaption(144, 'استشاط جيش قريش غضبًا وهجموا دفعة واحدة، فاستقبلهم المسلمون بوابل من السهام وهم ثابتون في صفوفهم.',
        'Quraysh, enraged, charge all at once — and the Muslims, holding their ranks, meet them with a storm of arrows.'),
    BadrCaption(151, 'هنا خرج النبي ﷺ من العريش يلبس درعه ويتلو: «سَيُهْزَمُ الْجَمْعُ وَيُوَلُّونَ الدُّبُرَ»، ورمى حفنة تراب نحو المشركين: «شاهت الوجوه»، ثم أمر: «شدّوا!»',
        'The Prophet ﷺ steps out of the ‘arish in his armour reciting “The company will be routed and will turn their backs”, throws a handful of dust toward the enemy — “May the faces be disfigured!” — and commands: “Charge!”',
        CaptionKind.quote),
    BadrCaption(159.5, 'التحم الجيشان بضراوة، ونزلت الملائكة تُثبّت المسلمين. ومن حماستهم عُمير بن الحُمام: ألقى تمراته وانغمس في القتال حتى استُشهد.',
        'The armies collide, and the angels descend to steady the believers. Such was their zeal that ‘Umayr ibn al-Humam threw down his dates and plunged into battle until he was martyred.'),
    BadrCaption(167, 'ورغم تفوّق قريش العددي (٣ أضعاف)، فإن التنظيم الحديدي لصفوف المسلمين وحماسهم جعلا الكفّة تميل سريعًا لصالحهم.',
        'Despite Quraysh’s three-to-one advantage, the Muslims’ iron discipline and fervour quickly tip the balance.'),

    // ── 6. Decisive moments
    BadrCaption(176, 'مع اشتداد القتال بدأ قادة قريش يسقطون. وأبو جهل محاط بحراسة مشدّدة كالغابة من الرماح.',
        'As the fighting rages, Quraysh’s leaders begin to fall. Abu Jahl is ringed by guards — a forest of spears.'),
    BadrCaption(181.5, 'سأل معاذٌ ومعوّذ ابنا عفراء عبدَ الرحمن بن عوف عن أبي جهل، فانطلقا كالصقرين وسط الزحام وضرباه حتى سقط عن فرسه.',
        'Mu‘adh and Mu‘awwidh, sons of ‘Afra’, ask ‘Abd al-Rahman ibn ‘Awf where Abu Jahl is, then dart through the crowd like falcons and strike him down from his horse.'),
    BadrCaption(188, 'وأمية بن خلف حاول الاستسلام لعبد الرحمن بن عوف، فرآه بلال — الذي عذّبه بمكة — فصاح: «رأس الكفر أمية، لا نجوتُ إن نجا!» فقتله الأنصار وابنه.',
        'Umayya ibn Khalaf tries to surrender to ‘Abd al-Rahman, but Bilal, whom he had tortured in Makkah, cries: “The head of disbelief, Umayya — may I not live if he lives!” The Ansar kill him and his son.',
        CaptionKind.quote),
    BadrCaption(197.5, 'وجاء ابن مسعود في نهاية المعركة وأجهز على أبي جهل.',
        'Near the battle’s end, Ibn Mas‘ud comes and finishes Abu Jahl.'),

    // ── 7. Rout & end
    BadrCaption(201, 'ما إن شاع خبر مقتل أبي جهل وكبار الزعماء حتى دبّ الرعب في قريش، فتفكّكت صفوفهم وولّوا هاربين نحو مكة.',
        'As word spreads that Abu Jahl and the great chiefs have fallen, terror seizes Quraysh. Their ranks collapse and they flee toward Makkah.'),
    BadrCaption(208, 'ولاحقهم المسلمون، يأسرون منهم (٧٠ أسيرًا) ويجمعون الغنائم.',
        'The Muslims pursue them, taking captives (70) and gathering the spoils.'),
    BadrCaption(216, 'انتهت المعركة كلها في بضع ساعات، قبل اشتداد حرّ الظهيرة.',
        'The whole battle ended within a few hours, before the heat of noon.'),
    BadrCaption(226, 'أُمر بدفن قتلى قريش (٧٠ قتيلًا) في بئر قديمة مهجورة تُعرف بـ«القليب»، ودُفن شهداء المسلمين (١٤ شهيدًا) في أرض المعركة.',
        'The 70 slain of Quraysh are buried in an old abandoned well called the “Qalib”; the 14 Muslim martyrs are laid to rest on the battlefield.'),
    BadrCaption(236, 'وأقام النبي ﷺ في بدر ثلاثة أيام، ثم عاد بالجيش والأسرى (٧٠ أسيرًا) منتصرًا إلى المدينة المنورة.',
        'The Prophet ﷺ stayed three days at Badr, then returned victorious to Madinah with the army and the 70 captives.'),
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

  /// Seconds until the next caption (or the end) — used for the reveal speed.
  static double captionEnd(BadrCaption c) {
    final i = captions.indexOf(c);
    return i + 1 < captions.length ? captions[i + 1].start : BadrT.endCard;
  }
}
