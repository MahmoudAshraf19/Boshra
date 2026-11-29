import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../quran_meta.dart';

/// Highlight colours (also the colour of the ayah end-marker in the reader).
class MarkPalette {
  MarkPalette._();
  static const List<Color> colors = [
    Color(0xFFDDA15E), // gold
    Color(0xFF6FB98F), // green
    Color(0xFF5B9BD5), // blue
    Color(0xFFE07A8A), // rose
    Color(0xFFB48EDB), // violet
  ];
  static const List<String> namesAr = ['ذهبي', 'أخضر', 'أزرق', 'وردي', 'بنفسجي'];
  static const List<String> namesEn = ['Gold', 'Green', 'Blue', 'Rose', 'Violet'];
  static Color of(int i) => colors[i.clamp(0, colors.length - 1)];
}

class MarkCollection {
  final String id;
  final String ar;
  final String en;
  final IconData icon;
  final bool builtin;
  const MarkCollection(this.id, this.ar, this.en, this.icon, {this.builtin = false});

  Map<String, dynamic> toJson() => {'id': id, 'n': ar};
}

class AyahMark {
  final String id; // "surah:ayah"
  final int surah;
  final int ayah;
  final String collection;
  final int colorIdx;
  final String note;
  final int createdMs;
  const AyahMark({
    required this.id,
    required this.surah,
    required this.ayah,
    required this.collection,
    required this.colorIdx,
    required this.note,
    required this.createdMs,
  });

  int get global => QuranMeta.globalAyah(surah, ayah);
  Color get color => MarkPalette.of(colorIdx);

  Map<String, dynamic> toJson() =>
      {'s': surah, 'a': ayah, 'c': collection, 'k': colorIdx, 'n': note, 't': createdMs};

  factory AyahMark.fromJson(Map<String, dynamic> j) {
    final s = (j['s'] as num).toInt();
    final a = (j['a'] as num).toInt();
    return AyahMark(
      id: '$s:$a',
      surah: s,
      ayah: a,
      collection: (j['c'] as String?) ?? 'bookmark',
      colorIdx: (j['k'] as num?)?.toInt() ?? 0,
      note: (j['n'] as String?) ?? '',
      createdMs: (j['t'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Bookmarks, colour highlights and notes on ayahs, organised in collections.
/// One mark per ayah. Stored as JSON in SharedPreferences (a few KB even for thousands of marks);
/// the API is small on purpose so it can later move to Drift/Isar without touching the UI.
class MarksStore extends ChangeNotifier {
  MarksStore._();
  static final MarksStore instance = MarksStore._();

  static const _marksKey = 'quran_marks_v1';
  static const _colsKey = 'quran_collections_v1';

  static const List<MarkCollection> builtins = [
    MarkCollection('bookmark', 'علامات مرجعية', 'Bookmarks', Icons.bookmark_rounded, builtin: true),
    MarkCollection('hifz', 'حفظ', 'Memorisation', Icons.psychology_rounded, builtin: true),
    MarkCollection('tadabbur', 'تدبّر', 'Reflection', Icons.lightbulb_rounded, builtin: true),
    MarkCollection('dua', 'دعاء', "Du'a", Icons.volunteer_activism_rounded, builtin: true),
  ];

  final Map<int, AyahMark> _byGlobal = {};
  final List<MarkCollection> _custom = [];
  bool _loaded = false;

  List<MarkCollection> get collections => [...builtins, ..._custom];
  MarkCollection collectionOf(String id) =>
      collections.firstWhere((c) => c.id == id, orElse: () => builtins.first);

  List<AyahMark> get all => _byGlobal.values.toList()..sort((a, b) => b.createdMs.compareTo(a.createdMs));
  List<AyahMark> inCollection(String id) => all.where((m) => m.collection == id).toList();
  int countIn(String id) => _byGlobal.values.where((m) => m.collection == id).length;

  AyahMark? markFor(int surah, int ayah) => _byGlobal[QuranMeta.globalAyah(surah, ayah)];
  AyahMark? markByGlobal(int global) => _byGlobal[global];

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      final colsRaw = p.getString(_colsKey);
      if (colsRaw != null && colsRaw.isNotEmpty) {
        for (final c in (jsonDecode(colsRaw) as List)) {
          final m = (c as Map).cast<String, dynamic>();
          _custom.add(MarkCollection(m['id'] as String, m['n'] as String, m['n'] as String, Icons.folder_rounded));
        }
      }
      final raw = p.getString(_marksKey);
      if (raw != null && raw.isNotEmpty) {
        for (final j in (jsonDecode(raw) as List)) {
          final m = AyahMark.fromJson((j as Map).cast<String, dynamic>());
          if (m.surah >= 1 && m.surah <= 114 && m.ayah >= 1 && m.ayah <= QuranMeta.ayahCount(m.surah)) {
            _byGlobal[m.global] = m;
          }
        }
      }
      // One-time import of the old single bookmark.
      if (!(p.getBool('marks_migrated_v1') ?? false)) {
        final s = p.getInt('bookmark_surah');
        final a = p.getInt('bookmark_ayah');
        if (s != null && a != null && s >= 1 && s <= 114 && a >= 1 && a <= QuranMeta.ayahCount(s)) {
          final g = QuranMeta.globalAyah(s, a);
          _byGlobal.putIfAbsent(
              g,
              () => AyahMark(
                  id: '$s:$a',
                  surah: s,
                  ayah: a,
                  collection: 'bookmark',
                  colorIdx: 0,
                  note: '',
                  createdMs: DateTime.now().millisecondsSinceEpoch));
        }
        await p.setBool('marks_migrated_v1', true);
        await _persist();
      }
    } catch (_) {}
    notifyListeners();
  }

  Future<void> _persist() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_marksKey, jsonEncode(_byGlobal.values.map((m) => m.toJson()).toList()));
      await p.setString(_colsKey, jsonEncode(_custom.map((c) => c.toJson()).toList()));
    } catch (_) {}
  }

