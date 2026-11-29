'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { moderate } = require('../post/moderation');

const ok = (t) => { const r = moderate(t); assert.equal(r.ok, true, `should PASS: "${t}" -> ${JSON.stringify(r)}`); };
const bad = (t, code) => { const r = moderate(t); assert.equal(r.ok, false, `should BLOCK: "${t}"`); if (code) assert.equal(r.code, code, `"${t}" -> ${JSON.stringify(r)}`); };

test('innocent du\'as and kind words pass (no false positives)', () => {
  [
    'اللهم اشفِ كل مريض وارحم كل ميت وفرّج عن كل مكروب يا رب العالمين',
    'يا رب يسّر حسابي يوم القيامة وارزقني حسن الخاتمة والثبات عند الموت',
    'اللهم صلّ وسلّم على سيدنا محمد وعلى آله وصحبه أجمعين ﷺ',
    'اللهم ارزق كل من يقرأ هذه الرسالة الصحة والسكينة وراحة البال',
    'ربنا آتنا في الدنيا حسنة وفي الآخرة حسنة وقنا عذاب النار',
    'يا الله يا كريم يا رحيم اجبر بخاطر من قرأ كلماتي واغفر لنا ولوالدينا',
    'كسبتَ الأجر بإذن الله، فاكسر حاجز الحزن بالدعاء والصبر',
    'اللهم اجعل لنا في الزبون والجار والغريب خيراً ولا تحرمنا بركة هذا اليوم',
    'Assalamu alaikum, may Allah ease your hardship and fill your heart with peace today.',
    'May God grant you health, happiness and a heart that is always at ease, amen.',
    'Que Dieu vous accorde la paix du cœur et la santé, et allège toutes vos peines.',
    'Que Dios te dé paz y salud, y que alivie todas tus preocupaciones hoy y siempre.',
    'Che Dio ti conceda pace e serenità e ti protegga da ogni difficoltà, amen.',
    'اللہ آپ کو صحت، سکون اور ہر مشکل میں آسانی عطا فرمائے، آمین یا رب العالمین',
    'خدا به شما سلامتی و آرامش بدهد و همه سختی‌ها را آسان کند، ان‌شاءالله',
    'अल्लाह आपको सेहत, सुकून और हर मुश्किल में आसानी अता फ़रमाए, आमीन',
    'ربنا لا تؤاخذنا إن نسينا أو أخطأنا ربنا ولا تحمل علينا إصرا كما حملته على الذين من قبلنا',
    'لا حول ولا قوة إلا بالله العلي العظيم، توكلت على الله وفوضت أمري إليه',
    'اللهم ارحم أبي وأمي كما ربياني صغيرا واجمعني بهما في جنات النعيم يا أرحم الراحمين',
    'اللهم إن كنت تعلم أن هذا الأمر شر لي فاصرفه عني واصرفني عنه واقدر لي الخير',
  ].forEach(ok);
});

test('profanity is blocked (with evasion)', () => {
  bad('يا ابن الكلب إنت مش هتفلح أبداً في حياتك', 'profanity');
  bad('كسمك على اللي بيحصل ده كله والله', 'profanity');
  bad('انت شرموط وبتاع مصلحة وكلام فاضي', 'profanity');
  bad('يلعن أبوك على اللي عملته فيا امبارح', 'profanity');
  bad('ك ل ب ك س م ك يا اخي مش قادر استحمل', 'profanity');
  bad('شـــرمـــوط انت وكل اللي معاك يا اخي', 'profanity');
  bad('ﺷﺮﻣﻮﻁ يا ابن الناس الوحشة دي كلها', 'profanity');
  bad('you are a f u c k i n g idiot, go away now', 'profanity');
  bad('what the fuuuuck is wrong with everybody here', 'profanity');
  bad('this is total bullshit and I hate all of you', 'profanity');
  bad('ya ibn el sharmouta enta mesh hatefla7 abadan', 'profanity');
  bad('putain de merde, tout va mal dans ce monde de fous', 'profanity');
  bad('hijo de puta, todo sale mal en esta vida de mierda', 'profanity');
  bad('मादरचोद तू कुछ नहीं कर सकता इस ज़िन्दगी में', 'profanity');
});

