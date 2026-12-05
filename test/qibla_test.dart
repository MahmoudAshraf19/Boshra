import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:boshra/features/qibla/data/services/compass_service.dart';
import 'package:boshra/features/qibla/data/services/location_service.dart';
import 'package:boshra/features/qibla/domain/heading_processor.dart';
import 'package:boshra/features/qibla/domain/services/qibla_calculator.dart';
import 'package:boshra/features/qibla/presentation/controllers/qibla_controller.dart';
import 'package:boshra/features/qibla/presentation/screens/qibla_screen.dart';
import 'package:boshra/l10n/app_localizations.dart';

Position _pos(double lat, double lon) => Position(
      latitude: lat,
      longitude: lon,
      timestamp: DateTime.now(),
      accuracy: 10.0,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );

class _FakeLocationService extends LocationService {
  final QiblaLocationResult result;
  _FakeLocationService(this.result);

  @override
  Future<QiblaLocationResult> resolveLocation({
    double desiredAccuracy = 100.0,
    Duration timeout = const Duration(seconds: 12),
  }) async =>
      result;
}

class _NullCompassService extends CompassService {
  @override
  bool start() => false;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('1. QiblaCalculator Geographic Accuracy Tests', () {
    final calc = QiblaCalculator();

    test('Computes accurate Great-Circle bearings worldwide', () {
      // Cairo (30.0444, 31.2357) -> ~136.1°
      expect(calc.calculateBearing(latitude: 30.0444, longitude: 31.2357), closeTo(136.1, 1.0));
      // Makkah (Kaaba) -> 0.0°
      expect(calc.calculateBearing(latitude: 21.422487, longitude: 39.826206), 0.0);
      // Madinah (24.4672, 39.6111) -> ~176.4°
      expect(calc.calculateBearing(latitude: 24.4672, longitude: 39.6111), closeTo(176.4, 1.0));
      // London (51.5074, -0.1278) -> ~119.0°
      expect(calc.calculateBearing(latitude: 51.5074, longitude: -0.1278), closeTo(119.0, 1.0));
      // New York (40.7128, -74.0060) -> ~58.5°
      expect(calc.calculateBearing(latitude: 40.7128, longitude: -74.0060), closeTo(58.5, 1.0));
      // Tokyo (35.6762, 139.6503) -> ~293.0°
      expect(calc.calculateBearing(latitude: 35.6762, longitude: 139.6503), closeTo(293.0, 1.0));
      // Sydney (-33.8688, 151.2093) -> ~277.5° (Southern Hemisphere)
      expect(calc.calculateBearing(latitude: -33.8688, longitude: 151.2093), closeTo(277.5, 1.0));
      // Equator (0.0, 0.0) -> exact Great-Circle bearing ~58.5°
      expect(calc.calculateBearing(latitude: 0.0, longitude: 0.0), closeTo(58.5, 1.0));
    });

    test('Rejects invalid coordinates (NaN, Infinity, out-of-range)', () {
      expect(() => calc.calculateBearing(latitude: double.nan, longitude: 31), throwsArgumentError);
      expect(() => calc.calculateBearing(latitude: 30, longitude: double.infinity), throwsArgumentError);
      expect(() => calc.calculateBearing(latitude: 95, longitude: 31), throwsArgumentError);
      expect(() => calc.calculateBearing(latitude: 30, longitude: -185), throwsArgumentError);
    });

    test('Formats N/S and E/W hemispheres properly', () {
      expect(QiblaCalculator.formatCoordinates(30.0444, 31.2357), '30.0444° N · 31.2357° E');
      expect(QiblaCalculator.formatCoordinates(-33.8688, -74.0060), '33.8688° S · 74.0060° W');
    });
  });

  group('2. HeadingProcessor Circular Smoothing Tests', () {
    test('Smooths across 359° <-> 0° without 180° jump', () {
      final hp = HeadingProcessor(alpha: 0.5, deadZone: 0.5);
      expect(hp.smoothHeading(358.0), 358.0);
      final next = hp.smoothHeading(2.0); // shortest delta is +4°, midpoint 0°
      expect(next, closeTo(0.0, 0.1));
    });

    test('Guards against NaN and Infinity headings', () {
      final hp = HeadingProcessor();
      expect(hp.smoothHeading(90.0), 90.0);
      expect(hp.smoothHeading(double.nan), 90.0);
      expect(hp.smoothHeading(double.infinity), 90.0);
    });
  });

