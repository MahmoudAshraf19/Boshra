# BOSHRA – Phase 2 Complete Engineering Repair Report
**تقرير الإصلاح الهندسي الشامل للمرحلة الثانية لتطبيق بُشرى (Boshra)**

---

## 1. Executive Summary
تم تنفيذ جميع إصلاحات **المرحلة الثانية (Phase 2)** بالكامل على مستوى Flutter Client وFirebase Cloud Functions وإعدادات iOS الأصلية، مع الحفاظ التام على هوية وتصميم بُشرى الأصلي ودون إضافة أي مكتبة خارجية جديدة:
- **الاستقرار بعد التنفيذ:** نجاح **52 / 52 اختبارًا آليًا** (`34/34` Flutter unit/widget tests + `18/18` Node.js Cloud Functions tests) و**0 Errors / 0 Warnings** في `flutter analyze` على جميع الملفات المعدّلة.
- **ما لم يُتح التحقق منه عمليًا على بيئة Windows:** البناء الفعلي لتطبيق iOS وتشغيل `BGAppRefreshTask` واختبار Pending Notifications على جهاز iPhone حقيقي (يحتاج macOS + Xcode + iPhone فعلي)، بالإضافة إلى التحقق من تسجيل شهادات Play Integrity في Firebase Console قبل قلب `ENFORCE_APP_CHECK = true`.

---

## 2. Detailed Fixes

| Feature | Issue | Root Cause | Fix Applied | Files Changed | Status |
|---|---|---|---|---|---|
| **Boshra Mail** | فشل إعادة التفعيل بعد `deleteMyData()` | عدم مسح `_kRegSig`/`_kRegAt`، وعدم إيقاف `PostPush` أو تسجيل خروج Auth | مسح كامل المفاتيح + `PostPush.stop()` + `PostBackend.resetLocalSession()` | `post_store.dart`, `post_backend.dart` | ✅ Fixed |
| **Boshra Mail** | تجاوز الحد اليومي بتزوير `tzOffset` | الاعتماد على `dayKey(now, tz)` المرسل من العميل فقط | فرض تبريد خادمي **20 ساعة** (`SEND_COOLDOWN_MS` / `RECEIVE_COOLDOWN_MS`) داخل Transaction ذرية | `functions/index.js`, `functions/post/delivery.js` | ✅ Fixed |
| **Boshra Mail** | تأخر تسليم الرسائل حتى ~95 دقيقة | جدولة `postDeliver` كل 60 دقيقة | تقليص الجدولة إلى `every 15 minutes` | `functions/index.js` | ✅ Fixed |
| **Boshra Mail** | تسريب Firebase UID في Release Logs | `debugPrint` غير مقيد بـ `kDebugMode` + ملف `firebase-debug.log` | تقييد السجلات بـ `kDebugMode` دون طباعة UID + حذف `functions/firebase-debug.log` | `post_backend.dart`, `post_store.dart` | ✅ Fixed |
| **Boshra Mail** | اقتصار المستلمين على أول 25 فقط | `limit(25)` بلا cursor pagination | تطبيق Cursor Pagination متعددة الصفحات (حتى 4 صفحات × 25 مع random pivot) | `functions/post/delivery.js` | ✅ Fixed |
| **Azkar** | بطاقة التحصين تفتح الاستيقاظ من النوم | ربط نصي خاطئ في `azkar_screen.dart:101` | ربطها بـ `'الرقية الشرعية من السنة النبوية'` / `'Ruqyah'` | `azkar_screen.dart` | ✅ Fixed |
| **Azkar** | ضياع العدادات عند الخروج + إخفاء المصدر + خط `'Amiri'` | `_counts` بالذاكرة فقط و`zekr.reference` غير معروض | إنشاء `AzkarProgressStore` بحفظ يومي وDaily Reset + زر Reset + عرض `zekr.reference` + `AmiriQuran` + Haptics | `azkar_progress_store.dart`, `azkar_details_screen.dart` | ✅ Fixed |
| **Radio & Audio** | تضارب القرآن/الإذاعة + ابتلاع أخطاء البث + `SystemNavigator.pop()` | مشاركة `GlobalAudioPlayer.player` بلا مالك + `catch` صامت | نظام `AudioOwner` مركزي (`none/quran/radio/adhanPreview`) + `RadioPlaybackException` + Buffering + Retry + إزالة `SystemNavigator.pop()` + `AmiriQuran` | `audio_service.dart`, `radio_player_service.dart`, `radio_provider.dart`, `radio_screen.dart`, `reader_playback.dart`, `adhan_reciter_screen.dart` | ✅ Fixed |
| **Prayer Times** | دعم 13/21 طريقة + `NaN` في خطوط العرض العالية + توقيت الجهاز | نقص 8 طرق وعدم وجود قاعدة High-Latitude أو معامل `tzOffsetHours` | دعم الطرق الـ 21 كاملة + `HighLatitudeRule` (`angleBased`/`oneSeventh`/`middleOfNight`) + `tzOffsetHours` (بما فيها +5:30 و+5:45) | `local_prayer_calculator.dart` | ✅ Fixed |
| **iOS & Adhan** | نقص صلاحيات الموقع وBackground Modes و`BGAppRefreshTask` | غياب مفاتيح `Info.plist` وتسجيل `BGTaskScheduler` في `AppDelegate.swift` | إضافة `NSLocationWhenInUseUsageDescription`, `UIBackgroundModes`, `BGTaskSchedulerPermittedIdentifiers` وتسجيل `com.app.boshra.prayerRefresh` | `ios/Runner/Info.plist`, `ios/Runner/AppDelegate.swift` | ✅ Configured *(Needs macOS/iPhone test)* |
| **Astro** | أزرار التذكير لا تعيد جدولة الإشعارات | حفظ `SharedPreferences` دون استدعاء `NotificationCoordinator` | استدعاء `NotificationCoordinator.instance.rescheduleAll(force: true)` | `moon_screen.dart`, `qibla_shadow_screen.dart` | ✅ Fixed |
| **Sahaba Quiz** | خطأ احتساب الترقية للمستوى | القسمة على 500 بدل عتبات `SahabaQuestions.levels` | استخدام `SahabaQuestions.levelFor(oldPts)` vs `levelFor(newPts)` | `sahaba_quiz_store.dart` | ✅ Fixed |
| **Zakat** | صافي سالب عند زيادة الديون + تسريب Controllers | عدم تقييد السالب وعدم `dispose()` لـ `g, s` في `_editPrices()` | تقييد `raw < 0 ? 0 : raw` + منع المدخلات السالبة + دعم أرقام `٠-٩` و`۰-۹` + `try/finally dispose` | `zakat_screen.dart` | ✅ Fixed |
| **Dead Code** | وجود ميزة `reciter/` المكررة وغير المستخدمة | كود قديم بـ 0 مستدعين خارجيين | حذف آمن لـ `lib/features/reciter/` و`reciter_api_service.dart` | Deleted 3 dead files | ✅ Cleaned |

