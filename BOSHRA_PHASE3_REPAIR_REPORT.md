# BOSHRA | PHASE 3 — USER EXPERIENCE & SYSTEM IMPROVEMENTS REPORT

**App:** بُشرى | Boshra (`com.app.boshra`)  
**Date:** 2026-12-04  
**Scope:** Localization refinements, Home countdown timer, Onboarding Dark Mode & location deferral, Adhan preview audio suspend/restore, Astro notification toggles, Widgets Next Prayer pinning, Nearest Mosque directions, Language switching speed, and Storage refresh / Clear All Data orchestration.

---

## A. Executive Summary

تم تنفيذ تحسينات المرحلة الثالثة (Phase 3) عبر الكود الفعلي والتحقق منها باختبارات آلية دون تغيير الهوية البصرية أو إعادة تصميم الشاشات:

1. **Home Countdown Timer:** إصلاح توقف الثواني وتناقض شرط `prevSecs < 0` في `home_controller.dart` ليُحدّث العداد كل ثانية بدقة `HH:MM:SS` في الواجهة الأمامية (مع إيقاف كامل عند دخول الخلفية أو `dispose()`) والانتقال التلقائي للصلاة التالية وعند تغيّر اليوم.
2. **Onboarding & Location Deferral:** دعم الوضع الداكن الكامل في `onboarding_screen.dart` بدل الخلفية الفاتحة الثابتة، وحفظ اختيار «لاحقًا» (`location_prompt_deferred_at`) لفترة هدوء 7 أيام في `MainLayoutScreen` دون جعله رفضًا دائمًا.
3. **Audio (Adhan Preview):** إضافة `suspendForPreview()` و`restoreAfterPreview()` في `GlobalAudioPlayer` وتكاملها مع `AdhanReciterScreen` لإيقاف القرآن/الإذاعة مؤقتًا أثناء معاينة الأذان واستئنافها تلقائيًا فقط إذا كانت تعمل سابقًا ولم يستولِ مصدر آخر على الصوت.
4. **Astro Notifications:** التحقق من ربط `moon_notify` و`shadow_notify` بـ `NotificationCoordinator.instance.rescheduleAll(force: true)` وإضافة حماية ضد الضغط المكرر مع تراجع آمن (`rollback`) ورسالة خطأ عند فشل الجدولة.
5. **UI/UX Refinements:** إزالة التأخير المصطنع في `LanguageBottomSheet`، إضافة زر تثبيت مستقل لـ **Widget الصلاة القادمة** بجانب **حديقة الصلاة** (مع إخفاء الأزرار الوهمية على المنصات غير الداعمة)، وإضافة زر **الاتجاهات (Directions)** داخل بطاقة كل مسجد في `NearestMosqueScreen` مع دعم Android/iOS وWeb Fallback.
6. **Storage & Clear All Data:** إصلاح تحديث التخزين الفوري بعد الحذف (`force: true` + `invalidateCache()`), وتوحيد `clearAllData()` لإلغاء جميع الإشعارات ومنبهات الأذان الأصلية (`NotificationService().cancelAllScheduled()`), وإيقاف الصوت، وتنظيف بريد بُشرى عبر `PostStore.instance.deleteMyData()` / `PostPush.stop()`، ومسح `SharedPreferences` والملفات بشكل آمن ومعزول ضد الأخطاء.
7. **Localization & Arabic Typography:** التحقق من عمل اللغات الثماني والشهور الهجرية (بما فيها الفارسية والأردية) وإزالة `letterSpacing: 1.2` الذي كان يفصل حروف كلمة «بُشرى» في بطاقات المشاركة (`ayah_share_widget.dart`, `tasbih_share_card.dart`, `reading_stats_screen.dart`).

---

## B. Localization

- **المراجعة السابقة والحالية:** تم في حملة الـ Localization توسيع ملفات ARB الثمانية (`ar, en, es, fr, it, fa, ur, hi`) إلى **594 مفتاحًا** وترحيل `Home`, `More`, `Privacy`, `Terms`, `About`, `Azkar`, `Radio`, `Tafsir`, `Storage`, و`MainLayout` إلى `AppLocalizations`، وتوحيد الشهور الهجرية عبر `AppLocaleUtils.hijriMonthName()` لجميع اللغات الثماني (بما فيها `fa` و`ur`).
- **ما تم إضافته في Phase 3:**
  - إضافة مفاتيح `addNext` و`addGarden` في `widget_strings.dart` باللغات الثماني.
  - إزالة `letterSpacing: 1.2` عن النصوص العربية المتصلة «بُشرى» في `ayah_share_widget.dart`, `tasbih_share_card.dart`, و`reading_stats_screen.dart`.
  - إزالة التأخير المصطنع (`150ms` بعد أن كان `1500ms`) من `language_bottom_sheet.dart` مع منع الضغط المكرر.
