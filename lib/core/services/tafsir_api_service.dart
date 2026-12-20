import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/dio_factory.dart';
import '../utils/app_logger.dart';

/// Metadata describing a single Tafsir or Quran Translation edition.
/// Each edition maps ONLY to strictly identical works across providers
/// (never silently substituting a different author or translation).
class TafsirEditionInfo {
  final String id;
  final String displayName;
  final String author;
  final bool isTranslation;
  final String? ummahKey;
  final String? alQuranCloudKey;

  const TafsirEditionInfo({
    required this.id,
    required this.displayName,
    required this.author,
    required this.isTranslation,
    this.ummahKey,
    this.alQuranCloudKey,
  });

  bool get supportsSurahBatch => alQuranCloudKey != null;
}

/// Structured result for a single Ayah tafsir/translation fetch.
class TafsirResult {
  final String text;
  final String editionId;
  final String sourceName;
  final String author;
  final bool isTranslation;
  final bool fromCache;
  final int surahNumber;
  final int ayahNumber;
  final DateTime updatedAt;

  const TafsirResult({
    required this.text,
    required this.editionId,
    required this.sourceName,
    required this.author,
    required this.isTranslation,
    required this.fromCache,
    required this.surahNumber,
    required this.ayahNumber,
    required this.updatedAt,
  });
}

/// Structured result for a full Surah tafsir/translation fetch.
class SurahTafsirResult {
  final List<String> ayahs;
  final String editionId;
  final String sourceName;
  final String author;
  final bool isTranslation;
  final bool fromCache;
  final int surahNumber;
  final DateTime updatedAt;

  const SurahTafsirResult({
    required this.ayahs,
    required this.editionId,
    required this.sourceName,
    required this.author,
    required this.isTranslation,
    required this.fromCache,
    required this.surahNumber,
    required this.updatedAt,
  });
}

class TafsirApiService {
  final Dio _dio;
  final String _ummahApiKey;
  final Duration _retryBaseDelay;

  /// Injected at build time: `flutter run --dart-define=UMMAH_API_KEY=xxxx`
  static const String _envUmmahApiKey = String.fromEnvironment('UMMAH_API_KEY');

  static bool get hasEnvUmmahApiKey => _envUmmahApiKey.isNotEmpty;

  bool get hasUmmahApiKey => _ummahApiKey.isNotEmpty;

  TafsirApiService({
    Dio? dio,
    String? ummahApiKey,
    Duration retryBaseDelay = const Duration(milliseconds: 350),
  })  : _dio = dio ?? DioFactory.create(),
        _ummahApiKey = ummahApiKey ?? _envUmmahApiKey,
        _retryBaseDelay = retryBaseDelay {
    _dio.options.connectTimeout = const Duration(seconds: 12);
    _dio.options.receiveTimeout = const Duration(seconds: 15);
  }

