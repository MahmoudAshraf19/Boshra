import 'dart:math' as math;
import '../../../core/astro/astro_math.dart';
import '../../../core/services/local_prayer_calculator.dart';
import 'geo.dart';

/// Which part of the prayer day a place is in at a given instant.
///
/// [isha] = from the Isha time until Fajr (it wraps midnight); [forenoon] = sunrise → Dhuhr, when no
/// obligatory prayer is due; [undetermined] = polar day / night, where the sun neither rises nor
/// sets and the angles are meaningless.
enum PrayerPhase { isha, fajr, forenoon, dhuhr, asr, maghrib, undetermined }

extension PrayerPhaseX on PrayerPhase {
  /// 0..4 = Fajr, Dhuhr, Asr, Maghrib, Isha (same order as `PrayerSettings.keys`); -1 = no prayer.
  int get prayerIndex {
    switch (this) {
      case PrayerPhase.fajr:
        return 0;
      case PrayerPhase.dhuhr:
        return 1;
      case PrayerPhase.asr:
        return 2;
      case PrayerPhase.maghrib:
        return 3;
      case PrayerPhase.isha:
        return 4;
      case PrayerPhase.forenoon:
      case PrayerPhase.undetermined:
        return -1;
    }
  }

  static PrayerPhase ofPrayer(int index) => const [
        PrayerPhase.fajr,
        PrayerPhase.dhuhr,
        PrayerPhase.asr,
        PrayerPhase.maghrib,
        PrayerPhase.isha,
      ][index];
}

/// Calculation convention (angles) — the same numbers the app's offline calculator uses.
class PrayerAngles {
  final double fajr;
  final double isha;

  /// > 0 means "Isha = this many minutes after Maghrib" (Umm Al-Qura, Gulf, Qatar…).
  final double ishaMinutes;

  /// 1 = Shafi'i / Maliki / Hanbali shadow, 2 = Hanafi shadow.
  final int asrFactor;

  const PrayerAngles({
    required this.fajr,
    required this.isha,
    required this.ishaMinutes,
    required this.asrFactor,
  });

  /// [method] is an Aladhan id; -1 / unknown fall back to the Muslim World League.
  factory PrayerAngles.forMethod(int method, {int asrSchool = 0}) {
    final c = LocalPrayerCalculator.configFor(method < 0 ? 3 : method);
    return PrayerAngles(
      fajr: c[0],
      isha: c[1],
      ishaMinutes: c[2],
      asrFactor: asrSchool == 1 ? 2 : 1,
    );
  }
}

/// What the sky looks like for a prayer-time purpose at one place and instant.
class PhaseSample {
  final PrayerPhase phase;

  /// Sun altitude in degrees (negative = below the horizon).
  final double sunAltitude;

  /// True when Fajr/Isha had to use the "angle-based night portion" fallback because the sun never
  /// gets deep enough below the horizon at this latitude and season.
  final bool highLatitude;

  const PhaseSample(this.phase, this.sunAltitude, this.highLatitude);
}

/// Pure solar-geometry prayer calculator. It answers "which prayer window is this place in, right
/// now?" for ANY point (even one moving at 900 km/h), using the same thresholds as the daily timetable:
///   Fajr  = sun [angles.fajr]° below the horizon (rising)      Sunrise = −0.833°
///   Dhuhr = meridian transit (+1 min)                          Asr = shadow = factor × object + noon shadow
///   Maghrib = sunset −0.833° (+1 min)                          Isha = angle below the horizon, or N min after Maghrib
class PhaseCalc {
  final PrayerAngles angles;
  const PhaseCalc(this.angles);

  /// Geometric altitude of the Sun's centre at sunrise / sunset (refraction + semi-diameter).
  static const double horizonAltitude = -0.833;

  /// One minute of time, in degrees of hour angle.
  static const double _minute = 0.25;

  /// Horizon dip (degrees) seen from [metres] above the ground: 1.76′ · √h.
  static double dipDegrees(double metres) => metres <= 0 ? 0 : 1.76 * math.sqrt(metres) / 60;

  /// [elevationM] > 0 simulates the VISIBLE horizon from a high place (an aircraft): the sun stays in
  /// view longer, so sunset (and Maghrib) comes later. 0 = the ground below.
  PhaseSample at(GeoPoint p, DateTime utc, {double elevationM = 0}) {
    final u = utc.toUtc();
    final (dec, eqt) = Astro.sun(Astro.julian(u));
    final hours = u.hour + u.minute / 60 + u.second / 3600 + u.millisecond / 3600000;
    var ha = (hours + p.lng / 15 + eqt - 12) * 15; // hour angle, degrees
    ha = ((ha + 180) % 360 + 360) % 360 - 180; // (-180, 180]; >0 = afternoon

    final phi = Astro.rad(p.lat), del = Astro.rad(dec);
    final sp = math.sin(phi) * math.sin(del);
    final cp = math.cos(phi) * math.cos(del);
    final alt = Astro.deg(math.asin((sp + cp * math.cos(Astro.rad(ha))).clamp(-1.0, 1.0)));

    // Hour angle (0..180) at which the Sun is at altitude [a]; null if it never gets there today.
    double? haAt(double a) {
      if (cp.abs() < 1e-9) return null;
      final x = (math.sin(Astro.rad(a)) - sp) / cp;
      if (x > 1 || x < -1) return null;
      return Astro.deg(math.acos(x));
    }

    final h0 = haAt(horizonAltitude - dipDegrees(elevationM));
    if (h0 == null) return PhaseSample(PrayerPhase.undetermined, alt, false);

    final asrAlt = Astro.deg(math.atan(1 / (angles.asrFactor + math.tan((phi - del).abs()))));
    final hAsr = haAt(asrAlt) ?? h0;
    final hDhuhr = _minute;
    final hMaghrib = h0 + _minute;

    var high = false;
    final night = 360 - 2 * h0; // length of the night, in degrees of hour angle

    double hIsha;
    if (angles.ishaMinutes > 0) {
      hIsha = hMaghrib + angles.ishaMinutes * _minute;
    } else {
      final x = haAt(-angles.isha);
      if (x != null) {
        hIsha = x;
      } else {
        high = true;
        hIsha = h0 + angles.isha / 60 * night; // "angle-based" night portion
      }
    }
    double hFajr;
    final y = haAt(-angles.fajr);
    if (y != null) {
      hFajr = y;
    } else {
      high = true;
      hFajr = h0 + angles.fajr / 60 * night;
    }
    if (hIsha > 180) hIsha = 180;
    if (hFajr > 180) hFajr = 180;

    PrayerPhase ph;
    if (ha < 0) {
      final m = -ha;
      if (m >= hFajr) {
        ph = PrayerPhase.isha;
      } else if (m >= h0) {
        ph = PrayerPhase.fajr;
      } else {
        ph = PrayerPhase.forenoon;
      }
    } else if (ha < hDhuhr) {
      ph = PrayerPhase.forenoon;
    } else if (ha < hAsr) {
      ph = PrayerPhase.dhuhr;
    } else if (ha < hMaghrib) {
      ph = PrayerPhase.asr;
    } else if (ha < hIsha) {
      ph = PrayerPhase.maghrib;
    } else {
      ph = PrayerPhase.isha;
    }
    return PhaseSample(ph, alt, high);
  }
}
