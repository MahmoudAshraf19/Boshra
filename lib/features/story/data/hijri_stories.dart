import '../../tracker/data/hijri_calendar.dart';

/// One card of "Story of the Hijri day".
class HijriStory {
  final String title;
  final String body;
  final String? source; // e.g. "رواه مسلم"
  final String? extra; // the sunnah of the day (Friday, Monday/Thursday, white days…)
  final bool isEvent; // true = a dated event, false = a short benefit
  const HijriStory(this.title, this.body, {this.source, this.extra, this.isEvent = false});
}

class _Ev {
  final String ta, ba, te, be;
  final String? sa, se;
  const _Ev(this.ta, this.ba, this.te, this.be, {this.sa, this.se});
}

/// Short, widely-documented dated events and well-known sayings — NO invented content.
/// Dates of events are the commonly cited ones; where historians differ the text says so.
/// ⚠️ Have the text reviewed by a scholar before publishing.
class HijriStories {
  HijriStories._();

  /// key = month * 100 + day
  static const Map<int, _Ev> _events = {
    101: _Ev('رأس السنة الهجرية 🌙', 'أول يوم في السنة الهجرية. اعتُمد التقويم الهجري في عهد أمير المؤمنين عمر بن الخطاب رضي الله عنه، وجُعلت بدايته من هجرة النبي ﷺ من مكة إلى المدينة.',
        'Islamic New Year 🌙', 'The first day of the Hijri year. The calendar was adopted in the time of Umar ibn al-Khattab (may Allah be pleased with him), counting from the Prophet’s ﷺ migration from Makkah to Madinah.'),
    109: _Ev('تاسوعاء', 'يُستحب صيام التاسع من المحرّم مع العاشر، مخالفةً لليهود. قال النبي ﷺ: «لئن بقيتُ إلى قابل لأصومنّ التاسع».',
        'Tasu’a', 'Fasting the 9th of Muharram together with the 10th is recommended. The Prophet ﷺ said: “If I live to next year I will fast the ninth.”', sa: 'رواه مسلم', se: 'Muslim'),
    110: _Ev('يوم عاشوراء', 'يوم نجّى الله فيه موسى عليه السلام وقومه من فرعون، فصامه النبي ﷺ وأمر بصيامه. وصيامه يكفّر ذنوب السنة الماضية بإذن الله.',
        'The Day of Ashura', 'The day Allah saved Musa (peace be upon him) and his people from Pharaoh. The Prophet ﷺ fasted it and urged fasting it; it expiates the sins of the previous year, by Allah’s will.', sa: 'رواه مسلم', se: 'Muslim'),
    312: _Ev('ربيع الأول: المولد النبوي 🤍', 'على أشهر أقوال المؤرخين وُلد النبي ﷺ في ربيع الأول عام الفيل، وقد اختلفوا في تحديد اليوم، والمشهور أنه الثاني عشر. فرصة لتجديد الصلاة عليه ﷺ والتعرّف على سيرته.',
        'Rabi‘ al-awwal: the Prophet’s birth 🤍', 'Historians agree the Prophet ﷺ was born in Rabi‘ al-awwal in the Year of the Elephant, differing on the exact day; the best-known is the 12th. A chance to send blessings upon him ﷺ and to learn his life.'),
    520: _Ev('20 جمادى الأولى 857هـ', 'فتح القسطنطينية على يد السلطان محمد الفاتح (29 مايو 1453م)، تحقيقًا لبشارة النبي ﷺ: «لتفتحنّ القسطنطينية، فلنعم الأمير أميرها».',
        '20 Jumada al-ula 857 AH', 'The conquest of Constantinople by Sultan Mehmed al-Fatih (29 May 1453 CE), fulfilling the Prophet’s ﷺ glad tidings.', sa: 'رواه أحمد', se: 'Ahmad', ),
    727: _Ev('27 رجب 583هـ', 'دخل صلاح الدين الأيوبي بيت المقدس بعد انتصاره في معركة حطين (أكتوبر 1187م)، وأعاد القدس إلى المسلمين.',
        '27 Rajab 583 AH', 'Salah al-Din al-Ayyubi entered Jerusalem after his victory at Hattin (October 1187 CE) and returned it to the Muslims.'),
    910: _Ev('10 رمضان 1393هـ — العبور 🇪🇬', 'ذكرى العبور وانتصار أكتوبر، (6 أكتوبر 1973م). عبر الجيش المصري قناة السويس في العاشر من رمضان.',
        '10 Ramadan 1393 AH — the Crossing 🇪🇬', 'The anniversary of the Crossing and the October victory (6 October 1973 CE): the Egyptian army crossed the Suez Canal on the 10th of Ramadan.'),
    917: _Ev('17 رمضان 2هـ — يوم بدر', 'غزوة بدر الكبرى، «يوم الفرقان»، حين نصر الله المسلمين وهم قلّة. قال تعالى: «ولقد نصركم الله ببدر وأنتم أذلّة».',
        '17 Ramadan 2 AH — Badr', 'The great Battle of Badr, the “Day of Criterion”, when Allah gave victory to a small number of Muslims. “Allah had already given you victory at Badr while you were weak.”', sa: 'آل عمران 123', se: 'Al Imran 123'),
    920: _Ev('20 رمضان 8هـ — فتح مكة', 'على المشهور: فتح النبي ﷺ مكة سلمًا ودخلها متواضعًا، وعفا عن أهلها وقال: «اذهبوا فأنتم الطلقاء».',
        '20 Ramadan 8 AH — the Conquest of Makkah', 'By the best-known account, the Prophet ﷺ entered Makkah in humility and forgave its people: “Go, for you are free.”'),
    925: _Ev('25 رمضان 658هـ — عين جالوت', 'انتصر المماليك بقيادة السلطان قطز والظاهر بيبرس على المغول في عين جالوت (3 سبتمبر 1260م)، فأوقفوا زحفهم نحو مصر والشام.',
        '25 Ramadan 658 AH — Ain Jalut', 'The Mamluks, led by Sultan Qutuz and Baybars, defeated the Mongols at Ain Jalut (3 September 1260 CE), halting their advance on Egypt and Sham.'),
    1001: _Ev('عيد الفطر المبارك 🎉', 'يوم الفرح بعد الصيام والقيام. تقبّل الله منا ومنكم. ويحرم صيام هذا اليوم.',
        'Eid al-Fitr 🎉', 'The day of joy after fasting and night prayer. May Allah accept from us and you. Fasting on this day is not permitted.'),
    1208: _Ev('يوم التروية', 'الثامن من ذي الحجة، يوم يتوجّه فيه الحجاج إلى منى استعدادًا ليوم عرفة.',
        'Day of Tarwiyah', 'The 8th of Dhu al-Hijjah, when pilgrims head to Mina in preparation for Arafah.'),
    1209: _Ev('يوم عرفة 🕋', 'أعظم أيام الحج. وصيامه لغير الحاج يكفّر ذنوب سنتين: الماضية والباقية. وفيه خير الدعاء: «لا إله إلا الله وحده لا شريك له…».',
        'The Day of Arafah 🕋', 'The greatest day of Hajj. Fasting it, for those not performing Hajj, expiates the sins of two years. Make abundant du‘a today.', sa: 'رواه مسلم', se: 'Muslim'),
    1210: _Ev('عيد الأضحى المبارك 🐑', 'يوم النحر، أعظم الأيام عند الله. صلاة العيد ثم الأضحية، وتكبير وتهليل وتحميد.',
        'Eid al-Adha 🐑', 'The Day of Sacrifice. Eid prayer, then the sacrifice, with takbir, tahlil and tahmid.'),
    1211: _Ev('أيام التشريق', 'أيام أكل وشرب وذكر لله عز وجل، ويحرم صيامها إلا لمن لم يجد الهدي.',
        'Days of Tashreeq', 'Days of eating, drinking and remembering Allah; fasting them is not allowed except for one who has no sacrificial animal.', sa: 'رواه مسلم', se: 'Muslim'),
    1212: _Ev('أيام التشريق', 'أيام أكل وشرب وذكر لله عز وجل، ويحرم صيامها إلا لمن لم يجد الهدي.',
        'Days of Tashreeq', 'Days of eating, drinking and remembering Allah; fasting them is not allowed except for one who has no sacrificial animal.', sa: 'رواه مسلم', se: 'Muslim'),
    1213: _Ev('أيام التشريق', 'اليوم الثالث من أيام التشريق: أيام ذكر وتكبير.',
        'Days of Tashreeq', 'The third day of Tashreeq: days of remembrance and takbir.'),
  };

