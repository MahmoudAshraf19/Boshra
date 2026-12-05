import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:vibration/vibration.dart';

import '../../../../core/utils/app_logger.dart';
import '../../data/services/compass_service.dart';
import '../../data/services/location_service.dart';
import '../../domain/heading_processor.dart';
import '../../domain/services/qibla_calculator.dart';

enum QiblaStatus {
  init,
  requestLocation,
  locationReady,
  unsupported,
  calibration,
  active,
  qiblaLocked,
  permissionDenied,
  locationDisabled,
  locationUnavailable,
  error,
}

class QiblaState {
  final QiblaStatus status;
  final Position? location;
  final double? qiblaBearing;
  final double? deviceHeading;
  final double? relativeBearing;
  final double? accuracy;
  final String? locationName;
  final bool isCachedLocation;
  final String? error;

  const QiblaState({
    this.status = QiblaStatus.init,
    this.location,
    this.qiblaBearing,
    this.deviceHeading,
    this.relativeBearing,
    this.accuracy,
    this.locationName,
    this.isCachedLocation = false,
    this.error,
  });

  bool get isLocked => status == QiblaStatus.qiblaLocked;

  bool get isLocationError =>
      status == QiblaStatus.permissionDenied ||
      status == QiblaStatus.locationDisabled ||
      status == QiblaStatus.locationUnavailable ||
      status == QiblaStatus.error;

