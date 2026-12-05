import 'dart:math';

import 'bank/sahaba_bank_a.dart';
import 'bank/sahaba_bank_b.dart';
import 'bank/sahaba_bank_c.dart';
import 'bank/sahaba_bank_d.dart';
import 'bank/sahaba_bank_e.dart';
import 'bank/sahaba_bank_f.dart';
import 'bank/sahaba_bank_g.dart';
import 'bank/sahaba_bank_rajab.dart';
import '../../tracker/data/hijri_calendar.dart';

class SahabaQuestion {
  final int id;
  final int level; // 1 easy, 2 medium, 3 hard
  final String qAr, qEn;
  final List<String> ar, en;
  final int answer; // index inside ar/en
  final String expAr, expEn;
  const SahabaQuestion(this.id, this.level, this.qAr, this.qEn, this.ar, this.en, this.answer, this.expAr, this.expEn);
}

class QuizGift {
  final String emoji, titleAr, titleEn, wishAr, wishEn;
  const QuizGift(this.emoji, this.titleAr, this.titleEn, this.wishAr, this.wishEn);
}

class QuizLevel {
  final int minPoints;
  final String emoji, ar, en;
  const QuizLevel(this.minPoints, this.emoji, this.ar, this.en);
}

class SahabaQuestions {
  SahabaQuestions._();

  static const List<QuizLevel> levels = [
    QuizLevel(0, '🌱', 'مبتدئ السيرة', 'Seerah Beginner'),
    QuizLevel(50, '💚', 'محب الصحابة', 'Friend of the Companions'),
    QuizLevel(150, '🛡️', 'فارس بدر', 'Knight of Badr'),
    QuizLevel(300, '📜', 'حافظ السيرة', 'Keeper of the Seerah'),
    QuizLevel(600, '⭐', 'نجم السيرة', 'Star of the Seerah'),
    QuizLevel(1000, '🏰', 'حارس السيرة', 'Guardian of the Seerah'),
    QuizLevel(1600, '🌙', 'بدر السيرة', 'Full Moon of the Seerah'),
    QuizLevel(2400, '👑', 'تاج السيرة', 'Crown of the Seerah'),
  ];