  /// Month-level facts, shown when the day has no event of its own.
  static String? _monthFact(int month, int day, bool ar) {
    if (month == 12 && day <= 9) {
      return ar
          ? 'من العشر الأوائل من ذي الحجة: «ما من أيام العمل الصالح فيها أحب إلى الله من هذه الأيام» (رواه البخاري).'
          : 'The first ten days of Dhu al-Hijjah: “No days are more beloved to Allah for good deeds than these.” (al-Bukhari)';
    }
    if (month == 9 && day >= 20 && day <= 29) {
      return ar
          ? 'من العشر الأواخر من رمضان: أكثر من الدعاء، والتمس ليلة القدر في الليالي الوترية (رواه البخاري).'
          : 'The last ten nights of Ramadan: increase du‘a and seek Laylat al-Qadr in the odd nights. (al-Bukhari)';
    }
    if (month == 9 && day < 20) {
      return ar ? 'شهر رمضان الذي أُنزل فيه القرآن (البقرة: 185). اجعل لك وردًا يوميًا.' : 'The month in which the Qur’an was revealed (al-Baqarah 185). Keep a daily portion.';
    }
    if (month == 10 && day >= 2 && day <= 28) {
      return ar ? 'ما زال بإمكانك صيام ستة أيام من شوال: «كان كصيام الدهر» (رواه مسلم).' : 'You can still fast six days of Shawwal: “it is like fasting the whole year.” (Muslim)';
    }
    if (month == 1 && day >= 2 && day <= 8) {
      return ar ? 'أفضل الصيام بعد رمضان: شهر الله المحرّم (رواه مسلم).' : 'The best fasting after Ramadan is in Allah’s month of Muharram. (Muslim)';
    }
    if (month == 2 && day == 1) {
      return ar ? 'لا شؤم في صفر: قال النبي ﷺ: «لا عدوى ولا طيرة ولا هامة ولا صفر» (متفق عليه).' : 'There is no bad omen in Safar: “No contagion, no omens, no owls, no Safar.” (agreed upon)';
    }
    if (month == 8) {
      return ar ? 'كان النبي ﷺ يُكثر الصيام في شعبان (متفق عليه).' : 'The Prophet ﷺ fasted much in Sha‘ban. (agreed upon)';
    }
    if (month == 7 || month == 11 || (month == 1) || (month == 12)) {
      return ar ? 'من الأشهر الحُرم (التوبة: 36): عظّم فيها الطاعة وتجنّب الظلم.' : 'One of the sacred months (at-Tawbah 36): honour it with obedience and avoid wrongdoing.';
    }
    return null;
  }

