'use strict';
/**
 * Moderation data for Bushra's Post. Kept separate from the logic so it can be extended
 * without touching code. Entries are written naturally; moderation.js folds them with the
 * same pipeline it applies to user text (diacritics, hamza, ta-marbuta, leetspeak, repeats).
 *
 * PROFANITY_*_EXACT   → whole-token match (after optional Arabic prefixes for stems > 2 chars)
 * PROFANITY_LATIN_PREFIX → token STARTS with the stem (stems are long enough to avoid false hits)
 *
 * This is a best-effort filter, not a guarantee: keep growing it from the reports you receive.
 */

// ---------------------------------------------------------------- Arabic-script profanity
const PROFANITY_AR_EXACT = [
  // sexual / vulgar (MSA + Egyptian + Levantine + Gulf)
  'كس', 'كسمك', 'كسمه', 'كسام', 'كسامك', 'كسختك', 'كسها', 'كسه', 'كسكم', 'كسك',
  'زب', 'زبي', 'زبك', 'طيز', 'طيزك', 'طيزي', 'نيك', 'ينيك', 'نيكني', 'نياكه', 'نايك', 'منيوك', 'منيك', 'متناك', 'متناكه',
  'شرموط', 'شرموطه', 'شراميط', 'عرص', 'معرص', 'عرصه', 'قحبه', 'قحاب', 'قحبة', 'عاهره', 'عاهر', 'فاجره',
  'خول', 'خولات', 'ديوث', 'ديوثه', 'ايري', 'ايرك', 'بزاز', 'بزازك', 'مص', 'مصي', 'لحس', 'سحاق', 'سحاقيه', 'لوطي',
  'استمناء', 'سكس', 'اباحي', 'اباحيه', 'بورن',
  // insults / curses
  'يلعن', 'يلعنك', 'يلعنه', 'يلعنها', 'يلعنكم', 'واطي', 'واطيه',
  'منحط', 'منحطه', 'سافل', 'سافله',
  'خنيث', 'معفن', 'معفنه',
  // Latin-script Arabic (arabizi)
  'ksomak', 'ksmk', 'kosomak', 'kosomk', 'kosommak', 'kossomak', 'sharmouta', 'sharmoota', 'sharmota', 'sharmuta', 'a7a', 'ayri', 'ayre',
  'zebi', 'zobry', 'metnak', 'mtnak', 'mnyak', 'manyak', 'khawal', 'ar3', 'a3rs', 'kahba', 'kahbe', 'sharmouteh',
  // Persian / Urdu / Pashto
  'كير', 'كيرم', 'كصكش', 'جنده', 'حرومزاده', 'مادرجنده', 'كونكش', 'كاندو', 'كانديا', 'رندي', 'مادرچود', 'مادركون',
  'بهنچود', 'چوتيا', 'حرامي',
];

const PROFANITY_AR_PHRASES = [
  'ابن الكلب', 'ابن الحرام', 'ابن الزنا', 'ولد الزنا', 'ولاد الحرام', 'ولاد الكلب', 'بنت الكلب', 'بنت الحرام', 'يا كلب', 'يا كلبه',
  'ابن المتناكه', 'ابن الوسخه', 'اخت الشرموطه', 'ابن الشرموطه', 'ابن القحبه', 'بنت القحبه', 'ام الشرموطه',
  'يلعن ابو', 'يلعن دين', 'يلعن امك', 'اللعنه عليك', 'لعنه الله عليك', 'اخرس', 'اخرص',
  'اقتل نفسك', 'روح موت', 'هقتلك', 'هموتك', 'هدبحك',
];

// ---------------------------------------------------------------- Latin-script profanity
const PROFANITY_LATIN_PREFIX = [
  'fuck', 'phuck', 'fvck', 'shit', 'sh1t', 'bitch', 'biatch', 'bastard', 'asshole', 'arsehole', 'motherf', 'whore', 'slut', 'nigg',
  'fagg', 'pussy', 'cunt', 'porn', 'wank', 'twat', 'blowjob', 'handjob', 'dildo', 'jerkoff', 'cocksuck', 'dickhead', 'bullshit', 'onlyfans', 'nudes',
  'puta', 'puto', 'mierda', 'joder', 'cabron', 'pendej', 'chingad', 'chingar', 'culero', 'verga', 'marica', 'coño',
  'putain', 'merde', 'connard', 'connasse', 'salope', 'encul', 'niquer', 'nique',
  'cazzo', 'merda', 'puttana', 'stronz', 'vaffanculo', 'minchia',
  'chutiya', 'chutia', 'madarchod', 'maderchod', 'behenchod', 'bhenchod', 'bhosd', 'gandu', 'randi', 'lund', 'harami', 'kutta', 'kutti',
];

const PROFANITY_LATIN_EXACT = [
  'dick', 'cock', 'cocks', 'cum', 'tits', 'boobs', 'sex', 'sexy', 'xxx', 'ass', 'arse', 'fck', 'fuk', 'fck', 'sht', 'btch', 'wtf', 'stfu', 'kys',
  'pute', 'couilles', 'zob', 'tapette', 'gilipollas', 'coger', 'polla', 'pija', 'pinga', 'cabrona', 'zorra',
  'bhosdi', 'bsdk', 'chod', 'chodna', 'gaand', 'gand', 'bhosda', 'raand',
];

