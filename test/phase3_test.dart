import 'dart:io';

import 'package:boshra/core/services/audio_service.dart';
import 'package:boshra/core/services/storage_service.dart';
import 'package:boshra/core/theme/app_colors.dart';
import 'package:boshra/core/theme/app_theme.dart';
import 'package:boshra/core/utils/app_locale_utils.dart';
import 'package:boshra/features/home/presentation/controllers/home_controller.dart';
import 'package:boshra/features/layout/presentation/screens/main_layout_screen.dart';
import 'package:boshra/features/mosque/data/mosque_models.dart';
import 'package:boshra/features/mosque/presentation/screens/nearest_mosque_screen.dart';
import 'package:boshra/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:boshra/features/prayer/data/models/prayer_times_model.dart';
import 'package:boshra/features/widgets/data/widget_strings.dart';
import 'package:boshra/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

PrayerTimesModel _samplePrayerTimes() {
  return PrayerTimesModel.fromJson({
    'timings': {
      'Fajr': '04:30',
      'Sunrise': '06:00',
      'Dhuhr': '12:00',
      'Asr': '15:30',
      'Sunset': '18:00',
      'Maghrib': '18:00',
      'Isha': '19:30',
    },
    'date': {
      'readable': '04 Dec 2026',
      'gregorian': {
        'date': '04-12-2026',
        'day': '04',
        'month': {'number': 12, 'en': 'December'},
        'year': '2026',
        'weekday': {'en': 'Friday'},
      },
      'hijri': {
        'date': '24-06-1448',
        'day': '24',
        'month': {'ar': 'جمادى الآخرة', 'en': 'Jumada al-Akhirah'},
        'year': '1448',
        'weekday': {'ar': 'الجمعة', 'en': 'Friday'},
      },
    },
    'meta': {
      'latitude': 30.0444,
      'longitude': 31.2357,
      'timezone': 'Africa/Cairo',
      'method': {'id': 5, 'name': 'Egyptian General Authority of Survey'},
    },
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('1. Home Countdown Timer Lifecycle', () {
    test('updates seconds accurately when > 60s and < 60s, transitions on zero, and cancels on dispose', () {
      var now = DateTime(2026, 12, 4, 11, 58, 30); // 1m 30s before Dhuhr (12:00)
      final ctl = HomeController(autoInit: false);
      ctl.setTestClock(() => now);
      ctl.setPrayerTimesForTest(_samplePrayerTimes());

      expect(ctl.hasActiveTimer, isTrue);
      expect(ctl.nextPrayerName, equals('Dhuhr'));
      expect(ctl.formattedCountdown, equals('00:01:30'));

      // 1 second later (> 60s still): seconds MUST update!
      now = DateTime(2026, 12, 4, 11, 58, 31);
      ctl.tickForTest();
      expect(ctl.formattedCountdown, equals('00:01:29'));

      // < 60s remaining
      now = DateTime(2026, 12, 4, 11, 59, 45);
      ctl.tickForTest();
      expect(ctl.nextPrayerName, equals('Dhuhr'));
      expect(ctl.formattedCountdown, equals('00:00:15'));

      // Crosses Dhuhr (12:00:00) → immediately transitions to Asr (15:30)
      now = DateTime(2026, 12, 4, 12, 0, 0);
      ctl.tickForTest();
      expect(ctl.nextPrayerName, equals('Asr'));
      expect(ctl.formattedCountdown, equals('03:30:00'));

      // After Isha (19:30) → wraps to tomorrow's Fajr (04:30)
      now = DateTime(2026, 12, 4, 20, 0, 0);
      ctl.tickForTest();
      expect(ctl.nextPrayerName, equals('Fajr'));
      expect(ctl.formattedCountdown, equals('08:30:00'));

      // Dispose cancels timer cleanly
      ctl.dispose();
      expect(ctl.hasActiveTimer, isFalse);
    });
  });

  group('2. Onboarding Dark Mode & Location Deferral', () {
    test('isLocationPromptDeferred respects "Later" for 7 days without permanently blocking', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final t0 = DateTime(2026, 12, 4, 12, 0);

      expect(MainLayoutScreen.isLocationPromptDeferred(prefs, now: t0), isFalse);

      await prefs.setInt('location_prompt_deferred_at', t0.millisecondsSinceEpoch);
      expect(MainLayoutScreen.isLocationPromptDeferred(prefs, now: t0.add(const Duration(hours: 1))), isTrue);
      expect(MainLayoutScreen.isLocationPromptDeferred(prefs, now: t0.add(const Duration(days: 6))), isTrue);
      expect(MainLayoutScreen.isLocationPromptDeferred(prefs, now: t0.add(const Duration(days: 8))), isFalse);
    });

    testWidgets('OnboardingScreen uses dark scaffoldBackgroundColor in Dark Mode (no hardcoded light bg)', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.dark,
          home: const OnboardingScreen(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, equals(AppColors.darkBackground));
      expect(scaffold.backgroundColor, isNot(equals(AppColors.lightBackground)));
    });
  });

  group('3. Audio Ownership & Adhan Preview Coordination', () {
    setUp(() {
      GlobalAudioPlayer.owner.value = AudioOwner.none;
    });

    test('suspendForPreview transfers ownership and restoreAfterPreview restores previous owner', () async {
      GlobalAudioPlayer.owner.value = AudioOwner.quran;

      final snap = await GlobalAudioPlayer.suspendForPreview();
      expect(GlobalAudioPlayer.owner.value, equals(AudioOwner.adhanPreview));
      expect(snap.previousOwner, equals(AudioOwner.quran));

      await GlobalAudioPlayer.restoreAfterPreview(snap);
      expect(GlobalAudioPlayer.owner.value, equals(AudioOwner.quran));
    });

    test('restoreAfterPreview does NOT hijack ownership if Radio claimed audio during preview', () async {
      GlobalAudioPlayer.owner.value = AudioOwner.quran;
      final snap = await GlobalAudioPlayer.suspendForPreview();
      expect(GlobalAudioPlayer.owner.value, equals(AudioOwner.adhanPreview));

      // User starts Radio while Adhan preview was active
      GlobalAudioPlayer.owner.value = AudioOwner.radio;

      // Preview finishes/disposes → must NOT overwrite Radio ownership
      await GlobalAudioPlayer.restoreAfterPreview(snap);
      expect(GlobalAudioPlayer.owner.value, equals(AudioOwner.radio));
    });
  });

  group('4. UI/UX: Widgets, Mosque Directions & Language Delay', () {
    test('WidgetStrings includes localized addNext & addGarden in all 8 languages', () {
      for (final code in ['ar', 'en', 'es', 'fr', 'it', 'fa', 'ur', 'hi']) {
        final s = WidgetStrings.of(code);
        expect(s['addNext'], isNotNull, reason: '$code missing addNext');
        expect(s['addGarden'], isNotNull, reason: '$code missing addGarden');
        expect(s['addNext']!.isNotEmpty, isTrue);
        expect(s['addGarden']!.isNotEmpty, isTrue);
      }
    });

    test('buildMosqueDirectionUris targets exact mosque coordinates for Android and iOS', () {
      const mosque = Mosque(
        id: 'm1',
        name: 'Al-Azhar Mosque',
        address: 'Cairo',
        lat: 30.0459,
        lng: 31.2627,
        distanceM: 450,
      );

      final androidUris = buildMosqueDirectionUris(mosque, mosque.name, platform: TargetPlatform.android);
      expect(androidUris.first.toString(), equals('google.navigation:q=30.0459,31.2627&mode=w'));
      expect(androidUris[1].toString(), startsWith('geo:30.0459,31.2627'));
      expect(androidUris.last.toString(), contains('destination=30.0459,31.2627'));

      final iosUris = buildMosqueDirectionUris(mosque, mosque.name, platform: TargetPlatform.iOS);
      expect(iosUris.first.toString(), equals('maps://?daddr=30.0459,31.2627&dirflg=w'));
      expect(iosUris[1].toString(), equals('https://maps.apple.com/?daddr=30.0459,31.2627&dirflg=w'));
      expect(iosUris.last.toString(), contains('destination=30.0459,31.2627'));
    });

    test('LanguageBottomSheet has no artificial Future.delayed(150ms/1500ms)', () {
      final src = File('lib/features/more/presentation/widgets/language_bottom_sheet.dart').readAsStringSync();
      expect(src, isNot(contains('Future.delayed')));
    });
  });

  group('5. Storage Cache Invalidation & Clear All Data', () {
    test('clearAllData cancels notifications, cleans Post, clears SharedPreferences, and invalidates cache', () async {
      SharedPreferences.setMockInitialValues({'user_pref': 'abc', 'moon_notify': true});
      var notifsCancelled = false;
      var postCleaned = false;

      final svc = StorageService();
      await svc.clearAllData(
        cancelNotificationsOverride: () async => notifsCancelled = true,
        cleanupPostOverride: () async => postCleaned = true,
      );

      expect(notifsCancelled, isTrue);
      expect(postCleaned, isTrue);
      expect(StorageService.cachedInfo, isNull);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('user_pref'), isNull);
      expect(prefs.getBool('moon_notify'), isNull);
    });
  });

  group('6. Localization: Hijri Months & Arabic letterSpacing', () {
    test('Hijri months are localized for Persian (fa) and Urdu (ur) without English fallback', () {
      for (final lang in ['ar', 'fa', 'ur']) {
        final ramadan = AppLocaleUtils.hijriMonthName(9, lang);
        expect(ramadan, isNot(equals('Ramadan')));
        expect(ramadan.isNotEmpty, isTrue);
      }
    });

    test('Share cards do not apply positive letterSpacing to connected Arabic brand text', () {
      for (final path in [
        'lib/features/quran/presentation/widgets/ayah_share_widget.dart',
        'lib/features/tasbih/presentation/widgets/tasbih_share_card.dart',
        'lib/features/quran/presentation/screens/reading_stats_screen.dart',
      ]) {
        final src = File(path).readAsStringSync();
        expect(src, isNot(contains('letterSpacing: 1.2')), reason: '$path should not break Arabic ligatures');
      }
    });
  });
}