- **ملاحظة متبقية:** بعض الميزات التثقيفية الثانوية (`Tasbih`, `Hifz`, `Zakat`, `Prophets`, `Ghazawat`, `Rajab`) ما زالت تعتمد جزئيًا على نصوص ثنائية اللغة (`ar/en`) داخل ملفاتها الخاصة ويمكن ترحيل محتواها الطويل لاحقًا إلى ARB أو ملفات JSON مترجمة لكل لغة دون المساس باستقرار التطبيق الحالي.

---

## C. Home & Onboarding

- **`home_controller.dart`:**
  - استبدال التبديل المعطّل (`1 minute` / `prevSecs < 0`) بـ `Timer.periodic(const Duration(seconds: 1))` طوال وجود التطبيق في الواجهة الأمامية (ويُلغى فورًا في `didChangeAppLifecycleState` عند الخلفية وفي `dispose()`).
  - إضافة اكتشاف تغيّر التاريخ (`_lastPrayerDay`) لإعادة مزامنة مواقيت اليوم الجديد تلقائيًا.
  - إضافة دعم ساعة اختبار (`setTestClock` / `setPrayerTimesForTest`) لاختبار لحظة الوصول لصفر والانتقال للصلاة التالية.
- **`onboarding_screen.dart`:**
  - استبدال `AppColors.lightBackground` بـ `theme.scaffoldBackgroundColor` وتكييف ألوان العناوين والمؤشر والأزرار تلقائيًا مع `Theme.of(context)` للوضع الداكن والفاتح.
  - حفظ `location_prompt_deferred_at` عند اختيار «لاحقًا» في خطوة الموقع.
- **`main_layout_screen.dart` & `startup_location_dialog.dart`:**
  - فحص `MainLayoutScreen.isLocationPromptDeferred(prefs)` (نافذة هدوء 7 أيام) لعدم تكرار `StartupLocationDialog` مباشرة بعد التخطي، وجعل الحوار قابلًا للإغلاق (`barrierDismissible: true`).

---

## D. Audio (Adhan Preview vs. Quran & Radio)

- **`audio_service.dart`:** إضافة `AudioPlaybackSnapshot` و`GlobalAudioPlayer.suspendForPreview()` / `restoreAfterPreview()`.
- **`adhan_reciter_screen.dart`:**
  - إيقاف القرآن أو الإذاعة مؤقتًا عند بدء معاينة الأذان بدل تدمير مصدر التشغيل.
  - استعادة التشغيل السابق تلقائيًا عند الإيقاف أو انتهاء المعاينة أو مغادرة الشاشة (`dispose`) أو دخول الخلفية، فقط إذا كان يعمل قبل المعاينة ولم يستولِ مصدر آخر على الصوت.
  - حفظ وإلغاء `StreamSubscription` الخاص بـ `playerStateStream` ومنع الضغط المتكرر (`_busy`).

---

## E. Astro Notifications

- **`moon_screen.dart` & `qibla_shadow_screen.dart`:**
  - حفظ `moon_notify` / `shadow_notify` واستدعاء `NotificationCoordinator.instance.rescheduleAll(force: true)` مباشرة.
  - إضافة `_savingNotify` لمنع الضغط المكرر، وإرجاع الحالة (`rollback`) مع عرض `SnackBar` واضح إذا فشلت الجدولة.

---

## F. UI/UX Refinements

- **الأسهم في More/Privacy/About:** تم التحقق من استخدام `Icons.chevron_right_rounded` و`Directionality` الصحيحة في RTL وLTR.
- **Language Bottom Sheet:** تباين واضح في Dark Mode وإزالة التأخير المصطنع بالكامل.
- **Widgets (`widget_settings_screen.dart`, `widget_strings.dart`):**
  - زر مستقل لتثبيت **Widget الصلاة القادمة** (`gardenWidget: false`) وزر مستقل لتثبيت **حديقة الصلاة** (`gardenWidget: true`).
  - إظهار الأزرار فقط عند دعم النظام (`_pinSupported == true` على Android) وعرض إرشادات الإضافة اليدوية فقط على iOS واللانشرات غير الداعمة (لا أزرار وهمية).
- **Nearest Mosque (`nearest_mosque_screen.dart`):**
  - إضافة زر **الاتجاهات (`Directions`)** في كل بطاقة مسجد مع `buildMosqueDirectionUris()`:
    - Android: `google.navigation:q=lat,lng&mode=w` → `geo:` → Google Maps Web.
    - iOS: `maps://?daddr=lat,lng&dirflg=w` → Apple Maps Web → Google Maps Web.

---

## G. Storage & Clear All Data

- **`storage_service.dart` & `storage_screen.dart`:**
  - إضافة `StorageService.invalidateCache()` واستدعاؤها عند كل عملية حذف، وتمرير `force: true` في `_loadStorageInfo(force: true)` بعد مسح التحميلات مع إظهار `SnackBar` للنتيجة.
  - إضافة `NotificationService().cancelAllScheduled()` لإلغاء جميع الإشعارات المجدولة + منبهات الأذان الأصلية على Android (`AdhanNativeService`).
  - توحيد `clearAllData()` لإيقاف الصوت → إلغاء الإشعارات والمنبهات → تنظيف بريد بُشرى عبر `PostStore.instance.deleteMyData()` أو `PostPush.stop()` → مسح الكاش والتحميلات والملفات → مسح `SharedPreferences` في كتلة مستقلة آمنة.

