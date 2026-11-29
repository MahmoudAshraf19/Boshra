import 'dart:math' as math;
import 'geo.dart';
import 'journey.dart';
import 'prayer_phase.dart';

/// The two broad positions on travel rules this tool supports.
enum TravelSchool {
  /// Maliki · Shafi'i · Hanbali — shorten AND combine are allowed for a traveller.
  jumhur,

  /// Hanafi — shorten only (no combining outside Arafah / Muzdalifah).
  hanafi,
}

/// Rules of thumb used by the planner. They are guidance only — the traveller should follow the
/// opinion of their own scholar / fatwa authority.
class TravelRules {
  TravelRules._();

  /// 4 burd ≈ 80.64 km (usually rounded to 81 km).
  static const double jumhurKm = 80.64;

  /// 3 stages ≈ 48 miles ≈ 77.25 km (the figure most Hanafi references use).
  static const double hanafiKm = 77.25;

  /// Intending to stay this many days or more at the destination ends the traveller status.
  static const int jumhurStayDays = 4;
  static const int hanafiStayDays = 15;

  static double thresholdKm(TravelSchool s) => s == TravelSchool.hanafi ? hanafiKm : jumhurKm;
  static int stayThresholdDays(TravelSchool s) => s == TravelSchool.hanafi ? hanafiStayDays : jumhurStayDays;
  static bool canCombine(TravelSchool s) => s == TravelSchool.jumhur;

  /// Dhuhr, Asr and Isha are 4 rak'ahs and can be shortened to 2.
  static bool isShortenable(int prayer) => prayer == 1 || prayer == 2 || prayer == 4;
}

/// Why combining is (not) available for a pair.
enum JamReason { ok, hanafi, distance, notTraveling }

/// What the planner suggests for a pair of prayers (Dhuhr+Asr, Maghrib+Isha).
enum JamChoice { separate, taqdim, takhir }

/// Where, relative to the trip, a prayer window opens.
enum OpensAt { beforeDeparture, inFlight, afterLanding }

/// Travel status and the rulings that follow from it.
class Ruling {
  final double distanceKm;
  final double thresholdKm;

  /// The trip is long enough for the traveller's concessions.
  final bool distanceEligible;

  /// Ground trips only: the straight line is under the limit but the real road may be over it.
  final bool borderline;

  final bool residentAtDestination;
  final bool canCombine;
  final DateTime travelStartUtc;

  /// null = still a traveller after arrival (short stay).
  final DateTime? travelEndUtc;

  const Ruling({
    required this.distanceKm,
    required this.thresholdKm,
    required this.distanceEligible,
    required this.borderline,
    required this.residentAtDestination,
    required this.canCombine,
    required this.travelStartUtc,
    required this.travelEndUtc,
  });

  bool isTravelerAt(DateTime t) =>
      !t.isBefore(travelStartUtc) && (travelEndUtc == null || t.isBefore(travelEndUtc!));
}

/// One prayer window that touches the trip.
class PrayerEntry {
  /// 0..4 = Fajr, Dhuhr, Asr, Maghrib, Isha.
  final int prayer;
  final DateTime startUtc;
  final DateTime endUtc;
  final bool startKnown;
  final bool endKnown;
  final bool highLatitude;

  final OpensAt opensAt;

  /// Position of the aircraft / vehicle when the window opens (0..1 along the path).
  final double startProgress;
  final GeoPoint startPoint;

  /// How long the window overlaps the airborne (or moving) part of the trip.
  final Duration inAir;

  /// Time left in the window after arrival (zero when it closes before arrival).
  final Duration leftAfterLanding;

  /// Time of the window already open when the trip starts (zero when it opens later).
  final Duration openBeforeDeparture;

  /// The window closes before the traveller could pray after landing (< 45 min left).
  final bool mustPrayBeforeLanding;

  /// Concessions that apply: the prayer is 4 rak'ahs, the trip qualifies and the traveller is on the
  /// road for part of the window. [travelerFromUtc] = first moment the shortening applies.
  final bool shortenable;
  final DateTime? travelerFromUtc;

  /// Qibla while in the air (null when the window never touches the moving part).
  final DateTime? qiblaAtUtc;
  final GeoPoint? qiblaPoint;
  final double? qiblaBearing;
  final double? heading;
  final double? qiblaRelative;
  final double? kaabaKm;