  static const List<QuizGift> gifts = [
    QuizGift('🌟', 'وسام الصدّيق', 'Medal of As-Siddiq', 'بارك الله في صدقك وإخلاصك', 'May Allah bless your truthfulness and sincerity'),
    QuizGift('⚔️', 'سيف الله المسلول', 'Sword of Allah', 'شجاعةٌ في الحق ونصرةٌ للدين', 'Courage in truth and victory for the Deen'),
    QuizGift('🛡️', 'أمين الأمة', 'Trustee of the Ummah', 'رزقك الله الأمانة والرفعة', 'May Allah grant you trustworthiness and elevation'),
    QuizGift('🕊️', 'حواريّ الرسول', 'Disciple of the Messenger', 'نصرةٌ ومحبةٌ لرسول الله ﷺ', 'Support and devotion to the Prophet ﷺ'),
    QuizGift('🕯️', 'وسام ذي النورين', 'Medal of Dhun-Nurayn', 'حياءٌ وكرَمٌ ونورٌ في القلب', 'Modesty, generosity, and inner light'),
    QuizGift('🦁', 'وسام أسد الله', 'Medal of the Lion of Allah', 'قوةٌ وعزةٌ وثباتٌ على الحق', 'Strength, honor, and steadfastness'),
    QuizGift('📜', 'مخطوطة السيرة', 'Scroll of the Seerah', 'اللهم انفعنا بما علّمتنا وزدنا علمًا', 'O Allah, benefit us with knowledge and grant us more'),
    QuizGift('🕌', 'لبنة في الروضة الشريفة', 'Brick in the Rawdah', 'رفع الله قدرك في الدنيا والآخرة', 'May Allah raise your rank in this life and the next'),
    QuizGift('🌙', 'هلال النور', 'Crescent of Light', 'نوّر الله بصيرتك وقلبك بالإيمان', 'May Allah illuminate your insight and heart with faith'),
    QuizGift('🏅', 'وسام الفطنة والذكاء', 'Medal of Insight', 'زادك الله حكمةً وفهماً لدينه', 'May Allah increase your wisdom and understanding'),
    QuizGift('💎', 'جوهرة المعرفة', 'Gem of Knowledge', 'علمٌ نافعٌ وعملٌ صالحٌ متقبَّل', 'Beneficial knowledge and accepted good deeds'),
    QuizGift('🌹', 'وردة الفردوس', 'Rose of Firdaws', 'جعل الله الفردوس الأعلى مأواك', 'May Allah make the highest Paradise your eternal home'),
    QuizGift('🧭', 'بوصلة الهداية', 'Compass of Guidance', 'هداك الله لكل خير وثبّتك على الصراط', 'May Allah guide you to all good and keep you steadfast'),
    QuizGift('🏆', 'كأس العلماء', 'Scholars’ Cup', 'رفع الله مقامك ونفع بك الأمة', 'May Allah elevate your station and benefit the Ummah through you'),
    QuizGift('🏹', 'وسام رماة أُحُد', 'Medal of Archers of Uhud', 'طاعةٌ واحتسابٌ وتوكلٌ على الله', 'Obedience, patience, and reliance on Allah'),
    QuizGift('🐎', 'فارس الفتوحات', 'Knight of the Conquests', 'همةٌ عاليةٌ وإرادةٌ لا تلين', 'High ambition and unbreakable resolve'),
    QuizGift('📖', 'مصحف الأنوار', 'Mushaf of Lights', 'جعل الله القرآن ربيع قلبك ونور صدرك', 'May Allah make the Quran the spring of your heart'),
    QuizGift('🌿', 'غصن الزيتون المبارك', 'Blessed Olive Branch', 'بركةٌ ورزقٌ وسلامٌ يملأ حياتك', 'Blessings, provision, and peace filling your life'),
    QuizGift('👑', 'تاج السيرة النبوية', 'Crown of the Prophetic Seerah', 'توجك الله بنور محبة نبيه ﷺ', 'May Allah crown you with the light of loving His Prophet ﷺ'),
    QuizGift('🎖️', 'وسام السابقين الأولين', 'Medal of the Foremost Vanguard', 'أولئك هم المقربون في جنات النعيم', 'Those are the ones brought near in gardens of bliss'),
  ];

