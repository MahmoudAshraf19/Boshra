import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../hifz/data/hifz_store.dart';
import '../../quran/data/khatma/khatma_plan.dart';
import '../../tracker/data/hijri_calendar.dart';
import '../../tracker/data/pattern_analyzer.dart';
import '../../tracker/data/prayer_tracker.dart';
import 'bushra_gifts.dart';

class BushraGiftRec {
  final String id;
  final String day;
  const BushraGiftRec(this.id, this.day);
}

class BushraTrip {
  final int start; // epoch ms
  final int back;
  const BushraTrip(this.start, this.back);
}

/// Bushra's life with the user: what she remembers, where she is, what she brought back.
///
/// Design rules ("no guilt"):
///  • Everything here only GROWS (days together, lifetime prayers, moments, gifts). Nothing is lost.
///  • Absence is never counted or shown. A long absence means a longer journey and MORE gifts.
///  • State is derived from timestamps, so it works offline and needs no background timers.
///  • Storage is small and bounded: counters, a fixed vocabulary of moments, ≤120 gifts.
class BushraLifeStore extends ChangeNotifier {
  BushraLifeStore._();
  static final BushraLifeStore instance = BushraLifeStore._();

  static const _key = 'bushra_life_v1';
  static const int dailyGiftCap = 2;
  static const int _giftBoxCap = 120;

  // ---- persisted
  String first = ''; // yyyy-MM-dd of the first day together (estimated for existing users)
  int opened = 0; // days the app was opened
  String lastOpen = '';
  String _fold = ''; // lifetime prayers are folded day by day (the tracker keeps ~13 months only)
  int _foldN = 0;
  int _giftCounter = 0;
  final Map<String, String> moments = {}; // id → yyyy-MM-dd ('' = long ago / unknown)
  final List<BushraGiftRec> gifts = []; // newest first
  final List<String> pending = []; // gifts waiting to be opened
  BushraTrip? trip;
  int _lastTripStart = 0;
  String _giftDay = '';
  int _giftToday = 0;
  int _returnGap = 0; // >0 → show the "welcome back" scene once
  int _annivShown = 0;
  final List<int> _ramYears = [];

  // ---- runtime
  bool _inited = false;
  int lifetimePrayers = 0;
  bool fajrKeeper = false;
  bool nightOwl = false;
  int ramadanNumber = 0; // 0 = not Ramadan now
  int annivPendingYears = 0;
  bool isAnnivDay = false; // today is the anniversary of our first day
  DateTime? justBackAt;
  bool justBackGift = false;

  bool get hasPending => pending.isNotEmpty;
  bool get returnScenePending => _returnGap > 0 && pending.isNotEmpty;
  int get returnGap => _returnGap;

  bool get isAway {
    final t = trip;
    if (t == null) return false;
    final now = DateTime.now().millisecondsSinceEpoch;
    final back = math.min(t.back, t.start + 10 * 60000);
    return now < back;
  }

  int get awayMinutes {
    final t = trip;
    if (t == null) return 0;
    final now = DateTime.now().millisecondsSinceEpoch;
    final back = math.min(t.back, t.start + 10 * 60000);
    final ms = back - now;
    return ms <= 0 ? 0 : (ms / 60000).ceil().clamp(0, 10);
  }

  bool get justBack => justBackAt != null && DateTime.now().difference(justBackAt!).inSeconds < 90;

  static String _key2(DateTime d) => PrayerTracker.dayKey(d);
  static int _bits(int v) {
    var n = 0;
    while (v != 0) {
      n += v & 1;
      v >>= 1;
    }
    return n;
  }

  // ------------------------------------------------------------------------------ lifecycle
  Future<void>? _initFuture;

  /// Safe to call many times: everyone awaits the same load.
  Future<void> init() => _initFuture ??= _init();