  const PrayerEntry({
    required this.prayer,
    required this.startUtc,
    required this.endUtc,
    required this.startKnown,
    required this.endKnown,
    required this.highLatitude,
    required this.opensAt,
    required this.startProgress,
    required this.startPoint,
    required this.inAir,
    required this.leftAfterLanding,
    required this.openBeforeDeparture,
    required this.mustPrayBeforeLanding,
    required this.shortenable,
    required this.travelerFromUtc,
    required this.qiblaAtUtc,
    required this.qiblaPoint,
    required this.qiblaBearing,
    required this.heading,
    required this.qiblaRelative,
    required this.kaabaKm,
  });

  Duration get length => endUtc.difference(startUtc);
}

/// Dhuhr + Asr or Maghrib + Isha, and what combining would look like on this trip.
class PairPlan {
  /// 1 = Dhuhr+Asr, 3 = Maghrib+Isha.
  final int firstPrayer;
  final DateTime firstStartUtc;
  final DateTime firstEndUtc; // = second prayer's start
  final DateTime secondEndUtc;
  final JamReason reason;

  /// Moments when you may pray both (taqdim, in the first window) / pray the first late (ta'khir, in the second).
  final DateTime? taqdimFrom;
  final DateTime? taqdimTo;
  final DateTime? takhirFrom;
  final DateTime? takhirTo;

  final JamChoice recommended;

  /// Minutes of each window spent as a traveller (decides what is practical).
  final int travelMinutesFirst;
  final int travelMinutesSecond;

  const PairPlan({
    required this.firstPrayer,
    required this.firstStartUtc,
    required this.firstEndUtc,
    required this.secondEndUtc,
    required this.reason,
    required this.taqdimFrom,
    required this.taqdimTo,
    required this.takhirFrom,
    required this.takhirTo,
    required this.recommended,
    required this.travelMinutesFirst,
    required this.travelMinutesSecond,
  });

  bool get eligible => reason == JamReason.ok;
}

/// Everything the screen needs.
class TravelPlan {
  final Journey journey;
  final TimeBasis basis;
  final TravelSchool school;
  final Ruling ruling;
  final DateTime scanFrom;
  final DateTime scanTo;
  final List<PhaseSpan> spans;
  final List<PrayerEntry> entries;
  final List<PairPlan> pairs;

  /// Fajr/Isha needed the high-latitude fallback somewhere along the trip.
  final bool highLatitude;

  /// Polar day / night: prayer times can't be derived from the sun on part of the route.
  final bool undetermined;

  /// The Sun reappears / sets out of order (visible-horizon basis while climbing or descending).
  final bool reentry;

  const TravelPlan({
    required this.journey,
    required this.basis,
    required this.school,
    required this.ruling,
    required this.scanFrom,
    required this.scanTo,
    required this.spans,
    required this.entries,
    required this.pairs,
    required this.highLatitude,
    required this.undetermined,
    required this.reentry,
  });

  PhaseSpan? spanAt(DateTime t) {
    for (final s in spans) {
      if (!t.isBefore(s.startUtc) && t.isBefore(s.endUtc)) return s;
    }
    return null;
  }
}

class TravelPlanner {
  TravelPlanner._();

  /// How long after landing a traveller realistically needs before they can pray
  /// (immigration, baggage, transfer) — much shorter for a ground trip.
  static const Duration landingBuffer = Duration(minutes: 45);
  static const Duration groundBuffer = Duration(minutes: 10);

  /// Windows shorter than this overlap with the trip are ignored.
  static const Duration minOverlap = Duration(minutes: 5);

  static Duration _overlap(DateTime a0, DateTime a1, DateTime b0, DateTime b1) {
    final s = a0.isAfter(b0) ? a0 : b0;
    final e = a1.isBefore(b1) ? a1 : b1;
    return e.isAfter(s) ? e.difference(s) : Duration.zero;
  }

  static PrayerPhase _next(PrayerPhase p) {
    switch (p) {
      case PrayerPhase.fajr:
        return PrayerPhase.forenoon;
      case PrayerPhase.forenoon:
        return PrayerPhase.dhuhr;
      case PrayerPhase.dhuhr:
        return PrayerPhase.asr;
      case PrayerPhase.asr:
        return PrayerPhase.maghrib;
      case PrayerPhase.maghrib:
        return PrayerPhase.isha;
      case PrayerPhase.isha:
        return PrayerPhase.fajr;
      case PrayerPhase.undetermined:
        return PrayerPhase.undetermined;
    }
  }

