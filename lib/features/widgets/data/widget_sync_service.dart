import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/telemetry.dart';
import '../../../core/utils/app_logger.dart';
import '../../prayer/data/repositories/prayer_repository.dart';
import '../../tracker/data/prayer_tracker.dart';
import 'widget_settings.dart';
import 'widget_strings.dart';

/// Pushes the data the native widgets need, then asks them to redraw.
///
/// The widgets are fully self-sufficient between syncs: they receive the prayer times of the next
/// 3 days (so the countdown keeps running even if the app is never opened) and compute the
/// "next prayer" themselves. Sync is triggered from: notification re-schedule (app start, resume,
/// language / settings / location change and the 12-hourly WorkManager job) and every time the
/// user marks a prayer.
class WidgetSyncService {
  WidgetSyncService._();

  static const androidProviders = ['NextPrayerWidgetProvider', 'GardenWidgetProvider'];
  static const _androidPackage = 'com.example.boshra';
  static const _iosNames = ['BoshraNextPrayerWidget', 'BoshraGardenWidget'];
  static const _channel = MethodChannel('boshra/widget_toggle');
  static const appGroup = 'group.com.app.boshra'; // iOS App Group: change to yours

  static bool get _supported => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  static Future<void> init() async {
    if (!_supported) return;
    try {
      if (Platform.isIOS) await HomeWidget.setAppGroupId(appGroup);
    } catch (_) {}
  }

  static Future<void> sync() async {
    if (!_supported) return;
    try {
      final enabled = await WidgetSettings.isEnabled();
      await _setComponentEnabled(enabled);
      await HomeWidget.saveWidgetData<bool>('w_enabled', enabled);

      final prefs = await SharedPreferences.getInstance();
      final lang = prefs.getString('language_code') ?? 'ar';
      final s = WidgetStrings.of(lang);
      await HomeWidget.saveWidgetData<String>('w_lang', lang);
      await HomeWidget.saveWidgetData<bool>('w_rtl', WidgetStrings.rtlLangs.contains(lang));
      await HomeWidget.saveWidgetData<String>('w_s_next', s['next']!);
      await HomeWidget.saveWidgetData<String>('w_s_garden', s['garden']!);
      await HomeWidget.saveWidgetData<String>('w_s_off', s['off']!);
      await HomeWidget.saveWidgetData<String>(
          'w_names', [s['fajr'], s['dhuhr'], s['asr'], s['maghrib'], s['isha']].join('|'));

      if (enabled) {
        await HomeWidget.saveWidgetData<String>('w_times', await _upcomingTimes());
        final m = await PrayerTracker.load();
        final now = DateTime.now();
        var done = 0;
        for (var i = 0; i < 5; i++) {
          if (PrayerTracker.isDone(m, now, i)) done |= 1 << i;
        }
        await HomeWidget.saveWidgetData<int>('w_done', done);
        await HomeWidget.saveWidgetData<String>('w_done_day', PrayerTracker.dayKey(now));
        await HomeWidget.saveWidgetData<int>('w_streak', PrayerTracker.streakAll(m));
      }
      await _refresh();
    } catch (e, st) {
      AppLogger.e('WidgetSync', e, st, 'sync failed');
    }
  }

  /// 15 epoch-millis (5 prayers × 3 days) joined by commas; entry i belongs to prayer i % 5.
  static Future<String> _upcomingTimes() async {
    final repo = PrayerRepository();
    final out = <int>[];
    final today = DateTime.now();
    for (var d = 0; d < 3; d++) {
      final day = DateTime(today.year, today.month, today.day + d);
      final t = (await repo.getPrayerTimesForDate(day, skipLocationFetch: d > 0))?.timings;
      if (t == null) continue;
      for (final raw in [t.fajr, t.dhuhr, t.asr, t.maghrib, t.isha]) {
        final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
        if (m == null) {
          out.add(0);
          continue;
        }
        out.add(DateTime(day.year, day.month, day.day, int.parse(m.group(1)!), int.parse(m.group(2)!))
            .millisecondsSinceEpoch);
      }
    }
    return out.join(',');
  }

  static Future<void> _refresh() async {
    for (var i = 0; i < androidProviders.length; i++) {
      final n = androidProviders[i];
      await HomeWidget.updateWidget(
        qualifiedAndroidName: '$_androidPackage.$n',
        iOSName: _iosNames[i],
      );
    }
  }

  /// Android: enabling/disabling the widget components removes them from the picker and from the
  /// home screen. Needs the 6-line channel handler in MainActivity (see README); harmless if absent.
  static Future<void> _setComponentEnabled(bool v) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod('setEnabled', {'enabled': v});
    } on MissingPluginException {
      // channel not installed → the widget simply renders its "off" state.
    } catch (_) {}
  }

  static Future<bool> pinSupported() async {
    try {
      return Platform.isAndroid && (await HomeWidget.isRequestPinWidgetSupported() ?? false);
    } catch (_) {
      return false;
    }
  }

  /// Tries to show the system "pin widget" dialog.
  /// Throws if the launcher doesn't support it, so the caller can show a fallback.
  static Future<void> requestPin({bool gardenWidget = true}) async {
    final provider = gardenWidget ? androidProviders.last : androidProviders.first;
    await HomeWidget.requestPinWidget(qualifiedAndroidName: '$_androidPackage.$provider');
    Telemetry.log('widget_pin_requested');
  }
}
