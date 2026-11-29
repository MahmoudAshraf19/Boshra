import 'dart:math' as math;
import '../../../core/astro/astro_math.dart';

/// A point on Earth (degrees).
class GeoPoint {
  final double lat;
  final double lng;
  const GeoPoint(this.lat, this.lng);

  @override
  String toString() => 'GeoPoint($lat, $lng)';
}

/// The Kaaba (same reference the rest of the app uses).
const GeoPoint kKaaba = GeoPoint(21.4225, 39.8262);

/// Shortest path between two points on a sphere, parameterised by a fraction 0..1.
class GreatCircle {
  static const double earthRadiusKm = 6371.0;

  final GeoPoint a;
  final GeoPoint b;

  /// Central angle in radians.
  final double angle;
  final List<double> _va;
  final List<double> _vb;

  GreatCircle(this.a, this.b)
      : _va = _vec(a),
        _vb = _vec(b),
        angle = _central(_vec(a), _vec(b));

  static List<double> _vec(GeoPoint p) {
    final la = Astro.rad(p.lat), lo = Astro.rad(p.lng);
    return [math.cos(la) * math.cos(lo), math.cos(la) * math.sin(lo), math.sin(la)];
  }

  static double _central(List<double> u, List<double> v) {
    final dot = (u[0] * v[0] + u[1] * v[1] + u[2] * v[2]).clamp(-1.0, 1.0);
    // atan2(|u×v|, u·v) is far better conditioned than acos for tiny angles.
    final cx = u[1] * v[2] - u[2] * v[1];
    final cy = u[2] * v[0] - u[0] * v[2];
    final cz = u[0] * v[1] - u[1] * v[0];
    return math.atan2(math.sqrt(cx * cx + cy * cy + cz * cz), dot);
  }

  double get distanceKm => angle * earthRadiusKm;

  /// Position after travelling [f] (0..1) of the way.
  GeoPoint at(double f) {
    final t = f.clamp(0.0, 1.0).toDouble();
    final s = math.sin(angle);
    if (s.abs() < 1e-9) {
      // Same point, or exactly antipodal (no unique path): fall back to a plain lerp.
      if (angle < 1) return a;
      return GeoPoint(a.lat + (b.lat - a.lat) * t, a.lng + (b.lng - a.lng) * t);
    }
    final k1 = math.sin((1 - t) * angle) / s;
    final k2 = math.sin(t * angle) / s;
    final x = k1 * _va[0] + k2 * _vb[0];
    final y = k1 * _va[1] + k2 * _vb[1];
    final z = k1 * _va[2] + k2 * _vb[2];
    return GeoPoint(
      Astro.deg(math.atan2(z, math.sqrt(x * x + y * y))),
      Astro.deg(math.atan2(y, x)),
    );
  }

  /// Direction of travel (0..360, clockwise from north) at fraction [f].
  double headingAt(double f) {
    if (distanceKm < 0.5) return 0;
    const e = 0.002;
    final f0 = (f - e).clamp(0.0, 1.0).toDouble();
    final f1 = (f + e).clamp(0.0, 1.0).toDouble();
    final p = at(f0), q = at(f1);
    return Astro.bearing(p.lat, p.lng, q.lat, q.lng);
  }
}

/// Geometry helpers for the Qibla while moving.
class QiblaGeo {
  QiblaGeo._();

  /// Great-circle bearing from [p] to the Kaaba.
  static double bearing(GeoPoint p) => Astro.bearing(p.lat, p.lng, kKaaba.lat, kKaaba.lng);

  /// Qibla direction relative to the nose of the vehicle, in (-180, 180]:
  /// 0 = straight ahead, +90 = to the right, -90 = to the left, 180 = behind.
  static double relativeToHeading(double qibla, double heading) {
    var d = (qibla - heading) % 360;
    if (d < 0) d += 360;
    if (d > 180) d -= 360;
    return d == -180 ? 180 : d;
  }

  /// Distance to the Kaaba in km.
  static double distanceKm(GeoPoint p) => GreatCircle(p, kKaaba).distanceKm;
}
