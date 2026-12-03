# إصلاح لغة الإشعار — تعديل واحد في ملفك `lib/core/providers/locale_provider.dart`

## السبب
التطبيق بيحفظ لغة المستخدم في `LocaleProvider` (`language_code`، والافتراضي عربي)، لكن الكود القديم كان بياخد **لغة الموبايل**.
فأي حد موبايله إنجليزي والتطبيق عربي كان بيوصله إشعار إنجليزي، والرسالة بتتحط في طابور اللغة الغلط.
دلوقتي `PostLang` بيقرأ نفس `language_code` اللي التطبيق بيستخدمه.

## التعديل (سطرين)
أضف الـ import فوق:

```dart
import '../../features/post/data/post_store.dart';
```

وفي آخر `changeLanguage(...)`، بعد `NotificationCoordinator.instance.rescheduleAll(force: true);`:

```dart
    // Bushra's Post: letters, queue and push notifications follow the app language.
    PostStore.instance.onLanguageChanged(languageCode);
```

كده لما المستخدم يغيّر لغة التطبيق، الإشعارات والرسائل بتتبعها فوراً (بيعمل `postRegister` تاني بلغة جديدة).