  /// Canonical Tafsir & Translation catalog per app locale.
  /// Works 100% out-of-the-box without UMMAH_API_KEY using verified AlQuran.cloud editions,
  /// and automatically unlocks UmmahAPI-exclusive editions (e.g. Ibn Kathir / Maarif) when keyed.
  static List<TafsirEditionInfo> editionsForLocale(
    String locale, {
    bool includeUmmahExclusive = false,
    bool surahOnly = false,
  }) {
    final allowUmmah = includeUmmahExclusive || hasEnvUmmahApiKey;
    final code = locale.toLowerCase();

    final List<TafsirEditionInfo> list = switch (code) {
      'ar' => [
          const TafsirEditionInfo(
            id: 'ar.muyassar',
            displayName: 'التفسير الميسر',
            author: 'مجمع الملك فهد لطباعة المصحف الشريف',
            isTranslation: false,
            ummahKey: 'muyassar',
            alQuranCloudKey: 'ar.muyassar',
          ),
          const TafsirEditionInfo(
            id: 'ar.jalalayn',
            displayName: 'تفسير الجلالين',
            author: 'جلال الدين المحلي وجلال الدين السيوطي',
            isTranslation: false,
            alQuranCloudKey: 'ar.jalalayn',
          ),
          const TafsirEditionInfo(
            id: 'ar.qurtubi',
            displayName: 'تفسير القرطبي',
            author: 'الإمام شمس الدين القرطبي',
            isTranslation: false,
            alQuranCloudKey: 'ar.qurtubi',
          ),
          if (allowUmmah && !surahOnly)
            const TafsirEditionInfo(
              id: 'ibn_kathir_ar',
              displayName: 'تفسير ابن كثير',
              author: 'الإمام إسماعيل بن كثير',
              isTranslation: false,
              ummahKey: 'ibn_kathir_ar',
            ),
        ],
      'en' => [
          if (allowUmmah && !surahOnly)
            const TafsirEditionInfo(
              id: 'ibn_kathir',
              displayName: 'Tafsir Ibn Kathir',
              author: 'Imam Ibn Kathir',
              isTranslation: false,
              ummahKey: 'ibn_kathir',
            ),
          if (allowUmmah && !surahOnly)
            const TafsirEditionInfo(
              id: 'maarif',
              displayName: 'Maarif ul Quran',
              author: 'Mufti Muhammad Shafi',
              isTranslation: false,
              ummahKey: 'maarif',
            ),
          const TafsirEditionInfo(
            id: 'en.sahih',
            displayName: 'Saheeh International',
            author: 'Saheeh International',
            isTranslation: true,
            alQuranCloudKey: 'en.sahih',
          ),
          const TafsirEditionInfo(
            id: 'en.maududi',
            displayName: 'Tafhim al-Quran (Maududi)',
            author: 'Abul Ala Maududi',
            isTranslation: true,
            alQuranCloudKey: 'en.maududi',
          ),
          const TafsirEditionInfo(
            id: 'en.yusufali',
            displayName: 'Abdullah Yusuf Ali',
            author: 'Abdullah Yusuf Ali',
            isTranslation: true,
            alQuranCloudKey: 'en.yusufali',
          ),
        ],
      'ur' => [
          const TafsirEditionInfo(
            id: 'ur.maududi',
            displayName: 'تفہیم القرآن (مودودی)',
            author: 'سید ابوالاعلیٰ مودودی',
            isTranslation: false,
            alQuranCloudKey: 'ur.maududi',
          ),
          const TafsirEditionInfo(
            id: 'ur.jalandhry',
            displayName: 'فتح محمد جالندھری',
            author: 'فتح محمد جالندھری',
            isTranslation: true,
            alQuranCloudKey: 'ur.jalandhry',
          ),
        ],
      'fr' => [
          const TafsirEditionInfo(
            id: 'fr.hamidullah',
            displayName: 'Muhammad Hamidullah',
            author: 'Muhammad Hamidullah',
            isTranslation: true,
            alQuranCloudKey: 'fr.hamidullah',
          ),
        ],
      'fa' => [
          const TafsirEditionInfo(
            id: 'fa.makarem',
            displayName: 'تفسیر و ترجمه مکارم شیرازی',
            author: 'آیت‌الله ناصر مکارم شیرازی',
            isTranslation: true,
            alQuranCloudKey: 'fa.makarem',
          ),
          const TafsirEditionInfo(
            id: 'fa.ansarian',
            displayName: 'ترجمه انصاریان',
            author: 'حسین انصاریان',
            isTranslation: true,
            alQuranCloudKey: 'fa.ansarian',
          ),
        ],
      'hi' => [
          const TafsirEditionInfo(
            id: 'hi.farooq',
            displayName: 'मुहम्मद फ़ारूक़ ख़ान',
            author: 'मुहम्मद फ़ारूक़ ख़ान व अहमद',
            isTranslation: true,
            alQuranCloudKey: 'hi.farooq',
          ),
        ],
      'es' => [
          const TafsirEditionInfo(
            id: 'es.cortes',
            displayName: 'Julio Cortés',
            author: 'Julio Cortés',
            isTranslation: true,
            alQuranCloudKey: 'es.cortes',
          ),
        ],
      'it' => [
          const TafsirEditionInfo(
            id: 'it.piccardo',
            displayName: 'Hamza Roberto Piccardo',
            author: 'Hamza Roberto Piccardo',
            isTranslation: true,
            alQuranCloudKey: 'it.piccardo',
          ),
        ],
      'id' => [
          const TafsirEditionInfo(
            id: 'id.indonesian',
            displayName: 'Kementerian Agama RI',
            author: 'Kementerian Agama Republik Indonesia',
            isTranslation: true,
            alQuranCloudKey: 'id.indonesian',
          ),
          const TafsirEditionInfo(
            id: 'id.jalalayn',
            displayName: 'Tafsir Jalalayn (Indonesia)',
            author: 'Jalaluddin al-Mahalli & as-Suyuthi',
            isTranslation: false,
            alQuranCloudKey: 'id.jalalayn',
          ),
        ],
      'tr' => [
          const TafsirEditionInfo(
            id: 'tr.diyanet',
            displayName: 'Diyanet İşleri Meali',
            author: 'Diyanet İşleri Başkanlığı',
            isTranslation: true,
            alQuranCloudKey: 'tr.diyanet',
          ),
          const TafsirEditionInfo(
            id: 'tr.yazir',
            displayName: 'Elmalılı Hamdi Yazır',
            author: 'Elmalılı M. Hamdi Yazır',
            isTranslation: true,
            alQuranCloudKey: 'tr.yazir',
          ),
        ],
      'bn' => [
          const TafsirEditionInfo(
            id: 'bn.bengali',
            displayName: 'মুহিউদ্দীন খান',
            author: 'মাওলানা মুহিউদ্দীন খান',
            isTranslation: true,
            alQuranCloudKey: 'bn.bengali',
          ),
        ],
      'de' => [
          const TafsirEditionInfo(
            id: 'de.bubenheim',
            displayName: 'Bubenheim & Elyas',
            author: 'A. S. F. Bubenheim & N. Elyas',
            isTranslation: true,
            alQuranCloudKey: 'de.bubenheim',
          ),
        ],
      _ => [
          const TafsirEditionInfo(
            id: 'en.sahih',
            displayName: 'Saheeh International',
            author: 'Saheeh International',
            isTranslation: true,
            alQuranCloudKey: 'en.sahih',
          ),
        ],
    };

    return surahOnly ? list.where((e) => e.supportsSurahBatch).toList() : list;
  }

