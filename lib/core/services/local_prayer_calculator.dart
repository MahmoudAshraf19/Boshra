import 'dart:math' as math;

import '../../features/prayer/data/models/prayer_times_model.dart';

/// Standard high-latitude adjustment rules for Fajr and Isha when the sun does not
/// reach the required depression angle (e.g. summer above ~48°N).
enum HighLatitudeRule {
  angleBased,
  oneSeventh,
  middleOfNight,
  none,
}

/// Offline prayer-time calculation (astronomical algorithm matching PrayTimes.org / AlAdhan).
///
/// Supports all 21 AlAdhan calculation methods exposed in `kCalcMethods`, high-latitude
/// night-portion rules, and explicit UTC offsets (including +X:30 and +X:45 time zones).
class LocalPrayerCalculator {
  LocalPrayerCalculator._();

  /// AlAdhan method id → `[fajrAngle, ishaAngle, ishaMinutesAfterMaghrib (0 = use angle)]`
  /// Official AlAdhan / PrayTimes parameters for all 21 supported methods.
  static const Map<int, List<double>> _methods = {
    0: [16.0, 14.0, 0], // Jafari (Shia Ithna-Ashari)
    1: [18.0, 18.0, 0], // University of Islamic Sciences, Karachi
    2: [15.0, 15.0, 0], // ISNA (North America)
    3: [18.0, 17.0, 0], // Muslim World League
    4: [18.5, 0, 90], // Umm Al-Qura University, Makkah
    5: [19.5, 17.5, 0], // Egyptian General Authority of Survey
    7: [17.7, 14.0, 0], // Institute of Geophysics, University of Tehran
    8: [19.5, 0, 90], // Gulf Region
    9: [18.0, 17.5, 0], // Kuwait
    10: [18.0, 0, 90], // Qatar
    11: [20.0, 18.0, 0], // Majlis Ugama Islam Singapura (MUIS)
    12: [12.0, 12.0, 0], // Union Organization Islamic de France (UOIF)
    13: [18.0, 17.0, 0], // Diyanet İşleri Başkanlığı (Turkey)
    15: [18.0, 18.0, 0], // Moonsighting Committee Worldwide
    16: [18.2, 18.2, 0], // Dubai
    17: [20.0, 18.0, 0], // Jabatan Kemajuan Islam Malaysia (JAKIM)
    18: [18.0, 18.0, 0], // Tunisia
    19: [18.0, 17.0, 0], // Algeria
    20: [20.0, 18.0, 0], // Kementerian Agama Republik Indonesia (KEMENAG)
    21: [19.0, 17.0, 0], // Morocco
    23: [18.0, 18.0, 0], // Ministry of Awqaf, Jordan
  };

  /// All 21 supported AlAdhan method IDs.
  static Set<int> get supportedMethods => _methods.keys.toSet();

  /// Returns true if [method] is explicitly defined in the local engine.
  static bool isMethodSupported(int method) => _methods.containsKey(method);

  /// `[fajrAngle, ishaAngle, ishaMinutesAfterMaghrib]` of an AlAdhan method id (MWL when unknown).
  /// Shared with the travel-prayer engine so both always use the very same convention.
  static List<double> configFor(int method) => _methods[method] ?? _methods[3]!;

  static double _rad(double d) => d * math.pi / 180;
  static double _deg(double r) => r * 180 / math.pi;
  static double _sin(double d) => math.sin(_rad(d));
  static double _cos(double d) => math.cos(_rad(d));
  static double _tan(double d) => math.tan(_rad(d));
  static double _fixAngle(double a) => (a - 360 * (a / 360).floor());
  static double _fixHour(double a) => (a - 24 * (a / 24).floor());

  static double _julian(int y, int m, int d) {
    if (m <= 2) {
      y -= 1;
      m += 12;
    }
    final a = (y / 100).floor();
    final b = 2 - a + (a / 4).floor();
    return (365.25 * (y + 4716)).floor() + (30.6001 * (m + 1)).floor() + d + b - 1524.5;
  }

  /// returns [declination, equation of time]
  static List<double> _sun(double jd) {
    final d = jd - 2451545.0;
    final g = _fixAngle(357.529 + 0.98560028 * d);
    final q = _fixAngle(280.459 + 0.98564736 * d);
    final l = _fixAngle(q + 1.915 * _sin(g) + 0.020 * _sin(2 * g));
    final e = 23.439 - 0.00000036 * d;
    final ra = _deg(math.atan2(_cos(e) * _sin(l), _cos(l))) / 15;
    final eqt = q / 15 - _fixHour(ra);
    final decl = _deg(math.asin(_sin(e) * _sin(l)));
    return [decl, eqt];
  }

  static double _nightPortion(double angle, double night, HighLatitudeRule rule) {
    switch (rule) {
      case HighLatitudeRule.angleBased:
        return (angle / 60.0) * night;
      case HighLatitudeRule.oneSeventh:
        return night / 7.0;
      case HighLatitudeRule.middleOfNight:
        return night / 2.0;
      case HighLatitudeRule.none:
        return double.nan;
    }
  }

