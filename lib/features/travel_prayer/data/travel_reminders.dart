import '../../../core/notifications/notification_ids.dart';
import '../../../core/services/notification_service.dart';
import '../engine/travel_planner.dart';
import 'travel_i18n.dart';

/// Local reminders for "a prayer time starts on your trip". They live in their own id range
/// (see [NotificationIds.travel]) which the app-wide rescheduler never touches.
class TravelReminders {
  TravelReminders._();

  static const int maxReminders = 20;

  /// Cancels the previous trip's reminders and schedules one per prayer window that opens during
  /// [plan]. Returns how many were scheduled. [lang] = index in TravelI18n (ar, en, es, fa, fr, hi, it, ur).
  static Future<int> schedule(TravelPlan plan, int lang) async {
    final svc = NotificationService();
    await cancel();
    final now = DateTime.now().toUtc();
    final dep = plan.journey.departUtc;
    var slot = 0;
    for (final e in plan.entries) {
      if (slot >= maxReminders) break;
      if (!e.startKnown || e.startUtc.isBefore(dep) || !e.startUtc.isAfter(now.add(const Duration(minutes: 1)))) {
        continue;
      }
      final ok = await svc.scheduleAt(
        id: NotificationIds.travel(slot),
        title: TravelI18n.tIdx(lang, 'notif_title', {'prayer': TravelI18n.prayerIdx(lang, e.prayer)}),
        body: TravelI18n.tIdx(lang, 'notif_body'),
        when: e.startUtc.toLocal(),
        sound: NotificationSound.short,
      );
      if (ok) slot++;
    }
    return slot;
  }

  static Future<void> cancel() =>
      NotificationService().cancelWhere((id) => NotificationIds.isTravel(id));

  /// True when the OS lets us show notifications (asks once if not).
  static Future<bool> ensurePermission() async {
    final svc = NotificationService();
    var st = await svc.getStatus();
    if (!st.notificationsEnabled) st = await svc.requestPermissions();
    return st.notificationsEnabled;
  }
}