  Future<void> upsert(int surah, int ayah, {required String collection, required int colorIdx, String note = ''}) async {
    final g = QuranMeta.globalAyah(surah, ayah);
    final old = _byGlobal[g];
    _byGlobal[g] = AyahMark(
      id: '$surah:$ayah',
      surah: surah,
      ayah: ayah,
      collection: collection,
      colorIdx: colorIdx,
      note: note.trim(),
      createdMs: old?.createdMs ?? DateTime.now().millisecondsSinceEpoch,
    );
    // Keep the legacy "single bookmark" keys in sync: the Quran intro screen and any old code still read them.
    if (collection == 'bookmark') {
      try {
        final p = await SharedPreferences.getInstance();
        await p.setInt('bookmark_surah', surah);
        await p.setInt('bookmark_ayah', ayah);
      } catch (_) {}
    }
    notifyListeners();
    await _persist();
  }

  Future<void> remove(int surah, int ayah) async {
    _byGlobal.remove(QuranMeta.globalAyah(surah, ayah));
    notifyListeners();
    await _persist();
  }

  Future<MarkCollection> addCollection(String name) async {
    final n = name.trim();
    final c = MarkCollection('c_${DateTime.now().millisecondsSinceEpoch}', n, n, Icons.folder_rounded);
    _custom.add(c);
    notifyListeners();
    await _persist();
    return c;
  }

  /// Deleting a custom collection moves its marks to "Bookmarks" (nothing is lost).
  Future<void> removeCollection(String id) async {
    if (builtins.any((b) => b.id == id)) return;
    _custom.removeWhere((c) => c.id == id);
    for (final g in _byGlobal.keys.toList()) {
      final m = _byGlobal[g]!;
      if (m.collection == id) {
        _byGlobal[g] = AyahMark(
            id: m.id,
            surah: m.surah,
            ayah: m.ayah,
            collection: 'bookmark',
            colorIdx: m.colorIdx,
            note: m.note,
            createdMs: m.createdMs);
      }
    }
    notifyListeners();
    await _persist();
  }
}
