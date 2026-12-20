import 'dart:io';

import 'package:boshra/core/notifications/notification_coordinator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NotificationCoordinator throttle', () {
    final now = DateTime(2026, 12, 10, 12, 0);

    test('forced runs are never skipped', () {
      expect(
        NotificationCoordinator.shouldSkip(force: true, lastCompleteRun: now, now: now),
        isFalse,
      );
    });

    test('no complete run yet -> never skipped (incomplete/failed runs must not start the throttle)', () {
      expect(
        NotificationCoordinator.shouldSkip(force: false, lastCompleteRun: null, now: now),
        isFalse,
      );
    });

    test('recent complete run is throttled, old one is not', () {
      expect(
        NotificationCoordinator.shouldSkip(
            force: false, lastCompleteRun: now.subtract(const Duration(minutes: 2)), now: now),
        isTrue,
      );
      expect(
        NotificationCoordinator.shouldSkip(
            force: false, lastCompleteRun: now.subtract(const Duration(minutes: 6)), now: now),
        isFalse,
      );
    });
  });

  group('Update-survival wiring (source checks)', () {
    test('main.dart triggers a forced schedule on every process start', () {
      final src = File('lib/main.dart').readAsStringSync();
      expect(src, contains('NotificationCoordinator.instance.onAppStart()'));
    });

    test('only a COMPLETE plan starts the throttle window', () {
      final src = File('lib/core/notifications/notification_coordinator.dart').readAsStringSync();
      expect(src, contains('if (prayer.complete) _lastRun = DateTime.now();'));
    });

    test('MainActivity re-arms native alarms at every process start', () {
      final src = File('android/app/src/main/kotlin/com/example/boshra/MainActivity.kt').readAsStringSync();
      expect(src, contains('AdhanReceiver.rearmAll(applicationContext)'));
    });

    test('AdhanReceiver still re-arms after package replace / boot / time change', () {
      final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
      for (final a in ['MY_PACKAGE_REPLACED', 'BOOT_COMPLETED', 'TIME_SET', 'TIMEZONE_CHANGED']) {
        expect(manifest, contains('android.intent.action.$a'));
      }
    });
  });
}
