import 'package:shared_preferences/shared_preferences.dart';

import 'package:boshra/core/utils/day_utils.dart';
import 'treasure_data.dart';

class TreasureState {
  final List<int> opened; // item indexes, in the order they were found
  final bool canOpen;
  final int daysLeft; // until the next chest (0 when it can be opened now)
  const TreasureState(this.opened, this.canOpen, this.daysLeft);
}

/// A chest every Friday: the "week" starts on Friday and the chest can be opened until the next Thursday.
class TreasureStore {
  TreasureStore._();

  static const _opened = 'tr_opened';
  static const _week = 'tr_last_week';

  static Future<TreasureState> load() async {
    final p = await SharedPreferences.getInstance();
    final opened = (p.getStringList(_opened) ?? const <String>[]).map(int.parse).toList();
    final can = DayUtils.fridayWeek() > (p.getInt(_week) ?? -1);
    final left = can ? 0 : (DayUtils.daysToNextFriday() == 0 ? 7 : DayUtils.daysToNextFriday());
    return TreasureState(opened, can, left);
  }

  /// Opens this week's chest and returns the item index (null if already opened this week).
  static Future<int?> open() async {
    final p = await SharedPreferences.getInstance();
    if (DayUtils.fridayWeek() <= (p.getInt(_week) ?? -1)) return null;
    final opened = (p.getStringList(_opened) ?? <String>[]);
    final order = TreasureData.order;
    final idx = order.firstWhere((i) => !opened.contains('$i'), orElse: () => order[DayUtils.fridayWeek() % order.length]);
    if (!opened.contains('$idx')) opened.add('$idx');
    await p.setStringList(_opened, opened);
    await p.setInt(_week, DayUtils.fridayWeek());
    return idx;
  }
}