test('contact details are blocked in every disguise', () => {
  bad('كلمني على 01012345678 وهدعيلك كل يوم والله', 'phone');
  bad('رقمي ٠١٠١٢٣٤٥٦٧٨ كلموني في أي وقت', 'phone');
  bad('call 0 1 0 1 2 3 4 5 6 7 8 anytime please', 'phone');
  bad('zero one zero one two three four five six seven', 'phone');
  bad('صفر واحد صفر واحد اتنين تلاتة اربعة خمسة ستة سبعة', 'phone');
  bad('+20 101 234 5678 is my number if you want to talk', 'phone');
  bad('راسلني على tiktok_user_name_123 لو عايز تتكلم', 'contact');
  bad('add me on whatsapp for more duas and good words', 'contact');
  bad('ضيفني واتساب عشان نكمل كلام طيب مع بعض يا اخي', 'contact');
  bad('follow me on @ahmed_dua_page to get more reminders', 'handle');
  bad('mail me at someone@gmail.com for more du\'as please', 'email');
  bad('زوروا موقعنا www.mysite.com عشان تقرأوا أدعية كتير', 'link');
  bad('check https://t.me/dua_channel for daily reminders', 'link');
  bad('تابعني على انستجرام عشان تشوف ادعية يومية حلوة', 'contact');
});

test('dates, counts and normal numbers are NOT phones', () => {
  ok('اللهم بارك لنا في يوم 12/11/2026 واجعله يوم خير وبركة علينا جميعاً');
  ok('قل سبحان الله ٣٣ مرة والحمد لله ٣٣ مرة والله أكبر ٣٤ مرة بعد كل صلاة');
  ok('May Allah bless the year 2026 with 1,000,000 blessings for everyone reading');
});

test('names are caught by context, not by dictionary alone', () => {
  bad('اسمي أحمد وبدعيلك من قلبي تكون بخير يا غريب', 'name');
  bad('أنا محمد من القاهرة وبدعيلك بالتوفيق دايماً', 'name');
  bad('يا أحمد ربنا يرزقك الصحة والعافية وراحة البال', 'name');
  bad('ربنا يشفي أخي أحمد ويرد عليه عافيته قريب يا رب', 'name');
  bad('اللهم احفظ ابنتي نور من كل سوء وشر ومكروه', 'name');
  bad('اللهم اغفر لأحمد محمد واجعل قبره روضة من رياض الجنة', 'name');
  bad('اللهم ارزقني الصبر والرضا\nمن سارة', 'name');
  bad('My name is Sara and I pray that you find peace today', 'name');
  bad('I am Ahmed and I wish you every happiness in life', 'name');
  bad('dear ahmed, may God bless you with health and joy', 'name');
  bad('please pray for my brother Omar who is very sick', 'name');
  bad('Je m\'appelle Karim et je prie pour votre bonheur', 'name');
  // sacred / generic uses are fine
  ok('اللهم صل على محمد وعلى آل محمد كما صليت على إبراهيم وعلى آل إبراهيم');
  ok('يا عبد الله احمد ربك على كل نعمة وصبّر قلبك على كل بلاء يا غريب');
  ok('اللهم اجعل القرآن ربيع قلبي ونور صدري وجلاء حزني وذهاب همي');
  ok('اللهم ارزقني الأمل والنور والرحمة والسكينة في قلبي وبيتي');
  ok('اللهم يا نور السماوات والأرض نوّر قلوبنا وبصائرنا وأعمالنا');
});

test('words that look like names but are ordinary stay allowed', () => {
  ok('اللهم آمين يا رب العالمين وارزقنا رضا الله وحسن الخاتمة والثبات على الحق');
  ok('اللهم اكرم نزلنا وارحم ضعفنا وتولّ أمرنا يا أكرم الأكرمين وأرحم الراحمين');
  ok('وصلّ اللهم وسلّم وبارك على سيدنا محمد وعلى آل سيدنا محمد في كل وقت وحين');
  ok('اللهم اجعلني على صالح الأعمال واجعل عملي في ميزان حسناتي يوم القيامة');
});

test('length and sanity limits', () => {
  bad('', 'empty');
  bad('يا رب', 'too_short');
  bad('ا'.repeat(300), 'too_long');
  bad('هههههههههههههههههههههههه', 'spam');
  bad('12345 ؟؟؟؟ !!!! ....', undefined);
  ok('اللهم ارزقني الصحة\nواجعل لي نصيبا من الخير\nيا رب');
});
