import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/data/known_cities.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../../core/services/hijri_api_service.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/services/quran_api_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../prayer/data/models/prayer_times_model.dart';
import '../../../prayer/data/repositories/prayer_repository.dart';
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
  Timer? _timer;

  HomeController() {
    instance = this;
    WidgetsBinding.instance.addObserver(this);
    _init();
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
    try {
      loc = await _locationService.resolve(requestPermission: false);
      final prevLat = prefs.getDouble('home_loc_lat');
      final prevLng = prefs.getDouble('home_loc_lng');
      if (prevLat != null && prevLng != null &&
          LocationService.distanceKm(prevLat, prevLng, loc.lat, loc.lng) > LocationService.movedKm) {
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
    // Keep the garden's Hijri calendar in step with the date shown on Home (Umm al-Qura).
    final apiHijri = prayerTimes?.dateInfo.hijri.date ?? '';
    if (apiHijri.isNotEmpty) HijriCalendar.calibrate(DateTime.now(), apiHijri);
    // Location may have changed → (re)schedule notifications; throttled to max once/5 min.
    // force=true only when the location actually moved significantly.
    NotificationCoordinator.instance.rescheduleAll();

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
    
    if (_timer == null && prayerTimes != null) {
      _calculateNextPrayer();
      _startCountdownTimer();
    }
  }

  /// Uses a 1-second tick when < 60 s remain, otherwise a 1-minute tick.
  /// Switching avoids ~59 wasted CPU wakes per minute during the long countdown.
  void _startCountdownTimer() {
    _timer?.cancel();
    final remaining = timeUntilNextPrayer.inSeconds;
    final interval = remaining <= 60
        ? const Duration(seconds: 1)
        : const Duration(minutes: 1);
    _timer = Timer.periodic(interval, (_) {
      _calculateNextPrayer();
      // If we just entered the last-60-seconds window, switch to 1-s ticks.
      if (timeUntilNextPrayer.inSeconds <= 60 && interval != const Duration(seconds: 1)) {
        _startCountdownTimer();
      }
    });
  }

  void _calculateNextPrayer() {
    if (prayerTimes == null) return;

    final now = DateTime.now();
    
    final timings = prayerTimes!.timings;
    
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
      final prevSecs = timeUntilNextPrayer.inSeconds;
      nextPrayerName = nextName;
      timeUntilNextPrayer = nextPrayerTime.difference(now);
      notifyListeners();
      // Crossed the 60-second threshold → switch tick rate
      final nowSecs = timeUntilNextPrayer.inSeconds;
      if ((prevSecs > 60 && nowSecs <= 60) || (prevSecs < 0 && nowSecs > 60)) {
        _startCountdownTimer();
      }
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
