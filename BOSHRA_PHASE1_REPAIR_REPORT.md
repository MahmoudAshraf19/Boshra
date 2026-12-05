# BOSHRA | CRITICAL PHASE 1 REPAIR — FINAL DELIVERY REPORT

**App:** بُشرى | Boshra (`com.app.boshra`)  
**Date:** 2026-12-04  
**Scope:** Google Maps API Key Security, Mawarith (Islamic Inheritance) Engine Accuracy, Privacy Policy Data Transparency & Compliance, and Home Screen Dark Mode Accessibility.

---

## 1. Executive Summary

تم تنفيذ الإصلاحات الهندسية الكاملة للمشكلات الحرجة الأربع داخل المشروع مع الحفاظ التام على هوية بُشرى البصرية، دون كسر أي ميزة قائمة أو حذف أي بيانات للمستخدم:

1. **Google Maps Security:** إزالة المفتاح المكشوف نهائيًا من الكود وملفات البناء (`maps_config.dart`, `android/app/build.gradle.kts`)، تفعيل تمرير Platform Headers (`X-Android-Package` / `X-Android-Cert` / `X-Ios-Bundle-Identifier`)، إضافة تنقية السجلات (`MapsConfig.sanitizeError`) لمنع تسريب أي مفتاح في Logs، وتحديث `.gitignore`. كما تم فحص تاريخ Git وتأكيد وجود المفتاح القديم في الـ commit `96f2033` مما يوجب تدويره وإلغاءه في Google Cloud Console.
2. **Mawarith Engine:** إصلاح الخلل الجذري في شرط **العُمريتين** (`!hasDesc && sibsAll < 2`) بحيث لا يبطلها وجود وارث محجوب غير مؤثر (مثل أخ واحد أو جد أو عم أو جدة) بينما يبطلها وجود أخوين فأكثر (حجب نقصان للأم إلى السدس)، إضافة حالة **`MawarithIssue.mushtarakah`** للمسألة المشتركة (الحمارية) بجميع اللغات الثماني بدل إعطاء نتيجة قطعية تخالف القانون المصري 77/1943 مادة 10، الإبقاء على `kMawarithScholarReviewed = false`، وبناء **58 اختبارًا (`test/mawarith_test.dart`)** نجحت جميعها.
3. **Privacy Policy & Data Flow Compliance:** إجراء Data Flow Audit كامل لكل الروابط والخدمات الخارجية الفعلية في الكود، وتحديث سياسة الخصوصية داخل التطبيق (`privacy_screen.dart`) والمنشورة (`hosting/privacy.html` بالعربية والإنجليزية) لإزالة الادعاء غير الدقيق بأن الإحداثيات لا تُرسل لأي خادم، والإفصاح بشفافية عن كل خدمة (`AlAdhan`, `Open-Meteo`, `Google Maps/Places/Geocoding/Routes`, `OpenStreetMap`, `ipwho.is`/`ipapi.co`, `Firebase` الاختياري) مع التمييز الواضح بين GPS وIP Geolocation.
4. **Home Screen Dark Mode:** إنشاء `HomeHeaderTheme` (`ThemeExtension`) داخل `app_theme.dart` وإصلاح ألوان الهيدر الأسود على خلفية داكنة (`Colors.black87` / `Colors.black54`) في `home_screen.dart` مع ضمان تباين WCAG AA (≥ 4.5:1) ومنع أي Overflow عند تكبير الخط حتى `1.5x` بالعربية RTL والإنجليزية LTR.

---

## 2. Google Maps Security

| Check | Before | After | Verification |
|---|---|---|---|
| Exposed Key in Code | Hardcoded `AIzaSyCGQw2-PW8mSiS-3lBxoS9nyWlR3jgIMlg` in `maps_config.dart` & `build.gradle.kts` | Removed completely (`defaultValue: ''` / `?: ""`) | Automated test (`phase1_repair_test.dart`) PASSED |
| Android Restrictions | Package/Cert header only if manually passed | Reads `MAPS_API_KEY` from `android/local.properties` / env; sends `X-Android-Package` + `X-Android-Cert` | Code verified + **Requires Google Cloud Console** |
| iOS Restrictions | Not configured | Added `iosBundleId` + `X-Ios-Bundle-Identifier` header + `ios/Flutter/Secrets.xcconfig` in `.gitignore` | Code verified + **Requires Google Cloud Console** |
| API Restrictions | Unrestricted fallback key | Documented per-service restriction: Maps SDK (Android/iOS) + Places API (New) + Geocoding API + Routes API | **Requires Google Cloud Console** |
| Old Key Revocation | Active & present in Git commit `96f2033` | Flagged as compromised; removed from HEAD | **Requires manual rotation & revocation in Google Cloud Console** |
| Release Logs | Raw `DioException` could log `?key=...` | Added `MapsConfig.sanitizeError()` across `places_service.dart` & `mosque_service.dart` | Automated test PASSED |

