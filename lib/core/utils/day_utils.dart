/// Small date helpers shared by the daily features (quiz, names of Allah, Friday treasure).
class DayUtils {
  DayUtils._();

  static DateTime _utcDay(DateTime t) => DateTime.utc(t.year, t.month, t.day);

  /// Days since 2024-01-01 (local calendar day, DST-safe).
  static int dayNumber([DateTime? t]) =>
      _utcDay(t ?? DateTime.now()).difference(DateTime.utc(2024, 1, 1)).inDays;

  static String dayKey([DateTime? t]) {
    final n = t ?? DateTime.now();
    return '${n.year.toString().padLeft(4, '0')}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
  }

  /// Weeks that START on Friday. 2024-01-05 was a Friday.
  static int fridayWeek([DateTime? t]) {
    final d = _utcDay(t ?? DateTime.now()).difference(DateTime.utc(2024, 1, 5)).inDays;
    return (d / 7).floor();
  }

  /// 0 when today is Friday.
  static int daysToNextFriday([DateTime? t]) {
    final w = (t ?? DateTime.now()).weekday;
    return (DateTime.friday - w + 7) % 7;
  }
}
