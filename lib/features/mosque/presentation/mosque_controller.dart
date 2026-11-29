import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/services/location_service.dart';
import '../../../core/utils/app_logger.dart';
import '../data/mosque_models.dart';
import '../data/mosque_service.dart';

enum MosqueState { locating, gpsOff, permDenied, searching, ready, empty, error }

/// State of the "Nearest mosque" screen: current location → nearby mosques → walking route of the
/// selected mosque (cached per mosque so swiping back and forth is instant).
class MosqueController extends ChangeNotifier {
  MosqueController({required this.lang});
  final String lang;

  MosqueState state = MosqueState.locating;
  LatLng? me;
  bool approximate = false;
  bool gpsGranted = false;
  bool permForever = false;
  LatLng initialCenter = const LatLng(30.0444, 31.2357);

  List<Mosque> mosques = const [];
  int selected = 0;
  WalkRoute? route;
  bool routeLoading = false;

  final Map<String, WalkRoute> _cache = {};
  int _seq = 0;
  int _routeSeq = 0;
  bool _disposed = false;

  Mosque? get current => mosques.isEmpty ? null : mosques[selected];

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Future<void> init() async {
    try {
      // cached position only: the map opens in the right country instead of flashing a default one
      final c = await LocationService().resolve(allowGps: false);
      initialCenter = LatLng(c.lat, c.lng);
      _notify();
    } catch (_) {}
    await load();
  }

  /// Asks for location permission directly inside the app first.
  /// Shows the OS in-app permission dialog without kicking the user to device settings.
  Future<void> requestPermissionAndLoad() async {
    state = MosqueState.locating;
    _notify();

    try {
      final perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.whileInUse || perm == LocationPermission.always) {
        gpsGranted = true;
        permForever = false;
        final serviceOn = await Geolocator.isLocationServiceEnabled();
        if (!serviceOn) {
          state = MosqueState.gpsOff;
          _notify();
          await Geolocator.openLocationSettings();
          return;
        }
        await load();
        return;
      }
      if (perm == LocationPermission.deniedForever) {
        permForever = true;
        state = MosqueState.permDenied;
        _notify();
        await Geolocator.openAppSettings();
        return;
      }
    } catch (e) {
      appLog('requestPermissionAndLoad error: $e');
    }

    await load();
  }

  Future<void> load() async {
    final seq = ++_seq;
    state = MosqueState.locating;
    _notify();

    final loc = await _locate();
    if (_disposed || seq != _seq || loc == null) return;
    me = loc.$1;
    approximate = loc.$2;
    state = MosqueState.searching;
    _notify();

    try {
      final list = await MosqueService.instance.nearby(me!.latitude, me!.longitude, lang: lang);
      if (_disposed || seq != _seq) return;
      mosques = list;
      selected = 0;
      route = null;
      _cache.clear();
      if (list.isEmpty) {
        state = MosqueState.empty;
        _notify();
      } else {
        state = MosqueState.ready;
        _notify();
        await _loadRoute();
      }
    } catch (e) {
      appLog('Nearest mosque failed: $e');
      if (_disposed || seq != _seq) return;
      state = MosqueState.error;
      _notify();
    }
  }

  /// Real GPS fix first; falls back to the last known / saved position (flagged approximate).
  Future<(LatLng, bool)?> _locate() async {
    final st = await LocationService().status();
    if (!st.serviceOn) {
      state = MosqueState.gpsOff;
      _notify();
      return null;
    }
    var perm = st.permission;
    if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
    if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
      permForever = perm == LocationPermission.deniedForever;
      gpsGranted = false;
      state = MosqueState.permDenied;
      _notify();
      return null;
    }
    gpsGranted = true;

    Position? p;
    try {
      p = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 12),
      );
    } catch (_) {}
    try {
      p ??= await Geolocator.getLastKnownPosition();
    } catch (_) {}
    if (p != null) return (LatLng(p.latitude, p.longitude), false);

    final r = await LocationService().resolve(allowGps: false);
    if (r.isReal) return (LatLng(r.lat, r.lng), true);
    state = MosqueState.error;
    _notify();
    return null;
  }

  void select(int i) {
    if (i == selected || i < 0 || i >= mosques.length) return;
    selected = i;
    route = _cache[mosques[i].id];
    routeLoading = route == null;
    _notify();
    if (route == null) _loadRoute();
  }

  Future<void> _loadRoute() async {
    final m = current;
    final from = me;
    if (m == null || from == null) return;
    final cached = _cache[m.id];
    if (cached != null) {
      route = cached;
      routeLoading = false;
      _notify();
      return;
    }
    final seq = ++_routeSeq;
    routeLoading = true;
    route = null;
    _notify();
    final r = await MosqueService.instance.walkRoute(from, m.latLng, lang: lang);
    if (_disposed || seq != _routeSeq) return;
    _cache[m.id] = r;
    route = r;
    routeLoading = false;
    _notify();
  }
}