  static String ayahCacheKey(String editionId, int surah, int ayah, String locale) =>
      'tafsir_${editionId}_${surah}_${ayah}_${locale.toLowerCase()}';

  static String surahCacheKey(String editionId, int surah, String locale) =>
      'tafsir_surah_${editionId}_${surah}_${locale.toLowerCase()}';

  /// Fetches a single Ayah tafsir/translation with:
  /// Local Cache -> Primary Source (UmmahAPI if keyed) -> Compatible Fallback (AlQuran.cloud) -> Cached Stale.
  Future<TafsirResult?> fetchAyahTafsir({
    required int surahNumber,
    required int ayahNumberInSurah,
    required TafsirEditionInfo edition,
    required String locale,
    bool forceRefresh = false,
    CancelToken? cancelToken,
  }) async {
    if (surahNumber < 1 || surahNumber > 114 || ayahNumberInSurah < 1) {
      return null;
    }

    final key = ayahCacheKey(edition.id, surahNumber, ayahNumberInSurah, locale);
    final cached = await _readAyahCache(key, surahNumber, ayahNumberInSurah, edition);
    if (cached != null && !forceRefresh) {
      return cached;
    }

    String? text;

    // 1. Primary: UmmahAPI (only if edition has ummahKey AND key is configured)
    if (edition.ummahKey != null && _ummahApiKey.isNotEmpty) {
      text = await _fetchFromUmmahApi(
        surahNumber,
        ayahNumberInSurah,
        edition.ummahKey!,
        cancelToken: cancelToken,
      );
    }

    // 2. Compatible Fallback: AlQuran.cloud (only for strictly identical editions)
    if ((text == null || text.trim().isEmpty) &&
        edition.alQuranCloudKey != null &&
        !(cancelToken?.isCancelled ?? false)) {
      text = await _fetchAyahFromAlQuranCloud(
        surahNumber,
        ayahNumberInSurah,
        edition.alQuranCloudKey!,
        cancelToken: cancelToken,
      );
    }

    if (text != null && text.trim().isNotEmpty) {
      final clean = text.trim();
      final now = DateTime.now();
      final result = TafsirResult(
        text: clean,
        editionId: edition.id,
        sourceName: edition.displayName,
        author: edition.author,
        isTranslation: edition.isTranslation,
        fromCache: false,
        surahNumber: surahNumber,
        ayahNumber: ayahNumberInSurah,
        updatedAt: now,
      );
      await _writeAyahCache(key, result);
      return result;
    }

    // 3. Offline fallback: return previously cached value if network failed
    if (cached != null) return cached;
    return null;
  }

