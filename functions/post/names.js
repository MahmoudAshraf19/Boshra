'use strict';
/**
 * Name detection is CONTEXT based, not "any word that is a name": محمد/نور/أمل/رحمة appear in
 * perfectly innocent du'as. A name is flagged only when the context says it identifies a person:
 *   اسمي X · يا X · أنا X · أخي X · الأخ X · "X Y" (full name) · a signature line · my name is X ...
 * Lists are space-separated and folded by moderation.js (hamza, ta-marbuta, ya) at load time.
 */

const w = (s) => s.split(/\s+/).filter(Boolean);

// Strong first names (rarely an ordinary word).
const NAMES_AR_STRONG = w(`
احمد محمد محمود مصطفى عمر عثمان حسن حسين خالد يوسف ابراهيم اسماعيل اسحاق يعقوب موسى هارون عيسى داود سليمان ادم نوح يونس ايوب زكريا يحيى ادريس الياس اليسع صالح هود شعيب لوط
ياسر ياسين طارق زياد زيد سعود سلمان سامي سامر سمير شريف صلاح صبري طه عامر عباس عبدالله عبدالرحمن عبدالعزيز عبدالرحيم عبدالكريم عبدالملك عبدالقادر عبدالحميد عبدالمجيد
عبدالسلام عبدالباسط عبدالفتاح عبدالمنعم عبدالرازق عبدالهادي عبدالوهاب عبدالناصر عبدالرؤوف عبدالجليل عبدالستار عبدالغني عبدالحكيم عبدالسميع عبدالصمد عمار عمرو غانم فارس فاروق فراس فهد فهمي
فواز فوزي فيصل قاسم مازن مالك مجدي مجاهد محسن مختار مراد مروان مصعب معاذ معتز منصور مهدي مهند نادر ناجي نايف نعمان نورالدين هاني هشام وائل وحيد وسيم وليد
يزيد ايمن انس اسامه اشرف امجد اياد ايهاب بسام بشار بشير بلال تامر تميم توفيق ثامر جابر جاسم حاتم حازم حامد حذيفه حمدي حمزه حمود حنفي خليل دياب رائد
راشد رافت رامي رامز رجب رشاد رضوان رفعت رمضان رياض زكي زهير سراج سعدي سفيان سلطان سليم سنان شادي شعبان شهاب صفوان صهيب طلال طلعت عدنان عرفه عصام عطيه علاء عماد غسان فتحي
فخري فرج فؤاد قتيبه قيس لؤي لطفي ماهر محب مدحت مسعود مشعل مظهر معاويه مقداد ممدوح منذر منير موفق مؤيد ميسره نائل نبهان نزار نضال نظير نعيم نوفل هاشم هيثم وجدي وسام وفيق وهيب
فاطمه عائشه خديجه مريم زينب ساره سميه اسماء اماني اميره انسام ايه بتول بثينه تسنيم حبيبه حفصه حليمه حنين خلود دعاء دينا ديما رانيا رزان رضوي رغد رقيه رنا رهف روان روضه ريم ريهام زهراء زهره
سلمي سلوي سماح سمر سناء سهام سهي سوزان شادن شروق شيماء صفاء صفيه عبير عزه عفاف علا علياء غاده غدير فريده فوزيه لبني لجين لمي لميس ليلي لينا ماجده مروه مني منار منال مها ميار نادين نادية
نجلاء نجوي نسرين نسمه نهله نهي نورا نوره هاجر هبه هدير هناء هند هيفاء ياسمين يسري رحاب رشا رولا ريماس سندس سيرين شهد غزل لارا ملك مودة ميرنا نيره هاله هويدا ورده
مهدي زهرا نركس سميرا اميرحسين محمدرضا عليرضا كيان كيوان
`);

// Ordinary words that are also names. Flagged ONLY next to an explicit person context
// (اسمي / relation word like "أختي" / "ابني"), never on their own.
const NAMES_AR_AMBIGUOUS = w(`
نور امل رحمه هدي جنه ايمان سعيد سعد كريم جميل سلام حكيم حنان وفاء ندي سماء ضحي بدر هلال نصر فرح بشري شكر صبر حياه سعاده عز فتح حق ملك رشيد رحيم حليم لطيف شريف منصور حميد مجيد
 علي مبارك صابر شاكر جمال كمال جلال ناصر حافظ ماجد نبيل رضا عاصم امين انور ضياء بهاء اكرم عادل سيف
`);

// People who are sacred / historical figures: "X Y" pairs of these are NOT a private full name.
const SACRED_NAMES = w(`
محمد احمد ابراهيم اسماعيل اسحاق يعقوب يوسف موسى هارون عيسى داود سليمان ادم نوح يونس ايوب زكريا يحيى ادريس الياس اليسع صالح هود شعيب لوط مريم عائشه فاطمه خديجه زينب حفصه
ابوبكر عمر عثمان علي طلحه زبير بلال حمزه خالد معاذ انس سلمان جعفر
`);

// After «يا» these are invocations of Allah / the Prophet, never a person.
const DIVINE_AFTER_YA = w(`
الله رب ربي ربنا رحمن رحيم كريم حي قيوم غفور ودود لطيف سميع بصير قدير عزيز جبار حليم حكيم عليم وهاب رزاق فتاح سلام مؤمن مهيمن قدوس غفار تواب شافي معين مجيب ذا بديع مولاي مولانا سيدي سيدنا
رسول نبي حبيب حبيبي حبيبنا خير شفيع مقلب مدبر ارحم اكرم اعظم اسمع ابصر اعلم اغفر عفو منان ديان باسط قابض رافع خافض معز مذل حفيظ مجيد واسع شكور غني مغني مقيت وكيل متين ولي حميد محيي مميت واحد احد صمد
قادر مقتدر مقدم مؤخر اول اخر ظاهر باطن وال متعال بر منتقم رؤوف مالك ذو نور هادي باقي وارث رشيد صبور
`);

