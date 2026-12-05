import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Recent searches (last 12) — local only.
class SearchHistoryStore extends ChangeNotifier {
  SearchHistoryStore._();
  static final SearchHistoryStore instance = SearchHistoryStore._();
  static const _key = 'quran_search_history_v1';
  static const _max = 12;

  final List<String> _items = [];
  bool _loaded = false;
  List<String> get items => List.unmodifiable(_items);

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      _items.addAll(p.getStringList(_key) ?? const []);
      notifyListeners();
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setStringList(_key, _items);
    } catch (_) {}
  }

  Future<void> add(String q) async {
    final t = q.trim();
    if (t.length < 2) return;
    _items.remove(t);
    _items.insert(0, t);
    if (_items.length > _max) _items.removeRange(_max, _items.length);
    notifyListeners();
    await _save();
  }

  Future<void> remove(String q) async {
    _items.remove(q);
    notifyListeners();
    await _save();
  }

  Future<void> clear() async {
    _items.clear();
    notifyListeners();
    await _save();
  }
}

/// Ayahs the user shared (most recent first, max 100). Written by [AyahShareService].
class SharedAyahsLog {
  SharedAyahsLog._();
  static const _key = 'quran_shared_ayahs_v1';
  static const _max = 100;

  static Future<void> record(int global) async {
    try {
      final p = await SharedPreferences.getInstance();
      final list = await _read(p);
      list.remove(global);
      list.insert(0, global);
      if (list.length > _max) list.removeRange(_max, list.length);
      await p.setString(_key, jsonEncode(list));
    } catch (_) {}
  }

  static Future<List<int>> all() async {
    try {
      return await _read(await SharedPreferences.getInstance());
    } catch (_) {
      return [];
    }
  }

  static Future<List<int>> _read(SharedPreferences p) async {
    final raw = p.getString(_key);
    if (raw == null || raw.isEmpty) return [];
    return [for (final v in (jsonDecode(raw) as List)) (v as num).toInt()];
  }
}
