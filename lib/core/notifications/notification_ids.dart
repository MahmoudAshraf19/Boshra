/// Stable, collision-free notification IDs.
///
///   1..2             LEGACY fixed azkar ids (only cancelled, never used again)
///   1000..1099       Ayah of the day
///   100000..199999   prayer + pre-prayer notifications (day-based)
///   200000..209999   Azkar (morning / evening, day-based)
///   210000..219999   Friday reminders (Salawat / Al-Kahf, 5 slots per day)
///   220000..229999   Iqama alerts (5 per day)
///   230000..239999   Gentle "did you pray?" nudges (5 per day)
///   256000..256999   Quran khatma wird (after Fajr, 1 per day)
///   257000..257099   Last ten nights of Ramadan (1 per night)
///   257100..257199   Rajab welcome + White Days eve reminders (1 per day)
///   259000..259099   Travel & flight prayer reminders (scheduled by the Travel Prayer screen itself;
///                    deliberately NOT part of isManaged(), so rescheduleAll never wipes a trip)
///   240000..249999   Prayer-mode (auto silence) ON/OFF events (10 per day)
class NotificationIds {
  NotificationIds._();

  static const List<int> legacy = [1, 2];

  static const int quranBase = 1000;
  static const int quranMax = 1099;

  static const int prayerMin = 100000;
  static const int prayerMax = 199999;

  static const int azkarMin = 200000;
  static const int azkarMax = 209999;

  static const int fridayMin = 210000;
  static const int fridayMax = 219999;

  static const int iqamaMin = 220000;
  static const int iqamaMax = 229999;
  static const int nudgeMin = 230000;
  static const int nudgeMax = 239999;
  static const int modeMin = 240000;
  static const int modeMax = 249999;
  static const int zakatMin = 250000; // 250001 = 7 days before, 250002 = on the day
  static const int zakatMax = 250099;
  static const int sleepMin = 251000; // "sleep early for Fajr", one per day
  static const int sleepMax = 251999;
  static const int weeklyMin = 252000; // Friday weekly summary, one per week
  static const int weeklyMax = 252999;
  static const int gratitudeMin = 253000; // nightly "what blessing did you notice?" / month card
  static const int gratitudeMax = 253999;
  static const int letterMin = 254000; // letters to myself (opened on a chosen Hijri date)
  static const int letterMax = 254999;
  static const int shadowMin = 255000; // "the Sun is over the Kaaba" (2 days a year)
  static const int shadowMax = 255099;
  static const int moonMin = 255100; // "tonight is the crescent-watching night"
  static const int moonMax = 255199;

  static const int khatmaMin = 256000;
  static const int khatmaMax = 256999;
  static const int ramadanMin = 257000;
  static const int ramadanMax = 257099;
  static const int rajabMin = 257100;
  static const int rajabMax = 257199;
  static const int hifzMin = 258000; // memorisation: plan / review / streak-or-comeback, 3 slots per day
  static const int hifzMax = 258999;

  static const int travelMin = 259000;
  static const int travelMax = 259099;

  static int _dayNumber(DateTime d) =>
      DateTime.utc(d.year, d.month, d.day).difference(DateTime.utc(2024, 1, 1)).inDays;

  /// [prayerIndex] 0..4 (Fajr..Isha). [pre] = pre-prayer reminder.
  static int prayer(DateTime date, int prayerIndex, {bool pre = false}) {
    final slot = (_dayNumber(date) % 9999) * 10 + prayerIndex * 2 + (pre ? 1 : 0);
    return prayerMin + slot % (prayerMax - prayerMin);
  }

  static int azkar(DateTime date, {required bool evening}) =>
      azkarMin + (_dayNumber(date) % 4999) * 2 + (evening ? 1 : 0);

  /// [slot] 0..4 = Thu-Isha, pre-Fajr, sunrise, after-Dhuhr, after-Asr.
  static int friday(DateTime date, int slot) =>
      fridayMin + (_dayNumber(date) % 1999) * 5 + slot;

