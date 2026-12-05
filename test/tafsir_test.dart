import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:boshra/core/services/tafsir_api_service.dart';
import 'package:boshra/features/quran/data/models/quran_models.dart';
import 'package:boshra/features/quran/presentation/widgets/tafsir_bottom_sheet.dart';
import 'package:boshra/l10n/app_localizations.dart';

class _MockAdapter implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;
  int callCount = 0;

  _MockAdapter(this.handler);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    callCount++;
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonBody(Object data, {int status = 200}) =>
    ResponseBody.fromString(
      jsonEncode(data),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json; charset=utf-8'],
      },
    );

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  const muyassar = TafsirEditionInfo(
    id: 'ar.muyassar',
    displayName: 'التفسير الميسر',
    author: 'مجمع الملك فهد لطباعة المصحف الشريف',
    isTranslation: false,
    ummahKey: 'muyassar',
    alQuranCloudKey: 'ar.muyassar',
  );

  const ibnKathirAr = TafsirEditionInfo(
    id: 'ibn_kathir_ar',
    displayName: 'تفسير ابن كثير',
    author: 'الإمام إسماعيل بن كثير',
    isTranslation: false,
    ummahKey: 'ibn_kathir_ar',
  );

  group('1. Tafsir API & Compatible Fallback Tests', () {
    test('Uses UmmahAPI when UMMAH_API_KEY is present and valid', () async {
      final dio = Dio();
      final adapter = _MockAdapter((opts) async {
        expect(opts.uri.host, 'ummahapi.com');
        expect(opts.headers['X-API-Key'], 'test-key');
        return _jsonBody({
          'success': true,
          'data': {
            'tafsir': {'text': 'تفسير ميسر من أمة API'},
          },
        });
      });
      dio.httpClientAdapter = adapter;

      final service = TafsirApiService(
        dio: dio,
        ummahApiKey: 'test-key',
        retryBaseDelay: Duration.zero,
      );
      final res = await service.fetchAyahTafsir(
        surahNumber: 1,
        ayahNumberInSurah: 1,
        edition: muyassar,
        locale: 'ar',
      );
      expect(res, isNotNull);
      expect(res!.text, 'تفسير ميسر من أمة API');
      expect(res.fromCache, isFalse);
      expect(res.sourceName, 'التفسير الميسر');
    });

    test('Falls back automatically to AlQuran.cloud when UMMAH_API_KEY is missing', () async {
      final dio = Dio();
      dio.httpClientAdapter = _MockAdapter((opts) async {
        expect(opts.uri.host, 'api.alquran.cloud');
        expect(opts.uri.path, '/v1/ayah/1:1/ar.muyassar');
        return _jsonBody({
          'code': 200,
          'data': {
            'numberInSurah': 1,
            'surah': {'number': 1},
            'text': 'تفسير ميسر من AlQuran.cloud',
          },
        });
      });

      final service = TafsirApiService(
        dio: dio,
        ummahApiKey: '',
        retryBaseDelay: Duration.zero,
      );
      final res = await service.fetchAyahTafsir(
        surahNumber: 1,
        ayahNumberInSurah: 1,
        edition: muyassar,
        locale: 'ar',
      );
      expect(res, isNotNull);
      expect(res!.text, 'تفسير ميسر من AlQuran.cloud');
      expect(res.editionId, 'ar.muyassar');
    });

    test('Falls back to AlQuran.cloud when UmmahAPI returns HTTP 500', () async {
      final dio = Dio();
      dio.httpClientAdapter = _MockAdapter((opts) async {
        if (opts.uri.host == 'ummahapi.com') {
          return _jsonBody({'error': 'server down'}, status: 500);
        }
        return _jsonBody({
          'code': 200,
          'data': {
            'numberInSurah': 2,
            'surah': {'number': 1},
            'text': 'الحمد لله رب العالمين - تفسير',
          },
        });
      });

      final service = TafsirApiService(
        dio: dio,
        ummahApiKey: 'valid-key',
        retryBaseDelay: Duration.zero,
      );
      final res = await service.fetchAyahTafsir(
        surahNumber: 1,
        ayahNumberInSurah: 2,
        edition: muyassar,
        locale: 'ar',
      );
      expect(res, isNotNull);
      expect(res!.text, 'الحمد لله رب العالمين - تفسير');
    });

    test('Does NOT substitute a different author when no compatible fallback exists', () async {
      final dio = Dio();
      final adapter = _MockAdapter((opts) async => _jsonBody({}, status: 404));
      dio.httpClientAdapter = adapter;

      final service = TafsirApiService(
        dio: dio,
        ummahApiKey: '',
        retryBaseDelay: Duration.zero,
      );
      final res = await service.fetchAyahTafsir(
        surahNumber: 1,
        ayahNumberInSurah: 1,
        edition: ibnKathirAr,
        locale: 'ar',
      );
      expect(res, isNull);
      expect(adapter.callCount, 0);
    });

    test('Handles HTTP 404, Timeout, Empty Response, and Verse Mismatch cleanly', () async {
      // 404 -> no retry
      final dio404 = Dio();
      final ad404 = _MockAdapter((_) async => _jsonBody({}, status: 404));
      dio404.httpClientAdapter = ad404;
      final svc404 = TafsirApiService(dio: dio404, ummahApiKey: '', retryBaseDelay: Duration.zero);
      expect(
        await svc404.fetchAyahTafsir(surahNumber: 1, ayahNumberInSurah: 1, edition: muyassar, locale: 'ar'),
        isNull,
      );
      expect(ad404.callCount, 1);

      // Timeout -> retries then returns null
      final dioTimeout = Dio();
      final adTimeout = _MockAdapter((opts) async {
        throw DioException(requestOptions: opts, type: DioExceptionType.connectionTimeout);
      });
      dioTimeout.httpClientAdapter = adTimeout;
      final svcTimeout = TafsirApiService(dio: dioTimeout, ummahApiKey: '', retryBaseDelay: Duration.zero);
      expect(
        await svcTimeout.fetchAyahTafsir(surahNumber: 1, ayahNumberInSurah: 1, edition: muyassar, locale: 'ar'),
        isNull,
      );
      expect(adTimeout.callCount, 3); // 1 initial + 2 retries

      // Verse mismatch -> rejected for content integrity
      final dioMismatch = Dio();
      dioMismatch.httpClientAdapter = _MockAdapter((_) async => _jsonBody({
            'data': {
              'numberInSurah': 99,
              'surah': {'number': 1},
              'text': 'wrong ayah text',
            },
          }));
      final svcMismatch = TafsirApiService(dio: dioMismatch, ummahApiKey: '', retryBaseDelay: Duration.zero);
      expect(
        await svcMismatch.fetchAyahTafsir(surahNumber: 1, ayahNumberInSurah: 1, edition: muyassar, locale: 'ar'),
        isNull,
      );
    });
  });

  group('2. Offline Local Cache Tests', () {
    test('Saves to local cache and serves offline when network fails', () async {
      var online = true;
      final dio = Dio();
      dio.httpClientAdapter = _MockAdapter((opts) async {
        if (!online) {
          throw DioException(requestOptions: opts, type: DioExceptionType.connectionError);
        }
        return _jsonBody({
          'data': {
            'numberInSurah': 1,
            'surah': {'number': 112},
            'text': 'قل هو الله أحد - تفسير محفوظ',
          },
        });
      });

      final service = TafsirApiService(dio: dio, ummahApiKey: '', retryBaseDelay: Duration.zero);

      final first = await service.fetchAyahTafsir(
        surahNumber: 112,
        ayahNumberInSurah: 1,
        edition: muyassar,
        locale: 'ar',
      );
      expect(first, isNotNull);
      expect(first!.fromCache, isFalse);

      // Go offline and fetch again -> served from cache!
      online = false;
      final cached = await service.fetchAyahTafsir(
        surahNumber: 112,
        ayahNumberInSurah: 1,
        edition: muyassar,
        locale: 'ar',
      );
      expect(cached, isNotNull);
      expect(cached!.fromCache, isTrue);
      expect(cached.text, 'قل هو الله أحد - تفسير محفوظ');
    });

    test('Ignores corrupt cache JSON gracefully and fetches fresh data', () async {
      final key = TafsirApiService.ayahCacheKey('ar.muyassar', 112, 2, 'ar');
      SharedPreferences.setMockInitialValues({key: '{corrupt-json'});

      final dio = Dio();
      dio.httpClientAdapter = _MockAdapter((_) async => _jsonBody({
            'data': {
              'numberInSurah': 2,
              'surah': {'number': 112},
              'text': 'الله الصمد - تفسير سليم',
            },
          }));

      final service = TafsirApiService(dio: dio, ummahApiKey: '', retryBaseDelay: Duration.zero);
      final res = await service.fetchAyahTafsir(
        surahNumber: 112,
        ayahNumberInSurah: 2,
        edition: muyassar,
        locale: 'ar',
      );
      expect(res, isNotNull);
      expect(res!.text, 'الله الصمد - تفسير سليم');
    });
  });

  group('3. TafsirBottomSheet Race Condition & Retry Widget Tests', () {
    final surah = SurahModel(
      number: 1,
      name: 'سورة الفاتحة',
      englishName: 'Al-Fatiha',
      englishNameTranslation: 'The Opening',
      revelationType: 'Meccan',
      numberOfAyahs: 7,
      edition: 'quran-uthmani',
      ayahs: [
        AyahModel(
          number: 1,
          text: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
          numberInSurah: 1,
          juz: 1,
          manzil: 1,
          page: 1,
          ruku: 1,
          hizbQuarter: 1,
          sajda: false,
        ),
      ],
    );

    testWidgets('Ignores slow stale response when switching tafsir chips rapidly', (tester) async {
      final slowMuyassar = Completer<ResponseBody>();
      final dio = Dio();
      dio.httpClientAdapter = _MockAdapter((opts) async {
        if (opts.uri.path.contains('ar.muyassar')) {
          return slowMuyassar.future;
        }
        return _jsonBody({
          'data': {
            'numberInSurah': 1,
            'surah': {'number': 1},
            'text': 'تفسير الجلالين الصحيح السريع',
          },
        });
      });

      final service = TafsirApiService(dio: dio, ummahApiKey: '', retryBaseDelay: Duration.zero);

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            body: TafsirBottomSheet(
              ayah: surah.ayahs.first,
              surah: surah,
              locale: 'ar',
              tafsirService: service,
            ),
          ),
        ),
      );
      await tester.pump();

      // Immediately switch to Jalalayn while Muyassar is still pending
      await tester.tap(find.text('تفسير الجلالين'));
      await tester.pumpAndSettle();
      expect(find.text('تفسير الجلالين الصحيح السريع'), findsOneWidget);

      // Now complete the stale Muyassar request -> MUST NOT overwrite Jalalayn!
      slowMuyassar.complete(_jsonBody({
        'data': {
          'numberInSurah': 1,
          'surah': {'number': 1},
          'text': 'تفسير الميسر المتأخر',
        },
      }));
      await tester.pumpAndSettle();

      expect(find.text('تفسير الجلالين الصحيح السريع'), findsOneWidget);
      expect(find.text('تفسير الميسر المتأخر'), findsNothing);
    });

    testWidgets('Shows localized error state with Retry button and recovers on tap', (tester) async {
      var fail = true;
      final dio = Dio();
      dio.httpClientAdapter = _MockAdapter((opts) async {
        if (fail) return _jsonBody({}, status: 404);
        return _jsonBody({
          'data': {
            'numberInSurah': 1,
            'surah': {'number': 1},
            'text': 'نجح التحميل بعد إعادة المحاولة',
          },
        });
      });

      final service = TafsirApiService(dio: dio, ummahApiKey: '', retryBaseDelay: Duration.zero);

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            body: TafsirBottomSheet(
              ayah: surah.ayahs.first,
              surah: surah,
              locale: 'ar',
              tafsirService: service,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('إعادة المحاولة'), findsOneWidget);

      fail = false;
      final retryFinder = find.text('إعادة المحاولة');
      await tester.ensureVisible(retryFinder);
      await tester.pumpAndSettle();
      await tester.tap(retryFinder);
      await tester.pumpAndSettle();

      expect(find.text('نجح التحميل بعد إعادة المحاولة'), findsOneWidget);
    });
  });
}
