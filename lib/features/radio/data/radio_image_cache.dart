import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/utils/app_logger.dart';

/// Tiny on-disk cache for station artwork (the artwork lives on third-party hosts that are
/// slow, rate-limited or go away). First view downloads once; afterwards it works offline.
class RadioImageCache {
  RadioImageCache._();
  static final RadioImageCache instance = RadioImageCache._();

  static const int _maxParallel = 4;
  static const Duration _retryFailedAfter = Duration(minutes: 10);

  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 8),
    receiveTimeout: const Duration(seconds: 12),
    responseType: ResponseType.bytes,
    headers: {'User-Agent': 'Boshra/1.0 (Flutter)'},
  ));

  Directory? _dir;
  final Map<String, File> _known = {};
  final Map<String, Future<File?>> _inflight = {};
  final Map<String, DateTime> _failedAt = {};
  int _active = 0;
  final List<Completer<void>> _waiters = [];

  static String _fileName(String url) {
    // FNV-1a (stable across runs, unlike String.hashCode).
    var h = 0x811c9dc5;
    for (final c in url.codeUnits) {
      h ^= c;
      h = (h * 0x01000193) & 0xFFFFFFFF;
    }
    return '${h.toRadixString(16).padLeft(8, '0')}_${url.length}.img';
  }

  Future<Directory?> _cacheDir() async {
    if (_dir != null) return _dir;
    try {
      final base = await getApplicationSupportDirectory();
      final d = Directory('${base.path}/radio_img');
      if (!await d.exists()) await d.create(recursive: true);
      return _dir = d;
    } catch (e) {
      appLog('RadioImageCache dir: $e');
      return null;
    }
  }

  /// The cached file for [url] (downloading it first if needed); null on failure.
  Future<File?> fileFor(String url) {
    final u = url.trim();
    if (u.isEmpty || !(u.startsWith('http://') || u.startsWith('https://'))) {
      return Future.value(null);
    }
    final known = _known[u];
    if (known != null) return Future.value(known);
    final failed = _failedAt[u];
    if (failed != null && DateTime.now().difference(failed) < _retryFailedAfter) {
      return Future.value(null);
    }
    return _inflight.putIfAbsent(u, () => _load(u).whenComplete(() => _inflight.remove(u)));
  }

  /// A file:// URI if the artwork is already on disk, else the original address
  /// (also starts caching it in the background). Used for the lock-screen artwork.
  Future<Uri?> artUriFor(String url) async {
    final u = url.trim();
    if (u.isEmpty) return null;
    final dir = await _cacheDir();
    if (dir != null) {
      final f = File('${dir.path}/${_fileName(u)}');
      if (await f.exists() && await f.length() > 200) {
        _known[u] = f;
        return Uri.file(f.path);
      }
    }
    unawaited(fileFor(u));
    return Uri.tryParse(u);
  }

  Future<File?> _load(String url) async {
    final dir = await _cacheDir();
    if (dir == null) return null;
    final file = File('${dir.path}/${_fileName(url)}');
    try {
      if (await file.exists() && await file.length() > 200) {
        return _known[url] = file;
      }
      await _acquire();
      try {
        final res = await _dio.get<List<int>>(url);
        final bytes = res.data;
        if (bytes == null || bytes.length < 200) throw StateError('empty image');
        final tmp = File('${file.path}.tmp');
        await tmp.writeAsBytes(bytes, flush: true);
        await tmp.rename(file.path);
        _failedAt.remove(url);
        return _known[url] = file;
      } finally {
        _release();
      }
    } catch (e) {
      _failedAt[url] = DateTime.now();
      appLog('RadioImageCache $url: $e');
      return null;
    }
  }

  Future<void> _acquire() async {
    if (_active < _maxParallel) {
      _active++;
      return;
    }
    final c = Completer<void>();
    _waiters.add(c);
    await c.future; // the slot is handed over by _release()
  }

  void _release() {
    if (_waiters.isNotEmpty) {
      _waiters.removeAt(0).complete();
    } else {
      _active--;
    }
  }
}