  static const List<SahabaQuestion> _legacy = [
    SahabaQuestion(1, 1, 'من هو صاحب النبي ﷺ في الغار أثناء الهجرة؟', 'Who accompanied the Prophet ﷺ in the cave during the Hijra?',
        ['أبو بكر الصديق', 'عمر بن الخطاب', 'عثمان بن عفان', 'علي بن أبي طالب'],
        ['Abu Bakr as-Siddiq', 'Umar ibn al-Khattab', 'Uthman ibn Affan', 'Ali ibn Abi Talib'], 0,
        'قال له النبي ﷺ: «لا تحزن إن الله معنا» — وهي في سورة التوبة.', 'The Prophet ﷺ told him “Do not grieve; Allah is with us” (Surat at-Tawbah).'),
    SahabaQuestion(2, 1, 'من هو أول مؤذّن في الإسلام؟', 'Who was the first muezzin in Islam?',
        ['بلال بن رباح', 'عمار بن ياسر', 'أبو ذر الغفاري', 'سلمان الفارسي'],
        ['Bilal ibn Rabah', 'Ammar ibn Yasir', 'Abu Dharr al-Ghifari', 'Salman al-Farisi'], 0,
        'اشتهر بندى صوته، وأذّن في المدينة بأمر النبي ﷺ.', 'Known for his beautiful voice; he called the adhan in Madinah.'),
    SahabaQuestion(3, 1, 'من الصحابي الملقّب بـ «الفاروق»؟', 'Which Companion was nicknamed “al-Faruq”?',
        ['عمر بن الخطاب', 'أبو بكر الصديق', 'خالد بن الوليد', 'أبو عبيدة بن الجراح'],
        ['Umar ibn al-Khattab', 'Abu Bakr as-Siddiq', 'Khalid ibn al-Walid', 'Abu Ubaydah ibn al-Jarrah'], 0,
        'لُقّب بالفاروق لتفريقه بين الحق والباطل.', 'He was called al-Faruq for distinguishing truth from falsehood.'),
    SahabaQuestion(4, 1, 'من الصحابي الملقّب بـ «ذي النورين»؟', 'Which Companion was called “Dhun-Nurayn” (Possessor of Two Lights)?',
        ['عثمان بن عفان', 'علي بن أبي طالب', 'الزبير بن العوام', 'طلحة بن عبيد الله'],
        ['Uthman ibn Affan', 'Ali ibn Abi Talib', 'Az-Zubayr ibn al-Awwam', 'Talha ibn Ubaydullah'], 0,
        'تزوّج ابنتي النبي ﷺ رقيّة ثم أمّ كلثوم رضي الله عنهن.', 'He married two daughters of the Prophet ﷺ: Ruqayyah, then Umm Kulthum.'),
    SahabaQuestion(5, 1, 'من هي أول زوجات النبي ﷺ؟', 'Who was the first wife of the Prophet ﷺ?',
        ['خديجة بنت خويلد', 'عائشة بنت أبي بكر', 'حفصة بنت عمر', 'سودة بنت زمعة'],
        ['Khadijah bint Khuwaylid', 'Aisha bint Abi Bakr', 'Hafsah bint Umar', 'Sawdah bint Zam‘ah'], 0,
        'كانت سندًا عظيمًا للنبي ﷺ في بداية الدعوة.', 'She was a great support to the Prophet ﷺ at the start of the message.'),
    SahabaQuestion(6, 2, 'من نام في فراش النبي ﷺ ليلة الهجرة؟', 'Who slept in the Prophet’s ﷺ bed on the night of the Hijra?',
        ['علي بن أبي طالب', 'أبو بكر الصديق', 'عمار بن ياسر', 'الزبير بن العوام'],
        ['Ali ibn Abi Talib', 'Abu Bakr as-Siddiq', 'Ammar ibn Yasir', 'Az-Zubayr ibn al-Awwam'], 0,
        'ثم ردّ الأمانات التي كانت عند النبي ﷺ لأصحابها.', 'He then returned the trusts the Prophet ﷺ held to their owners.'),
    SahabaQuestion(7, 2, 'من الصحابي الذي لقّبه النبي ﷺ بـ «سيف الله»؟', 'Which Companion did the Prophet ﷺ call “the Sword of Allah”?',
        ['خالد بن الوليد', 'سعد بن أبي وقاص', 'عمرو بن العاص', 'أبو عبيدة بن الجراح'],
        ['Khalid ibn al-Walid', 'Sa‘d ibn Abi Waqqas', 'Amr ibn al-As', 'Abu Ubaydah ibn al-Jarrah'], 0,
        'قائد عسكري بارع قاد جيوش المسلمين في معارك كثيرة.', 'A brilliant commander who led Muslim armies in many battles.'),
    SahabaQuestion(8, 2, 'من هي أول شهيدة في الإسلام (على الأشهر)؟', 'Who is known as the first female martyr in Islam?',
        ['سمية بنت خياط', 'خديجة بنت خويلد', 'أم سلمة', 'أسماء بنت أبي بكر'],
        ['Sumayyah bint Khayyat', 'Khadijah bint Khuwaylid', 'Umm Salamah', 'Asma bint Abi Bakr'], 0,
        'هي أم عمار بن ياسر، ثبتت على إيمانها رغم التعذيب.', 'Mother of Ammar ibn Yasir; she stayed firm in her faith despite torture.'),
    SahabaQuestion(9, 2, 'في أي سنة هجرية وقعت غزوة بدر؟', 'In which year of the Hijrah did the Battle of Badr take place?',
        ['السنة الثانية', 'السنة الأولى', 'السنة الثالثة', 'السنة الخامسة'],
        ['2 AH', '1 AH', '3 AH', '5 AH'], 0,
        'كانت في السابع عشر من رمضان، سنة ٢هـ.', 'It was on 17 Ramadan, 2 AH.'),
    SahabaQuestion(10, 2, 'كم كان عدد المسلمين في غزوة بدر تقريبًا؟', 'Roughly how many Muslims fought at Badr?',
        ['٣١٣ رجلًا', '١٠٠٠ رجل', '٧٠٠ رجل', '١٢٠٠ رجل'],
        ['313 men', '1,000 men', '700 men', '1,200 men'], 0,
        'قلة قليلة أمام نحو ٩٥٠ من قريش، فنصرهم الله.', 'A small force against about 950 from Quraysh — and Allah granted them victory.'),
    SahabaQuestion(11, 2, 'من الصحابي الذي أشار بالنزول عند أقرب ماء في بدر؟', 'Which Companion suggested camping at the nearest water at Badr?',
        ['الحُباب بن المنذر', 'سعد بن معاذ', 'مصعب بن عمير', 'أبو أيوب الأنصاري'],
        ['Al-Hubab ibn al-Mundhir', 'Sa‘d ibn Mu‘adh', 'Mus‘ab ibn Umayr', 'Abu Ayyub al-Ansari'], 0,
        'أخذ النبي ﷺ برأيه، وكان ذلك من أسباب التفوق في الميدان.', 'The Prophet ﷺ took his advice, a key tactical advantage.'),
    SahabaQuestion(12, 2, 'من كان قائد الرماة يوم أحد؟', 'Who commanded the archers at Uhud?',
        ['عبد الله بن جبير', 'حمزة بن عبد المطلب', 'مصعب بن عمير', 'الزبير بن العوام'],
        ['Abdullah ibn Jubayr', 'Hamza ibn Abdil-Muttalib', 'Mus‘ab ibn Umayr', 'Az-Zubayr ibn al-Awwam'], 0,
        'وضعهم النبي ﷺ على الجبل وأمرهم ألا يتركوا مواقعهم.', 'The Prophet ﷺ posted them on the hill and told them to hold their positions.'),
    SahabaQuestion(13, 1, 'من الصحابي الذي أشار بحفر الخندق؟', 'Which Companion suggested digging the Trench?',
        ['سلمان الفارسي', 'بلال بن رباح', 'أبو ذر الغفاري', 'خالد بن الوليد'],
        ['Salman al-Farisi', 'Bilal ibn Rabah', 'Abu Dharr al-Ghifari', 'Khalid ibn al-Walid'], 0,
        'فكرة جديدة على العرب، وكانت سبب نجاة المدينة.', 'A new idea to the Arabs that helped protect Madinah.'),
    SahabaQuestion(14, 2, 'من عمّ النبي ﷺ الملقّب بـ «أسد الله» والذي استشهد في أحد؟', 'Which uncle of the Prophet ﷺ, called “Lion of Allah”, was martyred at Uhud?',
        ['حمزة بن عبد المطلب', 'العباس بن عبد المطلب', 'أبو طالب', 'جعفر بن أبي طالب'],
        ['Hamza ibn Abdil-Muttalib', 'Al-Abbas ibn Abdil-Muttalib', 'Abu Talib', 'Ja‘far ibn Abi Talib'], 0,
        'لُقّب بأسد الله وأسد رسوله.', 'Known as the Lion of Allah and of His Messenger.'),
    SahabaQuestion(15, 2, 'من تحدّث باسم المسلمين أمام النجاشي ملك الحبشة؟', 'Who spoke for the Muslims before the Negus of Abyssinia?',
        ['جعفر بن أبي طالب', 'عثمان بن عفان', 'أبو بكر الصديق', 'مصعب بن عمير'],
        ['Ja‘far ibn Abi Talib', 'Uthman ibn Affan', 'Abu Bakr as-Siddiq', 'Mus‘ab ibn Umayr'], 0,
        'شرح له الإسلام بحكمة، فأكرم النجاشي المسلمين.', 'He explained Islam wisely and the Negus honored the Muslims.'),
    SahabaQuestion(16, 2, 'من الصحابي الذي قال عنه النبي ﷺ «أمين هذه الأمة»؟', 'Which Companion did the Prophet ﷺ call “the trustworthy one of this Ummah”?',
        ['أبو عبيدة بن الجراح', 'عمر بن الخطاب', 'عبد الرحمن بن عوف', 'سعد بن أبي وقاص'],
        ['Abu Ubaydah ibn al-Jarrah', 'Umar ibn al-Khattab', 'Abdur-Rahman ibn Awf', 'Sa‘d ibn Abi Waqqas'], 0,
        'رواه البخاري ومسلم.', 'Narrated by al-Bukhari and Muslim.'),
    SahabaQuestion(17, 2, 'من الصحابي الذي سمّاه النبي ﷺ «حواريّ»؟', 'Which Companion did the Prophet ﷺ call his “hawari” (devoted helper)?',
        ['الزبير بن العوام', 'طلحة بن عبيد الله', 'سعد بن معاذ', 'أبو هريرة'],
        ['Az-Zubayr ibn al-Awwam', 'Talha ibn Ubaydullah', 'Sa‘d ibn Mu‘adh', 'Abu Hurayrah'], 0,
        'قال ﷺ: «إن لكل نبي حواريًّا، وحواريّ الزبير».', 'The Prophet ﷺ said every prophet has a hawari, and his was az-Zubayr.'),
    SahabaQuestion(18, 1, 'من هو أول الخلفاء الراشدين؟', 'Who was the first of the Rightly-Guided Caliphs?',
        ['أبو بكر الصديق', 'عمر بن الخطاب', 'عثمان بن عفان', 'علي بن أبي طالب'],
        ['Abu Bakr as-Siddiq', 'Umar ibn al-Khattab', 'Uthman ibn Affan', 'Ali ibn Abi Talib'], 0,
        'تولّى الخلافة بعد وفاة النبي ﷺ.', 'He took over the caliphate after the Prophet’s ﷺ passing.'),
    SahabaQuestion(19, 3, 'من الصحابي الذي كلّفه أبو بكر بجمع القرآن؟', 'Whom did Abu Bakr assign to collect the Quran?',
        ['زيد بن ثابت', 'عبد الله بن مسعود', 'أُبيّ بن كعب', 'معاذ بن جبل'],
        ['Zayd ibn Thabit', 'Abdullah ibn Mas‘ud', 'Ubayy ibn Ka‘b', 'Mu‘adh ibn Jabal'], 0,
        'كان من كُتّاب الوحي وحفظ القرآن كله.', 'He was one of the scribes of revelation and had memorized the Quran.'),
    SahabaQuestion(20, 2, 'من أكثر الصحابة روايةً للحديث؟', 'Who narrated the largest number of hadiths among the Companions?',
        ['أبو هريرة', 'أنس بن مالك', 'عبد الله بن عمر', 'جابر بن عبد الله'],
        ['Abu Hurayrah', 'Anas ibn Malik', 'Abdullah ibn Umar', 'Jabir ibn Abdillah'], 0,
        'لازم النبي ﷺ ملازمة شديدة فحفظ الكثير.', 'He stayed very close to the Prophet ﷺ and memorized a great deal.'),
    SahabaQuestion(21, 1, 'ما أول مسجد بناه النبي ﷺ عند وصوله إلى المدينة؟', 'What was the first mosque the Prophet ﷺ built on arriving near Madinah?',
        ['مسجد قباء', 'المسجد النبوي', 'مسجد القبلتين', 'المسجد الأقصى'],
        ['Quba Mosque', 'The Prophet’s Mosque', 'Masjid al-Qiblatayn', 'Al-Aqsa Mosque'], 0,
        'هو المسجد الذي أُسّس على التقوى.', 'The mosque founded on piety.'),
    SahabaQuestion(22, 2, 'من هي مرضعة النبي ﷺ؟', 'Who was the Prophet’s ﷺ wet nurse?',
        ['حليمة السعدية', 'أم أيمن', 'آمنة بنت وهب', 'فاطمة بنت أسد'],
        ['Halimah as-Sa‘diyyah', 'Umm Ayman', 'Aminah bint Wahb', 'Fatimah bint Asad'], 0,
        'من بني سعد، وقضى عندها النبي ﷺ سنوات طفولته الأولى.', 'From Banu Sa‘d; he spent his early childhood with her.'),
    SahabaQuestion(23, 3, 'من الصحابية الملقّبة بـ «ذات النطاقين»؟', 'Which female Companion was called “Dhat an-Nitaqayn” (Woman of the Two Belts)?',
        ['أسماء بنت أبي بكر', 'عائشة بنت أبي بكر', 'أم سلمة', 'صفية بنت عبد المطلب'],
        ['Asma bint Abi Bakr', 'Aisha bint Abi Bakr', 'Umm Salamah', 'Safiyyah bint Abdil-Muttalib'], 0,
        'شقّت نطاقها لتربط به زاد النبي ﷺ وأبيها في الهجرة.', 'She tore her belt to tie up the provisions for the Hijra.'),
    SahabaQuestion(24, 2, 'من الشاب الذي أمّره النبي ﷺ على جيش؟', 'Which young Companion did the Prophet ﷺ appoint as an army commander?',
        ['أسامة بن زيد', 'مصعب بن عمير', 'الزبير بن العوام', 'أنس بن مالك'],
        ['Usamah ibn Zayd', 'Mus‘ab ibn Umayr', 'Az-Zubayr ibn al-Awwam', 'Anas ibn Malik'], 0,
        'درس في الثقة بالشباب وإعطائهم المسؤولية.', 'A lesson in trusting young people with responsibility.'),
    SahabaQuestion(25, 2, 'من الصحابي الملقّب بـ «ترجمان القرآن»؟', 'Which Companion was known as the “Interpreter of the Quran”?',
        ['عبد الله بن عباس', 'عبد الله بن عمر', 'أبو هريرة', 'أنس بن مالك'],
        ['Abdullah ibn Abbas', 'Abdullah ibn Umar', 'Abu Hurayrah', 'Anas ibn Malik'], 0,
        'دعا له النبي ﷺ بالفقه في الدين والتأويل.', 'The Prophet ﷺ made dua for his understanding of the religion.'),
    SahabaQuestion(26, 2, 'في أي سنة هجرية كان فتح مكة؟', 'In which year of the Hijrah was the Conquest of Makkah?',
        ['السنة الثامنة', 'السنة السادسة', 'السنة الخامسة', 'السنة العاشرة'],
        ['8 AH', '6 AH', '5 AH', '10 AH'], 0,
        'في رمضان سنة ٨هـ، ودخل النبي ﷺ مكة متواضعًا وعفا عن أهلها.', 'In Ramadan 8 AH; the Prophet ﷺ entered humbly and pardoned its people.'),
    SahabaQuestion(27, 2, 'في أي سنة هجرية كان صلح الحديبية؟', 'In which year of the Hijrah was the Treaty of Hudaybiyyah?',
        ['السنة السادسة', 'السنة الثامنة', 'السنة الرابعة', 'السنة التاسعة'],
        ['6 AH', '8 AH', '4 AH', '9 AH'], 0,
        'سمّاه القرآن «فتحًا مبينًا».', 'The Quran called it “a clear victory”.'),
    SahabaQuestion(28, 1, 'ما اسم الغار الذي نزل فيه الوحي على النبي ﷺ لأول مرة؟', 'In which cave did the first revelation come to the Prophet ﷺ?',
        ['غار حراء', 'غار ثور', 'غار أحد', 'غار النور'],
        ['Cave Hira', 'Cave Thawr', 'Cave of Uhud', 'Cave of Light'], 0,
        'نزلت فيه: «اقرأ باسم ربك الذي خلق».', 'There came: “Read in the name of your Lord who created.”'),
    SahabaQuestion(29, 2, 'من الصحابي الذي اشترى بلالًا وأعتقه لله؟', 'Who bought Bilal’s freedom for the sake of Allah?',
        ['أبو بكر الصديق', 'عمر بن الخطاب', 'عثمان بن عفان', 'العباس بن عبد المطلب'],
        ['Abu Bakr as-Siddiq', 'Umar ibn al-Khattab', 'Uthman ibn Affan', 'Al-Abbas ibn Abdil-Muttalib'], 0,
        'كان بلال يُعذَّب على إيمانه وهو يردّد: «أحدٌ أحد».', 'Bilal was tortured for his faith and kept saying “Ahad, Ahad”.'),
    SahabaQuestion(30, 3, 'من أول سفير للإسلام أرسله النبي ﷺ إلى المدينة قبل الهجرة؟', 'Who was sent by the Prophet ﷺ as Islam’s first envoy to Madinah before the Hijra?',
        ['مصعب بن عمير', 'علي بن أبي طالب', 'بلال بن رباح', 'عمار بن ياسر'],
        ['Mus‘ab ibn Umayr', 'Ali ibn Abi Talib', 'Bilal ibn Rabah', 'Ammar ibn Yasir'], 0,
        'علّم أهل المدينة القرآن، فأسلم على يده كثيرون.', 'He taught the people of Madinah the Quran, and many embraced Islam through him.'),
  ];