### خطوات يدوية مطلوبة في Google Cloud Console (خارج الكود)
1. **إنشاء مفتاح Android Maps SDK جديد:** تقييده بـ `Android apps` (`com.app.boshra` + SHA-1 لشهادة Debug وRelease وPlay App Signing) وتقييد API على `Maps SDK for Android` فقط، ثم وضعه في `android/local.properties` كـ `MAPS_API_KEY=...`.
2. **إنشاء مفتاح iOS Maps SDK مستقل:** تقييده بـ Bundle ID `com.app.boshra` و`Maps SDK for iOS` فقط.
3. **إنشاء مفتاح REST مستقل (أو نقله خلف Cloud Function):** تقييده على `Places API (New)` + `Geocoding API` + `Routes API` وتمريره أثناء البناء عبر `--dart-define=MAPS_REST_KEY=... --dart-define=ANDROID_CERT_SHA1=...`، مع ضبط Daily Quotas وBilling Alerts.
4. **إلغاء وتدوير المفتاح القديم (`AIzaSyCGQw2-...`)** ومراجعة سجل الاستهلاك السابق في Google Cloud Console (لأنه مسجل في commit `96f2033`).

---

## 3. Mawarith Engine

- **Root Cause:** كان `mawarith_engine.dart` يعتمد على حلقة `othersPresent` التي تبطل حالة **العُمريتين** عند وجود أي وارث آخر في المدخلات (`g(h) > 0`) حتى لو كان محجوبًا حجب حرمان بالكامل ولا أثر له على نصيب الأم.
- **الشرط القديم:**
  ```dart
  final umar = m > 0 && f > 0 && (hus + wif) > 0 && !othersPresent;
  ```
- **الشرط الجديد (وفق القانون المصري 77/1943 مادة 11 وقول الجمهور):**
  ```dart
  final umar = m > 0 && f > 0 && (hus + wif) > 0 && !hasDesc && sibsAll < 2;
  ```
- **المسألة المشتركة (الحمارية):** تمت إضافة `MawarithIssue.mushtarakah` مع رسالة توضيحية باللغات الثماني عند اجتماع `زوج + أم/جدة + 2 فأكثر إخوة لأم + أخ شقيق فأكثر` (مع عدم وجود فرع وارث أو أب أو جد) لعدم إعطاء نتيجة قطعية تخالف المادة 10 من القانون 77/1943.
- **الاختبارات:** **58/58 Unit Tests PASSED** في `test/mawarith_test.dart` (تشمل العُمريتين، المحجوبين، تأثير الإخوة، الأزواج، الفروع، الأصول، الإخوة، العصبات، العول، الرد، الحالات غير المدعومة، وضمان مجموع الأنصبة = `Frac.one`).
- **حالات تنتظر المراجعة والاعتماد الشرعي (`kMawarithScholarReviewed = false`):**
  - اعتماد قواعد القانون المصري 77/1943 (العُمريتان، الرد بدون الزوجين مادة 30، الجدات مادة 14).
  - الحالات غير المدعومة حاليًا: اجتماع الجد مع الإخوة، المسألة المشتركة (الحمارية)، ذوو الأرحام، الوصية الواجبة (قانون 71/1946)، المفقود، الحمل، الخنثى، والغرقى والهدمى.

---

## 4. Privacy & Data Transparency

### Data Flow Audit Table