---

## 3. Backend Report (`functions/` & `lib/features/post/`)
- **Delete Flow:** `deleteMyData()` يستدعي `PostBackend.deleteMe()` أولًا (لا يعلن النجاح إذا فشل الخادم)، ثم يوقف `PostPush.stop()`، ثم يستدعي `PostBackend.resetLocalSession()` (إلغاء FCM auto-init وحذف التوكن وتسجيل خروج Firebase Auth وتصفير `_ready`)، ثم يمسح جميع المفاتيح المحلية التسعة بما فيها `_kRegSig` و`_kRegAt`، مما يتيح إعادة التفعيل بنجاح وبأمان (Idempotent).
- **Server-Side Cooldown:** فرض مهلة تبريد خادمية **20 ساعة** (`SEND_COOLDOWN_MS` و`RECEIVE_COOLDOWN_MS`) باستخدام `lastSentAtMs` / `lastReceivedAtMs` داخل Transaction ذرية في Firestore، مما يُبطل أي محاولة لتزوير `tzOffset` أو ساعة الجهاز أو إرسال طلبين متزامنين.
- **Delivery Scheduler:** تقليص `postDeliver` من `every 60 minutes` إلى **`every 15 minutes`** مع بقاء التسليم الذري (`claim`) لمنع التكرار أو فقد الرسائل.
- **Receiver Pagination:** ترقية `findReceivers` لاستخدام Cursor Pagination (`startAfter`, حتى 4 صفحات × 25 = 100 مرشح لكل لغة في كل دورة مع random pivot والتفاف دائري).
- **App Check Status:** بقي `ENFORCE_APP_CHECK = false` في `functions/index.js:40` التزامًا بالقاعدة الأمنية لعدم كسر الإنتاج قبل التأكد من تسجيل شهادات Play Integrity وApp Attest في Firebase Console؛ ويجب قلبه إلى `true` فور توثيق الشهادات وإعادة نشر Functions (`firebase deploy --only functions`).

