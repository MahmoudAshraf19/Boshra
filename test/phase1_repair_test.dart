import 'dart:io';
import 'dart:math' as math;

import 'package:boshra/core/config/maps_config.dart';
import 'package:boshra/core/data/known_cities.dart';
import 'package:boshra/core/services/location_service.dart';
import 'package:boshra/core/theme/app_colors.dart';
import 'package:boshra/core/theme/app_theme.dart';
import 'package:boshra/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

double _relativeLuminance(Color c) {
  double lin(double channel) {
    return channel <= 0.03928
        ? channel / 12.92
        : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();
  }

  return 0.2126 * lin(c.r) + 0.7152 * lin(c.g) + 0.0722 * lin(c.b);
}

double _contrastRatio(Color fg, Color bg) {
  final l1 = _relativeLuminance(fg);
  final l2 = _relativeLuminance(bg);
  final lighter = math.max(l1, l2);
  final darker = math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  group('1. Google Maps Security Tests', () {
    test('MapsConfig is configured and supports dart-define override', () {
      expect(MapsConfig.androidPackage, equals('com.app.boshra'));
      expect(MapsConfig.enabled, isTrue);
    });

    test('Gradle reads MAPS_API_KEY from local.properties / env instead of hardcoding it', () {
      const oldKey = 'AIzaSyCGQw2-PW8mSiS-3lBxoS9nyWlR3jgIMlg';
      final gradleSrc = File('android/app/build.gradle.kts').readAsStringSync();

      expect(gradleSrc, isNot(contains(oldKey)));
      expect(gradleSrc, contains('localProperties.getProperty("MAPS_API_KEY")'));
      expect(gradleSrc, contains('System.getenv("MAPS_API_KEY")'));
    });

    test('MapsConfig.sanitizeError redacts API keys from exception messages', () {
      const fakeUrl =
          'DioException: https://maps.googleapis.com/maps/api/geocode/json?latlng=30,31&key=AIzaSyTEST1234567890ABCDEFGHIJKLMN';
      final sanitized = MapsConfig.sanitizeError(fakeUrl);

      expect(sanitized, isNot(contains('AIzaSyTEST')));
      expect(sanitized, contains('[REDACTED'));
    });

    test('.gitignore excludes local secret configuration files', () {
      final gitignore = File('.gitignore').readAsStringSync();
      expect(gitignore, contains('android/local.properties'));
      expect(gitignore, contains('android/key.properties'));
      expect(gitignore, contains('ios/Flutter/Secrets.xcconfig'));
      expect(gitignore, contains('.env'));
    });
  });

  group('2. Privacy & Location Flow Regression Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('Manual city selection returns LocationSource.manual without GPS or IP lookup', () async {
      final loc = LocationService();
      await loc.setManualCity(KnownCities.cairo, arabic: true);

      final resolved = await loc.resolve(allowGps: true, requestPermission: false);
      expect(resolved.source, equals(LocationSource.manual));
      expect(resolved.lat, closeTo(KnownCities.cairo.lat, 0.001));
      expect(resolved.lng, closeTo(KnownCities.cairo.lng, 0.001));
      expect(resolved.isReal, isTrue);
    });

    test('When GPS is disabled/disallowed and no cache exists, resolve falls back to defaultCity without GPS', () async {
      final loc = LocationService();
      final resolved = await loc.resolve(allowGps: false, requestPermission: false);
      expect(resolved.source, equals(LocationSource.defaultCity));
      expect(resolved.isReal, isFalse);
    });

    test('In-app PrivacyScreen discloses actual external services and removes false absolute claims', () {
      final src = File('lib/features/more/presentation/screens/privacy_screen.dart').readAsStringSync();

      // Must NOT contain the old inaccurate absolute claims
      expect(src, isNot(contains('Your coordinates are never sent to any server.')));
      expect(src, isNot(contains('لا يتم إرسال إحداثياتك لأي خادم إطلاقاً.')));

      // Must disclose actual external services
      for (final service in ['AlAdhan', 'Open-Meteo', 'Google Maps', 'OpenStreetMap', 'ipwho.is', 'ipapi.co', 'Firebase']) {
        expect(src, contains(service), reason: 'privacy_screen.dart should disclose $service');
      }
    });

    test('Hosted privacy.html matches actual data flow and removes false claims in EN & AR', () {
      final html = File('hosting/privacy.html').readAsStringSync();

      expect(html, isNot(contains('Your coordinates are never sent to our servers or used for tracking.')));
      expect(html, isNot(contains('لا يتم إرسال إحداثياتك لأي خادم إطلاقًا.')));

      for (final service in [
        'AlAdhan',
        'Open-Meteo',
        'Google Maps',
        'OpenStreetMap',
        'ipwho.is',
        'ipapi.co',
        'Firebase',
      ]) {
        expect(html, contains(service), reason: 'hosting/privacy.html should disclose $service');
      }
    });
  });

  group('3. Home Screen Dark Mode Contrast & Accessibility Tests', () {
    test('Dark Mode HomeHeaderTheme meets WCAG AA contrast (>= 4.5:1) against dark background', () {
      final dark = HomeHeaderTheme.dark;
      const darkBg = AppColors.darkBackground; // #12180F

      expect(_contrastRatio(dark.mainText, darkBg), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(dark.secondaryText, darkBg), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(dark.accent, darkBg), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(dark.collapsedTitle, darkBg), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(dark.collapsedSubtitle, darkBg), greaterThanOrEqualTo(4.5));

      // Ensure no dark/black text colors are used on dark header
      expect(dark.mainText, isNot(equals(Colors.black87)));
      expect(dark.secondaryText, isNot(equals(Colors.black54)));
    });

    test('Light Mode HomeHeaderTheme preserves original light palette and meets contrast', () {
      final light = HomeHeaderTheme.light;
      expect(light.mainText, equals(Colors.white));
      expect(light.accent, equals(AppColors.lightGoldenAccent));
      expect(light.collapsedTitle, equals(AppColors.lightPrimaryDark));
      expect(_contrastRatio(light.collapsedTitle, AppColors.lightBackground), greaterThanOrEqualTo(4.5));
    });

    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      for (final locale in [const Locale('ar'), const Locale('en')]) {
        for (final scale in [1.0, 1.3, 1.5]) {
          testWidgets(
            'Header tokens & layout render cleanly without overflow ($mode, ${locale.languageCode}, scale=$scale)',
            (tester) async {
              tester.view.physicalSize = const Size(390, 844);
              tester.view.devicePixelRatio = 1.0;
              addTearDown(tester.view.resetPhysicalSize);

              await tester.pumpWidget(
                MediaQuery(
                  data: MediaQueryData(textScaler: TextScaler.linear(scale)),
                  child: MaterialApp(
                    locale: locale,
                    supportedLocales: AppLocalizations.supportedLocales,
                    localizationsDelegates: AppLocalizations.localizationsDelegates,
                    theme: AppTheme.lightTheme,
                    darkTheme: AppTheme.darkTheme,
                    themeMode: mode,
                    home: Builder(
                      builder: (context) {
                        final l10n = AppLocalizations.of(context)!;
                        final header = HomeHeaderTheme.of(context);
                        return Scaffold(
                          body: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: header.scrimColors,
                              ),
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.volunteer_activism, color: header.accent, size: 20),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        l10n.greeting,
                                        key: const Key('greeting_text'),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: header.mainText),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Column(
                                    children: [
                                      Text(
                                        l10n.maghrib,
                                        style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: header.mainText),
                                      ),
                                      Text(
                                        '01:23:45',
                                        style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: header.accent),
                                      ),
                                      Text(
                                        l10n.untilNextPrayer(l10n.maghrib),
                                        style: TextStyle(fontSize: 14, color: header.secondaryText),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );

              await tester.pumpAndSettle();
              expect(tester.takeException(), isNull);

              final greetingText = tester.widget<Text>(find.byKey(const Key('greeting_text')));
              if (mode == ThemeMode.dark) {
                expect(greetingText.style?.color, equals(AppColors.darkMainText));
              } else {
                expect(greetingText.style?.color, equals(Colors.white));
              }
            },
          );
        }
      }
    }
  });
}
