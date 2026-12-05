import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists daily Azkar counter progress per category in SharedPreferences
/// with automatic daily reset when the calendar day changes.
class AzkarProgressStore {
  AzkarProgressStore._();
  static final AzkarProgressStore instance = AzkarProgressStore._();

  static const _kDay = 'azkar_progress_day_v1';
  static const _kData = 'azkar_progress_data_v1';

  static String todayKey([DateTime? now]) {
    final d = now ?? DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  /// Loads saved counts for [categoryName] for today (returns empty map on new day).
  Future<Map<int, int>> loadCategory(String categoryName, {DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    final today = todayKey(now);
    final savedDay = prefs.getString(_kDay);
    if (savedDay != today) {
      await prefs.setString(_kDay, today);
      await prefs.remove(_kData);
      return {};
    }
    final raw = prefs.getString(_kData);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      final cat = decoded[categoryName];
      if (cat is! Map) return {};
      final result = <int, int>{};
      for (final e in cat.entries) {
        final idx = int.tryParse(e.key.toString());
        final val = e.value is int ? e.value as int : int.tryParse(e.value.toString());
        if (idx != null && val != null && val >= 0) {
          result[idx] = val;
        }
      }
      return result;
    } catch (_) {
      return {};
    }
  }

  /// Saves counts for [categoryName] for today without overwriting other categories.
  Future<void> saveCategory(
    String categoryName,
    Map<int, int> counts, {
    DateTime? now,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final today = todayKey(now);
    final savedDay = prefs.getString(_kDay);
    Map<String, dynamic> all = {};
    if (savedDay == today) {
      final raw = prefs.getString(_kData);
      if (raw != null && raw.isNotEmpty) {
        try {
          final decoded = jsonDecode(raw);
          if (decoded is Map) {
            all = Map<String, dynamic>.from(decoded);
          }
        } catch (_) {}
      }
    }
    all[categoryName] = {
      for (final e in counts.entries) e.key.toString(): e.value,
    };
    await prefs.setString(_kDay, today);
    await prefs.setString(_kData, jsonEncode(all));
  }

  /// Clears saved progress for a single [categoryName].
  Future<void> resetCategory(String categoryName, {DateTime? now}) async {
    await saveCategory(categoryName, const {}, now: now);
  }
}
