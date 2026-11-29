import 'package:google_maps_flutter/google_maps_flutter.dart';

class Mosque {
  final String id;
  final String name; // may be empty → UI shows the localized "Mosque"
  final String? address;
  final double lat;
  final double lng;
  final double distanceM; // straight line from the user
  const Mosque({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.distanceM,
    this.address,
  });

  LatLng get latLng => LatLng(lat, lng);
}

class WalkRoute {
  final List<LatLng> points;
  final double distanceM;
  final int durationSec;

  /// true when no routing service answered: a straight line + estimated walking time.
  final bool estimated;
  const WalkRoute({
    required this.points,
    required this.distanceM,
    required this.durationSec,
    this.estimated = false,
  });
}
