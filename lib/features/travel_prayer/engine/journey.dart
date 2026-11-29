import 'dart:math' as math;
import 'geo.dart';
import 'prayer_phase.dart';

enum JourneyKind { flight, ground }

/// Which "sky" decides the prayer times during the trip. Scholars differ on this, so the app
/// lets the traveller pick the basis their own scholar / fatwa authority follows.
enum TimeBasis {
  /// The place directly beneath the aircraft (moves with the plane).
  aircraft,

  /// What is actually visible from the aircraft's altitude (the Sun stays in view longer).
  visible,

  /// The departure city's timetable for the whole trip.
  origin,

  /// The destination city's timetable for the whole trip.
  destination,
}

/// A planned trip: where, when, how long — and the shape of the airborne part for a flight.
class Journey {
  final JourneyKind kind;
  final GeoPoint from;
  final GeoPoint to;

  /// Scheduled departure (gate / door) and arrival, in UTC.
  final DateTime departUtc;
  final Duration block;

  /// Minutes between the scheduled departure and wheels-up, and between touchdown and arrival.
  final int taxiOutMin;
  final int taxiInMin;

  final GreatCircle path;

  Journey({
    required this.kind,
    required this.from,
    required this.to,
    required DateTime departUtc,
    required this.block,
  })  : departUtc = departUtc.toUtc(),
        path = GreatCircle(from, to),
        taxiOutMin = kind == JourneyKind.flight ? (block.inMinutes >= 120 ? 15 : 10) : 0,
        taxiInMin = kind == JourneyKind.flight ? (block.inMinutes >= 120 ? 8 : 5) : 0;

  DateTime get arriveUtc => departUtc.add(block);

  /// Wheels-up / wheels-down (for a ground trip: simply the departure and arrival).
  DateTime get airborneStart => departUtc.add(Duration(minutes: taxiOutMin));
  DateTime get airborneEnd => arriveUtc.subtract(Duration(minutes: taxiInMin));

  Duration get airborne {
    final d = airborneEnd.difference(airborneStart);
    return d.isNegative ? Duration.zero : d;
  }

  double get distanceKm => path.distanceKm;

  /// 0..1 progress along the path (0 before take-off / on the ground at the origin).
  double progressAt(DateTime utc) {
    final a = airborneStart, b = airborneEnd;
    if (!utc.isAfter(a)) return 0;
    if (!utc.isBefore(b)) return 1;
    final total = b.difference(a).inMicroseconds;
    if (total <= 0) return 1;
    return utc.difference(a).inMicroseconds / total;
  }

  GeoPoint positionAt(DateTime utc) => path.at(progressAt(utc));

  double headingAt(DateTime utc) => path.headingAt(progressAt(utc));

  /// Cruise altitude (m) by flight length: short hops never reach 35 000 ft.
  double get cruiseAltitudeM {
    final m = block.inMinutes;
    if (kind != JourneyKind.flight) return 0;
    if (m < 60) return 6000;
    if (m < 120) return 9000;
    return 10700;
  }

  /// Height above the ground (m): a simple climb → cruise → descent profile.
  double altitudeAt(DateTime utc) {
    if (kind != JourneyKind.flight) return 0;
    final a = airborneStart, b = airborneEnd;
    if (!utc.isAfter(a) || !utc.isBefore(b)) return 0;
    final totalMin = b.difference(a).inSeconds / 60;
    final ramp = math.min(25.0, totalMin * 0.3); // minutes to climb / descend
    final sinceUp = utc.difference(a).inSeconds / 60;
    final toGo = b.difference(utc).inSeconds / 60;
    final f = math.min(1.0, math.min(sinceUp / ramp, toGo / ramp));
    return cruiseAltitudeM * f;
  }
}

/// One continuous stretch of the same [PrayerPhase].
class PhaseSpan {
  final PrayerPhase phase;
  final DateTime startUtc;
  final DateTime endUtc;

  /// The scan window cut this span (so the real start / end lies outside it).
  final bool startsAtScanEdge;
  final bool endsAtScanEdge;

  /// Fajr/Isha used the high-latitude fallback somewhere in this span.
  final bool highLatitude;

  const PhaseSpan({
    required this.phase,
    required this.startUtc,
    required this.endUtc,
    this.startsAtScanEdge = false,
    this.endsAtScanEdge = false,
    this.highLatitude = false,
  });

  Duration get length => endUtc.difference(startUtc);
}

/// Walks through time and records every moment the prayer window changes.
class PhaseScanner {
  final Journey journey;
  final PhaseCalc calc;
  final TimeBasis basis;

  const PhaseScanner({required this.journey, required this.calc, required this.basis});

  GeoPoint _calcPoint(DateTime t) {
    switch (basis) {
      case TimeBasis.origin:
        return journey.from;
      case TimeBasis.destination:
        return journey.to;
      case TimeBasis.aircraft:
      case TimeBasis.visible:
        return journey.positionAt(t);
    }
  }

  double _elevation(DateTime t) => basis == TimeBasis.visible ? journey.altitudeAt(t) : 0;

  PhaseSample sampleAt(DateTime t) => calc.at(_calcPoint(t), t, elevationM: _elevation(t));

  /// Phase spans covering [fromUtc, toUtc]. Transitions are refined by bisection to well under a second.
  List<PhaseSpan> scan(DateTime fromUtc, DateTime toUtc, {Duration step = const Duration(minutes: 2)}) {
    final spans = <PhaseSpan>[];
    var t0 = fromUtc.toUtc();
    final end = toUtc.toUtc();
    var s0 = sampleAt(t0);
    var spanStart = t0;
    var spanHigh = s0.highLatitude;
    var startEdge = true;

    while (t0.isBefore(end)) {
      var t1 = t0.add(step);
      if (t1.isAfter(end)) t1 = end;
      final s1 = sampleAt(t1);
      if (s1.phase != s0.phase) {
        // bisect for the exact transition inside (t0, t1]
        var lo = t0, hi = t1;
        for (var i = 0; i < 14; i++) {
          final mid = lo.add(Duration(microseconds: hi.difference(lo).inMicroseconds ~/ 2));
          if (sampleAt(mid).phase == s0.phase) {
            lo = mid;
          } else {
            hi = mid;
          }
        }
        spans.add(PhaseSpan(
          phase: s0.phase,
          startUtc: spanStart,
          endUtc: hi,
          startsAtScanEdge: startEdge,
          highLatitude: spanHigh,
        ));
        startEdge = false;
        spanStart = hi;
        spanHigh = s1.highLatitude;
      } else {
        spanHigh = spanHigh || s1.highLatitude;
      }
      s0 = s1;
      t0 = t1;
    }
    spans.add(PhaseSpan(
      phase: s0.phase,
      startUtc: spanStart,
      endUtc: end,
      startsAtScanEdge: startEdge,
      endsAtScanEdge: true,
      highLatitude: spanHigh,
    ));
    return spans;
  }
}
