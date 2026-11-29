'use strict';
/** Push notification text, in the receiver's language. {name} is not used: the push never carries the letter itself. */
const PUSH = {
  ar: { title: 'بُشرى وصّلتلك رسالة 🕊️', body: 'مسلم لا تعرفه بعتلك كلمة طيبة… افتحها وشوف.' },
  en: { title: 'Boshra brought you a letter 🕊️', body: 'A fellow Muslim you have never met sent you a kind word. Open it.' },
  es: { title: 'Boshra te trajo una carta 🕊️', body: 'Un hermano musulmán que no conoces te envió unas palabras amables. Ábrela.' },
  fr: { title: 'Boshra vous a apporté une lettre 🕊️', body: 'Un frère musulman que vous ne connaissez pas vous a écrit un mot bienveillant. Ouvrez-la.' },
  it: { title: 'Boshra ti ha portato una lettera 🕊️', body: 'Un fratello musulmano che non conosci ti ha mandato una parola gentile. Aprila.' },
  fa: { title: 'بشری برایتان نامه‌ای آورد 🕊️', body: 'مسلمانی که نمی‌شناسید برایتان سخن مهربانی فرستاده است. بازش کنید.' },
  hi: { title: 'बुशरा आपके लिए एक ख़त लाई 🕊️', body: 'एक अनजान मुसलमान भाई ने आपके लिए प्यारे अल्फ़ाज़ भेजे हैं। खोलकर पढ़ें।' },
  ur: { title: 'بشریٰ آپ کے لیے ایک خط لائی 🕊️', body: 'ایک انجان مسلمان بھائی نے آپ کے لیے پیار بھرے الفاظ بھیجے ہیں۔ کھول کر پڑھیں۔' },
};
const pushFor = (lang) => PUSH[lang] || PUSH.en;
module.exports = { PUSH, pushFor };