  QiblaState copyWith({
    QiblaStatus? status,
    Position? location,
    double? qiblaBearing,
    double? deviceHeading,
    double? relativeBearing,
    double? accuracy,
    String? locationName,
    bool? isCachedLocation,
    String? error,
    bool clearError = false,
  }) {
    return QiblaState(
      status: status ?? this.status,
      location: location ?? this.location,
      qiblaBearing: qiblaBearing ?? this.qiblaBearing,
      deviceHeading: deviceHeading ?? this.deviceHeading,
      relativeBearing: relativeBearing ?? this.relativeBearing,
      accuracy: accuracy ?? this.accuracy,
      locationName: locationName ?? this.locationName,
      isCachedLocation: isCachedLocation ?? this.isCachedLocation,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class QiblaController {
  final LocationService _locationService;
  final CompassService _compassService;
  final QiblaCalculator _qiblaCalculator;
  final HeadingProcessor _headingProcessor;
  final Duration _sensorWatchdogTimeout;
  final TargetPlatform? _platformOverride;
  final Future<String?> Function(double lat, double lon)? _geocoder;

  StreamSubscription<double>? _headingSub;
  StreamSubscription<double?>? _accuracySub;
  Timer? _sensorWatchdog;

  QiblaState _state = const QiblaState();
  QiblaState get currentState => _state;

  final _stateController = StreamController<QiblaState>.broadcast();
  Stream<QiblaState> get stateStream => _stateController.stream;

  bool _disposed = false;
  bool _isInitializing = false;
  bool _receivedFirstHeading = false;
  bool _hasTriggeredAlignment = false;
  bool _geocodingInFlight = false;
  double? _lastGeocodedLat;
  double? _lastGeocodedLon;

  static const double _enterThreshold = 3.0;
  static const double _exitThreshold = 6.0;

  QiblaController({
    LocationService? locationService,
    CompassService? compassService,
    QiblaCalculator? qiblaCalculator,
    HeadingProcessor? headingProcessor,
    Duration sensorWatchdogTimeout = const Duration(seconds: 4),
    TargetPlatform? platformOverride,
    Future<String?> Function(double lat, double lon)? geocoder,
  })  : _locationService = locationService ?? LocationService(),
        _compassService = compassService ?? CompassService(),
        _qiblaCalculator = qiblaCalculator ?? QiblaCalculator(),
        _headingProcessor = headingProcessor ?? HeadingProcessor(),
        _sensorWatchdogTimeout = sensorWatchdogTimeout,
        _platformOverride = platformOverride,
        _geocoder = geocoder;

  /// Platform-aware accuracy check:
  /// - Android `flutter_compass` reports `SensorManager` accuracy `0..3` (0=UNRELIABLE, 1=LOW -> calibrate).
  /// - iOS `flutter_compass` reports headingAccuracy in degrees (`< 0` or `> 25°` -> calibrate).
  bool needsCalibration(double? accuracy) {
    if (accuracy == null || !accuracy.isFinite) return false;
    final platform = _platformOverride ?? defaultTargetPlatform;
    if (platform == TargetPlatform.android) {
      return accuracy <= 1.0;
    }
    if (platform == TargetPlatform.iOS) {
      return accuracy < 0 || accuracy > 25.0;
    }
    return accuracy < 0 || accuracy > 30.0;
  }

  Future<void> init() async {
    if (_disposed || _isInitializing) return;
    _isInitializing = true;

    try {
      _stopCompassSubscriptions();
      _updateState(_state.copyWith(
        status: QiblaStatus.requestLocation,
        clearError: true,
      ));

      final result = await _locationService.resolveLocation();
      if (_disposed) return;

      if (!result.hasPosition) {
        final mappedStatus = switch (result.outcome) {
          QiblaLocationOutcome.serviceDisabled => QiblaStatus.locationDisabled,
          QiblaLocationOutcome.permissionDenied ||
          QiblaLocationOutcome.permissionDeniedForever =>
            QiblaStatus.permissionDenied,
          QiblaLocationOutcome.timeout ||
          QiblaLocationOutcome.unavailable =>
            QiblaStatus.locationUnavailable,
          QiblaLocationOutcome.granted => QiblaStatus.locationUnavailable,
        };
        _updateState(_state.copyWith(
          status: mappedStatus,
          error: 'Location access denied or unavailable.',
        ));
        return;
      }

      final pos = result.position!;
      final bearing = _qiblaCalculator.calculateBearing(
        latitude: pos.latitude,
        longitude: pos.longitude,
      );

      _updateState(_state.copyWith(
        status: QiblaStatus.locationReady,
        location: pos,
        qiblaBearing: bearing,
        locationName: result.cachedCityName ?? _state.locationName,
        isCachedLocation: result.fromCache,
        clearError: true,
      ));

      // Decoupled, one-shot geocoding (never blocks or loops on compass ticks)
      unawaited(_resolveCityNameOnce(pos.latitude, pos.longitude));

      _startCompass();
    } catch (e) {
      appLog('🕋 [QiblaController] init error: $e');
      if (!_disposed) {
        _updateState(_state.copyWith(
          status: QiblaStatus.error,
          error: 'Unable to initialize Qibla.',
        ));
      }
    } finally {
      _isInitializing = false;
    }
  }

  void _startCompass() {
    if (_disposed) return;
    _stopCompassSubscriptions();
    _headingProcessor.reset();
    _receivedFirstHeading = false;

    final started = _compassService.start();
    if (!started) {
      _updateState(_state.copyWith(status: QiblaStatus.unsupported));
      return;
    }

    // Watchdog: if no valid heading arrives within timeout, device has no usable magnetometer
    _sensorWatchdog = Timer(_sensorWatchdogTimeout, () {
      if (_disposed || _receivedFirstHeading) return;
      if (_state.status == QiblaStatus.locationReady) {
        appLog('🕋 [QiblaController] Compass watchdog expired -> unsupported');
        _stopCompassSubscriptions();
        _updateState(_state.copyWith(status: QiblaStatus.unsupported));
      }
    });

    _accuracySub = _compassService.accuracyStream.listen((accuracy) {
      if (_disposed) return;
      final lowAcc = needsCalibration(accuracy);
      if (lowAcc) {
        if (_state.status != QiblaStatus.calibration &&
            _state.status != QiblaStatus.unsupported) {
          _updateState(_state.copyWith(
            status: QiblaStatus.calibration,
            accuracy: accuracy,
          ));
        }
      } else if (_state.status == QiblaStatus.calibration) {
        _updateState(_state.copyWith(
          status: QiblaStatus.active,
          accuracy: accuracy,
        ));
      } else {
        _updateState(_state.copyWith(accuracy: accuracy));
      }
    });

    _headingSub = _compassService.headingStream.listen((rawHeading) {
      if (_disposed || _state.qiblaBearing == null) return;
      if (!rawHeading.isFinite) return;

      if (!_receivedFirstHeading) {
        _receivedFirstHeading = true;
        _sensorWatchdog?.cancel();
        _sensorWatchdog = null;
      }

      if (_state.status == QiblaStatus.calibration) return;

      final smoothedHeading = _headingProcessor.smoothHeading(rawHeading);
      final relativeBearing = _headingProcessor.calculateRelativeBearing(
        _state.qiblaBearing!,
        smoothedHeading,
      );

      double diff = relativeBearing.abs();
      if (diff > 180.0) diff = 360.0 - diff;

      bool isAligned = false;
      if (!_hasTriggeredAlignment && diff <= _enterThreshold) {
        isAligned = true;
        _hasTriggeredAlignment = true;
        _triggerAlignmentHaptic();
      } else if (_hasTriggeredAlignment && diff <= _exitThreshold) {
        isAligned = true;
      } else {
        _hasTriggeredAlignment = false;
      }

      final newStatus = isAligned ? QiblaStatus.qiblaLocked : QiblaStatus.active;

      _updateState(_state.copyWith(
        deviceHeading: smoothedHeading,
        relativeBearing: relativeBearing,
        status: newStatus,
      ));
    });
  }

  /// Pauses sensor subscriptions when the app goes to background.
  void pauseSensors() {
    if (_disposed) return;
    _stopCompassSubscriptions();
  }

  /// Resumes compass sensors when returning to foreground if location is ready.
  void resumeSensors() {
    if (_disposed) return;
    if (_state.location != null &&
        _state.qiblaBearing != null &&
        _state.status != QiblaStatus.unsupported &&
        !_state.isLocationError &&
        !_compassService.isListening) {
      _startCompass();
    }
  }

  Future<void> _resolveCityNameOnce(double lat, double lon) async {
    if (_disposed || _geocodingInFlight) return;
    if (_lastGeocodedLat != null &&
        _lastGeocodedLon != null &&
        (lat - _lastGeocodedLat!).abs() < 0.01 &&
        (lon - _lastGeocodedLon!).abs() < 0.01) {
      return;
    }

    _geocodingInFlight = true;
    _lastGeocodedLat = lat;
    _lastGeocodedLon = lon;

    try {
      String? resolved;
      if (_geocoder != null) {
        resolved = await _geocoder(lat, lon).timeout(const Duration(seconds: 8));
      } else {
        final placemarks = await placemarkFromCoordinates(lat, lon)
            .timeout(const Duration(seconds: 8));
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          final city = place.locality ??
              place.subAdministrativeArea ??
              place.administrativeArea;
          final country = place.country;
          final parts = [
            if (city != null && city.trim().isNotEmpty) city.trim(),
            if (country != null && country.trim().isNotEmpty) country.trim(),
          ];
          if (parts.isNotEmpty) resolved = parts.join(', ');
        }
      }

      if (resolved != null && resolved.trim().isNotEmpty && !_disposed) {
        await _locationService.saveCachedCity(resolved);
        _updateState(_state.copyWith(locationName: resolved.trim()));
      }
    } catch (e) {
      appLog('🕋 [QiblaController] Geocoding skipped/failed: $e');
    } finally {
      _geocodingInFlight = false;
    }
  }

  void _triggerAlignmentHaptic() {
    HapticFeedback.vibrate();
    unawaited(() async {
      try {
        final hasVib = await Vibration.hasVibrator();
        if (hasVib == true) {
          await Vibration.vibrate(duration: 300, amplitude: 255);
        }
      } catch (_) {}
    }());
  }

  void _stopCompassSubscriptions() {
    _sensorWatchdog?.cancel();
    _sensorWatchdog = null;
    _headingSub?.cancel();
    _headingSub = null;
    _accuracySub?.cancel();
    _accuracySub = null;
    _compassService.stop();
  }

  void _updateState(QiblaState newState) {
    if (_disposed || _stateController.isClosed) return;
    _state = newState;
    _stateController.add(_state);
  }

  void dispose() {
    _disposed = true;
    _stopCompassSubscriptions();
    _compassService.dispose();
    if (!_stateController.isClosed) {
      _stateController.close();
    }
  }
}
