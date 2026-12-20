import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:boshra/core/providers/locale_provider.dart';
import 'package:boshra/core/utils/app_locale_utils.dart';
import 'package:boshra/l10n/app_localizations.dart';

void main() {
  const allLocales = ['ar', 'en', 'es', 'fr', 'it', 'fa', 'ur', 'hi', 'id', 'tr', 'bn', 'de'];
  const rtlLocales = {'ar', 'fa', 'ur'};
  final placeholderRegex = RegExp(r'\{([a-zA-Z0-9_]+)\}');

  group('1. ARB Validation (all 12 files)', () {
    test('All 12 ARB files are valid JSON with identical keys, non-empty values, and matching placeholders', () {
      final enFile = File('lib/l10n/app_en.arb');
      expect(enFile.existsSync(), isTrue);
      final enMap = jsonDecode(enFile.readAsStringSync()) as Map<String, dynamic>;
      final enKeys = enMap.keys.where((k) => !k.startsWith('@')).toSet();
      expect(enKeys.length, greaterThanOrEqualTo(580));

      for (final code in allLocales) {
        final file = File('lib/l10n/app_$code.arb');
        expect(file.existsSync(), isTrue, reason: 'Missing app_$code.arb');
        final map = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
        final keys = map.keys.where((k) => !k.startsWith('@')).toSet();

        expect(keys.difference(enKeys), isEmpty, reason: 'Extra keys in app_$code.arb');
        expect(enKeys.difference(keys), isEmpty, reason: 'Missing keys in app_$code.arb');

        for (final k in enKeys) {
          final val = map[k];
          expect(val, isA<String>(), reason: '$k in app_$code.arb is not a String');
          expect((val as String).trim(), isNotEmpty, reason: '$k in app_$code.arb is empty');

          final enPlaceholders = placeholderRegex
              .allMatches(enMap[k] as String)
              .map((m) => m.group(1)!)
              .toSet();
          final locPlaceholders = placeholderRegex
              .allMatches(val)
              .map((m) => m.group(1)!)
              .toSet();
          expect(
            locPlaceholders,
            equals(enPlaceholders),
            reason: 'Placeholder mismatch for key "$k" in app_$code.arb',
          );
        }
      }
    });
  });

  group('2. AppLocalizations 12-Language Coverage', () {
    test('Loads AppLocalizations cleanly for all 12 locales', () async {
      for (final code in allLocales) {
        final l10n = await AppLocalizations.delegate.load(Locale(code));
        expect(l10n.appTitle, isNotEmpty);
        expect(l10n.pressBackAgainToExit, isNotEmpty);
        expect(l10n.discoverTitle, isNotEmpty);
        expect(l10n.smartTasbihTitle, isNotEmpty);
        expect(l10n.zakatCalcTitle, isNotEmpty);
        expect(l10n.privacyHeroTitle, isNotEmpty);
        expect(l10n.termsOfficialDoc, isNotEmpty);
        expect(l10n.azkarSearchHint, isNotEmpty);
        expect(l10n.missedQuestionsCount('3'), contains('3'));
      }
    });
  });

  group('3. RTL/LTR, Hijri Months & Digit Formatting', () {
    test('AppLocaleUtils resolves RTL for ar/fa/ur and LTR for en/es/fr/it/hi', () {
      for (final code in allLocales) {
        final expectedRtl = rtlLocales.contains(code);
        expect(AppLocaleUtils.isRtlCode(code), expectedRtl, reason: 'Failed for $code');
        expect(
          AppLocaleUtils.textDirectionOf(code),
          expectedRtl ? TextDirection.rtl : TextDirection.ltr,
        );
      }
    });

    test('Hijri months are localized across all 8 languages and fa/ur are not English', () {
      for (final code in allLocales) {
        for (var m = 1; m <= 12; m++) {
          final name = AppLocaleUtils.hijriMonthName(m, code);
          expect(name.trim(), isNotEmpty, reason: 'Empty month $m for $code');
        }
      }
      // Verify Persian & Urdu do not fall back to English month names
      expect(AppLocaleUtils.hijriMonthName(7, 'fa'), 'رجب');
      expect(AppLocaleUtils.hijriMonthName(7, 'ur'), 'رجب');
      expect(AppLocaleUtils.hijriMonthName(9, 'hi'), 'रमज़ान');
      expect(AppLocaleUtils.hijriMonthName(9, 'es'), 'Ramadán');
      expect(AppLocaleUtils.hijriMonthName(9, 'id'), 'Ramadan');
      expect(AppLocaleUtils.hijriMonthName(9, 'tr'), 'Ramazan');
      expect(AppLocaleUtils.hijriMonthName(9, 'bn'), 'রমজান');
      expect(AppLocaleUtils.hijriMonthName(9, 'de'), 'Ramadan');
    });

    test('Digit formatting matches script conventions', () {
      expect(AppLocaleUtils.formatDigits(1448, 'ar'), '١٤٤٨');
      expect(AppLocaleUtils.formatDigits(1448, 'fa'), '۱۴۴۸');
      expect(AppLocaleUtils.formatDigits(1448, 'ur'), '۱۴۴۸');
      expect(AppLocaleUtils.formatDigits(1448, 'en'), '1448');
      expect(AppLocaleUtils.formatDigits(1448, 'fr'), '1448');
    });
  });

  group('4. Dynamic Language Switching & Text Scaling Widget Tests', () {
    testWidgets('Cycles live across all 8 locales with immediate Directionality & text updates',
        (tester) async {
      SharedPreferences.setMockInitialValues({'language_code': 'ar'});
      final provider = LocaleProvider();

      await tester.pumpWidget(
        ChangeNotifierProvider<LocaleProvider>.value(
          value: provider,
          child: Consumer<LocaleProvider>(
            builder: (context, lp, _) => MaterialApp(
              locale: lp.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: Builder(
                builder: (ctx) {
                  final l10n = AppLocalizations.of(ctx)!;
                  return Scaffold(
                    appBar: AppBar(title: Text(l10n.discoverTitle)),
                    body: Column(
                      children: [
                        Text(l10n.smartTasbihTitle, key: const Key('tasbih_title')),
                        Text(l10n.zakatCalcTitle, key: const Key('zakat_title')),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      const sequence = ['ar', 'en', 'id', 'tr', 'bn', 'de', 'fr', 'ur', 'fa', 'es', 'hi', 'it'];
      for (final code in sequence) {
        await provider.changeLanguage(code);
        await tester.pumpAndSettle();

        final ctx = tester.element(find.byKey(const Key('tasbih_title')));
        final expectedDir =
            rtlLocales.contains(code) ? TextDirection.rtl : TextDirection.ltr;
        expect(Directionality.of(ctx), expectedDir, reason: 'Wrong direction for $code');

        final expected = await AppLocalizations.delegate.load(Locale(code));
        expect(find.text(expected.smartTasbihTitle), findsOneWidget);
        expect(find.text(expected.zakatCalcTitle), findsOneWidget);
      }
    });

    testWidgets('Localized layout handles text scales 1.0, 1.2, 1.4, 1.6 cleanly in AR and FR',
        (tester) async {
      for (final code in ['ar', 'fr']) {
        for (final scale in [1.0, 1.2, 1.4, 1.6]) {
          await tester.pumpWidget(
            MediaQuery(
              data: MediaQueryData(
                size: const Size(360, 800),
                textScaler: TextScaler.linear(scale),
              ),
              child: MaterialApp(
                locale: Locale(code),
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                home: Builder(
                  builder: (ctx) {
                    final l10n = AppLocalizations.of(ctx)!;
                    return Scaffold(
                      appBar: AppBar(title: Text(l10n.privacyAndPermissions)),
                      body: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          Text(l10n.privacyHeroTitle),
                          Text(l10n.privacyHeroBody),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              Chip(label: Text(l10n.termsPillFree)),
                              Chip(label: Text(l10n.termsPillPrivacy)),
                              Chip(label: Text(l10n.termsPillVoice)),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull,
              reason: 'Overflow/error at locale=$code scale=$scale');
        }
      }
    });
  });
}