const PROFANITY_LATIN_PHRASES = [
  'son of a bitch', 'kill yourself', 'go die', 'i will kill', 'shut up', 'piece of shit', 'mother fucker',
];

// Devanagari
const PROFANITY_DEVANAGARI = [
  'चूतिया', 'चुतिया', 'मादरचोद', 'बहनचोद', 'भोसड़ी', 'भोसडी', 'गांडू', 'गाण्डू', 'रंडी', 'हरामी', 'हरामज़ादा', 'हरामजादा', 'कुत्ता', 'कुत्ती', 'लौड़ा', 'लंड', 'गांड', 'चोद', 'साला',
];

// ---------------------------------------------------------------- contact solicitation
// Always a contact attempt when they appear (as a whole token / phrase).
const PLATFORMS_STRONG = [
  'whatsapp', 'whatsap', 'watsapp', 'whats app', 'watsap', 'telegram', 'telegramm', 'instagram', 'instgram', 'snapchat', 'facebook', 'tiktok', 'tik tok',
  'discord', 'viber', 'wechat', 'gmail', 'hotmail', 'yahoo', 'outlook', 'messenger', 'skype', 'tinder', 'onlyfans', 'linkedin', 'twitter',
  'واتس', 'واتساب', 'واتسب', 'وتساب', 'واتس اب', 'تيليجرام', 'تليجرام', 'تلجرام', 'تيليغرام', 'تليغرام', 'انستجرام', 'انستغرام', 'انستا', 'سناب', 'سناب شات', 'سنابشات',
  'فيسبوك', 'فيس بوك', 'فيسبك', 'تيك توك', 'تيكتوك', 'ديسكورد', 'فايبر', 'ايمو', 'جيميل', 'هوتميل', 'ياهو', 'ماسنجر', 'سكايب', 'تويتر', 'لينكدان',
  'واتس', 'ايميل', 'ايميلي', 'الايميل', 'بريدي', 'بريد الكتروني',
  'व्हाट्सएप', 'व्हाट्सऐप', 'वाट्सएप', 'टेलीग्राम', 'इंस्टाग्राम', 'फेसबुक',
];

// Only a contact attempt when combined with a contact verb / digits.
const PLATFORMS_WEAK = ['line', 'signal', 'snap', 'insta', 'fb', 'imo', 'x', 'ig', 'tg', 'wa'];

const CONTACT_VERBS = [
  // Arabic (folded)
  'كلمني', 'كلميني', 'كلموني', 'كلمنا', 'كلمونا', 'تواصل معي', 'تواصلي معي', 'تواصل معنا', 'تواصلوا معي', 'تواصلوا معنا', 'راسلني', 'راسليني', 'راسلوني', 'ضيفني', 'ضيفيني', 'ضيفوني',
  'اتصل بي', 'اتصلي بي', 'اتصلوا بي', 'رقم هاتفي', 'رقم جوالي', 'رقم موبايلي', 'رقم تليفوني', 'يوزري', 'تعالي خاص', 'تعال خاص',
  // English
  'dm me', 'message me', 'text me', 'call me', 'contact me', 'add me', 'my number', 'my username', 'follow me', 'reach me', 'hit me up', 'inbox me',
  // others
  'mujhe call', 'mujhse baat', 'rabta', 'मुझे कॉल', 'मेरा नंबर', 'میرا نمبر', 'شماره من', 'شماره ام', 'مرا پیام',
];

// Phrases that introduce the writer by name → always a privacy leak, no matter the name.
const INTRO_PHRASES_AR = ['اسمي', 'اسمى', 'يدعونوني', 'بيقولوا عليا', 'ينادوني', 'يسموني', 'بنادوني', 'بيناديني', 'ناديني', 'لقبي'];
const INTRO_PHRASES_LATIN = [
  'my name is', 'my name s', 'i am called', 'they call me', 'people call me',
  'je m appelle', 'je mappelle', 'mon nom est', 'me llamo', 'mi nombre es', 'mi chiamo', 'il mio nome e',
  'mera naam', 'mera nam', 'mera name',
];
const INTRO_PHRASES_OTHER = ['मेरा नाम', 'नाम है', 'میرا نام', 'نام من', 'اسم من', 'اسمم'];
// Only an introduction when a (strong) first name follows: "I am Sara" / "أنا سارة".
const INTRO_NEEDS_NAME_LATIN = ['i am', 'im', 'i m', 'je suis', 'soy', 'sono', 'main hoon', 'main hun', 'this is'];

module.exports = {
  PROFANITY_AR_EXACT, PROFANITY_AR_PHRASES, PROFANITY_LATIN_PREFIX, PROFANITY_LATIN_EXACT,
  PROFANITY_LATIN_PHRASES, PROFANITY_DEVANAGARI,
  PLATFORMS_STRONG, PLATFORMS_WEAK, CONTACT_VERBS,
  INTRO_PHRASES_AR, INTRO_PHRASES_LATIN, INTRO_PHRASES_OTHER, INTRO_NEEDS_NAME_LATIN,
};