  /// The full year bank: 30 hand-written questions + the compact banks (A-G).
  static final List<SahabaQuestion> all = _build();

  static List<SahabaQuestion> _build() {
    final out = <SahabaQuestion>[..._legacy];
    var id = _legacy.length + 1;
    for (final bank in const [kSahabaBankA, kSahabaBankB, kSahabaBankC, kSahabaBankD, kSahabaBankE, kSahabaBankF, kSahabaBankG]) {
      for (final raw in bank.split('\n')) {
        final line = raw.trim();
        if (line.isEmpty) continue;
        final f = line.split('|');
        if (f.length != 13) continue; // malformed line: skip safely
        final parsed = int.tryParse(f[0]) ?? 2;
        final lvl = parsed < 1 ? 1 : (parsed > 3 ? 3 : parsed);
        out.add(SahabaQuestion(id++, lvl, f[1], f[2], [f[3], f[5], f[7], f[9]], [f[4], f[6], f[8], f[10]], 0, f[11], f[12]));
      }
    }
    return out;
  }

  static final Map<int, List<int>> _userOrders = {};

  /// The question of a given day number (see DayUtils.dayNumber).
  /// If [userSeed] is provided, each user gets their own unique permutation across the 365 days.
  static SahabaQuestion forDay(int dayNumber, [int? userSeed]) {
    final rajab = _rajabFor(dayNumber, userSeed);
    if (rajab != null) return rajab;
    final seed = userSeed ?? 2024;
    final order = _userOrders.putIfAbsent(
      seed,
      () => List<int>.generate(all.length, (i) => i)..shuffle(Random(seed)),
    );
    return all[order[dayNumber.abs() % all.length]];
  }