  /// Fetches full Surah tafsir/translation with offline cache, ayah-count integrity check, and retry.
  Future<SurahTafsirResult?> fetchSurahTafsir({
    required int surahNumber,
    required TafsirEditionInfo edition,
    required String locale,
    int? expectedAyahCount,
    bool forceRefresh = false,
    CancelToken? cancelToken,
  }) async {
    if (surahNumber < 1 || surahNumber > 114 || edition.alQuranCloudKey == null) {
      return null;
    }

    final key = surahCacheKey(edition.id, surahNumber, locale);
    final cached = await _readSurahCache(key, surahNumber, edition, expectedAyahCount);
    if (cached != null && !forceRefresh) {
      return cached;
    }

    final list = await _fetchSurahFromAlQuranCloud(
      surahNumber,
      edition.alQuranCloudKey!,
      expectedAyahCount: expectedAyahCount,
      cancelToken: cancelToken,
    );

    if (list != null && list.isNotEmpty) {
      final now = DateTime.now();
      final result = SurahTafsirResult(
        ayahs: list,
        editionId: edition.id,
        sourceName: edition.displayName,
        author: edition.author,
        isTranslation: edition.isTranslation,
        fromCache: false,
        surahNumber: surahNumber,
        updatedAt: now,
      );
      await _writeSurahCache(key, result);
      return result;
    }

    if (cached != null) return cached;
    return null;
  }

  /// Legacy compatibility method kept for existing callers (e.g. QuranRepository).
  Future<String?> getAyahTafsir(
    int surahNumber,
    int ayahNumberInSurah,
    String editionKey,
    bool isUmmahApi,
  ) async {
    final fallbackCloudKey = switch (editionKey) {
      'muyassar' => 'ar.muyassar',
      _ => isUmmahApi ? null : editionKey,
    };
    final edition = TafsirEditionInfo(
      id: fallbackCloudKey ?? editionKey,
      displayName: editionKey,
      author: editionKey,
      isTranslation: false,
      ummahKey: isUmmahApi ? editionKey : null,
      alQuranCloudKey: fallbackCloudKey,
    );
    final res = await fetchAyahTafsir(
      surahNumber: surahNumber,
      ayahNumberInSurah: ayahNumberInSurah,
      edition: edition,
      locale: editionKey.startsWith('ar') || editionKey == 'muyassar' ? 'ar' : 'en',
    );
    return res?.text;
  }

  /// Legacy compatibility method for full surah tafsir.
  Future<List<String>?> getSurahTafsir(int surahNumber, String editionKey) async {
    final edition = TafsirEditionInfo(
      id: editionKey,
      displayName: editionKey,
      author: editionKey,
      isTranslation: false,
      alQuranCloudKey: editionKey,
    );
    final res = await fetchSurahTafsir(
      surahNumber: surahNumber,
      edition: edition,
      locale: editionKey.split('.').first,
    );
    return res?.ayahs;
  }

  // ───────────────────────── network helpers with retry ─────────────────────────