  static const List<(String, String, String?, String, String)> _benefits = [
    ('أحبّ الأعمال إلى الله', '«أحبُّ الأعمال إلى الله أدومُها وإن قلّ».', 'متفق عليه', 'The most beloved deeds', '“The most beloved deed to Allah is the most consistent, even if small.” (agreed upon)'),
    ('كلمتان حبيبتان إلى الرحمن', '«كلمتان خفيفتان على اللسان، ثقيلتان في الميزان، حبيبتان إلى الرحمن: سبحان الله وبحمده، سبحان الله العظيم».', 'متفق عليه', 'Two beloved phrases', '“Two phrases light on the tongue, heavy on the scale, beloved to the Most Merciful: Subhan Allah wa bihamdih, Subhan Allah al-‘Azim.” (agreed upon)'),
    ('مئة تسبيحة', '«من قال: سبحان الله وبحمده في يوم مئة مرة حُطّت خطاياه وإن كانت مثل زبد البحر».', 'متفق عليه', 'A hundred tasbeeh', '“Whoever says Subhan Allah wa bihamdih a hundred times in a day, his sins are erased even if like the foam of the sea.” (agreed upon)'),
    ('الدعاء عبادة', '«الدعاء هو العبادة».', 'رواه الترمذي', 'Du‘a is worship', '“Du‘a is worship.” (at-Tirmidhi)'),
    ('الكلمة الطيبة', '«الكلمة الطيبة صدقة».', 'متفق عليه', 'A good word', '“A good word is charity.” (agreed upon)'),
    ('اتقِ الله حيثما كنت', '«اتقِ الله حيثما كنت، وأتبع السيئة الحسنة تمحها، وخالق الناس بخُلق حسن».', 'رواه الترمذي', 'Fear Allah wherever you are', '“Fear Allah wherever you are, follow a bad deed with a good one to erase it, and treat people with good character.” (at-Tirmidhi)'),
    ('الطهور شطر الإيمان', '«الطهور شطر الإيمان، والحمد لله تملأ الميزان».', 'رواه مسلم', 'Purity is half of faith', '“Purity is half of faith, and Alhamdulillah fills the scale.” (Muslim)'),
    ('طريق إلى الجنة', '«من سلك طريقًا يلتمس فيه علمًا سهّل الله له به طريقًا إلى الجنة».', 'رواه مسلم', 'A path to Paradise', '“Whoever treads a path seeking knowledge, Allah eases for him a path to Paradise.” (Muslim)'),
    ('خير الناس', '«خيركم من تعلّم القرآن وعلّمه».', 'رواه البخاري', 'The best of you', '“The best of you is he who learns the Qur’an and teaches it.” (al-Bukhari)'),
    ('سلامة اللسان واليد', '«المسلم من سلم المسلمون من لسانه ويده».', 'متفق عليه', 'Safe from his tongue and hand', '“The Muslim is the one from whose tongue and hand the Muslims are safe.” (agreed upon)'),
    ('تحب لأخيك', '«لا يؤمن أحدكم حتى يحبّ لأخيه ما يحبّ لنفسه».', 'متفق عليه', 'Love for your brother', '“None of you truly believes until he loves for his brother what he loves for himself.” (agreed upon)'),
    ('ركعتا الفجر', '«ركعتا الفجر خيرٌ من الدنيا وما فيها».', 'رواه مسلم', 'The two rak‘ahs of Fajr', '“The two rak‘ahs of Fajr are better than the world and all it contains.” (Muslim)'),
    ('الصلاة نور', '«الصلاة نور».', 'رواه مسلم', 'Prayer is light', '“Prayer is light.” (Muslim)'),
    ('اطمئنان القلوب', '«ألا بذكر الله تطمئن القلوب».', 'الرعد: 28', 'Hearts find rest', '“Surely in the remembrance of Allah do hearts find rest.”', ),
    ('الصبر والصلاة', '«واستعينوا بالصبر والصلاة».', 'البقرة: 45', 'Patience and prayer', '“And seek help through patience and prayer.”'),
    ('اذكروني أذكركم', '«فاذكروني أذكركم واشكروا لي ولا تكفرون».', 'البقرة: 152', 'Remember Me, I remember you', '“So remember Me; I will remember you. And be grateful to Me and do not deny Me.”'),
    ('المخرج', '«ومن يتق الله يجعل له مخرجًا ويرزقه من حيث لا يحتسب».', 'الطلاق: 2-3', 'A way out', '“And whoever fears Allah — He will make a way out for him and provide for him from where he does not expect.”'),
    ('مع العسر يسرًا', '«فإن مع العسر يسرًا، إن مع العسر يسرًا».', 'الشرح: 5-6', 'With hardship comes ease', '“For indeed, with hardship comes ease. Indeed, with hardship comes ease.”'),
    ('فترضى', '«ولسوف يعطيك ربك فترضى».', 'الضحى: 5', 'And you will be satisfied', '“And your Lord is going to give you, and you will be satisfied.”'),
    ('تنفيس الكرب', '«من نفّس عن مؤمنٍ كربةً من كرب الدنيا نفّس الله عنه كربةً من كرب يوم القيامة».', 'رواه مسلم', 'Relieving a hardship', '“Whoever relieves a believer of a hardship of this world, Allah will relieve him of a hardship on the Day of Resurrection.” (Muslim)'),
    ('الدالّ على الخير', '«الدالّ على الخير كفاعله».', 'رواه الترمذي', 'The one who guides to good', '“The one who guides to good is like the one who does it.” (at-Tirmidhi)'),
    ('الأعمال بالنيات', '«إنما الأعمال بالنيّات، وإنما لكلّ امرئٍ ما نوى».', 'متفق عليه', 'Deeds by intentions', '“Deeds are only by intentions, and everyone gets what he intended.” (agreed upon)'),
    ('الرحمة', '«من لا يَرحم لا يُرحم».', 'متفق عليه', 'Mercy', '“He who does not show mercy will not be shown mercy.” (agreed upon)'),
    ('نظر الله إلى القلوب', '«إن الله لا ينظر إلى صوركم وأموالكم، ولكن ينظر إلى قلوبكم وأعمالكم».', 'رواه مسلم', 'Allah looks at hearts', '“Allah does not look at your forms or wealth, but He looks at your hearts and deeds.” (Muslim)'),
    ('البسمة صدقة', '«تبسّمك في وجه أخيك لك صدقة».', 'رواه الترمذي', 'A smile is charity', '“Your smile in the face of your brother is charity.” (at-Tirmidhi)'),
  ];