  static int iqama(DateTime date, int prayerIndex) =>
      iqamaMin + (_dayNumber(date) % 1999) * 5 + prayerIndex;

  static int nudge(DateTime date, int prayerIndex) =>
      nudgeMin + (_dayNumber(date) % 1999) * 5 + prayerIndex;

  /// ON = even, OFF = odd.
  static int mode(DateTime date, int prayerIndex, {required bool off}) =>
      modeMin + (_dayNumber(date) % 999) * 10 + prayerIndex * 2 + (off ? 1 : 0);

  static int get zakatBefore => zakatMin + 1;
  static int get zakatOn => zakatMin + 2;
  static int sleep(DateTime date) => sleepMin + _dayNumber(date) % 999;
  static int weekly(DateTime date) => weeklyMin + (_dayNumber(date) ~/ 7) % 999;

  static int gratitude(DateTime date) => gratitudeMin + _dayNumber(date) % 999;
  static int letter(int letterId) => letterMin + letterId.abs() % 999;
  static int shadow(int index) => shadowMin + index.abs() % 99;
  static int moon(DateTime date) => moonMin + _dayNumber(date) % 99;
  static int khatma(DateTime date) => khatmaMin + _dayNumber(date) % 999;
  static int ramadanNight(DateTime date) => ramadanMin + _dayNumber(date) % 99;
  static int rajabDay(DateTime date) => rajabMin + _dayNumber(date) % 99;
  static bool isRajab(int id) => id >= rajabMin && id <= rajabMax;
  /// [slot] 0 = today's new portion, 1 = review reminder, 2 = streak nudge / comeback.
  static int hifz(DateTime date, int slot) => hifzMin + (_dayNumber(date) % 333) * 3 + slot;
  static bool isHifz(int id) => id >= hifzMin && id <= hifzMax;
  /// [slot] 0..99, one per reminder of the planned trip.
  static int travel(int slot) => travelMin + slot.abs() % 100;
  static bool isTravel(int id) => id >= travelMin && id <= travelMax;
  static bool isKhatma(int id) => id >= khatmaMin && id <= khatmaMax;
  static bool isRamadanNight(int id) => id >= ramadanMin && id <= ramadanMax;

  static bool isGratitude(int id) => id >= gratitudeMin && id <= gratitudeMax;
  static bool isLetter(int id) => id >= letterMin && id <= letterMax;
  static bool isShadow(int id) => id >= shadowMin && id <= shadowMax;
  static bool isMoon(int id) => id >= moonMin && id <= moonMax;

  static bool isZakat(int id) => id >= zakatMin && id <= zakatMax;
  static bool isSleep(int id) => id >= sleepMin && id <= sleepMax;
  static bool isWeekly(int id) => id >= weeklyMin && id <= weeklyMax;

  static bool isIqama(int id) => id >= iqamaMin && id <= iqamaMax;
  static bool isNudge(int id) => id >= nudgeMin && id <= nudgeMax;
  static bool isMode(int id) => id >= modeMin && id <= modeMax;

  static bool isFriday(int id) => id >= fridayMin && id <= fridayMax;
  static bool isPrayer(int id) => id >= prayerMin && id <= prayerMax;
  static bool isQuran(int id) => id >= quranBase && id <= quranMax;
  static bool isAzkar(int id) => id >= azkarMin && id <= azkarMax;
  static bool isManaged(int id) =>
      isPrayer(id) || isQuran(id) || isAzkar(id) || isFriday(id) ||
      isIqama(id) || isNudge(id) || isMode(id) ||
      isZakat(id) || isSleep(id) || isWeekly(id) ||
      isGratitude(id) || isLetter(id) || isShadow(id) || isMoon(id) ||
      isKhatma(id) || isRamadanNight(id) || isRajab(id) || isHifz(id) || legacy.contains(id);

  /// 0..4 for a prayer id (Fajr..Isha).
  static int prayerSlot(int id) => ((id - prayerMin) % 10) ~/ 2;
  static bool isPrePrayer(int id) => ((id - prayerMin) % 10) % 2 == 1;
}
