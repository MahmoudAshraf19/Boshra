import '../../../core/services/weather_service.dart';
import '../../tracker/data/hijri_calendar.dart';

/// What Bushra wears / has around her right now. Pure function of the clock, the Hijri calendar,
/// the weather and what she learned about the user's rhythm → nothing to store.
class BirdLook {
  final bool lantern; // Ramadan, or keeping the night-owl company
  final bool scarf; // Eid
  final bool umbrella; // rain
  final bool shades; // strong sun
  final bool jasmine; // Friday
  final bool butterfly; // plays with her in the daytime
  final bool whiteDays; // Hijri 13–15
  const BirdLook({
    this.lantern = false,
    this.scarf = false,
    this.umbrella = false,
    this.shades = false,
    this.jasmine = false,
    this.butterfly = false,
    this.whiteDays = false,
  });

  static const none = BirdLook();

  static BirdLook compute({
    required DateTime now,
    required bool sleeping,
    required bool night,
    required bool nightOwlUp,
    GardenWeather? weather,
    double? tempC,
  }) {
    final h = HijriCalendar.fromGregorian(now);
    final eid = (h.month == 10 && h.day <= 3) || (h.month == 12 && h.day >= 10 && h.day <= 13);
    final day = !night && now.hour >= 6 && now.hour < 18;
    final rain = weather == GardenWeather.rain || weather == GardenWeather.storm;
    final strongSun = weather == GardenWeather.clear && day && now.hour >= 11 && now.hour < 16 && (tempC == null || tempC >= 28);
    return BirdLook(
      lantern: h.month == 9 || nightOwlUp,
      scarf: eid,
      umbrella: rain && !sleeping,
      shades: strongSun && !sleeping,
      jasmine: now.weekday == DateTime.friday,
      butterfly: day && !sleeping && !rain && (weather == null || weather == GardenWeather.clear) && (now.minute % 30) < 14,
      whiteDays: h.day >= 13 && h.day <= 15,
    );
  }

  @override
  bool operator ==(Object o) =>
      o is BirdLook &&
      o.lantern == lantern &&
      o.scarf == scarf &&
      o.umbrella == umbrella &&
      o.shades == shades &&
      o.jasmine == jasmine &&
      o.butterfly == butterfly &&
      o.whiteDays == whiteDays;

  @override
  int get hashCode => Object.hash(lantern, scarf, umbrella, shades, jasmine, butterfly, whiteDays);
}