  // ------------------------------------------------------------------ Rajab
  /// Questions about Rajab (the Night Journey, Tabuk, Jerusalem, sacred months, White Days...).
  /// They are kept OUT of [all] on purpose: adding them there would reshuffle every user's yearly order.
  static final List<SahabaQuestion> rajabBank = _buildRajab();

  static List<SahabaQuestion> _buildRajab() {
    final out = <SahabaQuestion>[];
    var id = 9001; // ids never collide with the yearly bank
    for (final raw in kSahabaBankRajab.split('\n')) {
      final line = raw.trim();
      if (line.isEmpty) continue;
      final f = line.split('|');
      if (f.length != 13) continue;
      final parsed = int.tryParse(f[0]) ?? 2;
      final lvl = parsed < 1 ? 1 : (parsed > 3 ? 3 : parsed);
      out.add(SahabaQuestion(id++, lvl, f[1], f[2], [f[3], f[5], f[7], f[9]], [f[4], f[6], f[8], f[10]], 0, f[11], f[12]));
    }
    return out;
  }

  /// On a day that falls in Rajab (Hijri month 7) the question comes from [rajabBank]: one per Hijri day,
  /// the order is shifted per user so two people do not get the same sequence. Other days are unchanged.
  static SahabaQuestion? _rajabFor(int dayNumber, int? userSeed) {
    if (rajabBank.isEmpty) return null;
    final date = DateTime.utc(2024, 1, 1).add(Duration(days: dayNumber));
    final h = HijriCalendar.fromGregorian(DateTime(date.year, date.month, date.day));
    if (h.month != 7) return null;
    final shift = (userSeed ?? 0).abs() % rajabBank.length;
    return rajabBank[(h.day - 1 + shift) % rajabBank.length];
  }

  /// Base points by difficulty. Past days give half (rounded up).
  static int basePoints(int level) => level == 1 ? 10 : (level == 2 ? 15 : 20);

  static QuizLevel levelFor(int points) {
    var l = levels.first;
    for (final x in levels) {
      if (points >= x.minPoints) l = x;
    }
    return l;
  }

  static QuizLevel? nextLevel(int points) {
    for (final x in levels) {
      if (points < x.minPoints) return x;
    }
    return null;
  }
}
