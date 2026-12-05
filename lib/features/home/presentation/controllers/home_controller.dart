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
    _lastPrayerDay = _clock().day;
    // Keep the garden's Hijri calendar in step with the date shown on Home (Umm al-Qura).
    final apiHijri = prayerTimes?.dateInfo.hijri.date ?? '';
    if (apiHijri.isNotEmpty) HijriCalendar.calibrate(DateTime.now(), apiHijri);
    if (prayerTimes != null) SeasonProvider.reportMaghrib(prayerTimes!.timings.maghrib);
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
