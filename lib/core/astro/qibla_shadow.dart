import 'dart:math' as math;
import 'astro_math.dart';

/// The two yearly moments when the Sun is exactly above the Kaaba: from that instant, the shadow
/// of any vertical object, ANYWHERE the Sun is visible, points exactly away from the Qibla.
class ShadowEvent {
  final DateTime utc;
  final double zenithDeg; // Sun's distance from the zenith at the Kaaba (≈ 0.0x°)
  const ShadowEvent(this.utc, this.zenithDeg);
}

class ShadowVisibility {
  final double sunAltitude; // degrees above the horizon at the user's place at that instant
  final double qiblaBearing; // direction of the Qibla from the user (0..360)
  final double shadowBearing; // where the shadow points (opposite of the Qibla)
  const ShadowVisibility(this.sunAltitude, this.qiblaBearing, this.shadowBearing);

  /// Sun clearly above the horizon (so a shadow is cast and measurable).
  bool get visible => sunAltitude >= 8;
}

class QiblaShadow {
  QiblaShadow._();

  static const kaabaLat = 21.4225;
  static const kaabaLng = 39.8262;

  static ShadowEvent _forDay(int y, int m, int d) {
    var h = 12 - kaabaLng / 15;
    for (var i = 0; i < 3; i++) {
      final u = DateTime.utc(y, m, d).add(Duration(microseconds: (h * 3600 * 1e6).round()));
      final (_, eqt) = Astro.sun(Astro.julian(u));
      h = 12 - eqt - kaabaLng / 15;
    }
    final u = DateTime.utc(y, m, d).add(Duration(microseconds: (h * 3600 * 1e6).round()));
    final (dec, _) = Astro.sun(Astro.julian(u));
    return ShadowEvent(u, (dec - kaabaLat).abs());
  }

  /// The two events of [year] (≈ 28 May and ≈ 15/16 July), best day of each window.
  static List<ShadowEvent> eventsOf(int year) {
    ShadowEvent? a, b;
    var day = DateTime.utc(year, 1, 1);
    while (day.year == year) {
      final e = _forDay(day.year, day.month, day.day);
      if (day.month <= 6) {
        if (a == null || e.zenithDeg < a.zenithDeg) a = e;
      } else {
        if (b == null || e.zenithDeg < b.zenithDeg) b = e;
      }
      day = day.add(const Duration(days: 1));
    }
    return [a!, b!];
  }

  /// First event strictly after [now].
  static ShadowEvent next(DateTime now) {
    final n = now.toUtc();
    for (final y in [n.year, n.year + 1]) {
      for (final e in eventsOf(y)) {
        if (e.utc.isAfter(n)) return e;
      }
    }
    return eventsOf(n.year + 1).first;
  }

  /// Sun altitude at ([lat],[lng]) at the event instant + the shadow direction.
  static ShadowVisibility at(ShadowEvent e, double lat, double lng) {
    final (dec, eqt) = Astro.sun(Astro.julian(e.utc));
    final utcH = e.utc.hour + e.utc.minute / 60 + e.utc.second / 3600;
    final subsolarLng = (12 - utcH - eqt) * 15;
    final hourAngle = Astro.rad(lng - subsolarLng);
    final phi = Astro.rad(lat), d = Astro.rad(dec);
    final cosZ = math.sin(phi) * math.sin(d) + math.cos(phi) * math.cos(d) * math.cos(hourAngle);
    final alt = 90 - Astro.deg(math.acos(cosZ.clamp(-1.0, 1.0).toDouble()));
    final qibla = Astro.bearing(lat, lng, kaabaLat, kaabaLng);
    return ShadowVisibility(alt, qibla, Astro.fixAngle(qibla + 180));
  }
}
