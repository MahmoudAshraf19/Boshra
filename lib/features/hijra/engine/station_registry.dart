import 'station.dart';
import 'station_madinah.dart';
import 'station_makkah.dart';
import 'station_qudayd.dart';
import 'station_quba.dart';
import 'station_suraqa.dart';
import 'station_thawr.dart';

/// All playable stations, in route order.
class HijraStations {
  HijraStations._();

  static const List<HijraStation> all = <HijraStation>[MakkahStation(), ThawrStation(), QudaydStation(), SuraqaStation(), QubaStation(), MadinahStation()];

  static HijraStation? byId(String? id) {
    if (id == null) return null;
    for (final s in all) {
      if (s.id == id) return s;
    }
    return null;
  }
}
