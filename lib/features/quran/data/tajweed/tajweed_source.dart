import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../quran_meta.dart';
import '../quran_text_utils.dart';

/// One piece of an ayah. [rule] is the tajweed rule code (null = plain text).
class TajweedSeg {
  final String text;
  final String? rule;
  const TajweedSeg(this.text, this.rule);
}

/// Tajweed colouring from a VETTED dataset — never guessed by code.
///
/// The app looks for the optional asset  `assets/quran/quran-tajweed.json`, which is the
/// *quran-tajweed* edition of the AlQuran.cloud API:
///     https://api.alquran.cloud/v1/quran/quran-tajweed
/// (save the response as that file and list it under `flutter: assets:` in pubspec.yaml).
/// Its text marks each rule like  `[g[نّ]`  or  `[n:12[ا]`.
/// Without the file, [available] stays false and the toggle explains how to enable it.
class TajweedSource {
  TajweedSource._();

  static final ValueNotifier<bool> ready = ValueNotifier<bool>(false);
  static bool available = false;
  static bool _tried = false;
  static final Map<int, String> _raw = {}; // global ayah → marked-up text
  static final Map<int, List<TajweedSeg>> _cache = {};
  static final RegExp _tag = RegExp(r'\[([a-z])(?::\d+)?\[([^\]]*)\]');

  static Future<bool> ensureLoaded() async {
    if (_tried) return available;
    _tried = true;
    try {
      final s = await rootBundle.loadString('assets/quran/quran-tajweed.json');
      final j = jsonDecode(s) as Map<String, dynamic>;
      final surahs = ((j['data'] as Map)['surahs'] as List);
      for (final sr in surahs) {
        final sn = (sr['number'] as num).toInt();
        for (final a in (sr['ayahs'] as List)) {
          final an = (a['numberInSurah'] as num).toInt();
          _raw[QuranMeta.globalAyah(sn, an)] = a['text'] as String;
        }
      }
      available = _raw.length >= QuranMeta.totalAyahs - 5;
    } catch (_) {
      available = false;
    }
    ready.value = available;
    return available;
  }

  /// Segments of one ayah (Bismillah removed like in the normal view). Null when not available.
  static List<TajweedSeg>? segments(int surah, int ayah) {
    if (!available) return null;
    final g = QuranMeta.globalAyah(surah, ayah);
    final hit = _cache[g];
    if (hit != null) return hit;
    final raw = _raw[g];
    if (raw == null) return null;

    var segs = <TajweedSeg>[];
    var last = 0;
    for (final m in _tag.allMatches(raw)) {
      if (m.start > last) segs.add(TajweedSeg(raw.substring(last, m.start), null));
      segs.add(TajweedSeg(m.group(2)!, m.group(1)));
      last = m.end;
    }
    if (last < raw.length) segs.add(TajweedSeg(raw.substring(last), null));

    // Strip the leading Bismillah the same way the plain view does (by letters, not by exact string).
    final plain = segs.map((e) => e.text).join();
    final stripped = QuranText.stripBismillah(plain, surahNumber: surah, ayahNumber: ayah);
    var cut = plain.length - stripped.length;
    if (cut > 0) {
      final out = <TajweedSeg>[];
      for (final s in segs) {
        if (cut <= 0) {
          out.add(s);
        } else if (s.text.length <= cut) {
          cut -= s.text.length;
        } else {
          out.add(TajweedSeg(s.text.substring(cut), s.rule));
          cut = 0;
        }
      }
      segs = out;
      if (segs.isNotEmpty && segs.first.text.startsWith(' ')) {
        segs[0] = TajweedSeg(segs.first.text.trimLeft(), segs.first.rule);
      }
    }
    _cache[g] = segs;
    return segs;
  }

  /// Rule code → group (for colours and the legend).
  static String? groupOf(String? rule) => switch (rule) {
        'h' || 's' || 'l' => 'silent',
        'n' || 'p' || 'm' || 'o' => 'madd',
        'q' => 'qalqalah',
        'c' || 'f' => 'ikhfa',
        'w' || 'u' || 'a' || 'd' || 'b' => 'idgham',
        'i' => 'iqlab',
        'g' => 'ghunna',
        _ => null,
      };

  static const Map<String, Color> groupColors = {
    'silent': Color(0xFF9A9A9A),
    'madd': Color(0xFFD9542C),
    'qalqalah': Color(0xFF2A9D8F),
    'ikhfa': Color(0xFFE0A21E),
    'idgham': Color(0xFF3C9A4B),
    'iqlab': Color(0xFF2E86C1),
    'ghunna': Color(0xFFD65DA6),
  };

  static Color? colorOf(String? rule) {
    final g = groupOf(rule);
    return g == null ? null : groupColors[g];
  }

  /// (group, arabic label, english label) — shown as the legend.
  static const List<(String, String, String)> legend = [
    ('ghunna', 'غُنّة', 'Ghunna'),
    ('idgham', 'إدغام', 'Idgham'),
    ('ikhfa', 'إخفاء', 'Ikhfa'),
    ('iqlab', 'إقلاب', 'Iqlab'),
    ('qalqalah', 'قلقلة', 'Qalqalah'),
    ('madd', 'مدّ', 'Madd'),
    ('silent', 'لا يُنطق', 'Silent'),
  ];
}