  /// Computes the five prayers (+ sunrise/sunset) for [date] at [lat]/[lng].
  ///
  /// - [tzOffsetHours]: explicit UTC offset in hours (e.g. `2.0`, `-5.0`, `5.5`, `5.75`).
  ///   Defaults to the device's local offset for [date] when null.
  /// - [highLatitudeRule]: applied automatically when Fajr or Isha cannot be computed
  ///   astronomically at high latitudes (default: [HighLatitudeRule.angleBased]).
  static PrayerTimesModel compute({
    required DateTime date,
    required double lat,
    required double lng,
    required int method,
    int school = 0,
    double? tzOffsetHours,
    String? timezoneName,
    HighLatitudeRule highLatitudeRule = HighLatitudeRule.angleBased,
  }) {
    if (!lat.isFinite || !lng.isFinite || lat < -90 || lat > 90 || lng < -180 || lng > 180) {
      throw ArgumentError('Invalid coordinates: lat=$lat, lng=$lng');
    }

    final cfg = _methods[method] ?? _methods[3]!;
    final tz = tzOffsetHours ??
        DateTime(date.year, date.month, date.day, 12).timeZoneOffset.inMinutes / 60.0;
    final jd = _julian(date.year, date.month, date.day) - lng / (15 * 24);

    double midDay(double t) => _fixHour(12 - _sun(jd + t)[1]);

    double angleTime(double angle, double t, {bool ccw = false}) {
      final decl = _sun(jd + t)[0];
      final noon = midDay(t);
      final denom = _cos(decl) * _cos(lat);
      if (denom.abs() < 1e-10) return double.nan;
      final x = (-_sin(angle) - _sin(decl) * _sin(lat)) / denom;
      if (x < -1 || x > 1) return double.nan;
      final h = _deg(math.acos(x)) / 15;
      return noon + (ccw ? -h : h);
    }

    double asrTime(double factor, double t) {
      final decl = _sun(jd + t)[0];
      final a = -_deg(math.atan(1 / (factor + _tan((lat - decl).abs()))));
      return angleTime(a, t);
    }

    var fajr = angleTime(cfg[0], 5 / 24, ccw: true);
    final sunrise = angleTime(0.833, 6 / 24, ccw: true);
    final dhuhr = midDay(12 / 24);
    final asr = asrTime(school == 1 ? 2 : 1, 13 / 24);
    final sunset = angleTime(0.833, 18 / 24);
    final maghrib = (method == 0)
        ? angleTime(4.0, 18 / 24)
        : (method == 7)
            ? angleTime(4.5, 18 / 24)
            : sunset;
    var isha = cfg[2] > 0 ? maghrib + cfg[2] / 60 : angleTime(cfg[1], 18 / 24);

    // High-latitude fallback when sunrise & sunset exist but Fajr/Isha fail or exceed night portion
    if (highLatitudeRule != HighLatitudeRule.none && !sunrise.isNaN && !sunset.isNaN) {
      final night = _fixHour(sunrise - sunset);
      final fajrPortion = _nightPortion(cfg[0], night, highLatitudeRule);
      if (fajr.isNaN || _fixHour(sunrise - fajr) > fajrPortion) {
        fajr = sunrise - fajrPortion;
      }
      if (cfg[2] == 0) {
        final ishaPortion = _nightPortion(cfg[1], night, highLatitudeRule);
        if (isha.isNaN || _fixHour(isha - sunset) > ishaPortion) {
          isha = sunset + ishaPortion;
        }
      }
    }

    final adj = tz - lng / 15;
    String fmt(double t) {
      if (!t.isFinite) return '--:--';
      final v = _fixHour(t + adj + 0.5 / 60); // round to nearest minute
      final h = v.floor();
      final m = ((v - h) * 60).floor();
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
    }

    final dayStr = date.day.toString().padLeft(2, '0');
    return PrayerTimesModel(
      timings: Timings(
        fajr: fmt(fajr),
        sunrise: fmt(sunrise),
        dhuhr: fmt(dhuhr + 1 / 60), // +1 min safety after zenith (standard)
        asr: fmt(asr),
        sunset: fmt(sunset),
        maghrib: fmt((maghrib.isNaN ? sunset : maghrib) + 1 / 60),
        isha: fmt(isha),
        imsak: fmt(fajr - 10 / 60),
        midnight: '',
        firstThird: '',
        lastThird: '',
      ),
      dateInfo: DateInfo(
        readable: '',
        hijri: HijriDate(
          date: '',
          format: '',
          day: '',
          year: '',
          monthAr: '',
          monthEn: '',
          weekdayAr: '',
          weekdayEn: '',
        ),
        gregorian: GregorianDate(
          date: '$dayStr-${date.month.toString().padLeft(2, '0')}-${date.year}',
          format: 'DD-MM-YYYY',
          day: dayStr,
          year: '${date.year}',
          monthEn: '',
          weekdayEn: '',
        ),
      ),
      meta: Meta(
        timezone: timezoneName ?? '',
        method: 'Local calculation (method $method)',
      ),
    );
  }
}