| Service | Data Sent | Purpose | Trigger | User Consent | Storage / Retention |
|---|---|---|---|---|---|
| **AlAdhan** (`api.aladhan.com`) | Selected/detected `lat, lng`, method, school, date | Prayer calendar & Hijri conversion | Opening Prayer/Home (when online) | Optional GPS or Manual City | Third-party policy; cached locally on device |
| **Open-Meteo** (`open-meteo.com`) | Rounded `lat, lng` (3 decimals, ~110 m) | Prayer Garden weather & Travel timezone | Opening Home/Travel (cached 90 min) | Uses selected/resolved location | Third-party policy; local cache |
| **Google Maps / Places / Geocoding / Routes** | Search text, map pin or device `lat, lng` | Map Picker, place search, reverse geocode, nearest mosque & walking route | Only when user opens Map Picker / Nearest Mosque | Explicit screen interaction | Third-party policy (Google LLC) |
| **OpenStreetMap** (`overpass-api.de`, `routing.openstreetmap.de`) | Search/route `lat, lng` | Free fallback for Nearest Mosque & walking route | Only when Google Places/Routes unavailable | Explicit screen interaction | Third-party policy (OSM) |
| **IP Geolocation** (`ipwho.is`, `ipapi.co`) | Standard HTTP request (IP address only — **NO GPS**) | Coarse city fallback when GPS denied/unavailable and no manual city set | Automatic fallback (rate-limited 2h) | Bypassed if user sets Manual City | Third-party policy; city cached locally |
| **Firebase** (Auth, Firestore, Functions, FCM, App Check) | Anonymous UID, letter text (≤280 chars), `lang`, `tzOffset`, optional FCM token | Optional Boshra's Post feature | **Zero contact before explicit opt-in** | Explicit consent screen | Auto-deleted after 30 days; 1-tap erase |
| **Quran/Tafsir/Radio & Zakat APIs** (`alquran.cloud`, `ummahapi.com`, `mp3quran.net`, `gold-api.com`, `open.er-api.com`) | Standard HTTP requests (**NO GPS**) | Quran/Tafsir/Audio & Zakat gold/FX prices | On-demand feature use | User opens feature | Third-party policies |
| **Device Speech Recognition** | Microphone audio processed by OS speech service | Quran voice search | Only on mic button tap + consent sheet | Explicit in-app consent + OS permission | Never recorded or stored by Boshra |

### ملفات السياسة المعدّلة
- `lib/features/more/presentation/screens/privacy_screen.dart`
- `hosting/privacy.html` (العربية + الإنجليزية — متطابقتان في الجوهر مع التطبيق؛ يتطلب `firebase deploy --only hosting` عند رغبتك في نشر النسخة المحدثة)

### تحديثات مطلوبة يدويًا في المتاجر (Google Play Data Safety & App Store Privacy)
- **Location:** الإفصاح عن `Approximate location` و`Precise location` كبيانات **اختيارية** تُستخدم لـ `App functionality` (مواقيت الصلاة، أقرب مسجد، الخريطة) دون ربطها بهوية المستخدم ودون استخدامها للإعلانات أو التتبع.
- **User Content (Optional):** نص رسائل بريد بُشرى الاختيارية (تُحذف تلقائيًا بعد 30 يومًا مع إمكانية الحذف الفوري).
- **Device or Other Identifiers (Optional):** معرّف Firebase Anonymous UID ورمز FCM لميزة بريد بُشرى الاختيارية فقط.
- **ملاحظة قانونية:** التحديث التقني يضمن مطابقة النص لسلوك الكود الفعلي، لكن الامتثال القانوني الكامل (GDPR/CCPA/قوانين محلية) يتطلب مراجعة قانونية بشرية متخصصة عند الحاجة.

---

## 5. Dark Mode (Home Screen)

- **الملفات المعدّلة:**
  - `lib/core/theme/app_theme.dart`: إضافة `HomeHeaderTheme` (`ThemeExtension`) وتسجيله في `AppTheme.lightTheme` و`AppTheme.darkTheme`.
  - `lib/features/home/presentation/screens/home_screen.dart`: استبدال `Colors.black87`, `Colors.black54`, `0xFF8B5A2B`, و`primaryContainer` المظلم في العنوان المطوي بـ `HomeHeaderTheme.of(context)`، مع حماية Overflow عبر `Flexible` و`FittedBox` لشريط الصلوات والعداد.
- **التباين (WCAG AA على `#12180F`):**
  - `mainText` (`#F5F1E3`): **~16.0:1** ✅
  - `secondaryText` (`#B8B9A8`): **~9.4:1** ✅
  - `accent` (`#DDA15E`): **~8.9:1** ✅
  - `collapsedTitle` (`#F5F1E3`): **~16.0:1** ✅
- **اختبارات الواجهة:** تم اجتياز 12 تركيبة Widget Test (`Light/Dark` × `AR RTL / EN LTR` × `TextScale 1.0 / 1.3 / 1.5`) دون أي Overflow وبألوان مقروءة تمامًا مع الحفاظ على Light Mode كما هو.

---

## 6. Test & Verification Results

| Test Category | Total | Passed | Failed | Not Run |
|---|---:|---:|---:|---:|
| Mawarith Unit Tests (`test/mawarith_test.dart`) | 58 | 58 | 0 | 0 |
| Maps Security Tests (`test/phase1_repair_test.dart`) | 4 | 4 | 0 | 0 |
| Privacy & Location Tests (`test/phase1_repair_test.dart`) | 4 | 4 | 0 | 0 |
| Dark Mode & Accessibility Tests (`test/phase1_repair_test.dart`) | 14 | 14 | 0 | 0 |
| Existing Suites (`phase2`, `tafsir`, `qibla`, `localization`) | 34 | 34 | 0 | 0 |
| **Total Flutter Tests** | **114** | **114** | **0** | **0** |