  group('3. QiblaController Sensors, Calibration, Geocoding & Lifecycle Tests', () {
    test('Immediately enters unsupported state when magnetometer is unavailable', () async {
      final controller = QiblaController(
        locationService: _FakeLocationService(
          QiblaLocationResult(outcome: QiblaLocationOutcome.granted, position: _pos(30.0444, 31.2357)),
        ),
        compassService: _NullCompassService(),
        geocoder: (_, __) async => 'Cairo, Egypt',
      );

      await controller.init();
      expect(controller.currentState.status, QiblaStatus.unsupported);
      expect(controller.currentState.qiblaBearing, closeTo(136.1, 1.0));
      controller.dispose();
    });

    test('Watchdog transitions silent sensor stream to unsupported (no infinite loading)', () async {
      final silentStream = StreamController<CompassEvent>.broadcast();
      final controller = QiblaController(
        locationService: _FakeLocationService(
          QiblaLocationResult(outcome: QiblaLocationOutcome.granted, position: _pos(30.0444, 31.2357)),
        ),
        compassService: CompassService(eventsStream: silentStream.stream),
        sensorWatchdogTimeout: const Duration(milliseconds: 80),
        geocoder: (_, __) async => 'Cairo, Egypt',
      );

      await controller.init();
      expect(controller.currentState.status, QiblaStatus.locationReady);

      await Future.delayed(const Duration(milliseconds: 140));
      expect(controller.currentState.status, QiblaStatus.unsupported);

      controller.dispose();
      await silentStream.close();
    });

    test('Platform-aware calibration works accurately for Android and iOS', () {
      final androidCtrl = QiblaController(platformOverride: TargetPlatform.android);
      expect(androidCtrl.needsCalibration(0), isTrue); // UNRELIABLE
      expect(androidCtrl.needsCalibration(1), isTrue); // LOW
      expect(androidCtrl.needsCalibration(2), isFalse); // MEDIUM
      expect(androidCtrl.needsCalibration(3), isFalse); // HIGH
      androidCtrl.dispose();

      final iosCtrl = QiblaController(platformOverride: TargetPlatform.iOS);
      expect(iosCtrl.needsCalibration(-1), isTrue);
      expect(iosCtrl.needsCalibration(30), isTrue);
      expect(iosCtrl.needsCalibration(12), isFalse);
      iosCtrl.dispose();
    });

    test('Geocoding runs ONCE and never loops on repeated compass ticks', () async {
      var geocodeCalls = 0;
      final events = StreamController<CompassEvent>.broadcast();
      final compass = CompassService(eventsStream: events.stream);
      final controller = QiblaController(
        locationService: _FakeLocationService(
          QiblaLocationResult(outcome: QiblaLocationOutcome.granted, position: _pos(30.0444, 31.2357)),
        ),
        compassService: compass,
        geocoder: (_, __) async {
          geocodeCalls++;
          return null; // Simulate offline geocoding failure
        },
      );

      await controller.init();
      // Pause & resume lifecycle check
      expect(compass.isListening, isTrue);
      controller.pauseSensors();
      expect(compass.isListening, isFalse);
      controller.resumeSensors();
      expect(compass.isListening, isTrue);

      await Future.delayed(const Duration(milliseconds: 30));
      expect(geocodeCalls, 1);

      controller.dispose();
      expect(compass.isListening, isFalse);
      await events.close();
    });

    test('Handles permissionDenied and locationDisabled cleanly', () async {
      final denied = QiblaController(
        locationService: _FakeLocationService(
          const QiblaLocationResult(outcome: QiblaLocationOutcome.permissionDenied),
        ),
      );
      await denied.init();
      expect(denied.currentState.status, QiblaStatus.permissionDenied);
      expect(denied.currentState.isLocationError, isTrue);
      denied.dispose();

      final disabled = QiblaController(
        locationService: _FakeLocationService(
          const QiblaLocationResult(outcome: QiblaLocationOutcome.serviceDisabled),
        ),
      );
      await disabled.init();
      expect(disabled.currentState.status, QiblaStatus.locationDisabled);
      disabled.dispose();
    });
  });

  group('4. QiblaScreen Widget Tests (Light & Dark, Unsupported Bearing)', () {
    testWidgets('Displays digital bearing in unsupported state without overflow in Light & Dark mode',
        (tester) async {
      for (final mode in [ThemeMode.light, ThemeMode.dark]) {
        final controller = QiblaController(
          locationService: _FakeLocationService(
            QiblaLocationResult(
              outcome: QiblaLocationOutcome.granted,
              position: _pos(30.0444, 31.2357),
              fromCache: true,
              cachedCityName: 'Cairo, Egypt',
            ),
          ),
          compassService: _NullCompassService(),
          geocoder: (_, __) async => 'Cairo, Egypt',
        );
        await controller.init();

        await tester.pumpWidget(
          MaterialApp(
            themeMode: mode,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            locale: const Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: QiblaScreen(controller: controller),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('مستشعر البوصلة غير متوفر'), findsOneWidget);
        expect(find.text('١٣٦°'), findsOneWidget);
        expect(find.text('30.0444° N · 31.2357° E'), findsOneWidget);
        expect(tester.takeException(), isNull);

        controller.dispose();
      }
    });
  });
}
