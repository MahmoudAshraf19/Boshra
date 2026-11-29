import 'package:dio/dio.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/config/maps_config.dart';
import '../../../core/services/location_service.dart';
import '../../../core/utils/app_logger.dart';
import 'mosque_models.dart';

/// Finds mosques near a point and the walking route to one of them.
///
/// Mosques:  Google Places (New) Nearby Search  →  fallback: OpenStreetMap (Overpass, free).
/// Route:    Google Routes API (WALK)           →  fallback: OSRM foot profile  →  straight line.
///
/// Cost control: only "Pro"-tier Places fields are requested (no rating / opening hours, which
/// are billed as Enterprise), results are limited to the closest ones and the route is fetched
/// only for the mosque the user is looking at (and cached by the controller).
class MosqueService {
  MosqueService._();
  static final MosqueService instance = MosqueService._();

  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 8),
    receiveTimeout: const Duration(seconds: 12),
    validateStatus: (s) => s != null && s < 500,
    headers: {'User-Agent': 'Boshra/1.0 (nearest-mosque)'},
  ));

  Map<String, String> _gHeaders(String fieldMask) => {
        'Content-Type': 'application/json',
        'X-Goog-Api-Key': MapsConfig.restKey,
        'X-Goog-FieldMask': fieldMask,
        if (MapsConfig.androidCertSha1.isNotEmpty) ...{
          'X-Android-Package': MapsConfig.androidPackage,
          'X-Android-Cert': MapsConfig.androidCertSha1,
        },
      };

  // ------------------------------------------------------------------ mosques
  /// Closest mosques first. Widens the search 2 km → 5 km → 10 km until at least 3 are found.
  /// Throws only if every source failed (so the UI can show a retry state).
  Future<List<Mosque>> nearby(double lat, double lng, {required String lang}) async {
    var best = <Mosque>[];
    var anyOk = false;
    for (final r in const [2000.0, 5000.0, 10000.0]) {
      var list = await _places(lat, lng, r, lang);
      list ??= await _overpass(lat, lng, r, lang);
      if (list == null) continue;
      anyOk = true;
      best = list;
      if (list.length >= 3) break;
    }
    if (!anyOk) throw Exception('no mosque source reachable');
    best.sort((a, b) => a.distanceM.compareTo(b.distanceM));
    return best.take(15).toList();
  }

  double _meters(double la1, double ln1, double la2, double ln2) =>
      LocationService.distanceKm(la1, ln1, la2, ln2) * 1000;

  Future<List<Mosque>?> _places(double lat, double lng, double radius, String lang) async {
    if (!MapsConfig.enabled) return null;
    try {
      final r = await _dio.post(
        'https://places.googleapis.com/v1/places:searchNearby',
        options: Options(headers: _gHeaders('places.id,places.displayName,places.formattedAddress,places.location')),
        data: {
          'includedTypes': ['mosque'],
          'maxResultCount': 20,
          'rankPreference': 'DISTANCE',
          'languageCode': lang,
          'locationRestriction': {
            'circle': {
              'center': {'latitude': lat, 'longitude': lng},
              'radius': radius,
            },
          },
        },
      );
      if (r.statusCode != 200 || r.data is! Map) {
        appLog('Mosques nearby ${r.statusCode}: ${r.data}');
        return null;
      }
      final out = <Mosque>[];
      for (final p in (r.data['places'] as List? ?? const [])) {
        final m = p as Map;
        final loc = m['location'] as Map?;
        if (loc == null) continue;
        final la = (loc['latitude'] as num).toDouble();
        final ln = (loc['longitude'] as num).toDouble();
        out.add(Mosque(
          id: m['id']?.toString() ?? '$la,$ln',
          name: (m['displayName'] as Map?)?['text']?.toString() ?? '',
          address: m['formattedAddress']?.toString(),
          lat: la,
          lng: ln,
          distanceM: _meters(lat, lng, la, ln),
        ));
      }
      return out;
    } catch (e) {
      appLog('Mosques nearby failed: $e');
      return null;
    }
  }

  Future<List<Mosque>?> _overpass(double lat, double lng, double radius, String lang) async {
    try {
      final a = 'around:${radius.round()},$lat,$lng';
      final q = '[out:json][timeout:15];('
          'node["amenity"="place_of_worship"]["religion"="muslim"]($a);'
          'way["amenity"="place_of_worship"]["religion"="muslim"]($a);'
          'node["building"="mosque"]($a);way["building"="mosque"]($a););out center 60;';
      final r = await _dio.post(
        'https://overpass-api.de/api/interpreter',
        data: {'data': q},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      if (r.statusCode != 200 || r.data is! Map) return null;
      final seen = <String>{};
      final out = <Mosque>[];
      for (final e in (r.data['elements'] as List? ?? const [])) {
        final m = e as Map;
        final c = (m['center'] as Map?) ?? m;
        if (c['lat'] == null || c['lon'] == null) continue;
        final la = (c['lat'] as num).toDouble();
        final ln = (c['lon'] as num).toDouble();
        final id = 'osm_${m['type']}_${m['id']}';
        if (!seen.add(id)) continue;
        final tags = (m['tags'] as Map?)?.cast<String, dynamic>() ?? const {};
        final name = (tags['name:$lang'] ?? tags['name'] ?? tags['name:ar'] ?? tags['name:en'] ?? '').toString();
        final addr = [tags['addr:street'], tags['addr:city']].whereType<Object>().join('، ');
        out.add(Mosque(
          id: id,
          name: name,
          address: addr.isEmpty ? null : addr,
          lat: la,
          lng: ln,
          distanceM: _meters(lat, lng, la, ln),
        ));
      }
      return out;
    } catch (e) {
      appLog('Overpass failed: $e');
      return null;
    }
  }

  // -------------------------------------------------------------------- route
  Future<WalkRoute> walkRoute(LatLng from, LatLng to, {required String lang}) async {
    final g = await _googleRoute(from, to, lang);
    if (g != null) return g;
    final o = await _osrmRoute(from, to);
    if (o != null) return o;
    final d = _meters(from.latitude, from.longitude, to.latitude, to.longitude) * 1.3;
    return WalkRoute(points: [from, to], distanceM: d, durationSec: (d / 1.35).round(), estimated: true);
  }

  Future<WalkRoute?> _googleRoute(LatLng a, LatLng b, String lang) async {
    if (!MapsConfig.enabled) return null;
    try {
      Map<String, dynamic> pt(LatLng p) => {
            'location': {
              'latLng': {'latitude': p.latitude, 'longitude': p.longitude}
            }
          };
      final r = await _dio.post(
        'https://routes.googleapis.com/directions/v2:computeRoutes',
        options: Options(headers: _gHeaders('routes.duration,routes.distanceMeters,routes.polyline.encodedPolyline')),
        data: {'origin': pt(a), 'destination': pt(b), 'travelMode': 'WALK', 'languageCode': lang, 'units': 'METRIC'},
      );
      if (r.statusCode != 200 || r.data is! Map) {
        appLog('Routes API ${r.statusCode}: ${r.data}');
        return null;
      }
      final routes = r.data['routes'] as List?;
      if (routes == null || routes.isEmpty) return null;
      final m = routes.first as Map;
      final enc = (m['polyline'] as Map?)?['encodedPolyline']?.toString();
      if (enc == null) return null;
      final pts = _decode(enc);
      if (pts.length < 2) return null;
      final secs = double.tryParse((m['duration'] ?? '0').toString().replaceAll('s', '')) ?? 0;
      return WalkRoute(points: pts, distanceM: (m['distanceMeters'] as num?)?.toDouble() ?? 0, durationSec: secs.round());
    } catch (e) {
      appLog('Routes API failed: $e');
      return null;
    }
  }

  Future<WalkRoute?> _osrmRoute(LatLng a, LatLng b) async {
    try {
      final r = await _dio.get(
        'https://routing.openstreetmap.de/routed-foot/route/v1/foot/'
        '${a.longitude},${a.latitude};${b.longitude},${b.latitude}?overview=full&geometries=geojson',
      );
      if (r.statusCode != 200 || r.data is! Map) return null;
      final routes = r.data['routes'] as List?;
      if (routes == null || routes.isEmpty) return null;
      final m = routes.first as Map;
      final coords = ((m['geometry'] as Map)['coordinates'] as List)
          .map((c) => LatLng((c[1] as num).toDouble(), (c[0] as num).toDouble()))
          .toList();
      if (coords.length < 2) return null;
      return WalkRoute(
        points: coords,
        distanceM: (m['distance'] as num).toDouble(),
        durationSec: (m['duration'] as num).round(),
      );
    } catch (e) {
      appLog('OSRM failed: $e');
      return null;
    }
  }

  /// Google encoded-polyline decoder.
  List<LatLng> _decode(String s) {
    final out = <LatLng>[];
    var i = 0, lat = 0, lng = 0;
    while (i < s.length) {
      for (final isLat in [true, false]) {
        var shift = 0, result = 0, b;
        do {
          b = s.codeUnitAt(i++) - 63;
          result |= (b & 0x1f) << shift;
          shift += 5;
        } while (b >= 0x20);
        final d = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
        if (isLat) {
          lat += d;
        } else {
          lng += d;
        }
      }
      out.add(LatLng(lat / 1e5, lng / 1e5));
    }
    return out;
  }
}