  Future<void> _init() async {
    _inited = true;
    try {
      await HijriCalendar.load();
      final p = await SharedPreferences.getInstance();
      final raw = p.getString(_key);
      final fresh = raw == null;
      if (raw != null) _fromJson(raw);

      final now = DateTime.now();
      final today = _key2(now);
      final tracker = await PrayerTracker.load();

      // first day: never later than the evidence we have
      final keys = tracker.entries.where((e) => e.value > 0).map((e) => e.key).toList()..sort();
      final earliest = keys.isEmpty ? null : keys.first;
      if (first.isEmpty) first = (earliest != null && earliest.compareTo(today) < 0) ? earliest : today;
      if (earliest != null && earliest.compareTo(first) < 0) first = earliest;
      moments.putIfAbsent('met', () => first);

      // opened today
      if (lastOpen != today) {
        if (lastOpen.isNotEmpty) {
          final gap = DateTime.parse(today).difference(DateTime.parse(lastOpen)).inDays;
          if (gap >= 3) {
            // a long absence = a longer journey and a richer gift basket (never a penalty)
            final n = gap >= 30 ? 4 : (gap >= 7 ? 3 : 2);
            for (var i = 0; i < n; i++) {
              pending.add(BushraGifts.pick(_giftCounter++));
            }
            _returnGap = gap;
            trip = null;
          }
        }
        opened++;
        lastOpen = today;
      }

      _foldLifetime(tracker, now);
      if (earliest != null) moments.putIfAbsent('first_prayer', () => earliest);

      // first hifz / first khatma
      try {
        await HifzStore.instance.load();
        final items = HifzStore.instance.items;
        if (items.isNotEmpty) {
          final ms = items.map((e) => e.createdMs).reduce((a, b) => a < b ? a : b);
          moments.putIfAbsent('first_hifz', () => _key2(DateTime.fromMillisecondsSinceEpoch(ms)));
        }
      } catch (_) {}
      try {
        await KhatmaStore.instance.load();
        if (KhatmaStore.instance.completed > 0) moments.putIfAbsent('first_khatma', () => fresh ? '' : today);
      } catch (_) {}

      // streak milestones
      final best = PrayerTracker.bestStreakAll(tracker);
      for (final t in const [7, 30, 100]) {
        if (best >= t) moments.putIfAbsent('streak:$t', () => fresh ? '' : today);
      }

      // Ramadan together
      final h = HijriCalendar.fromGregorian(now);
      if (h.month == 9) {
        if (!_ramYears.contains(h.year)) {
          _ramYears.add(h.year);
          _ramYears.sort();
        }
        moments.putIfAbsent('ram:${h.year}', () => today);
        ramadanNumber = _ramYears.indexOf(h.year) + 1;
      } else {
        ramadanNumber = 0;
      }

      // anniversary (shown once, within a week of the day)
      final f = DateTime.parse(first);
      final years = now.year - f.year;
      isAnnivDay = years >= 1 && now.month == f.month && now.day == f.day;
      if (years >= 1) {
        final d = DateTime(f.year + years, f.month, f.day);
        final since = now.difference(d).inDays;
        if (since >= 0 && since < 7 && _annivShown < years) {
          annivPendingYears = years;
          moments.putIfAbsent('anniv:$years', () => today);
        }
      }

      await _computeRhythm();
      await tick(save: false);
      await _save();
      notifyListeners();
    } catch (e) {
      debugPrint('BushraLife init: $e');
    }
  }

  // ------------------------------------------------------------------------------ counters
  void _foldLifetime(Map<String, int> tracker, DateTime now) {
    final cutoff = _key2(now.subtract(const Duration(days: 2)));
    var newFold = _fold;
    for (final e in tracker.entries) {
      if (e.key.compareTo(cutoff) <= 0 && (_fold.isEmpty || e.key.compareTo(_fold) > 0)) {
        _foldN += _bits(e.value);
        if (newFold.isEmpty || e.key.compareTo(newFold) > 0) newFold = e.key;
      }
    }
    _fold = newFold;
    var live = 0;
    for (final e in tracker.entries) {
      if (_fold.isEmpty || e.key.compareTo(_fold) > 0) live += _bits(e.value);
    }
    lifetimePrayers = _foldN + live;
  }

  Future<void> _computeRhythm() async {
    try {
      final ins = await PatternAnalyzer.analyze();
      // keeps Fajr (no judgement is shown for the opposite)
      fajrKeeper = ins.enoughData && ins.trackedDays >= 7 && ins.missed[0] <= 1;
      final times = await PrayerTracker.loadMarkTimes();
      final cutoff = _key2(DateTime.now().subtract(const Duration(days: 14)));
      var lateIsha = 0;
      for (final e in times.entries) {
        if (e.key.compareTo(cutoff) < 0 || e.value.length < 5) continue;
        if (e.value[4] >= 22 * 60) lateIsha++;
      }
      nightOwl = lateIsha >= 4;
    } catch (_) {}
  }

  // ------------------------------------------------------------------------------ trips & gifts
  int _giftsLeftToday() {
    final today = _key2(DateTime.now());
    if (_giftDay != today) {
      _giftDay = today;
      _giftToday = 0;
    }
    return dailyGiftCap - _giftToday;
  }

