import '../utils/app_logger.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/post/data/post_push.dart';
import '../../features/post/data/post_store.dart';
import 'audio_service.dart';
import 'notification_service.dart';

class StorageInfo {
  final int systemBytes;
  final int downloadedSurahsBytes;
  final int azkarBytes;
  final int appDataBytes;
  final int cacheBytes;

  const StorageInfo({
    required this.systemBytes,
    required this.downloadedSurahsBytes,
    required this.azkarBytes,
    required this.appDataBytes,
    required this.cacheBytes,
  });

  int get totalUsedBytes => systemBytes + downloadedSurahsBytes + azkarBytes + appDataBytes + cacheBytes;
}

class StorageService {
  // Max storage limit: 3 GB
  static const int maxStorageBytes = 3 * 1024 * 1024 * 1024;
  static StorageInfo? _cachedInfo;
  static DateTime? _cachedInfoTime;

  static StorageInfo? get cachedInfo => _cachedInfo;

  /// Clears the 30-second in-memory storage cache so the next call re-reads disk sizes.
  static void invalidateCache() {
    _cachedInfo = null;
    _cachedInfoTime = null;
  }

  /// Returns total sizes of various app directories (cached for 30s)
  Future<StorageInfo> getStorageInfo({bool force = false}) async {
    if (!force && _cachedInfo != null && _cachedInfoTime != null) {
      if (DateTime.now().difference(_cachedInfoTime!) < const Duration(seconds: 30)) {
        return _cachedInfo!;
      }
    }

    if (kIsWeb) {
      const info = StorageInfo(systemBytes: 0, downloadedSurahsBytes: 0, azkarBytes: 0, appDataBytes: 0, cacheBytes: 0);
      _cachedInfo = info;
      _cachedInfoTime = DateTime.now();
      return info;
    }

    final docDir = await getApplicationDocumentsDirectory();
    final tempDir = await getTemporaryDirectory();
    
    // Calculate Support directory (system cache/files) + Base App Size (e.g., 133MB as seen in OS)
    int supportSize = 0;
    try {
      final supportDir = await getApplicationSupportDirectory();
      supportSize = await _getDirectorySize(supportDir);
    } catch (_) {}
    
    final systemBytes = supportSize;

    // 1. Downloaded Surahs (Quran Text cache)
    final quranTextDir = Directory('${docDir.path}/downloads/quran_text');
    final downloadedSurahsBytes = await _getDirectorySize(quranTextDir);

    // 2. App Data (Metadata, DBs)
    final appDataDir = Directory('${docDir.path}/app_data');
    final appDataBytes = await _getDirectorySize(appDataDir);

    // 3. Azkar (Bundled asset data, approx 1.3 MB fixed, avoids heavy heap load)
    const int azkarBytes = 1350000;

    // 4. General App Cache (Temporary directory & OS Code Cache)
    int cacheBytes = await _getDirectorySize(tempDir);
    try {
      if (Platform.isAndroid) {
        final codeCacheDir = Directory('${tempDir.parent.path}/code_cache');
        cacheBytes += await _getDirectorySize(codeCacheDir);
      }
    } catch (_) {}

    final info = StorageInfo(
      systemBytes: systemBytes,
      downloadedSurahsBytes: downloadedSurahsBytes,
      azkarBytes: azkarBytes,
      appDataBytes: appDataBytes,
      cacheBytes: cacheBytes,
    );
    _cachedInfo = info;
    _cachedInfoTime = DateTime.now();
    return info;
  }

  /// Calculates size of a directory recursively
  Future<int> _getDirectorySize(Directory dir) async {
    int totalSize = 0;
    try {
      if (await dir.exists()) {
        await for (var entity in dir.list(recursive: true, followLinks: false)) {
          if (entity is File) {
            totalSize += await entity.length();
          }
        }
      }
    } catch (e) {
      appLog('Error calculating size for ${dir.path}: $e');
    }
    return totalSize;
  }

