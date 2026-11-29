import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../engine/geo.dart';
import '../engine/journey.dart';
import '../engine/travel_planner.dart';

/// A city / airport picked for the trip, with the UTC offset used to read its clock.
class TripPlace {
  final String name;
  final double lat;
  final double lng;

  /// Minutes EAST of UTC at the travel date.
  final int offsetMin;

  /// True while the offset is only a guess (the user is asked to verify it).
  final bool offsetEstimated;

  const TripPlace({
    required this.name,
    required this.lat,
    required this.lng,
    required this.offsetMin,
    this.offsetEstimated = false,
  });

  GeoPoint get point => GeoPoint(lat, lng);

  TripPlace copyWith({String? name, int? offsetMin, bool? offsetEstimated}) => TripPlace(
        name: name ?? this.name,
        lat: lat,
        lng: lng,
        offsetMin: offsetMin ?? this.offsetMin,
        offsetEstimated: offsetEstimated ?? this.offsetEstimated,
      );

  Map<String, dynamic> toJson() =>
      {'n': name, 'la': lat, 'ln': lng, 'o': offsetMin, 'e': offsetEstimated};

  factory TripPlace.fromJson(Map<String, dynamic> j) => TripPlace(
        name: j['n'] as String,
        lat: (j['la'] as num).toDouble(),
        lng: (j['ln'] as num).toDouble(),
        offsetMin: (j['o'] as num).toInt(),
        offsetEstimated: j['e'] as bool? ?? false,
      );

  /// "+2", "-5", "+5:30"
  static String offsetLabel(int minutes) {
    final sign = minutes < 0 ? '-' : '+';
    final a = minutes.abs();
    final h = a ~/ 60, m = a % 60;
    return 'UTC$sign$h${m == 0 ? '' : ':${m.toString().padLeft(2, '0')}'}';
  }
}

/// The trip the user entered. [departLocal] is a WALL-CLOCK time at the origin stored in a UTC-flagged
/// DateTime (only its fields matter), which avoids every device-timezone / DST-gap surprise.
class TravelTrip {
  final JourneyKind kind;
  final TripPlace? from;
  final TripPlace? to;
  final DateTime departLocal;
  final int blockMinutes;
  final bool blockEstimated;

  const TravelTrip({
    required this.kind,
    required this.from,
    required this.to,
    required this.departLocal,
    required this.blockMinutes,
    this.blockEstimated = true,
  });

  factory TravelTrip.empty() {
    final n = DateTime.now().add(const Duration(hours: 3));
    return TravelTrip(
      kind: JourneyKind.flight,
      from: null,
      to: null,
      departLocal: DateTime.utc(n.year, n.month, n.day, n.hour, (n.minute ~/ 5) * 5),
      blockMinutes: 180,
    );
  }

  bool get ready => from != null && to != null && blockMinutes > 0;

  DateTime? get departUtc => from == null ? null : departLocal.subtract(Duration(minutes: from!.offsetMin));
  DateTime? get arriveUtc => departUtc?.add(Duration(minutes: blockMinutes));

  /// Wall-clock arrival at the destination (UTC-flagged, fields only).
  DateTime? get arriveLocal => (arriveUtc == null || to == null) ? null : arriveUtc!.add(Duration(minutes: to!.offsetMin));

  Journey? toJourney() {
    if (!ready) return null;
    return Journey(
      kind: kind,
      from: from!.point,
      to: to!.point,
      departUtc: departUtc!,
      block: Duration(minutes: blockMinutes),
    );
  }

  /// A sensible default duration from the distance (flight ≈ 820 km/h + 30 min, ground ≈ 75 km/h).
  static int estimateMinutes(JourneyKind kind, double km) {
    final m = kind == JourneyKind.flight ? (km / 820 * 60 + 35) : (km / 75 * 60);
    final r = (m / 5).round() * 5;
    return r < 15 ? 15 : r;
  }