  /// Today's story: the dated event if there is one, otherwise a month fact or a rotating benefit.
  static HijriStory forDay(DateTime date, bool ar) {
    final h = HijriCalendar.fromGregorian(date);
    final key = h.month * 100 + h.day;

    // the sunnah of the day
    String? extra;
    if (date.weekday == DateTime.friday) {
      extra = ar ? '🕌 يوم الجمعة: اقرأ سورة الكهف وأكثر من الصلاة على النبي ﷺ.' : '🕌 Friday: read Surat al-Kahf and send abundant blessings upon the Prophet ﷺ.';
    } else if (h.day >= 13 && h.day <= 15) {
      extra = ar ? '🌕 من الأيام البيض: يُستحب صيام الثالث عشر والرابع عشر والخامس عشر من كل شهر هجري.' : '🌕 A White Day: fasting the 13th, 14th and 15th of every Hijri month is recommended.';
    } else if (date.weekday == DateTime.monday || date.weekday == DateTime.thursday) {
      extra = ar ? '🤍 من سنن الصيام: صيام الاثنين والخميس.' : '🤍 A fasting sunnah: Mondays and Thursdays.';
    }

    final ev = _events[key];
    if (ev != null) {
      return HijriStory(ar ? ev.ta : ev.te, ar ? ev.ba : ev.be, source: ar ? ev.sa : ev.se, extra: extra, isEvent: true);
    }
    final fact = _monthFact(h.month, h.day, ar);
    final b = _benefits[(h.month * 31 + h.day) % _benefits.length];
    if (fact != null && (h.day + h.month) % 2 == 0) {
      return HijriStory(ar ? 'من فضل هذا الشهر' : 'From the virtue of this month', fact, extra: extra);
    }
    return HijriStory(ar ? b.$1 : b.$4, ar ? b.$2 : b.$5, source: ar ? b.$3 : null, extra: extra ?? (fact));
  }
}
