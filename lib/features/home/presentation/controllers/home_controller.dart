import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/data/known_cities.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../../core/season/season_service.dart';
import '../../../../core/services/hijri_api_service.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/services/quran_api_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../prayer/data/models/prayer_times_model.dart';
import '../../../prayer/data/repositories/prayer_repository.dart';
import '../../../prayer/domain/iqama_settings.dart';
import '../../../quran/data/models/quran_models.dart';
import '../../../tracker/data/hijri_calendar.dart';

class HomeController extends ChangeNotifier with WidgetsBindingObserver {
  static HomeController? instance;

  final PrayerRepository _prayerRepo = PrayerRepository();
  final LocationService _locationService = LocationService();
  final HijriApiService _hijriService = HijriApiService();
  final QuranApiService _quranService = QuranApiService();

  PrayerTimesModel? prayerTimes;
  HijriDateModel? hijriDate;
  AyahModel? dailyAyah;
  String locationName = '...';
  bool isLoading = true;
  /// true while the shown times are based on a default city (no GPS / no permission / no choice).
  bool isFallbackLocation = false;
  DateTime? _lastResumeSync;

  String nextPrayerName = '';
  Duration timeUntilNextPrayer = Duration.zero;
  /// Adhan → iqama window: from the Adhan until the mosque's iqama the Home stays on the CURRENT
  /// prayer ("it's time for the Dhuhr Adhan") before moving on to the next one.
  bool inAdhanWindow = false;
  String currentPrayerName = ''; // 'Fajr' | 'Dhuhr' | 'Asr' | 'Maghrib' | 'Isha' while [inAdhanWindow]
  int currentPrayerIndex = -1;
  Duration timeUntilIqama = Duration.zero;
  static const _prayerKeys = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];

  /// The prayer to highlight in the 5-prayer row: the current one during the window, else the next.
  String get highlightedPrayerName => inAdhanWindow ? currentPrayerName : nextPrayerName;

  Timer? _timer;
  DateTime Function() _clock = DateTime.now;
  int _lastPrayerDay = 0;

  @visibleForTesting
  bool get hasActiveTimer => _timer?.isActive ?? false;

  @visibleForTesting
  void setTestClock(DateTime Function() clock) => _clock = clock;

  @visibleForTesting
  void setPrayerTimesForTest(PrayerTimesModel model) {
    prayerTimes = model;
    _lastPrayerDay = _clock().day;
    _calculateNextPrayer();
    _startCountdownTimer();
  }

  @visibleForTesting
  void tickForTest() => _calculateNextPrayer();

  HomeController({bool autoInit = true}) {
    instance = this;
    WidgetsBinding.instance.addObserver(this);
    if (autoInit) _init();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      // Screen locked or app in background: CANCEL timer completely to allow CPU Doze mode.
      _stopTimer();
    } else if (state == AppLifecycleState.resumed) {
      // App brought back to foreground: recalculate and resume countdown.
      unawaited(IqamaSettings.load(fresh: true).then((_) => _calculateNextPrayer()));
      _calculateNextPrayer();
      _startCountdownTimer();
      onAppResumed();
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> refreshData() async {
    isLoading = true;
    notifyListeners();
    await _syncDataInBackground();
    isLoading = false;
    notifyListeners();
  }

  /// Call when the app returns to the foreground: re-checks the location at most every
  /// 3 minutes (permission granted in Settings, travelled, GPS switched on...).
  Future<void> onAppResumed() async {
    final now = DateTime.now();
    if (_lastResumeSync != null && now.difference(_lastResumeSync!) < const Duration(minutes: 3)) return;
    _lastResumeSync = now;
    PrayerRepository.invalidateLocation();
    await refreshData();
  }

  Future<void> _init() async {
    // 1. Load instantly from cache
    await _loadFromCache();
    
    // 2. Show UI immediately
    isLoading = false;
    notifyListeners();
    
    await IqamaSettings.load(); // the mosque's iqama delays (needed for the Adhan window)

    // 3. Start Timer for next prayer countdown
    if (prayerTimes != null) {
      _calculateNextPrayer();
      _startCountdownTimer();
    }

    // 4. Fetch fresh data in background
    _syncDataInBackground();
  }

  Future<void> _loadFromCache() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load location name
    locationName = prefs.getString('cached_location_name') ?? '...';
    
    // Load Prayer Times (uses its own cache)
    prayerTimes = await _prayerRepo.getTodayPrayerTimes(skipLocationFetch: true);
    // Rajab starts/ends at Maghrib: tell the season engine today's Maghrib.
    if (prayerTimes != null) SeasonProvider.reportMaghrib(prayerTimes!.timings.maghrib);
    
    // Load Hijri Date
    final cachedHijri = prefs.getString('cached_hijri_date');
    if (cachedHijri != null) {
      try {
        hijriDate = HijriDateModel.fromJson(json.decode(cachedHijri));
      } catch (_) {}
    }

    // Load Ayah of the day
    await _fetchAyahOfTheDay(fromCacheOnly: true);
  }

  Future<void> _syncDataInBackground() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. Resolve location (manual city > GPS > saved > regional default). Never Makkah.
    ResolvedLocation? loc;
    var locationChanged = false; // first resolve ever, or the user really moved
    try {
      loc = await _locationService.resolve(requestPermission: false);
      final prevLat = prefs.getDouble('home_loc_lat');
      final prevLng = prefs.getDouble('home_loc_lng');
      if (prevLat == null || prevLng == null) {
        locationChanged = true;
      } else if (LocationService.distanceKm(prevLat, prevLng, loc.lat, loc.lng) > LocationService.movedKm) {
        locationChanged = true;
        PrayerRepository.invalidateLocation(); // the user travelled → recompute for the new place
      }
      await prefs.setDouble('home_loc_lat', loc.lat);
      await prefs.setDouble('home_loc_lng', loc.lng);
      isFallbackLocation = !loc.isReal;
      if (loc.name != null) {
        locationName = loc.name!;
      } else {
        final name = await _locationService.getLocationName(loc.lat, loc.lng);
        if (name != null) locationName = name;
      }
      if (locationName != '...') prefs.setString('cached_location_name', locationName);
    } catch (e) {
      appLog('Location sync error: $e');
      if (locationName == '...') locationName = KnownCities.cairo.nameAr;
    }

    // 2. Fetch Prayer Times fresh (now with location)
    prayerTimes = await _prayerRepo.getTodayPrayerTimes();
    _lastPrayerDay = _clock().day;
    // Keep the garden's Hijri calendar in step with the date shown on Home (Umm al-Qura).
    final apiHijri = prayerTimes?.dateInfo.hijri.date ?? '';
    if (apiHijri.isNotEmpty) HijriCalendar.calibrate(DateTime.now(), apiHijri);
    if (prayerTimes != null) SeasonProvider.reportMaghrib(prayerTimes!.timings.maghrib);
    // Location may have changed → (re)schedule notifications. Forced when the location is new or
    // really moved (the throttle must never keep a schedule built for the wrong place).
    NotificationCoordinator.instance.rescheduleAll(force: locationChanged);

    // 3. Fetch Hijri Date
    final todayStr = DateFormat('dd-MM-yyyy').format(DateTime.now());
    final newHijri = await _hijriService.convertDate(todayStr);
    if (newHijri != null) {
      hijriDate = newHijri;
      prefs.setString('cached_hijri_date', json.encode(hijriDate!.toJson()));
    }

    // 4. Fetch Ayah of the day (network if needed)
    await _fetchAyahOfTheDay(fromCacheOnly: false);
    
    notifyListeners();
    
    if (prayerTimes != null) {
      _calculateNextPrayer();
      _startCountdownTimer();
    }
  }

  /// Ticks every 1 second while the screen is in the foreground so the HH:MM:SS
  /// countdown stays accurate. Cancelled automatically in [didChangeAppLifecycleState]
  /// when the app enters the background / screen locks, and in [dispose].
  void _startCountdownTimer() {
    _stopTimer();
    if (prayerTimes == null) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _calculateNextPrayer();
    });
  }

  void _calculateNextPrayer() {
    if (prayerTimes == null) return;

    final now = _clock();
    if (_lastPrayerDay != 0 && now.day != _lastPrayerDay) {
      _lastPrayerDay = now.day;
      // Calendar date rolled over → refresh today's prayer schedule in background.
      _syncDataInBackground();
    }
    
    final timings = prayerTimes!.timings;

    // --- Adhan → iqama window
    final starts = [timings.fajr, timings.dhuhr, timings.asr, timings.maghrib, timings.isha];
    final delays = IqamaSettings.current.profile.minutes;
    var win = false;
    var winIdx = -1;
    var untilIqama = Duration.zero;
    for (var i = 0; i < 5; i++) {
      final s = _clockTime(starts[i], now);
      if (s == null) continue;
      final end = s.add(Duration(minutes: i < delays.length ? delays[i] : 15));
      if (!now.isBefore(s) && now.isBefore(end)) {
        win = true;
        winIdx = i;
        untilIqama = end.difference(now);
        break;
      }
    }
    inAdhanWindow = win;
    currentPrayerIndex = winIdx;
    currentPrayerName = winIdx >= 0 ? _prayerKeys[winIdx] : '';
    timeUntilIqama = untilIqama;

    // Map prayer names to their times
    final Map<String, String> prayers = {
      'Fajr': timings.fajr,
      'Dhuhr': timings.dhuhr,
      'Asr': timings.asr,
      'Maghrib': timings.maghrib,
      'Isha': timings.isha,
    };

    DateTime? nextPrayerTime;
    String nextName = '';

    for (var entry in prayers.entries) {
      // Parse the time string (e.g. "05:30")
      final parts = entry.value.split(':');
      if (parts.length == 2) {
        final hour = int.tryParse(parts[0]) ?? 0;
        final min = int.tryParse(parts[1].split(' ')[0]) ?? 0; // split space to handle '05:30 (EEST)' if present
        
        final prayerTime = DateTime(now.year, now.month, now.day, hour, min);
        
        if (prayerTime.isAfter(now)) {
          nextPrayerTime = prayerTime;
          nextName = entry.key;
          break;
        }
      }
    }

    // If all prayers today have passed, the next prayer is Fajr tomorrow
    if (nextPrayerTime == null) {
      final parts = timings.fajr.split(':');
      if (parts.length == 2) {
        final hour = int.tryParse(parts[0]) ?? 0;
        final min = int.tryParse(parts[1].split(' ')[0]) ?? 0;
        
        // Add 1 day
        nextPrayerTime = DateTime(now.year, now.month, now.day + 1, hour, min);
        nextName = 'Fajr';
      }
    }

    if (nextPrayerTime != null) {
      final diff = nextPrayerTime.difference(now);
      nextPrayerName = nextName;
      timeUntilNextPrayer = diff.isNegative ? Duration.zero : diff;
      notifyListeners();
    }
  }

  Future<void> _fetchAyahOfTheDay({bool fromCacheOnly = false}) async {
    final now = DateTime.now();
    int fajrHour = 5;
    int fajrMin = 0;
    
    if (prayerTimes != null) {
      final fajrTimeStr = prayerTimes!.timings.fajr.split(' ')[0];
      final parts = fajrTimeStr.split(':');
      fajrHour = int.tryParse(parts[0]) ?? 5;
      fajrMin = int.tryParse(parts[1]) ?? 0;
    }
    
    final fajrDateTime = DateTime(now.year, now.month, now.day, fajrHour, fajrMin);
    
    DateTime ayahDay = now;
    if (now.isBefore(fajrDateTime)) {
      ayahDay = now.subtract(const Duration(days: 1));
    }
    
    final dayKey = 'ayah_of_day_${ayahDay.year}_${ayahDay.month}_${ayahDay.day}';
    final prefs = await SharedPreferences.getInstance();
    
    final cachedAyahJson = prefs.getString(dayKey);
    if (cachedAyahJson != null) {
      try {
        final decoded = json.decode(cachedAyahJson);
        dailyAyah = AyahModel.fromJson(decoded);
        return;
      } catch (e) {
        debugPrint('Error decoding cached Ayah: $e');
      }
    }
    
    if (fromCacheOnly) return;
    
    // Fetch new Ayah if not cached
    final newAyah = await _quranService.getRandomAyah();
    if (newAyah != null) {
      dailyAyah = newAyah;
      prefs.setString(dayKey, json.encode(newAyah.toJson()));
    }
  }

  DateTime? _clockTime(String raw, DateTime now) {
    final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
    if (m == null) return null;
    final h = int.parse(m.group(1)!);
    final mi = int.parse(m.group(2)!);
    if (h > 23 || mi > 59) return null;
    return DateTime(now.year, now.month, now.day, h, mi);
  }

  /// mm:ss until the iqama (only meaningful while [inAdhanWindow]).
  String get formattedIqamaCountdown {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(timeUntilIqama.inMinutes)}:${two(timeUntilIqama.inSeconds.remainder(60))}';
  }

  String get formattedCountdown {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(timeUntilNextPrayer.inHours);
    final minutes = twoDigits(timeUntilNextPrayer.inMinutes.remainder(60));
    final seconds = twoDigits(timeUntilNextPrayer.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (instance == this) instance = null;
    _stopTimer();
    super.dispose();
  }
}
