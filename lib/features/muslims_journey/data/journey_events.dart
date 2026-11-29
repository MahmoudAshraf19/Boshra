import 'journey_data_later.dart';
import 'journey_data_madinah.dart';
import 'journey_data_makkah.dart';
import 'journey_model.dart';

/// All stations of "The Journey of the Muslims", in time order.
class JourneyData {
  JourneyData._();

  static final List<JourneyEvent> all = List.unmodifiable([
    ...journeyMakkah,
    ...journeyHijra,
    ...journeyMadinah,
    ...journeyRashidun,
    ...journeyAges,
  ]);

  /// Index of the first station of [era].
  static int firstOf(JourneyEra era) => all.indexWhere((e) => e.era == era);
}
