# بريد بُشرى — خطوات التركيب

## اللي في الحزمة

```
boshra_post/
├─ functions/                  ← السيرفر (يحل محل index.js اللي رفعته)
│   ├─ index.js                  postRegister · postSend · postStatus · postRead · postReport · postDeleteMe · postDeliver · postDrain
│   ├─ post/delivery.js          التسليم + طابور الانتظار (waitingLetters)
│   ├─ post/moderation.js        الفلتر الذكي (شتايم · أرقام · روابط · إيميلات · حسابات · أسماء · سبام)
│   ├─ post/blocklists.js        قوائم الألفاظ ومنصات التواصل  ← زوّد فيها من البلاغات
│   ├─ post/names.js             الأسماء وسياقاتها
│   ├─ post/logic.js             المدة 25–35 دقيقة · اليوم بتوقيت الشخص · الاحتفاظ 30 يوم
│   └─ test/                     18 اختبار (بتنجح): الفلتر + المنطق + الطابور على Firestore وهمي
├─ firestore.rules             ← قفل كامل (التطبيق ما بيقراش ولا بيكتبش مباشرة)
├─ firestore.indexes.json      ← 4 فهارس مطلوبة
└─ lib/                        ← انسخها فوق lib بتاعك (نفس المسارات)
    ├─ features/post/            ← فولدر الفيتشر الجديد (13 ملف)
    └─ 7 ملفات معدّلة:  main.dart · app_navigator.dart · quick_access_card.dart · prayer_garden_screen.dart ·
                        privacy_screen.dart · terms_data.dart · more_screen.dart (شاشة الإعدادات)
```

الملفات السبعة المعدّلة هي **ملفاتك الأصلية** بتعديلات صغيرة (من 2 لـ 57 سطر لكل ملف) ومن غير إعادة تنسيق، فتقدر تعمل `diff` وتشوف بالظبط إيه اتغيّر.

---

## 1) Firebase (من الكونسول)

1. **Authentication → Sign-in method → Anonymous → Enable.**
2. **Firestore Database → Create** (Production mode). اختار منطقة قريبة (مثلًا `europe-west1`). لازم تطابق `REGION` في `functions/index.js` و`PostConfig.region` في `post_models.dart` (الاتنين دلوقتي `europe-west1`).
3. **App Check → Apps → Android → Play Integrity** (اربط SHA-256 بتاع مفتاح توقيع Play من Play Console ← App integrity). في وقت التطوير: Debug provider + سجّل الـ debug token اللي بيظهر في اللوج.
4. **Cloud Messaging** شغّال تلقائيًا.
5. **Google Cloud → Billing → Budgets & alerts** → ضبط تنبيه على 1–5 دولار.

## 2) نشر السيرفر

```bash
# من فولدر مشروع Firebase (اللي فيه functions/ بتاعك)
cp -r boshra_post/functions/* functions/
cp boshra_post/firestore.rules boshra_post/firestore.indexes.json .
cd functions && npm install && npm test && cd ..
firebase deploy --only firestore,functions
```

- أول نشر بيفعّل Cloud Scheduler و Cloud Build تلقائيًا. فيه **جوبين** بس (`postDeliver` كل دقيقة، `postDrain` كل 10 دقايق). Cloud Scheduler بيدّي 3 جوبات مجانية لكل حساب فوترة، فلو مشاريعك التانية بتستخدمه ممكن تتحسب رسوم رمزية (حوالي 0.10$ للجوب/شهر). الفهارس بتاخد دقايق لتتبني (لو ظهر خطأ `FAILED_PRECONDITION: index` استنى وجرّب).
- `ENFORCE_APP_CHECK = true` في `index.js`: أي نداء من غير App Check صالح هيترفض. وإنت بتجرّب ممكن تخليها `false` مؤقتًا.

## 3) تطبيق Flutter

```bash
flutter pub add firebase_core firebase_auth firebase_messaging firebase_app_check cloud_functions
dart pub global activate flutterfire_cli
flutterfire configure          # بيولّد lib/firebase_options.dart (الكود بيستورده)
```

