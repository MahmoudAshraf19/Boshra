import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../engine/geo.dart';

class TzGuess {
  final int minutes;
  final bool estimated;
  const TzGuess(this.minutes, this.estimated);
}

/// Finds the UTC offset of a place WITHOUT a bundled time-zone database:
///  1. the phone's own zone when the place is near where the phone is (exact, DST-aware);
///  2. Open-Meteo (already used by the app for weather; free, no key) — the offset it reports is the
///     CURRENT one, so it is marked "estimated" when the trip is more than 10 days away;
///  3. longitude / 15 as a last resort (always marked estimated).
class TravelTz {
  TravelTz._();

  static final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 6),
    receiveTimeout: const Duration(seconds: 6),
  ));

  /// [localWallClock] = the date the user plans to travel (fields only).
  static Future<TzGuess> lookup(double lat, double lng, DateTime localWallClock) async {
    try {
      final p = await SharedPreferences.getInstance();
      final dl = p.getDouble('last_latitude') ?? p.getDouble('home_loc_lat');
      final dg = p.getDouble('last_longitude') ?? p.getDouble('home_loc_lng');
      if (dl != null && dg != null) {
        final km = GreatCircle(GeoPoint(lat, lng), GeoPoint(dl, dg)).distanceKm;
        if (km < 120) {
          final off = DateTime(localWallClock.year, localWallClock.month, localWallClock.day, 12)
              .timeZoneOffset
              .inMinutes;
          return TzGuess(off, false);
        }
      }
    } catch (_) {}

    try {
      final r = await _dio.get('https://api.open-meteo.com/v1/forecast', queryParameters: {
        'latitude': lat.toStringAsFixed(3),
        'longitude': lng.toStringAsFixed(3),
        'timezone': 'auto',
        'forecast_days': '1',
        'current': 'temperature_2m',
      });
      final secs = (r.data['utc_offset_seconds'] as num?)?.toInt();
      if (secs != null) {
        final far = localWallClock
                .difference(DateTime.now().toUtc().add(Duration(seconds: secs)))
                .abs() >
            const Duration(days: 10);
        return TzGuess((secs / 60).round(), far);
      }
    } catch (_) {}

    return TzGuess(((lng / 15).round()) * 60, true);
  }
}
