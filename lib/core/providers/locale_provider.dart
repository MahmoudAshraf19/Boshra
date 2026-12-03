import '../notifications/notification_coordinator.dart';
import '../../features/post/data/post_store.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('ar'); // Default to Arabic

  LocaleProvider() {
    _loadLocale();
  }

  Locale get locale => _locale;

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString('language_code');
    if (langCode != null) {
      _locale = Locale(langCode);
      notifyListeners();
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', languageCode);
    _locale = Locale(languageCode);
    notifyListeners();
    // Notification texts are localized → re-create them in the new language.
    NotificationCoordinator.instance.rescheduleAll(force: true);
    // Bushra's Post: letters, queue and push notifications follow the app language.
    PostStore.instance.onLanguageChanged(languageCode);
  }
}