ثم انسخ `boshra_post/lib/` فوق `lib/` عندك. زرار **استقبال رسائل بُشرى** بيظهر في شاشة الإعدادات (المزيد) تحت «الإشعارات».

**Android – `AndroidManifest.xml` جوه `<application>`:**

```xml
<!-- ما يتواصلش مع Firebase قبل موافقة المستخدم (الكود بيفعّله بعد الموافقة) -->
<meta-data android:name="firebase_messaging_auto_init_enabled" android:value="false" />
<meta-data android:name="firebase_analytics_collection_enabled" android:value="false" />
<meta-data android:name="com.google.firebase.messaging.default_notification_channel_id" android:value="bushra_post" />
```

و `google-services` plugin زي ما `flutterfire configure` بيقول. (`INTERNET` و`POST_NOTIFICATIONS` عندك أصلًا.)
**iOS:** فعّل Push Notifications + Background Modes (Remote notifications) وارفع APNs key في Firebase.

> لو نسخة `firebase_app_check` عندك قديمة وبتشتكي من `providerAndroid` استخدم `androidProvider: AndroidProvider.playIntegrity` (في `post_backend.dart`).

## 4) جرّب قبل النشر

1. افتح الأيقونة الجديدة في الرئيسية (مكان «صدقة جارية») → شاشة الموافقة → اكتب رسالة.
2. للتجربة السريعة قلّل المدة مؤقتًا: في `functions/post/logic.js` خلّي `FLIGHT_MIN_MINUTES = 1` و`FLIGHT_MAX_MINUTES = 2`.
3. جهازين (أو جهاز + محاكي) بلغة واحدة: الأول يبعت، التاني لازم **يوافق على الاستقبال** — بعد دقيقتين يوصله إشعار → الحديقة تظهر فيها بُشرى ماسكة رسالة → فتح → «تمّ».
   **جرّب الانتظار:** ابعت والتاني مقفّل الاستقبال ← الرسالة تدخل `waitingLetters` (شوفها في Firestore) ← شغّل «استقبال رسائل بُشرى» من الإعدادات على الجهاز التاني ← أول ما يفتح التطبيق الرسالة تظهر له.
4. جرّب رسائل فيها رقم / اسم / شتيمة وشوف رسائل الرفض.
5. راقب Firestore (`users`, `letters`) و Functions logs.

## 5) Google Play (قبل ما تنشر التحديث)

- **Data Safety:** ضيف: معرّف مستخدم مجهول، نص الرسائل (محتوى من المستخدم)، توكن الإشعارات (Device ID)، واللغة/المنطقة الزمنية — «اختياري» و«مشفّر أثناء النقل» و«المستخدم يقدر يطلب الحذف» (متاح من الإعدادات).
- **سياسة الخصوصية (الرابط في المتجر):** حدّثها بنفس نص قسم الخصوصية الجديد (متاح بـ 8 لغات في `post_strings.dart` — مفاتيح `pv_*`).
- التطبيق فيه دلوقتي **محتوى من المستخدمين**، فسياسة Google Play بتحتاج: فلتر (موجود) + زر إبلاغ (موجود في شاشة الرسالة) + شروط (اتضافت في `terms_data.dart`).
- انشر Staged rollout (10%) الأول.

---

## اللي اتجرّب فعلًا واللي لسه

