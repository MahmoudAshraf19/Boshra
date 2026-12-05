import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utils/app_logger.dart';
import '../../domain/services/qibla_calculator.dart';

enum QiblaLocationOutcome {
  granted,
  serviceDisabled,
  permissionDenied,
  permissionDeniedForever,
  timeout,
  unavailable,
}

class QiblaLocationResult {
  final QiblaLocationOutcome outcome;
  final Position? position;
  final bool fromCache;
  final String? cachedCityName;

  const QiblaLocationResult({
    required this.outcome,
    this.position,
    this.fromCache = false,
    this.cachedCityName,
  });

  bool get hasPosition => position != null;
}

class LocationService {
  static const _kLat = 'qibla_last_lat';
  static const _kLon = 'qibla_last_lon';
  static const _kCity = 'qibla_last_city';

  Future<QiblaLocationResult> resolveLocation({
    double desiredAccuracy = 100.0,
    Duration timeout = const Duration(seconds: 12),
  }) async {
    final cached = await loadCachedLocation();

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (cached != null) return cached;
        return const QiblaLocationResult(outcome: QiblaLocationOutcome.serviceDisabled);
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (cached != null) return cached;
          return const QiblaLocationResult(outcome: QiblaLocationOutcome.permissionDenied);
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (cached != null) return cached;
        return const QiblaLocationResult(outcome: QiblaLocationOutcome.permissionDeniedForever);
      }

      // 1. Try fast last known position
      final lastPosition = await Geolocator.getLastKnownPosition();
      if (lastPosition != null &&
          QiblaCalculator.isValidCoordinate(lastPosition.latitude, lastPosition.longitude) &&
          lastPosition.accuracy <= desiredAccuracy) {
        await saveCachedLocation(lastPosition.latitude, lastPosition.longitude);
        return QiblaLocationResult(
          outcome: QiblaLocationOutcome.granted,
          position: lastPosition,
          cachedCityName: cached?.cachedCityName,
        );
      }

      // 2. Request fresh GPS fix with timeout
      final current = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: timeout,
      );
      if (QiblaCalculator.isValidCoordinate(current.latitude, current.longitude)) {
        await saveCachedLocation(current.latitude, current.longitude);
        return QiblaLocationResult(
          outcome: QiblaLocationOutcome.granted,
          position: current,
          cachedCityName: cached?.cachedCityName,
        );
      }
    } on TimeoutException {
      appLog('🕋 [LocationService] GPS timeout; checking cache...');
      if (cached != null) return cached;
      return const QiblaLocationResult(outcome: QiblaLocationOutcome.timeout);
    } catch (e) {
      appLog('🕋 [LocationService] Error: $e');
      if (cached != null) return cached;
      return const QiblaLocationResult(outcome: QiblaLocationOutcome.unavailable);
    }

    if (cached != null) return cached;
    return const QiblaLocationResult(outcome: QiblaLocationOutcome.unavailable);
  }

  /// Legacy helper kept for backward compatibility.
  Future<Position?> getCurrentLocation({double desiredAccuracy = 100.0}) async {
    final res = await resolveLocation(desiredAccuracy: desiredAccuracy);
    return res.position;
  }

  Future<void> saveCachedLocation(double lat, double lon) async {
    if (!QiblaCalculator.isValidCoordinate(lat, lon)) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(_kLat, lat);
      await prefs.setDouble(_kLon, lon);
    } catch (_) {}
  }

  Future<void> saveCachedCity(String city) async {
    if (city.trim().isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kCity, city.trim());
    } catch (_) {}
  }

  Future<QiblaLocationResult?> loadCachedLocation() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble(_kLat);
      final lon = prefs.getDouble(_kLon);
      final city = prefs.getString(_kCity);
      if (lat != null && lon != null && QiblaCalculator.isValidCoordinate(lat, lon)) {
        return QiblaLocationResult(
          outcome: QiblaLocationOutcome.granted,
          fromCache: true,
          cachedCityName: city,
          position: Position(
            latitude: lat,
            longitude: lon,
            timestamp: DateTime.now(),
            accuracy: 100.0,
            altitude: 0.0,
            altitudeAccuracy: 0.0,
            heading: 0.0,
            headingAccuracy: 0.0,
            speed: 0.0,
            speedAccuracy: 0.0,
          ),
        );
      }
    } catch (_) {}
    return null;
  }
}
