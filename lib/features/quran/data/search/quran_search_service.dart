import 'dart:async';
import 'package:flutter/foundation.dart';
import 'quran_package_source.dart';
import 'quran_search_engine.dart';
import 'quran_smart_search.dart';

/// App-wide singleton. The first call builds the index in an isolate (UI never freezes);
/// afterwards every search is instant and works offline.
class QuranSearch {
  QuranSearch._();
  static final QuranSearch instance = QuranSearch._();

  final QuranSearchEngine engine = QuranSearchEngine(const QuranPackageSource());
  late final QuranSmartSearch smart = QuranSmartSearch(engine);
  Future<void>? _loading;

  bool get isReady => engine.isReady;

  Future<void> ensureReady() => _loading ??= _build();

  Future<void> _build() async {
    try {
      final norm = await compute(buildNormalizedMushaf, null);
      engine.attach(norm);
    } catch (_) {
      // isolate unavailable: fall back to the main isolate (still ~100–300 ms)
      engine.attach(buildNormalizedMushaf(null));
    }
  }
}
