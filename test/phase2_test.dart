import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:boshra/core/services/audio_service.dart';
import 'package:boshra/core/services/local_prayer_calculator.dart';
import 'package:boshra/features/azkar/data/azkar_progress_store.dart';
import 'package:boshra/features/prayer/presentation/screens/prayer_settings_screen.dart';
import 'package:boshra/features/sahaba_quiz/data/sahaba_questions.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('1. Azkar Daily Persistence & Reset', () {
    test('Saves, restores, resets single category, and auto-resets on new day', () async {
      final day1 = DateTime(2026, 12, 4, 9, 0);
      final day2 = DateTime(2026, 12, 5, 9, 0);

      await AzkarProgressStore.instance.saveCategory('Morning', {0: 3, 1: 1}, now: day1);
      await AzkarProgressStore.instance.saveCategory('Evening', {0: 2}, now: day1);

      final loadedMorning = await AzkarProgressStore.instance.loadCategory('Morning', now: day1);
      expect(loadedMorning, {0: 3, 1: 1});

      final loadedEvening = await AzkarProgressStore.instance.loadCategory('Evening', now: day1);
      expect(loadedEvening, {0: 2});

      // Reset Morning only -> Evening stays intact
      await AzkarProgressStore.instance.resetCategory('Morning', now: day1);
      expect(await AzkarProgressStore.instance.loadCategory('Morning', now: day1), isEmpty);
      expect(await AzkarProgressStore.instance.loadCategory('Evening', now: day1), {0: 2});

      // Next calendar day -> automatic daily reset
      expect(await AzkarProgressStore.instance.loadCategory('Evening', now: day2), isEmpty);
    });
  });

  group('2. Unified Audio Ownership Manager', () {
    test('Tracks exclusive ownership cleanly across Quran, Radio, and Adhan Preview', () async {
      GlobalAudioPlayer.owner.value = AudioOwner.none;

      await GlobalAudioPlayer.claim(AudioOwner.quran, stopPrevious: false);
      expect(GlobalAudioPlayer.isOwnedBy(AudioOwner.quran), isTrue);
      expect(GlobalAudioPlayer.isOwnedBy(AudioOwner.radio), isFalse);

      await GlobalAudioPlayer.claim(AudioOwner.radio, stopPrevious: false);
      expect(GlobalAudioPlayer.isOwnedBy(AudioOwner.radio), isTrue);
      expect(GlobalAudioPlayer.isOwnedBy(AudioOwner.quran), isFalse);

      await GlobalAudioPlayer.claim(AudioOwner.adhanPreview, stopPrevious: false);
      expect(GlobalAudioPlayer.isOwnedBy(AudioOwner.adhanPreview), isTrue);
      expect(GlobalAudioPlayer.isOwnedBy(AudioOwner.radio), isFalse);

      // Releasing non-owner does NOT clear current owner
      await GlobalAudioPlayer.release(AudioOwner.radio);
      expect(GlobalAudioPlayer.isOwnedBy(AudioOwner.adhanPreview), isTrue);

      // Releasing actual owner resets to none
      await GlobalAudioPlayer.release(AudioOwner.adhanPreview);
      expect(GlobalAudioPlayer.owner.value, AudioOwner.none);
    });
  });

  group('3. LocalPrayerCalculator (All 21 Methods, High Latitude & Time Zones)', () {
    final hhmm = RegExp(r'^\d{2}:\d{2}$');

    test('Supports all 21 AlAdhan calculation methods from kCalcMethods', () {
      expect(kCalcMethods.length, 21);
      for (final methodId in kCalcMethods.keys) {
        expect(
          LocalPrayerCalculator.isMethodSupported(methodId),
          isTrue,
          reason: 'Method $methodId (${kCalcMethods[methodId]}) is not supported offline',
        );
        final res = LocalPrayerCalculator.compute(
          date: DateTime(2026, 3, 21),
          lat: 30.0444,
          lng: 31.2357,
          method: methodId,
          tzOffsetHours: 2.0,
        );
        expect(res.timings.fajr, matches(hhmm), reason: 'Invalid Fajr for method $methodId');
        expect(res.timings.dhuhr, matches(hhmm));
        expect(res.timings.asr, matches(hhmm));
        expect(res.timings.maghrib, matches(hhmm));
        expect(res.timings.isha, matches(hhmm), reason: 'Invalid Isha for method $methodId');
      }
    });

    test('Computes valid High-Latitude summer Fajr & Isha (Stockholm 59.33°N, June 21)', () {
      for (final rule in [
        HighLatitudeRule.angleBased,
        HighLatitudeRule.oneSeventh,
        HighLatitudeRule.middleOfNight,
      ]) {
        final res = LocalPrayerCalculator.compute(
          date: DateTime(2026, 6, 21),
          lat: 59.3293,
          lng: 18.0686,
          method: 3,
          tzOffsetHours: 2.0,
          highLatitudeRule: rule,
        );
        expect(res.timings.fajr, matches(hhmm), reason: 'Fajr failed for $rule');
        expect(res.timings.isha, matches(hhmm), reason: 'Isha failed for $rule');
        expect(res.timings.fajr, isNot('--:--'));
        expect(res.timings.isha, isNot('--:--'));
      }
    });

    test('Supports UTC+5:45 (Kathmandu), UTC+5:30 (New Delhi), DST (London), and negative TZ (New York)', () {
      final kathmandu = LocalPrayerCalculator.compute(
        date: DateTime(2026, 6, 15),
        lat: 27.7172,
        lng: 85.3240,
        method: 1,
        tzOffsetHours: 5.75,
        timezoneName: 'Asia/Kathmandu',
      );
      expect(kathmandu.timings.dhuhr, matches(hhmm));
      expect(kathmandu.meta.timezone, 'Asia/Kathmandu');

      final ny = LocalPrayerCalculator.compute(
        date: DateTime(2026, 7, 15),
        lat: 40.7128,
        lng: -74.0060,
        method: 2,
        tzOffsetHours: -4.0,
        timezoneName: 'America/New_York',
      );
      expect(ny.timings.fajr, matches(hhmm));
      expect(ny.timings.isha, matches(hhmm));

      final londonBst = LocalPrayerCalculator.compute(
        date: DateTime(2026, 7, 15),
        lat: 51.5074,
        lng: -0.1278,
        method: 3,
        tzOffsetHours: 1.0,
        timezoneName: 'Europe/London',
      );
      expect(londonBst.timings.fajr, matches(hhmm));
      expect(londonBst.timings.isha, matches(hhmm));
    });

    test('Rejects invalid coordinates', () {
      expect(
        () => LocalPrayerCalculator.compute(
          date: DateTime(2026, 1, 1),
          lat: double.nan,
          lng: 31,
          method: 5,
        ),
        throwsArgumentError,
      );
      expect(
        () => LocalPrayerCalculator.compute(
          date: DateTime(2026, 1, 1),
          lat: 95,
          lng: 31,
          method: 5,
        ),
        throwsArgumentError,
      );
    });
  });

  group('4. Sahaba Quiz Level Thresholds', () {
    test('Matches all exact thresholds (0, 50, 150, 300, 600, 1000, 1600, 2400)', () {
      const thresholds = [0, 50, 150, 300, 600, 1000, 1600, 2400];
      for (var i = 1; i < thresholds.length; i++) {
        final prev = SahabaQuestions.levelFor(thresholds[i] - 1);
        final next = SahabaQuestions.levelFor(thresholds[i]);
        expect(next.minPoints, greaterThan(prev.minPoints),
            reason: 'Expected level-up at ${thresholds[i]}');
      }
      // 499 -> 500 is NOT a real threshold (was broken by old /500 check)
      expect(
        SahabaQuestions.levelFor(500).minPoints,
        equals(SahabaQuestions.levelFor(499).minPoints),
      );
    });
  });
}