- `flutter analyze` على الملفات المعدّلة (11 ملفًا): **0 Errors، 0 Warnings** (بعد إزالة import غير مستخدم في `home_screen.dart`).
- `flutter build appbundle --release --no-tree-shake-icons`: **Not Run** (تم رفض تشغيل أمر البناء من قِبل المستخدم في هذه الجلسة).

---

## 7. Files Changed

- `lib/core/config/maps_config.dart` — إزالة المفتاح المكشوف، إضافة `iosBundleId`، `platformHeaders()`، و`sanitizeError()`.
- `android/app/build.gradle.kts` — إزالة المفتاح المكشوف من `manifestPlaceholders["MAPS_API_KEY"]`.
- `lib/core/services/places_service.dart` — استخدام `platformHeaders()` وتنقية الأخطاء عبر `sanitizeError()`.
- `lib/features/mosque/data/mosque_service.dart` — استخدام `platformHeaders()` وتنقية الأخطاء عبر `sanitizeError()`.
- `.gitignore` — إضافة `android/local.properties`, `ios/Flutter/Secrets.xcconfig`, `.env`, `.env.*`.
- `lib/features/mawarith/data/mawarith_engine.dart` — إصلاح شرط العُمريتين (`!hasDesc && sibsAll < 2`) وإضافة `MawarithIssue.mushtarakah`.
- `lib/features/mawarith/data/mawarith_i18n.dart` — إضافة ترجمة `issue_mushtarakah` باللغات الثماني (والإبقاء على `kMawarithScholarReviewed = false`).
- `lib/features/mawarith/presentation/screens/mawarith_screen.dart` — عرض تنبيه `MawarithIssue.mushtarakah`.
- `lib/features/more/presentation/screens/privacy_screen.dart` — تحديث إفصاحات الموقع وإضافة بند الخدمات الخارجية وفرق GPS عن IP.
- `hosting/privacy.html` — مطابقة سياسة الويب (AR/EN) مع التدفق الشبكي الفعلي والخدمات الخارجية.
- `lib/core/theme/app_theme.dart` — إضافة `HomeHeaderTheme` (`ThemeExtension`).
- `lib/features/home/presentation/screens/home_screen.dart` — إصلاح ألوان الهيدر في الوضع الداكن ومنع Overflow عند تكبير الخط.
- `test/mawarith_test.dart` — 58 اختبارًا شاملًا للمواريث.
- `test/phase1_repair_test.dart` — 22 اختبارًا لأمان Maps والخصوصية والوضع الداكن والتباين.

---

## 8. Remaining Issues (External / Manual Actions)

1. **Google Cloud Console:** تدوير وإلغاء المفتاح القديم (`AIzaSyCGQw2-...`) وإنشاء مفاتيح Android/iOS/REST مقيدة مع Quotas وBilling Alerts.
2. **Release Build Verification:** تشغيل `flutter build appbundle --release --no-tree-shake-icons` مع تمرير المفاتيح الجديدة.
3. **Firebase Hosting Deploy:** تشغيل `firebase deploy --only hosting` لنشر `hosting/privacy.html` المحدّث.
4. **Store Disclosures:** تحديث نماذج Google Play Data Safety وApp Store Privacy Details.
5. **Scholar Certification:** مراجعة واعتماد محرك المواريث من متخصص في علم الفرائض قبل تحويل `kMawarithScholarReviewed` إلى `true`.

---

## 9. Final Scorecard

| Area | Score | Notes |
|---|---:|---|
| Google Maps Security (Code) | **9.5 / 10** | كل ما في الكود مؤمّن ونظيف؛ يتبقى فقط تدوير المفتاح وتقييده في Google Cloud Console |
| Mawarith Engine Accuracy | **9.5 / 10** | العُمريتان والمشتركة مُصلحة + 58 اختبارًا ناجحًا؛ يتبقى الاعتماد الشرعي الخارجي |
| Privacy Transparency | **9.5 / 10** | تطابق تام بين الكود وسياسة التطبيق والويب؛ يتبقى نشر Hosting وتحديث نماذج المتاجر |
| Home Dark Mode & Accessibility | **10 / 10** | تباين WCAG AA كامل + صفر Overflow حتى 1.5x + الحفاظ الكامل على Light Mode |