  Future<Response<dynamic>?> _getWithRetry(
    String url, {
    Options? options,
    CancelToken? cancelToken,
    int maxRetries = 2,
  }) async {
    for (var attempt = 0; attempt <= maxRetries; attempt++) {
      if (cancelToken?.isCancelled ?? false) return null;
      try {
        final response = await _dio.get(
          url,
          options: options,
          cancelToken: cancelToken,
        );
        final status = response.statusCode ?? 0;
        if (status == 200) return response;
        if (status == 404 || (status >= 400 && status < 500 && status != 429)) {
          appLog('❌ [Tafsir] Non-retryable HTTP $status for $url');
          return null;
        }
        appLog('⚠️ [Tafsir] HTTP $status (attempt ${attempt + 1}) for $url');
      } on DioException catch (e) {
        if (CancelToken.isCancel(e)) return null;
        final status = e.response?.statusCode ?? 0;
        if (status == 404 || (status >= 400 && status < 500 && status != 429)) {
          appLog('❌ [Tafsir] Non-retryable Dio HTTP $status: ${e.message}');
          return null;
        }
        appLog('⚠️ [Tafsir] Dio error (attempt ${attempt + 1}): ${e.type} ${e.message}');
      } catch (e) {
        appLog('🔥 [Tafsir] Unexpected error (attempt ${attempt + 1}): $e');
        return null;
      }

      if (attempt < maxRetries && !(cancelToken?.isCancelled ?? false)) {
        final delay = _retryBaseDelay * (1 << attempt);
        await Future.delayed(delay);
      }
    }
    return null;
  }

  Future<String?> _fetchFromUmmahApi(
    int surahNumber,
    int ayahNumberInSurah,
    String ummahKey, {
    CancelToken? cancelToken,
  }) async {
    final url =
        'https://ummahapi.com/api/tafsir/$ummahKey/surah/$surahNumber/ayah/$ayahNumberInSurah';
    final response = await _getWithRetry(
      url,
      options: Options(headers: {'X-API-Key': _ummahApiKey}),
      cancelToken: cancelToken,
    );
    if (response == null) return null;
    final body = response.data;
    if (body is! Map) return null;

    final isSuccess =
        body['success'] == true || body['نجاح'] == true || body['النجاح'] == true;
    if (!isSuccess) return null;

    final data = body['data'] ?? body['بيانات'];
    if (data is! Map) return null;

    final tafsirObj = data['tafsir'];
    if (tafsirObj is Map && tafsirObj['text'] is String) {
      final t = (tafsirObj['text'] as String).trim();
      if (t.isNotEmpty) return t;
    }

    final ayahs = data['ayahs'] ?? data['الآيات'];
    if (ayahs is List && ayahs.isNotEmpty && ayahs.first is Map) {
      final t = (ayahs.first['text'] ?? ayahs.first['النص'])?.toString().trim();
      if (t != null && t.isNotEmpty) return t;
    }

    final direct = (data['text'] ?? data['النص'])?.toString().trim();
    return (direct != null && direct.isNotEmpty) ? direct : null;
  }

  Future<String?> _fetchAyahFromAlQuranCloud(
    int surahNumber,
    int ayahNumberInSurah,
    String cloudKey, {
    CancelToken? cancelToken,
  }) async {
    final url =
        'https://api.alquran.cloud/v1/ayah/$surahNumber:$ayahNumberInSurah/$cloudKey';
    final response = await _getWithRetry(url, cancelToken: cancelToken);
    if (response == null) return null;

    final body = response.data;
    if (body is! Map) return null;
    final data = body['data'];
    if (data is! Map) return null;

    // Verify ayah & surah integrity when returned by API
    final numInSurah = data['numberInSurah'];
    if (numInSurah is int && numInSurah != ayahNumberInSurah) {
      appLog('⚠️ [Tafsir] Ayah mismatch: expected $ayahNumberInSurah, got $numInSurah');
      return null;
    }
    final surahObj = data['surah'];
    if (surahObj is Map && surahObj['number'] is int && surahObj['number'] != surahNumber) {
      appLog('⚠️ [Tafsir] Surah mismatch: expected $surahNumber, got ${surahObj['number']}');
      return null;
    }

    final text = data['text']?.toString().trim();
    return (text != null && text.isNotEmpty) ? text : null;
  }