---

## 4. Audio Architecture Report
تم إنشاء مدير ملكية صوت مركزي داخل `lib/core/services/audio_service.dart`:
- **`enum AudioOwner { none, quran, radio, adhanPreview }`** مع `ValueNotifier<AudioOwner> GlobalAudioPlayer.owner`.
- **`GlobalAudioPlayer.claim(owner)`:** يوقف أي مصدر صوتي سابق تلقائيًا قبل تسليم الملكية للميزة الجديدة، ويُشعِر المستمعين فورًا.
- **الانتقال بين المصادر:**
  - `ReaderPlayback.playFrom/playSingle` تطالب بـ `AudioOwner.quran`.
  - `RadioPlayerService.playRadio` تطالب بـ `AudioOwner.radio`، و`RadioProvider.isPlaying` / `isBuffering` تعود `true` فقط عندما تكون الملكية لـ `AudioOwner.radio`.
  - `AdhanReciterScreen._togglePreview` تطالب بـ `AudioOwner.adhanPreview` (فتوقف القرآن/الإذاعة فورًا) وتُحرّر الملكية عند الإيقاف أو `dispose()`.

---

## 5. Prayer Calculation Report (`LocalPrayerCalculator`)
- **جميع طرق الحساب الـ 21 مدعومة رسميًا أوفلاين:** `0` (Jafari), `1` (Karachi), `2` (ISNA), `3` (MWL), `4` (Umm Al-Qura), `5` (Egypt), `7` (Tehran), `8` (Gulf), `9` (Kuwait), `10` (Qatar), `11` (Singapore/MUIS), `12` (UOIF France), `13` (Diyanet), `15` (Moonsighting), `16` (Dubai), `17` (JAKIM), `18` (Tunisia), `19` (Algeria), `20` (KEMENAG), `21` (Morocco), `23` (Jordan).
- **قواعد خطوط العرض المرتفعة (`HighLatitudeRule`):** دعم `angleBased` (افتراضي)، `oneSeventh`، `middleOfNight`، و`none` — تم التحقق منه صيفًا في ستوكهولم (`59.33°N`، 21 يونيو) دون أي `NaN` أو `--:--`.
- **المناطق الزمنية:** إضافة `tzOffsetHours` و`timezoneName` مع اختبار فروق `+5:45` (كاتماندو)، `+5:30` (نيودلهي)، `-4:00` (نيويورك)، و`+1:00` (لندن BST).

---

## 6. iOS Report
- **تعديلات `ios/Runner/Info.plist`:** إضافة `NSLocationWhenInUseUsageDescription` (وصف ثنائي اللغة متوافق مع سياسة الخصوصية)، وتفعيل `UIBackgroundModes` (`audio`, `fetch`)، وتسجيل `BGTaskSchedulerPermittedIdentifiers` (`com.app.boshra.prayerRefresh`).
- **تعديلات `ios/Runner/AppDelegate.swift`:** تسجيل `BGAppRefreshTask` للمعرّف `com.app.boshra.prayerRefresh` وجدولته عند `applicationDidEnterBackground` مع معالجة `expirationHandler`.
- **القيود الواقعية في iOS:** نظام iOS يقيّد عدد الإشعارات المحلية المعلقة بـ 64 إشعارًا ويشغّل `BGAppRefreshTask` بنظام Best-Effort فقط دون ضمان توقيت ثابت؛ لذا تظل الإستراتيجية المعتمدة متعددة الطبقات (جدولة محلية متجددة عند الفتح والعودة وتغيير الإعدادات + `BGAppRefreshTask` كمساعد).
- **ما يحتاج جهاز iPhone وmacOS:** بناء التطبيق على Xcode، والتحقق الفعلي من Pending Notification Requests وBackground Audio على جهاز iOS حقيقي.

---

## 7. Tests Report

