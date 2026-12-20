import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/utils/app_logger.dart';

/// Small persistent state of the Radio: favourites, listening history, last station and the
/// sleep / Adhan options. Stations are identified by their stream URL (see `RadioModel.key`).
class RadioPrefs {
  RadioPrefs._();
  static final RadioPrefs instance = RadioPrefs._();

  static const _kFavs = 'radio_favs_v1';
  static const _kRecent = 'radio_recent_v1';
  static const _kLast = 'radio_last_v1';
  static const _kVolume = 'radio_volume_v1';
  static const _kAdhanPause = 'radio_adhan_pause_v1';
  static const _kFade = 'radio_sleep_fade_v1';
  static const _kSleepMin = 'radio_sleep_last_min_v1';
  static const _kCache = 'radio_list_cache_v1';

  static const int maxRecent = 12;

  bool _loaded = false;
  List<String> favorites = []; // newest first
  List<String> recent = []; // newest first
  String? lastKey;
  double volume = 1.0;
  bool pauseAtAdhan = true;
  bool gradualFade = true;
  int lastSleepMinutes = 30;

  bool get loaded => _loaded;

  Future<void> load() async {
    if (_loaded) return;
    try {
      final p = await SharedPreferences.getInstance();
      favorites = p.getStringList(_kFavs) ?? [];
      recent = p.getStringList(_kRecent) ?? [];
      lastKey = p.getString(_kLast);
      volume = (p.getDouble(_kVolume) ?? 1.0).clamp(0.0, 1.0);
      pauseAtAdhan = p.getBool(_kAdhanPause) ?? true;
      gradualFade = p.getBool(_kFade) ?? true;
      lastSleepMinutes = p.getInt(_kSleepMin) ?? 30;
    } catch (e) {
      appLog('RadioPrefs.load: $e');
    }
    _loaded = true;
  }

  Future<void> _run(Future<void> Function(SharedPreferences p) job) async {
    try {
      await job(await SharedPreferences.getInstance());
    } catch (e) {
      appLog('RadioPrefs.save: $e');
    }
  }

  bool isFavorite(String key) => favorites.contains(key);

  /// Returns the new state (true = now a favourite).
  Future<bool> toggleFavorite(String key) async {
    final now = !favorites.contains(key);
    if (now) {
      favorites = [key, ...favorites];
    } else {
      favorites = [...favorites]..remove(key);
    }
    await _run((p) => p.setStringList(_kFavs, favorites));
    return now;
  }

  Future<void> remember(String key) async {
    lastKey = key;
    recent = [key, ...recent.where((k) => k != key)].take(maxRecent).toList();
    await _run((p) async {
      await p.setString(_kLast, key);
      await p.setStringList(_kRecent, recent);
    });
  }

  Future<void> setVolume(double v) async {
    volume = v.clamp(0.0, 1.0);
    await _run((p) => p.setDouble(_kVolume, volume));
  }

  Future<void> setPauseAtAdhan(bool v) async {
    pauseAtAdhan = v;
    await _run((p) => p.setBool(_kAdhanPause, v));
  }

  Future<void> setGradualFade(bool v) async {
    gradualFade = v;
    await _run((p) => p.setBool(_kFade, v));
  }

  Future<void> setLastSleepMinutes(int m) async {
    lastSleepMinutes = m;
    await _run((p) => p.setInt(_kSleepMin, m));
  }

  /// Last merged station list (local + remote), so remote additions survive offline starts.
  Future<String?> readListCache() async {
    try {
      return (await SharedPreferences.getInstance()).getString(_kCache);
    } catch (_) {
      return null;
    }
  }

  Future<void> writeListCache(String json) => _run((p) => p.setString(_kCache, json));
}
