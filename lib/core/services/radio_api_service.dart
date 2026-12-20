import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../features/radio/data/models/radio_model.dart';
import '../../features/radio/data/radio_prefs.dart';
import '../network/dio_factory.dart';
import '../utils/app_logger.dart';

/// Radio station list.
///
/// The LOCAL list (bundled asset + last merged list saved on the device) is the base and is
/// available instantly and offline. The network only UPDATES it:
///   1) mp3quran API  →  2) backup JSON (only if 1 failed)  →  merged on top of the local list.
/// The merged result is saved, so remote additions survive offline starts.
class RadioApiService {
  final Dio _dio;

  RadioApiService() : _dio = DioFactory.create() {
    _dio.options.connectTimeout = const Duration(seconds: 15);
    _dio.options.receiveTimeout = const Duration(seconds: 15);
  }

  static const _minshawiUrl = 'https://backup.qurango.net/radio/mohammed_siddiq_alminshawi';
  static const _minshawiImg =
      'https://i1.sndcdn.com/artworks-000284633237-7gdg9t-t200x200.jpg';
  static const _defaultImg =
      'https://i1.sndcdn.com/artworks-000557434524-n96f92-t200x200.jpg';

  /// Instant, offline list: saved merged list + bundled asset (never touches the network).
  Future<List<RadioModel>> loadLocal() async {
    final cached = await _loadCached();
    final bundled = await _loadBundledRadios();
    return _processAndDeduplicateRadios([...cached, ...bundled]);
  }

  /// Fetches the remote list and merges it on top of [local].
  /// Returns null when every remote source failed (caller keeps [local]).
  Future<List<RadioModel>?> fetchMerged(List<RadioModel> local, {String language = 'ar'}) async {
    final remote = await _fetchRemote(language);
    if (remote.isEmpty) return null;

    // The remote list often has no artwork: reuse what the local list already knows.
    final imgByKey = <String, String>{};
    final imgByName = <String, String>{};
    for (final r in local) {
      if (r.img.isEmpty || r.img == _defaultImg) continue;
      imgByKey[r.key] = r.img;
      imgByName[_cleanName(r.name)] = r.img;
    }
    final enriched = [
      for (final r in remote)
        r.img.isNotEmpty
            ? r
            : r.copyWith(img: imgByKey[r.key] ?? imgByName[_cleanName(r.name)] ?? ''),
    ];

    final merged = _processAndDeduplicateRadios([...enriched, ...local]);
    if (merged.isNotEmpty) {
      await RadioPrefs.instance
          .writeListCache(jsonEncode([for (final r in merged) r.toJson()]));
    }
    return merged;
  }

  /// Kept for existing call sites: local list, refreshed from the network when possible.
  Future<List<RadioModel>> getRadios({String language = 'ar'}) async {
    final local = await loadLocal();
    final merged = await fetchMerged(local, language: language);
    return merged ?? local;
  }

  Future<List<RadioModel>> _fetchRemote(String language) async {
    List<RadioModel> fetched = [];

    // 1. mp3quran API
    try {
      final response = await _dio.get('https://mp3quran.net/api/v3/radios?language=$language');
      fetched = _parseRadios(response.data);
    } catch (e) {
      appLog('Error fetching radios from mp3quran: $e');
    }

    // 2. secondary source, only when the first one gave nothing
    if (fetched.isEmpty) {
      try {
        final response = await _dio.get('https://data-rosy.vercel.app/radio.json');
        fetched = _parseRadios(response.data);
      } catch (e) {
        appLog('Error fetching radios from backup API: $e');
      }
    }
    return fetched;
  }

  List<RadioModel> _parseRadios(dynamic data) {
    List raw = const [];
    if (data is Map && data['radios'] is List) {
      raw = data['radios'] as List;
    } else if (data is List) {
      raw = data;
    }
    final out = <RadioModel>[];
    for (final item in raw) {
      if (item is! Map) continue;
      try {
        final r = RadioModel.fromJson(item.cast<String, dynamic>());
        if (r.name.isNotEmpty && _isStreamUrl(r.url)) out.add(r);
      } catch (_) {
        // one malformed entry must never drop the whole list
      }
    }
    return out;
  }

  Future<List<RadioModel>> _loadCached() async {
    try {
      final raw = await RadioPrefs.instance.readListCache();
      if (raw == null || raw.isEmpty) return [];
      return _parseRadios(jsonDecode(raw));
    } catch (e) {
      appLog('Error reading cached radios: $e');
      return [];
    }
  }

  Future<List<RadioModel>> _loadBundledRadios() async {
    try {
      final jsonString = await rootBundle.loadString('assets/data/radios.json');
      return _parseRadios(jsonDecode(jsonString));
    } catch (e) {
      appLog('Error loading bundled radios: $e');
    }
    return [];
  }

  static bool _isStreamUrl(String url) {
    final u = Uri.tryParse(url.trim());
    return u != null && (u.scheme == 'http' || u.scheme == 'https') && u.host.isNotEmpty;
  }

  /// Backup stream addresses derived from the primary one (best effort; a wrong guess simply
  /// fails and the next address is tried).
  static List<String> _fallbacksFor(String url) {
    final out = <String>[];
    final u = Uri.tryParse(url.trim());
    if (u == null) return out;
    if (u.scheme == 'http') out.add(u.replace(scheme: 'https').toString());
    if (u.host == 'backup.qurango.net' && u.path.startsWith('/radio/')) {
      out.add(u.replace(scheme: 'https', host: 'qurango.net').toString());
    } else if (u.host == 'qurango.net' && u.path.startsWith('/radio/')) {
      out.add(u.replace(scheme: 'https', host: 'backup.qurango.net').toString());
    }
    return out;
  }

  List<RadioModel> _processAndDeduplicateRadios(List<RadioModel> raw) {
    if (raw.isEmpty) return [];

    // Find Minshawi's artwork if present in the raw list (he is always #1).
    String minshawiImg = _minshawiImg;
    for (final r in raw) {
      if (r.name.contains('المنشاوي') && r.img.isNotEmpty) {
        minshawiImg = r.img;
        break;
      }
    }

    final minshawi = RadioModel(
      id: 1,
      name: 'محمد صديق المنشاوي',
      url: _minshawiUrl,
      img: minshawiImg,
      fallbackUrls: _fallbacksFor(_minshawiUrl),
    );

    final List<RadioModel> result = [minshawi];
    final Set<String> seenUrls = {minshawi.url.trim()};
    final Set<String> seenNames = {_cleanName(minshawi.name)};

    for (final r in raw) {
      final url = r.url.trim();
      final name = r.name.trim();
      final clean = _cleanName(name);

      if (url.isEmpty || seenUrls.contains(url)) continue;
      if (seenNames.contains(clean)) continue;

      seenUrls.add(url);
      seenNames.add(clean);

      final alt = <String>{...r.fallbackUrls, ..._fallbacksFor(url)}.toList();
      result.add(RadioModel(
        id: result.length + 1,
        name: name,
        url: url,
        img: r.img.isNotEmpty ? r.img : _defaultImg,
        fallbackUrls: alt,
      ));
    }

    return result;
  }

  String _cleanName(String n) {
    return n
        .replaceAll(RegExp(r'^إذاعة\s+'), '')
        .replaceAll(RegExp(r'^شيخ\s+'), '')
        .replaceAll(RegExp(r'^القارئ\s+'), '')
        .replaceAll(RegExp(r'[-–—]'), '')
        .trim();
  }
}