  TravelTrip copyWith({
    JourneyKind? kind,
    TripPlace? from,
    TripPlace? to,
    bool clearFrom = false,
    bool clearTo = false,
    DateTime? departLocal,
    int? blockMinutes,
    bool? blockEstimated,
  }) =>
      TravelTrip(
        kind: kind ?? this.kind,
        from: clearFrom ? null : (from ?? this.from),
        to: clearTo ? null : (to ?? this.to),
        departLocal: departLocal ?? this.departLocal,
        blockMinutes: blockMinutes ?? this.blockMinutes,
        blockEstimated: blockEstimated ?? this.blockEstimated,
      );

  Map<String, dynamic> toJson() => {
        'k': kind.index,
        'f': from?.toJson(),
        't': to?.toJson(),
        'd': departLocal.millisecondsSinceEpoch,
        'b': blockMinutes,
        'be': blockEstimated,
      };

  factory TravelTrip.fromJson(Map<String, dynamic> j) => TravelTrip(
        kind: JourneyKind.values[((j['k'] as num?)?.toInt() ?? 0).clamp(0, JourneyKind.values.length - 1)],
        from: j['f'] == null ? null : TripPlace.fromJson((j['f'] as Map).cast<String, dynamic>()),
        to: j['t'] == null ? null : TripPlace.fromJson((j['t'] as Map).cast<String, dynamic>()),
        departLocal: DateTime.fromMillisecondsSinceEpoch((j['d'] as num).toInt(), isUtc: true),
        blockMinutes: (j['b'] as num).toInt(),
        blockEstimated: j['be'] as bool? ?? false,
      );
}

/// User options of the feature.
class TravelSettings {
  final TravelSchool school;
  final TimeBasis basis;
  final int stayDays;
  final bool airportStart;

  /// false = show times on the departure clock, true = on the destination clock.
  final bool destinationClock;
  final bool reminders;

  const TravelSettings({
    this.school = TravelSchool.jumhur,
    this.basis = TimeBasis.aircraft,
    this.stayDays = 3,
    this.airportStart = false,
    this.destinationClock = false,
    this.reminders = false,
  });

  TravelSettings copyWith({
    TravelSchool? school,
    TimeBasis? basis,
    int? stayDays,
    bool? airportStart,
    bool? destinationClock,
    bool? reminders,
  }) =>
      TravelSettings(
        school: school ?? this.school,
        basis: basis ?? this.basis,
        stayDays: stayDays ?? this.stayDays,
        airportStart: airportStart ?? this.airportStart,
        destinationClock: destinationClock ?? this.destinationClock,
        reminders: reminders ?? this.reminders,
      );

  Map<String, dynamic> toJson() => {
        's': school.index,
        'b': basis.index,
        'd': stayDays,
        'a': airportStart,
        'c': destinationClock,
        'r': reminders,
      };

  factory TravelSettings.fromJson(Map<String, dynamic> j) => TravelSettings(
        school: TravelSchool.values[((j['s'] as num?)?.toInt() ?? 0).clamp(0, TravelSchool.values.length - 1)],
        basis: TimeBasis.values[((j['b'] as num?)?.toInt() ?? 0).clamp(0, TimeBasis.values.length - 1)],
        stayDays: ((j['d'] as num?)?.toInt() ?? 3).clamp(0, 365),
        airportStart: j['a'] as bool? ?? false,
        destinationClock: j['c'] as bool? ?? false,
        reminders: j['r'] as bool? ?? false,
      );
}

class TravelStore {
  TravelStore._();
  static const _tripKey = 'travel_prayer_trip_v1';
  static const _setKey = 'travel_prayer_settings_v1';

  static Future<TravelTrip?> loadTrip() async {
    try {
      final p = await SharedPreferences.getInstance();
      final raw = p.getString(_tripKey);
      if (raw == null) return null;
      return TravelTrip.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>());
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveTrip(TravelTrip t) async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_tripKey, jsonEncode(t.toJson()));
    } catch (_) {}
  }

  static Future<TravelSettings> loadSettings() async {
    try {
      final p = await SharedPreferences.getInstance();
      final raw = p.getString(_setKey);
      if (raw == null) return const TravelSettings();
      return TravelSettings.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>());
    } catch (_) {
      return const TravelSettings();
    }
  }

  static Future<void> saveSettings(TravelSettings s) async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_setKey, jsonEncode(s.toJson()));
    } catch (_) {}
  }
}