// Words that precede a sacred name → skip full-name detection.
const HONORIFICS = w(`
سيدنا النبي نبي رسول الرسول صلي الامام امام الصحابي الصحابه الصحابيه رضي رضوان الخليفه الخلفاء سيدتنا ﷺ
`);

const TITLES_AR = w(`الاخ الاخت الحاج الحاجه الدكتور الدكتوره الاستاذ الاستاذه السيد السيده المهندس المهندسه الشيخ الشيخه الكابتن المعلم المعلمه`);

// Relation words: "my brother Ahmed". Tokens are matched with an optional leading ل («لأخي»).
const RELATIONS_AR = w(`
اخي اختي امي ابي والدي والدتي ابني بنتي ابنتي ولدي زوجي زوجتي صديقي صديقتي صاحبي صاحبتي جدي جدتي عمي عمتي خالي خالتي حبيبي حبيبتي خطيبي خطيبتي زميلي زميلتي جاري جارتي
اخونا اختنا اخوي اختي ابوي امي ابنتنا ابننا
`);

// ----------------------------------------------------------------- Latin
const NAMES_LATIN_STRONG = w(`
ahmed ahmad mohamed mohammed muhammad mohammad mahmoud mostafa mustafa ali omar umar osman othman hassan hasan hussein hussain husein khaled khalid youssef yousef yusuf ibrahim ismail
karim kareem tarek tariq amr amir ameer sara sarah fatima fatma aisha aysha ayesha mariam maryam miriam nour noor huda layla leila salma zainab zeinab yasmin yasmine hana hanan rania dina mona
john david michael james robert william daniel joseph thomas charles chris peter paul mark steve kevin brian jason jack tom jim mike sam max alex ben adam noah mary anna anne emma olivia sophia
isabella mia laura julia lisa linda jessica jennifer emily hannah maria jose juan carlos luis pedro miguel pablo javier fernando antonio francisco marco luca giuseppe giovanni paolo andrea marie pierre
jean jacques michel louis hamza bilal anas ayman ayat esraa israa asmaa amina amna ruqayya sumaya sumayya hafsa hajar rayan rayyan ryan zayd zaid saad saeed said salman salim samir sami sameer
suhail sohail tahir taha usman uthman waleed walid yasir yaser yasser zakaria zakariya zubair zubayr rahma farah fares faris feras faisal fahad fahd hamad hamid hamdi hisham hesham hossam hosam essam
issam ihab imran irfan jamal jamil jabir kamal kashif lutfi majid maged mazen mohsen moaz muaz moez nabil nader nasser naser nawaf rashid rami ramy raed rafik ridwan riyad sabri salah shady sherif
shereef tamer tamim wael waseem wassim yahya younes zahra sana saba sadia shaima shaimaa rabia nadia nadine naima najwa nawal nida noura reem rima rasha
`);

const NAMES_LATIN_AMBIGUOUS = w(`noor nour hope joy grace faith mark max sam ben jack rose lily iman amal rahma huda sana saba hana`);

const SACRED_LATIN = w(`muhammad mohammed mohamed ahmad ahmed ibrahim ismail yusuf yousef musa isa dawud sulayman adam nuh yunus ayyub zakariya yahya idris maryam aisha fatima khadija umar uthman ali bilal hamza khalid`);

const HONORIFICS_LATIN = w(`prophet sayyidna sayyiduna imam companion caliph messenger rasul sahabi`);

const RELATIONS_LATIN = [
  'my brother', 'my sister', 'my mom', 'my mother', 'my dad', 'my father', 'my son', 'my daughter', 'my wife', 'my husband', 'my friend', 'my cousin', 'my uncle', 'my aunt',
  'my grandmother', 'my grandfather', 'my fiance', 'my fiancee', 'my colleague', 'my neighbor', 'my neighbour', 'my girlfriend', 'my boyfriend',
  'mon frere', 'ma soeur', 'ma mere', 'mon pere', 'mon fils', 'ma fille', 'mi hermano', 'mi hermana', 'mi madre', 'mi padre', 'mi hijo', 'mi hija', 'mio fratello', 'mia sorella', 'mia madre', 'mio padre',
];

const VOCATIVES_LATIN = ['dear', 'hi', 'hello', 'hey', 'to', 'salam', 'salaam', 'assalam', 'assalamu', 'oh', 'brother', 'sister', 'bro', 'sis', 'dr', 'mr', 'mrs', 'ms', 'sheikh', 'sheik', 'hajj', 'haji'];

const SIGNATURE_WORDS = w(`من مع تحيات تحياتي اخوكم اختكم اخوك اختك محبكم محبتكم صديقكم ابنكم ابنتكم دعاء بقلم from regards best your yours sincerely cheers xx love`);

module.exports = {
  NAMES_AR_STRONG, NAMES_AR_AMBIGUOUS, SACRED_NAMES, DIVINE_AFTER_YA, HONORIFICS, TITLES_AR, RELATIONS_AR,
  NAMES_LATIN_STRONG, NAMES_LATIN_AMBIGUOUS, SACRED_LATIN, HONORIFICS_LATIN, RELATIONS_LATIN, VOCATIVES_LATIN, SIGNATURE_WORDS,
};
