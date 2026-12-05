import 'dart:async';

import 'package:flutter_compass/flutter_compass.dart';

import '../../../../core/utils/app_logger.dart';

class CompassService {
  final Stream<CompassEvent>? _customEvents;
  StreamSubscription<CompassEvent>? _subscription;
  final _headingController = StreamController<double>.broadcast();
  final _accuracyController = StreamController<double?>.broadcast();
  bool _disposed = false;

  CompassService({Stream<CompassEvent>? eventsStream})
      : _customEvents = eventsStream;

  Stream<double> get headingStream => _headingController.stream;
  Stream<double?> get accuracyStream => _accuracyController.stream;

  bool get isListening => _subscription != null;

  /// Starts listening to magnetometer/compass events.
  /// Returns `false` immediately if the device does not provide a compass stream.
  bool start() {
    if (_disposed) return false;
    stop(); // Prevent duplicate subscriptions on retry/resume

    final stream = _customEvents ?? FlutterCompass.events;
    if (stream == null) {
      appLog('🕋 [CompassService] No magnetometer/compass stream available on this device.');
      return false;
    }

    appLog('🕋 [CompassService] Starting compass listener...');
    _subscription = stream.listen(
      (event) {
        if (_disposed) return;
        final heading = event.heading;
        if (heading != null && heading.isFinite) {
          if (!_headingController.isClosed) {
            _headingController.add(heading);
          }
        }
        if (!_accuracyController.isClosed) {
          _accuracyController.add(event.accuracy);
        }
      },
      onError: (e) {
        appLog('🕋 [CompassService] ERROR: $e');
      },
    );
    return true;
  }

  void stop() {
    _subscription?.cancel();
    _subscription = null;
  }

  void dispose() {
    _disposed = true;
    stop();
    if (!_headingController.isClosed) _headingController.close();
    if (!_accuracyController.isClosed) _accuracyController.close();
  }
}
