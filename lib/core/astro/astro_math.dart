import 'dart:math' as math;

/// Small, dependency-free astronomy helpers (accuracy ≈ 0.01° for the Sun, ±0.5 day for the mean Moon).
class Astro {
  Astro._();

  static double rad(double d) => d * math.pi / 180;
  static double deg(double r) => r * 180 / math.pi;
  static double fixAngle(double a) => a - 360 * (a / 360).floorToDouble();
  static double fixHour(double a) => a - 24 * (a / 24).floorToDouble();

  /// Julian day (fractional) of an instant. [u] must be UTC.
  static double julian(DateTime u) {
    var y = u.year, m = u.month;
    final d = u.day + (u.hour + u.minute / 60 + u.second / 3600) / 24;
    if (m <= 2) {
      y -= 1;
      m += 12;
    }
    final a = y ~/ 100;
    final b = 2 - a + a ~/ 4;
    return (365.25 * (y + 4716)).floorToDouble() + (30.6001 * (m + 1)).floorToDouble() + d + b - 1524.5;
  }

  /// (declination in degrees, equation of time in hours) of the Sun at [jd].
  static (double, double) sun(double jd) {
    final d = jd - 2451545.0;
    final g = fixAngle(357.529 + 0.98560028 * d);
    final q = fixAngle(280.459 + 0.98564736 * d);
    final l = fixAngle(q + 1.915 * math.sin(rad(g)) + 0.020 * math.sin(rad(2 * g)));
    final e = 23.439 - 0.00000036 * d;
    final ra = fixHour(deg(math.atan2(math.cos(rad(e)) * math.sin(rad(l)), math.cos(rad(l)))) / 15);
    var eqt = q / 15 - ra;
    eqt = (eqt + 12) - 24 * ((eqt + 12) / 24).floorToDouble() - 12;
    final dec = deg(math.asin(math.sin(rad(e)) * math.sin(rad(l))));
    return (dec, eqt);
  }

  /// Initial great-circle bearing (0..360, clockwise from north) from A to B.
  static double bearing(double lat1, double lng1, double lat2, double lng2) {
    final p1 = rad(lat1), p2 = rad(lat2), dl = rad(lng2 - lng1);
    final y = math.sin(dl) * math.cos(p2);
    final x = math.cos(p1) * math.sin(p2) - math.sin(p1) * math.cos(p2) * math.cos(dl);
    return fixAngle(deg(math.atan2(y, x)));
  }
}
