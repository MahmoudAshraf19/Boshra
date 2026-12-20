import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_logger.dart';

enum GardenWeather { clear, rain, storm, dust, fog, snow }

class WeatherNow {
  final GardenWeather kind;
  final double? tempC;
  final bool isDay;
  final DateTime at;

  /// Raw WMO weather code (0 clear · 1 mostly clear · 2 partly cloudy · 3 overcast …). Optional,
  /// older cached values do not have it.
  final int? code;
  const WeatherNow(this.kind, this.tempC, this.isDay, this.at, [this.code]);

  Map<String, dynamic> toJson() => {'k': kind.index, 't': tempC, 'd': isDay, 'a': at.millisecondsSinceEpoch, 'c': code};
  factory WeatherNow.fromJson(Map<String, dynamic> j) => WeatherNow(
        GardenWeather.values[(j['k'] as int).clamp(0, GardenWeather.values.length - 1)],
        (j['t'] as num?)?.toDouble(),
        j['d'] as bool? ?? true,
        DateTime.fromMillisecondsSinceEpoch(j['a'] as int),
        (j['c'] as num?)?.toInt(),
      );
}

/// The REAL weather at the user's location (Open-Meteo: free, no key) — rain, thunderstorm, snow,
/// fog and desert dust ("khamasin") — used to make the garden live in the same sky as the user.
/// Cached 30 min; returns null when offline (the garden then just stays calm).
class WeatherService {
  WeatherService._();
  static final WeatherService instance = WeatherService._();

  static const _key = 'weather_v1';
  final Dio _dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 7), receiveTimeout: const Duration(seconds: 7)));

  Future<WeatherNow?> current(double lat, double lng) async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final raw = prefs.getString(_key);
      if (raw != null) {
        final j = (jsonDecode(raw) as Map).cast<String, dynamic>();
        final w = WeatherNow.fromJson(j);
        final near = ((j['lat'] as num?)?.toDouble() ?? 999) - lat;
        if (DateTime.now().difference(w.at) < const Duration(minutes: 90) && near.abs() < 0.3) return w;
      }
    } catch (_) {}

    try {
      final f = await _dio.get('https://api.open-meteo.com/v1/forecast', queryParameters: {
        'latitude': lat.toStringAsFixed(3),
        'longitude': lng.toStringAsFixed(3),
        'current': 'temperature_2m,weather_code,is_day,visibility',
        'timezone': 'auto',
      });
      final cur = (f.data['current'] as Map);
      final code = (cur['weather_code'] as num?)?.toInt() ?? 0;
      final vis = (cur['visibility'] as num?)?.toDouble();
      double dust = 0, pm10 = 0;
      try {
        final a = await _dio.get('https://air-quality-api.open-meteo.com/v1/air-quality', queryParameters: {
          'latitude': lat.toStringAsFixed(3),
          'longitude': lng.toStringAsFixed(3),
          'current': 'dust,pm10',
        });
        final c = a.data['current'] as Map;
        dust = (c['dust'] as num?)?.toDouble() ?? 0;
        pm10 = (c['pm10'] as num?)?.toDouble() ?? 0;
      } catch (e) {
        appLog('air quality: $e');
      }

      final GardenWeather kind;
      if (const [95, 96, 99].contains(code)) {
        kind = GardenWeather.storm;
      } else if ((code >= 51 && code <= 67) || (code >= 80 && code <= 82)) {
        kind = GardenWeather.rain;
      } else if (const [71, 73, 75, 77, 85, 86].contains(code)) {
        kind = GardenWeather.snow;
      } else if (dust >= 80 || (pm10 >= 150 && dust >= 40)) {
        kind = GardenWeather.dust;
      } else if (code == 45 || code == 48 || (vis != null && vis < 1500)) {
        kind = GardenWeather.fog;
      } else {
        kind = GardenWeather.clear;
      }
      final w = WeatherNow(kind, (cur['temperature_2m'] as num?)?.toDouble(), (cur['is_day'] as num?)?.toInt() != 0, DateTime.now(), code);
      await prefs.setString(_key, jsonEncode({...w.toJson(), 'lat': lat}));
      return w;
    } catch (e) {
      appLog('weather failed: $e');
      return null;
    }
  }
}