  /// Called by the tracker when a prayer of TODAY is logged: Bushra flies to the mosque.
  Future<void> onPrayerLogged(DateTime date) async {
    if (!_inited) return;
    final now = DateTime.now();
    if (_key2(date) != _key2(now)) return;
    moments.putIfAbsent('first_prayer', () => _key2(now));
    lifetimePrayers++;
    final ms = now.millisecondsSinceEpoch;
    if (trip == null && ms - _lastTripStart >= 10 * 60000) {
      const away = 10; // max 10 minutes
      trip = BushraTrip(ms, ms + away * 60000);
      _lastTripStart = ms;
    }
    await _save();
    notifyListeners();
  }

  /// Completes a finished trip. Returns true when something changed.
  Future<bool> tick({bool save = true}) async {
    final t = trip;
    if (t == null) return false;
    final now = DateTime.now().millisecondsSinceEpoch;
    final back = math.min(t.back, t.start + 10 * 60000);
    if (now < back) return false;
    if (_giftsLeftToday() > 0) {
      pending.add(BushraGifts.pick(_giftCounter++));
      _giftToday++;
      justBackGift = true;
    } else {
      justBackGift = false;
    }
    justBackAt = DateTime.now();
    trip = null;
    if (save) {
      await _save();
      notifyListeners();
    }
    return true;
  }

  /// Moves the waiting gifts into the gift box and returns them.
  Future<List<String>> openPending() async {
    final ids = List<String>.from(pending);
    pending.clear();
    final today = _key2(DateTime.now());
    for (final id in ids.reversed) {
      gifts.insert(0, BushraGiftRec(id, today));
    }
    while (gifts.length > _giftBoxCap) {
      gifts.removeLast();
    }
    await _save();
    notifyListeners();
    return ids;
  }

  /// One-shot scenes.
  int takeReturnScene() {
    final g = _returnGap;
    _returnGap = 0;
    _save();
    return g;
  }

  int takeAnniversary() {
    final y = annivPendingYears;
    if (y > 0) {
      _annivShown = y;
      annivPendingYears = 0;
      _save();
    }
    return y;
  }

  // ------------------------------------------------------------------------------ storage
  void _fromJson(String raw) {
    try {
      final j = (jsonDecode(raw) as Map).cast<String, dynamic>();
      first = j['first'] as String? ?? '';
      opened = (j['opened'] as num?)?.toInt() ?? 0;
      lastOpen = j['last'] as String? ?? '';
      _fold = j['fold'] as String? ?? '';
      _foldN = (j['foldN'] as num?)?.toInt() ?? 0;
      _giftCounter = (j['gc'] as num?)?.toInt() ?? 0;
      moments
        ..clear()
        ..addAll(((j['mom'] as Map?) ?? {}).map((k, v) => MapEntry('$k', '$v')));
      gifts
        ..clear()
        ..addAll(((j['gifts'] as List?) ?? []).map((e) => BushraGiftRec('${(e as List)[0]}', '${e[1]}')));
      pending
        ..clear()
        ..addAll(((j['pend'] as List?) ?? []).map((e) => '$e'));
      final t = j['trip'] as List?;
      if (t != null) {
        final start = (t[0] as num).toInt();
        var back = (t[1] as num).toInt();
        if (back - start > 10 * 60000) {
          back = start + 10 * 60000;
        }
        trip = BushraTrip(start, back);
      } else {
        trip = null;
      }
      _lastTripStart = (j['lts'] as num?)?.toInt() ?? 0;
      _giftDay = j['gd'] as String? ?? '';
      _giftToday = (j['gt'] as num?)?.toInt() ?? 0;
      _returnGap = (j['ret'] as num?)?.toInt() ?? 0;
      _annivShown = (j['anv'] as num?)?.toInt() ?? 0;
      _ramYears
        ..clear()
        ..addAll(((j['ram'] as List?) ?? []).map((e) => (e as num).toInt()));
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(
        _key,
        jsonEncode({
          'first': first,
          'opened': opened,
          'last': lastOpen,
          'fold': _fold,
          'foldN': _foldN,
          'gc': _giftCounter,
          'mom': moments,
          'gifts': gifts.map((g) => [g.id, g.day]).toList(),
          'pend': pending,
          'trip': trip == null ? null : [trip!.start, trip!.back],
          'lts': _lastTripStart,
          'gd': _giftDay,
          'gt': _giftToday,
          'ret': _returnGap,
          'anv': _annivShown,
          'ram': _ramYears,
        }),
      );
    } catch (_) {}
  }
}