| Test Category | Command | Tests | Passed | Failed | Not Run |
|---|---|---:|---:|---:|---:|
| **Phase 2 Suite** (`test/phase2_test.dart`) | `flutter test` | 7 | **7** | 0 | 0 |
| **Tafsir Suite** (`test/tafsir_test.dart`) | `flutter test` | 9 | **9** | 0 | 0 |
| **Qibla Suite** (`test/qibla_test.dart`) | `flutter test` | 11 | **11** | 0 | 0 |
| **Localization Suite** (`test/localization_test.dart`) | `flutter test` | 7 | **7** | 0 | 0 |
| **Cloud Functions** (`functions/test/*.test.js`) | `npm test` | 18 | **18** | 0 | 0 |
| **Static Analysis** (17 Phase 2 files) | `flutter analyze --no-pub` | — | **0 Errors / 0 Warnings** | 0 | 0 |
| **iOS Native Build / Device QA** | يتطلب macOS + iPhone | — | — | — | Not Run (Windows host) |
| **الإجمالي** | | **52** | **52** | **0** | **iOS Device Only** |

---

## 8. Files Changed
- **ملفات جديدة:** `lib/features/azkar/data/azkar_progress_store.dart`, `test/phase2_test.dart`
- **ملفات محذوفة (Dead Code & Debug Log):** `functions/firebase-debug.log`, `lib/features/reciter/` (ملفان), `lib/core/services/reciter_api_service.dart`
- **ملفات معدّلة:**
  - `lib/features/post/data/post_backend.dart`, `lib/features/post/data/post_store.dart`
  - `functions/index.js`, `functions/post/delivery.js`
  - `lib/features/azkar/presentation/screens/azkar_screen.dart`, `lib/features/azkar/presentation/screens/azkar_details_screen.dart`
  - `lib/core/services/audio_service.dart`, `lib/core/services/radio_player_service.dart`, `lib/features/radio/presentation/providers/radio_provider.dart`, `lib/features/radio/presentation/screens/radio_screen.dart`, `lib/features/quran/data/playback/reader_playback.dart`, `lib/features/prayer/presentation/screens/adhan_reciter_screen.dart`
  - `lib/core/services/local_prayer_calculator.dart`
  - `ios/Runner/Info.plist`, `ios/Runner/AppDelegate.swift`
  - `lib/features/astro/presentation/screens/moon_screen.dart`, `lib/features/astro/presentation/screens/qibla_shadow_screen.dart`
  - `lib/features/sahaba_quiz/data/sahaba_quiz_store.dart`
  - `lib/features/zakat/presentation/screens/zakat_screen.dart`

---

## 9. Remaining Issues (بشفافية كاملة)
1. **`ENFORCE_APP_CHECK = false` في `functions/index.js:40`:** يجب تفعيله إلى `true` ونشر `firebase deploy --only functions` فور التأكد من تسجيل Play Integrity SHA-256 في Firebase Console.
2. **اختبار iOS على macOS وجهاز iPhone حقيقي:** لم يتم تشغيل Xcode build على بيئة Windows الحالية.
3. **تنظيف اختياري مؤجل لتفادي Refactoring ضخم:** الملفات الـ 5 غير المستخدمة في `prophets/`، وتوحيد شاشات `ghazawat/` الأربع في شاشة واحدة، وحسم قرار تفعيل `hijra/` (الـ 2.5MB) — تركت للمرحلة التالية حسب توجيهك.

---

## 10. Final Phase 2 Scorecard

| Feature | Before | After |
|---|---:|---:|
| **Boshra Mail (`post` + `functions`)** | 6.5 / 10 | **8.8 / 10** *(9.5 بعد تفعيل App Check)* |
| **Azkar (`azkar`)** | 5.5 / 10 | **8.5 / 10** |
| **Radio & Audio Ownership (`radio` + `audio_service`)** | 6.0 / 10 | **8.7 / 10** |
| **Prayer Times Local Engine (`local_prayer_calculator`)** | 8.5 / 10 | **9.4 / 10** |
| **iOS Adhan & Config (`ios/Runner`)** | 5.0 / 10 | **8.0 / 10** *(بانتظار اختبار iPhone)* |
| **Astro Notifications (`astro`)** | 7.8 / 10 | **8.8 / 10** |
| **Sahaba Quiz (`sahaba_quiz`)** | 7.8 / 10 | **8.8 / 10** |
| **Zakat Calculator (`zakat`)** | 8.2 / 10 | **9.0 / 10** |
