import 'dart:math' as math;
import 'astro_math.dart';

enum MoonPhaseName { newMoon, waxingCrescent, firstQuarter, waxingGibbous, full, waningGibbous, lastQuarter, waningCrescent }

/// Moon phase from the MEAN synodic month (accuracy ≈ ±0.5 day, i.e. a few hours' error in
/// "moon age"). Good for drawing and for "when is the next new / full moon" — NOT a replacement for
/// the official crescent-sighting authorities, which the UI says explicitly.
class MoonInfo {
  final double ageDays; // 0 .. 29.53
  final double fraction; // 0..1 of the cycle
  final double illumination; // 0..1
  final MoonPhaseName phase;
  const MoonInfo(this.ageDays, this.fraction, this.illumination, this.phase);

  bool get waxing => fraction < 0.5;
}

class Moon {
  Moon._();

  static const synodic = 29.530588853;
  static const _epoch = 2451550.1; // new moon of 6 Jan 2000 18:14 UTC

  static MoonInfo at(DateTime t) {
    final age = _mod(Astro.julian(t.toUtc()) - _epoch, synodic);
    final f = age / synodic;
    final ill = (1 - math.cos(2 * math.pi * f)) / 2;
    final MoonPhaseName p;
    if (f < 0.03 || f >= 0.97) {
      p = MoonPhaseName.newMoon;
    } else if (f < 0.22) {
      p = MoonPhaseName.waxingCrescent;
    } else if (f < 0.28) {
      p = MoonPhaseName.firstQuarter;
    } else if (f < 0.47) {
      p = MoonPhaseName.waxingGibbous;
    } else if (f < 0.53) {
      p = MoonPhaseName.full;
    } else if (f < 0.72) {
      p = MoonPhaseName.waningGibbous;
    } else if (f < 0.78) {
      p = MoonPhaseName.lastQuarter;
    } else {
      p = MoonPhaseName.waningCrescent;
    }
    return MoonInfo(age, f, ill, p);
  }

  static double _mod(double a, double m) => a - m * (a / m).floorToDouble();

  /// Next conjunction (new moon) after [t].
  static DateTime nextNewMoon(DateTime t) {
    final age = at(t).ageDays;
    return t.add(Duration(minutes: ((synodic - age) * 24 * 60).round()));
  }

  /// Next full moon after [t].
  static DateTime nextFullMoon(DateTime t) {
    final age = at(t).ageDays;
    final toFull = _mod(synodic / 2 - age, synodic);
    return t.add(Duration(minutes: (toFull * 24 * 60).round()));
  }

  /// Rough age of the Moon (hours since the mean conjunction) at [sunset].
  static double ageHoursAt(DateTime sunset) => at(sunset).ageDays * 24;

  static String phaseName(MoonPhaseName p, bool ar) => switch (p) {
        MoonPhaseName.newMoon => ar ? 'محاق (قمر جديد)' : 'New moon',
        MoonPhaseName.waxingCrescent => ar ? 'هلال متزايد' : 'Waxing crescent',
        MoonPhaseName.firstQuarter => ar ? 'التربيع الأول' : 'First quarter',
        MoonPhaseName.waxingGibbous => ar ? 'أحدب متزايد' : 'Waxing gibbous',
        MoonPhaseName.full => ar ? 'بدر' : 'Full moon',
        MoonPhaseName.waningGibbous => ar ? 'أحدب متناقص' : 'Waning gibbous',
        MoonPhaseName.lastQuarter => ar ? 'التربيع الأخير' : 'Last quarter',
        MoonPhaseName.waningCrescent => ar ? 'هلال متناقص' : 'Waning crescent',
      };
}