---

## H. Test Results

| Test Category | Passed | Failed | Not Run |
|---|---:|---:|---:|
| Localization (`localization_test.dart` + `phase3_test.dart`) | 9 | 0 | 0 |
| Home & Onboarding (`phase3_test.dart`) | 3 | 0 | 0 |
| Audio (`phase3_test.dart` + `phase2_test.dart`) | 4 | 0 | 0 |
| Notifications & Astro (`phase2_test.dart` + `phase3_test.dart`) | 3 | 0 | 0 |
| UI/UX (`phase3_test.dart` + `phase1_repair_test.dart`) | 17 | 0 | 0 |
| Storage (`phase3_test.dart`) | 1 | 0 | 0 |
| Mawarith, Tafsir, Qibla, Security & Privacy | 88 | 0 | 0 |
| **Total Flutter Tests** | **125** | **0** | **0** |

- `flutter analyze` على ملفات Phase 3 المعدّلة: **0 Errors، 0 Warnings**.
- `flutter build appbundle --release --no-tree-shake-icons`: **Not Run** (لم يُشغّل في هذه الجلسة بعد رفضه سابقًا).

---

## I. Changed Files

- `lib/features/home/presentation/controllers/home_controller.dart` — إصلاح مؤقت الثواني وانتقال الصلاة ودورة الحياة.
- `lib/features/onboarding/presentation/screens/onboarding_screen.dart` — دعم Dark Mode وحفظ تأجيل الموقع.
- `lib/features/layout/presentation/screens/main_layout_screen.dart` — احترام تأجيل الموقع 7 أيام وجعل الحوار قابلًا للإغلاق.
- `lib/features/layout/presentation/widgets/startup_location_dialog.dart` — حفظ التأجيل عند الضغط على «ليس الآن».
- `lib/core/services/audio_service.dart` — إضافة `AudioPlaybackSnapshot` و`suspendForPreview` / `restoreAfterPreview`.
- `lib/features/prayer/presentation/screens/adhan_reciter_screen.dart` — تنسيق المعاينة مع القرآن والإذاعة وإلغاء الاشتراك وحماية الضغط المكرر.
- `lib/features/astro/presentation/screens/moon_screen.dart` — حماية التبديل ومعالجة أخطاء الجدولة.
- `lib/features/astro/presentation/screens/qibla_shadow_screen.dart` — حماية التبديل ومعالجة أخطاء الجدولة.
- `lib/features/widgets/data/widget_strings.dart` — إضافة `addNext` و`addGarden` باللغات الثماني.
- `lib/features/widgets/presentation/screens/widget_settings_screen.dart` — إضافة زر تثبيت مستقل لـ Widget الصلاة القادمة واحترام دعم المنصة.
- `lib/features/mosque/presentation/screens/nearest_mosque_screen.dart` — إضافة زر الاتجاهات (`Directions`) و`buildMosqueDirectionUris`.
- `lib/core/services/notification_service.dart` — إضافة `cancelAllScheduled()` لإلغاء الإشعارات ومنبهات الأذان الأصلية.
- `lib/core/services/storage_service.dart` — إضافة `invalidateCache()` وتوحيد `clearAllData()`.
- `lib/features/more/presentation/screens/storage_screen.dart` — تحديث إجباري بعد الحذف (`force: true`) ورسائل الحالة.
- `lib/features/more/presentation/widgets/language_bottom_sheet.dart` — إزالة التأخير المصطنع ومنع الضغط المكرر.
- `lib/features/quran/presentation/widgets/ayah_share_widget.dart` — إزالة `letterSpacing` عن «بُشرى».
- `lib/features/tasbih/presentation/widgets/tasbih_share_card.dart` — إزالة `letterSpacing` عن «بُشرى».
- `lib/features/quran/presentation/screens/reading_stats_screen.dart` — إزالة `letterSpacing` عن «بُشرى».
- `test/phase3_test.dart` — 11 اختبارًا تغطي جميع إصلاحات Phase 3.

---

## J. Remaining Issues

1. **اختبار على جهاز حقيقي:** التحقق الميداني من تثبيت الـ Android AppWidget، فتح تطبيق الخرائط الخارجي من `NearestMosqueScreen`، وإلغاء منبهات `AlarmManager` بعد `Clear All Data`.
2. **ترحيل النصوص الطويلة المتبقية:** الميزات القصصية/الموسوعية (`Prophets`, `Ghazawat`, `Rajab`, `Hifz`, `Zakat`, `Tasbih`) ما زال بعض نصوصها ثنائي اللغة (`ar/en`) ويمكن توسيعها إلى اللغات الثماني في مرحلة محتوى منفصلة.
3. **iOS WidgetKit:** تثبيت الودجت المباشر غير مدعوم برمجيًا على iOS (النظام يتيح الإضافة اليدوية فقط)، وتم إخفاء زر التثبيت الوهمي على iOS وإبقاء إرشادات الإضافة اليدوية.