  static TravelPlan build({
    required Journey journey,
    required PhaseCalc calc,
    required TimeBasis basis,
    required TravelSchool school,
    required int stayDays,
    bool travelStartsAtAirport = false,
  }) {
    final dep = journey.departUtc, arr = journey.arriveUtc;
    final air0 = journey.airborneStart, air1 = journey.airborneEnd;

    // ---- travel status -------------------------------------------------------------------
    final dist = journey.distanceKm;
    final threshold = TravelRules.thresholdKm(school);
    final eligible = dist >= threshold;
    final resident = stayDays >= TravelRules.stayThresholdDays(school);
    final travelStart = (travelStartsAtAirport && journey.kind == JourneyKind.flight)
        ? dep.subtract(const Duration(hours: 2))
        : air0;
    final ruling = Ruling(
      distanceKm: dist,
      thresholdKm: threshold,
      distanceEligible: eligible,
      borderline: journey.kind == JourneyKind.ground && !eligible && dist >= threshold * 0.7,
      residentAtDestination: resident,
      canCombine: TravelRules.canCombine(school),
      travelStartUtc: travelStart,
      travelEndUtc: resident ? arr : null,
    );
    // Far-future end for "still a traveller" so overlap maths stays simple.
    final travelEnd = ruling.travelEndUtc ?? arr.add(const Duration(days: 30));

    // ---- scan ----------------------------------------------------------------------------
    final scanFrom = dep.subtract(const Duration(hours: 16));
    final scanTo = arr.add(const Duration(hours: 16));
    final scanner = PhaseScanner(journey: journey, calc: calc, basis: basis);
    final spans = scanner.scan(scanFrom, scanTo);

    var high = false, undetermined = false, reentry = false;
    for (var i = 0; i < spans.length; i++) {
      final s = spans[i];
      final touches = _overlap(s.startUtc, s.endUtc, dep, arr) > Duration.zero;
      if (!touches) continue;
      if (s.highLatitude) high = true;
      if (s.phase == PrayerPhase.undetermined) undetermined = true;
      if (i + 1 < spans.length &&
          s.phase != PrayerPhase.undetermined &&
          spans[i + 1].phase != PrayerPhase.undetermined &&
          spans[i + 1].phase != _next(s.phase) &&
          spans[i + 1].startUtc.isBefore(arr.add(const Duration(minutes: 1)))) {
        reentry = true;
      }
    }

    final buffer = journey.kind == JourneyKind.flight ? landingBuffer : groundBuffer;

    // ---- one entry per prayer window touching the trip ---------------------------------------
    final entries = <PrayerEntry>[];
    for (final s in spans) {
      final idx = s.phase.prayerIndex;
      if (idx < 0) continue;
      if (_overlap(s.startUtc, s.endUtc, dep, arr) < minOverlap) continue;

      final inAir = _overlap(s.startUtc, s.endUtc, air0, air1);
      final left = s.endUtc.isAfter(arr) ? s.endUtc.difference(arr) : Duration.zero;
      final before = s.startUtc.isBefore(dep) ? dep.difference(s.startUtc) : Duration.zero;
      final opens = s.startUtc.isBefore(dep)
          ? OpensAt.beforeDeparture
          : (s.startUtc.isBefore(air1) ? OpensAt.inFlight : OpensAt.afterLanding);

      final travelerOverlap = _overlap(s.startUtc, s.endUtc, travelStart, travelEnd);
      final shorten = eligible && TravelRules.isShortenable(idx) && travelerOverlap >= const Duration(minutes: 1);
      final travelerFrom = travelerOverlap > Duration.zero
          ? (s.startUtc.isAfter(travelStart) ? s.startUtc : travelStart)
          : null;

      // Qibla a little after the in-air part of the window begins (the nose has settled by then).
      DateTime? qAt;
      GeoPoint? qPoint;
      double? qBear, head, rel, km;
      if (inAir > Duration.zero) {
        final from = s.startUtc.isAfter(air0) ? s.startUtc : air0;
        qAt = from.add(Duration(seconds: math.min(600, inAir.inSeconds ~/ 2)));
        qPoint = journey.positionAt(qAt);
        qBear = QiblaGeo.bearing(qPoint);
        head = journey.headingAt(qAt);
        rel = QiblaGeo.relativeToHeading(qBear, head);
        km = QiblaGeo.distanceKm(qPoint);
      }

      entries.add(PrayerEntry(
        prayer: idx,
        startUtc: s.startUtc,
        endUtc: s.endUtc,
        startKnown: !s.startsAtScanEdge,
        endKnown: !s.endsAtScanEdge,
        highLatitude: s.highLatitude,
        opensAt: opens,
        startProgress: journey.progressAt(s.startUtc),
        startPoint: journey.positionAt(s.startUtc),
        inAir: inAir,
        leftAfterLanding: left,
        openBeforeDeparture: before,
        mustPrayBeforeLanding: left < buffer,
        shortenable: shorten,
        travelerFromUtc: travelerFrom,
        qiblaAtUtc: qAt,
        qiblaPoint: qPoint,
        qiblaBearing: qBear,
        heading: head,
        qiblaRelative: rel,
        kaabaKm: km,
      ));
    }

    // ---- jam' pairs ------------------------------------------------------------------------
    final pairs = <PairPlan>[];
    for (var i = 0; i + 1 < spans.length; i++) {
      final a = spans[i], b = spans[i + 1];
      final isDA = a.phase == PrayerPhase.dhuhr && b.phase == PrayerPhase.asr;
      final isMI = a.phase == PrayerPhase.maghrib && b.phase == PrayerPhase.isha;
      if (!isDA && !isMI) continue;
      final touches = _overlap(a.startUtc, b.endUtc, dep, arr) >= minOverlap;
      if (!touches) continue;
      final p = _pair(
        firstPrayer: isDA ? 1 : 3,
        a: a,
        b: b,
        ruling: ruling,
        travelEnd: travelEnd,
      );
      if (p.reason != JamReason.notTraveling) pairs.add(p);
    }

    return TravelPlan(
      journey: journey,
      basis: basis,
      school: school,
      ruling: ruling,
      scanFrom: scanFrom,
      scanTo: scanTo,
      spans: spans,
      entries: entries,
      pairs: pairs,
      highLatitude: high,
      undetermined: undetermined,
      reentry: reentry,
    );
  }