  Future<List<String>?> _fetchSurahFromAlQuranCloud(
    int surahNumber,
    String cloudKey, {
    int? expectedAyahCount,
    CancelToken? cancelToken,
  }) async {
    final url = 'https://api.alquran.cloud/v1/surah/$surahNumber/$cloudKey';
    final response = await _getWithRetry(url, cancelToken: cancelToken);
    if (response == null) return null;

    final body = response.data;
    if (body is! Map) return null;
    final data = body['data'];
    if (data is! Map) return null;

    if (data['number'] is int && data['number'] != surahNumber) {
      appLog('⚠️ [SurahTafsir] Surah mismatch: expected $surahNumber, got ${data['number']}');
      return null;
    }

    final ayahs = data['ayahs'];
    if (ayahs is! List || ayahs.isEmpty) return null;

    final list = <String>[];
    for (var i = 0; i < ayahs.length; i++) {
      final item = ayahs[i];
      if (item is! Map) return null;
      final numInSurah = item['numberInSurah'];
      if (numInSurah is int && numInSurah != i + 1) {
        appLog('⚠️ [SurahTafsir] Ayah ordering mismatch at index $i');
        return null;
      }
      final t = item['text']?.toString().trim() ?? '';
      if (t.isEmpty) return null;
      list.add(t);
    }

    if (expectedAyahCount != null && list.length != expectedAyahCount) {
      appLog('⚠️ [SurahTafsir] Count mismatch: expected $expectedAyahCount, got ${list.length}');
      return null;
    }

    return list;
  }

  // ───────────────────────── offline local cache ─────────────────────────

  Future<TafsirResult?> _readAyahCache(
    String key,
    int surahNumber,
    int ayahNumber,
    TafsirEditionInfo edition,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) return null;
      final map = jsonDecode(raw);
      if (map is! Map) return null;
      final text = map['text']?.toString().trim();
      if (text == null || text.isEmpty) return null;
      if (map['edition'] != edition.id ||
          map['surah'] != surahNumber ||
          map['ayah'] != ayahNumber) {
        return null;
      }
      final updatedAt = DateTime.tryParse(map['updatedAt']?.toString() ?? '') ??
          DateTime.now();
      return TafsirResult(
        text: text,
        editionId: edition.id,
        sourceName: map['source']?.toString() ?? edition.displayName,
        author: map['author']?.toString() ?? edition.author,
        isTranslation: edition.isTranslation,
        fromCache: true,
        surahNumber: surahNumber,
        ayahNumber: ayahNumber,
        updatedAt: updatedAt,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeAyahCache(String key, TafsirResult res) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        key,
        jsonEncode({
          'text': res.text,
          'edition': res.editionId,
          'source': res.sourceName,
          'author': res.author,
          'surah': res.surahNumber,
          'ayah': res.ayahNumber,
          'updatedAt': res.updatedAt.toIso8601String(),
        }),
      );
    } catch (e) {
      appLog('⚠️ [Tafsir] Failed to cache ayah: $e');
    }
  }

  Future<SurahTafsirResult?> _readSurahCache(
    String key,
    int surahNumber,
    TafsirEditionInfo edition,
    int? expectedAyahCount,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) return null;
      final map = jsonDecode(raw);
      if (map is! Map) return null;
      if (map['edition'] != edition.id || map['surah'] != surahNumber) {
        return null;
      }
      final rawList = map['ayahs'];
      if (rawList is! List || rawList.isEmpty) return null;
      final list = rawList.map((e) => e.toString()).toList();
      if (expectedAyahCount != null && list.length != expectedAyahCount) {
        return null;
      }
      final updatedAt = DateTime.tryParse(map['updatedAt']?.toString() ?? '') ??
          DateTime.now();
      return SurahTafsirResult(
        ayahs: list,
        editionId: edition.id,
        sourceName: map['source']?.toString() ?? edition.displayName,
        author: map['author']?.toString() ?? edition.author,
        isTranslation: edition.isTranslation,
        fromCache: true,
        surahNumber: surahNumber,
        updatedAt: updatedAt,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeSurahCache(String key, SurahTafsirResult res) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        key,
        jsonEncode({
          'ayahs': res.ayahs,
          'edition': res.editionId,
          'source': res.sourceName,
          'author': res.author,
          'surah': res.surahNumber,
          'updatedAt': res.updatedAt.toIso8601String(),
        }),
      );
    } catch (e) {
      appLog('⚠️ [Tafsir] Failed to cache surah: $e');
    }
  }
}