  /// Checks if there is enough space for an estimated download size.
  /// Example: Surah text is ~100KB (100 * 1024 bytes)
  Future<bool> hasEnoughSpace(int estimatedBytesNeeded) async {
    final info = await getStorageInfo();
    return (info.totalUsedBytes + estimatedBytesNeeded) <= maxStorageBytes;
  }

  /// Deletes all downloaded Quran texts/audio and invalidates the storage cache.
  /// Returns `true` when deletion succeeds without error.
  Future<bool> clearAllDownloads() async {
    invalidateCache();
    if (kIsWeb) return true;
    var ok = true;
    try {
      final docDir = await getApplicationDocumentsDirectory();
      
      final downloadsDir = Directory('${docDir.path}/downloads');
      if (await downloadsDir.exists()) {
        await downloadsDir.delete(recursive: true);
      }
      
      // Keep old path clear just in case
      final quranTextDir = Directory('${docDir.path}/quran_cache');
      if (await quranTextDir.exists()) {
        await quranTextDir.delete(recursive: true);
      }
    } catch (e) {
      ok = false;
      appLog('Error clearing downloads: $e');
    }
    return ok;
  }

  /// Clears the temporary cache and invalidates the cached storage info.
  Future<bool> clearCache() async {
    invalidateCache();
    if (kIsWeb) return true;
    var ok = true;
    try {
      final tempDir = await getTemporaryDirectory();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
      if (Platform.isAndroid) {
        final codeCacheDir = Directory('${tempDir.parent.path}/code_cache');
        if (await codeCacheDir.exists()) {
          await codeCacheDir.delete(recursive: true);
        }
      }
    } catch (e) {
      ok = false;
      appLog('Error clearing cache: $e');
    }
    return ok;
  }
  
  /// Unified, idempotent cleanup of all local app data, scheduled notifications/alarms,
  /// active audio, and Boshra's Post state (via [PostStore.deleteMyData] when opted-in).
  Future<bool> clearAllData({
    Future<void> Function()? cancelNotificationsOverride,
    Future<void> Function()? cleanupPostOverride,
  }) async {
    var ok = true;

    // 1. Stop any active audio playback cleanly
    try {
      await GlobalAudioPlayer.claim(AudioOwner.none);
    } catch (e) {
      appLog('Error stopping audio during clearAllData: $e');
    }

    // 2. Cancel all scheduled prayer, azkar, and astro notifications
    try {
      if (cancelNotificationsOverride != null) {
        await cancelNotificationsOverride();
      } else {
        await NotificationService().cancelAllScheduled();
      }
    } catch (e) {
      ok = false;
      appLog('Error cancelling notifications during clearAllData: $e');
    }

    // 3. Clean up Boshra's Post via official path (never bypassing deleteMyData)
    try {
      if (cleanupPostOverride != null) {
        await cleanupPostOverride();
      } else {
        final post = PostStore.instance;
        await post.init();
        if (post.consent) {
          await post.deleteMyData();
        } else {
          PostPush.stop();
        }
      }
    } catch (e) {
      ok = false;
      appLog('Error cleaning Boshra Post during clearAllData: $e');
    }

    // 4. Clear cache, downloads, app_data, support directory, and SharedPreferences
    await clearCache();
    await clearAllDownloads();
    try {
      if (!kIsWeb) {
        final docDir = await getApplicationDocumentsDirectory();
        final appDataDir = Directory('${docDir.path}/app_data');
        if (await appDataDir.exists()) {
          await appDataDir.delete(recursive: true);
        }

        final supportDir = await getApplicationSupportDirectory();
        if (await supportDir.exists()) {
          await supportDir.delete(recursive: true);
        }
      }
    } catch (e) {
      ok = false;
      appLog('Error clearing app directories: $e');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    } catch (e) {
      ok = false;
      appLog('Error clearing preferences: $e');
    }

    invalidateCache();
    return ok;
  }
}