  static PairPlan _pair({
    required int firstPrayer,
    required PhaseSpan a,
    required PhaseSpan b,
    required Ruling ruling,
    required DateTime travelEnd,
  }) {
    final tStart = ruling.travelStartUtc;
    final mA = _overlap(a.startUtc, a.endUtc, tStart, travelEnd).inMinutes;
    final mB = _overlap(b.startUtc, b.endUtc, tStart, travelEnd).inMinutes;

    // Taqdim: both prayers in the FIRST window, so you must be on the road during it.
    // Ta'khir: the first prayer is delayed into the SECOND window, so the journey must have begun
    // before the first window ended (otherwise it was already missed at home).
    final taqdimOk = mA >= 10;
    final takhirOk = mB >= 10 && tStart.isBefore(a.endUtc);

    JamReason reason = JamReason.ok;
    if (!ruling.canCombine) {
      reason = JamReason.hanafi;
    } else if (!ruling.distanceEligible) {
      reason = JamReason.distance;
    } else if (!taqdimOk && !takhirOk) {
      reason = JamReason.notTraveling;
    }

    DateTime? tqFrom, tqTo, tkFrom, tkTo;
    if (reason == JamReason.ok) {
      if (taqdimOk) {
        tqFrom = a.startUtc.isAfter(tStart) ? a.startUtc : tStart;
        tqTo = a.endUtc.isBefore(travelEnd) ? a.endUtc : travelEnd;
      }
      if (takhirOk) {
        tkFrom = b.startUtc.isAfter(tStart) ? b.startUtc : tStart;
        tkTo = b.endUtc.isBefore(travelEnd) ? b.endUtc : travelEnd;
      }
    }

    var choice = JamChoice.separate;
    if (reason == JamReason.ok) {
      if (mA >= 25 && mB >= 25) {
        choice = JamChoice.separate; // each prayer has a comfortable window of its own
      } else if (taqdimOk && mA >= 25) {
        choice = JamChoice.taqdim;
      } else if (takhirOk && mB >= 25) {
        choice = JamChoice.takhir;
      } else if (taqdimOk && (!takhirOk || mA >= mB)) {
        choice = JamChoice.taqdim;
      } else if (takhirOk) {
        choice = JamChoice.takhir;
      }
    }

    return PairPlan(
      firstPrayer: firstPrayer,
      firstStartUtc: a.startUtc,
      firstEndUtc: a.endUtc,
      secondEndUtc: b.endUtc,
      reason: reason,
      taqdimFrom: tqFrom,
      taqdimTo: tqTo,
      takhirFrom: tkFrom,
      takhirTo: tkTo,
      recommended: choice,
      travelMinutesFirst: mA,
      travelMinutesSecond: mB,
    );
  }
}