| | الحالة |
|---|---|
| فلتر الرسائل (شتايم/أرقام/روابط/أسماء/سبام + دعوات سليمة لازم تعدّي) | ✅ اختبارات بتنجح: أكتر من 30 رسالة سليمة لازم تعدّي، وحوالي 45 مخالفة لازم تتمنع |
| **طابور الانتظار** (الدخول، التسليم لأول متاح، رسالة/شخص/يوم، نفس اللغة، مش للمرسل، انتهاء الصلاحية، توكن ميت) | ✅ 8 اختبارات على Firestore **وهمي في الذاكرة** (نفس منطق الكود الحقيقي) |
| منطق اليوم/المدة/اللغات | ✅ اختبارات |
| تحميل دوال Firebase (الـ exports) | ✅ الملف بيتحمّل من غير أخطاء |
| كود Dart (كل الملفات الجديدة + الستة المعدّلة) | ✅ صياغته سليمة، وفحصت **كود الفيتشر الجديد** بالمحلل ضد إطار Flutter الحقيقي (من غير أخطاء) |
| شكل الطائر والمباني والجامع | ✅ رسمتها بنفس محرك Flutter (Skia) وراجعتها بالعين |
| الدوال على Firestore حقيقي / الإشعارات / App Check / الفهارس | ⚠️ **ما اتجرّبوش** (مفيش emulator هنا) — جرّبهم في الخطوة 4 |
| الأنيميشن على جهاز (التوقيت، الأداء، الإحساس) | ⚠️ **ما شفتوش شغّال**. كل التوقيتات ثوابت في أول `post_send_scene.dart` (`_tWriteStart`…) عشان تظبطها |
| الترجمات (es/fr/it/fa/hi/ur) | ⚠️ محتاجة مراجعة من متحدث أصلي |
| أسماء الـ API في حزم Firebase (خصوصًا `firebase_app_check`) | ⚠️ كتبتها من معرفتي، وبتتأكد عند أول `flutter run` |

## قرارات تصميم تعرفها

- **رسالة واحدة/يوم للمرسل ولمستلم واحد/يوم** — «اليوم» بساعة الشخص نفسه.
- **طابور الانتظار:** لما بُشرى تخلّص رحلتها ومفيش حد متاح (خصوصًا في البداية) الرسالة بتتحفظ في `waitingLetters` (النص نفسه فاضل في `letters`)، والمرسل بيشوف «رسالتك محفوظة وهتوصل لأول مسلم يكون متاح». بتخرج من الطابور (الأقدم أولًا) في حالتين: (1) كل 10 دقايق لو بقى فيه حد متاح (يوم جديد = ناس بتبقى متاحة تاني)، (2) فورًا لما شخص متاح يفتح التطبيق (أو يفعّل الاستقبال ويفتحه). أقصى مدة انتظار **21 يوم** (`WAITING_MAX_DAYS` في `logic.js`) وبعدها بتنتهي.
- **المتاح** = مفعّل الاستقبال + عنده توكن إشعارات صالح + ما استلمش رسالة النهارده + نفس لغة الرسالة + مش هو المرسل. التسليم من الطابور **بنفس الشروط** (رسالة واحدة/يوم للمستلم).
- **زرار الاستقبال** في الإعدادات: أول مرة بيفتح شاشة الشرح والموافقة، وبعدها بيفتح/يقفل الاستقبال بس (الإرسال بيفضل متاح). لو قفلته بتخرج من قائمة المستلمين فورًا.
- الفلتر **بيحاول** مش بيضمن. الأسماء بتتلقط بالسياق («اسمي أحمد»، «يا أحمد»، «أخي محمد»، «أحمد محمد») مش بأي كلمة في القاموس — وده عشان «اللهم صلّ على محمد» و«يا نور السماوات» يعدّوا. كل ما تجيلك بلاغات زوّد `blocklists.js` و`names.js`.
- زر **إبلاغ** بيشيل الرسالة فورًا وبيحسب «إنذار» للمرسل؛ 3 إنذارات = منع من الإرسال.
- بيانات المستخدم: `users/{uid}` و`letters/{id}` (uid المرسل، uid المستلم، النص، اتسلّمت/اتقرأت) وبتتمسح بعد **30 يوم** تلقائي، أو فورًا من «امسح بياناتي».
- اختيار المستلم بيمسح 25 مرشح بعشوائية — كويس لحد عشرات الآلاف من المستخدمين؛ أكتر من كده محتاج تعديل بسيط.
- لو المستخدم مسح التطبيق ونزّله تاني بيبقى `uid` جديد (مقصود: مفيش حسابات).
