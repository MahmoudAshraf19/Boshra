import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:timezone/timezone.dart' as tz;
import '../../features/prayer/domain/reminder_settings.dart';
import '../../features/hifz/data/hifz_messages.dart';
import '../../features/hifz/data/hifz_models.dart';
import '../../features/hifz/data/hifz_store.dart';
import '../../features/quran/data/khatma/khatma_plan.dart';
import '../../features/quran/data/quran_text_source.dart';
import '../../features/tracker/data/hijri_calendar.dart';
import '../../l10n/app_localizations.dart';
import '../services/notification_service.dart';
import '../utils/app_logger.dart';
import 'notification_ids.dart';

/// Pure builders: they only describe WHAT should be scheduled.
class NotificationPlanBuilders {
  NotificationPlanBuilders._();

  static const chAzkar = 'daily_azkar_channel_v4';
  static const chQuran = 'quran_messages_channel_v4';
  /// Friday has its OWN channel (own chime, gold accent) so it can never be mistaken for another alert.
  static const chFriday = 'friday_jumuah_channel_v1';

  /// Surat Al-Ahzab 33:56 — exactly as requested.
  static const salawatVerse =
      'إِنَّ اللَّهَ وَمَلَائِكَتَهُ يُصَلُّونَ عَلَى النَّبِيِّ يَا أَيُّهَا الَّذِينَ آَمَنُوا صَلُّوا عَلَيْهِ وَسَلِّمُوا تَسْلِيمًا';

  static NotificationSound _snd(String s) =>
      s == 'silent' ? NotificationSound.silent : NotificationSound.short;

  static DateTime _at(DateTime d, int h, int m) =>
      tz.TZDateTime(tz.local, d.year, d.month, d.day, h, m);

  /// Azkar for ONE day. [fajr]/[asr]/[maghrib] are the day's real prayer instants
  /// (null when the times could not be loaded → safe fixed fallback times).
  ///  * Morning: [ReminderSettings.morningAfterFajrMin] after Fajr (default 2 h).
  ///  * Evening: after Asr, always before Maghrib.
  static List<NotificationPlan> azkarForDay(
    DateTime date,
    AppLocalizations l10n,
    ReminderSettings r, {
    DateTime? fajr,
    DateTime? asr,
    DateTime? maghrib,
  }) {
    final now = DateTime.now();
    final out = <NotificationPlan>[];
    if (r.morningEnabled) {
      final t = fajr != null
          ? fajr.add(Duration(minutes: r.morningAfterFajrMin))
          : _at(date, 7, 0);
      if (t.isAfter(now)) {
        out.add(NotificationPlan(
          id: NotificationIds.azkar(date, evening: false),
          title: l10n.morningAzkarNotificationTitle,
          body: l10n.morningAzkarNotificationBody,
          when: t,
          sound: _snd(r.morningSound),
          channelId: chAzkar,
        ));
      }
    }
    if (r.eveningEnabled) {
      var t = asr != null
          ? asr.add(Duration(minutes: r.eveningAfterAsrMin))
          : _at(date, 17, 0);
      if (maghrib != null) {
        final latest = maghrib.subtract(const Duration(minutes: 10));
        if (t.isAfter(latest)) t = latest;
      }
      if (t.isAfter(now)) {
        out.add(NotificationPlan(
          id: NotificationIds.azkar(date, evening: true),
          title: l10n.eveningAzkarNotificationTitle,
          body: l10n.eveningAzkarNotificationBody,
          when: t,
          sound: _snd(r.eveningSound),
          channelId: chAzkar,
        ));
      }
    }
    return out;
  }

  /// Ayah of the day: a different verse for each coming day at the user's time.
  static Future<List<NotificationPlan>> ayah(AppLocalizations l10n, ReminderSettings r) async {
    final out = <NotificationPlan>[];
    if (!r.ayahEnabled) return out;
    try {
      final days = defaultTargetPlatform == TargetPlatform.iOS ? 7 : 14;
      final json = await rootBundle.loadString('assets/data/boshra_120_quran_verses.json');
      final verses = (jsonDecode(json)['verses'] as List);
      if (verses.isEmpty) return out;
      final now = tz.TZDateTime.now(tz.local);
      final epochDay = DateTime.utc(now.year, now.month, now.day)
          .difference(DateTime.utc(2024, 1, 1))
          .inDays;
      for (int i = 0; i < days; i++) {
        final when = tz.TZDateTime(tz.local, now.year, now.month, now.day + i, r.ayahHour, r.ayahMinute);
        if (!when.isAfter(now)) continue;
        final text = (verses[(epochDay + i) % verses.length]['text'] ?? '').toString();
        if (text.isEmpty) continue;
        out.add(NotificationPlan(
          id: NotificationIds.quranBase + ((epochDay + i) % 90),
          title: l10n.quranMessageNotificationTitle,
          body: text,
          when: when,
          sound: _snd(r.ayahSound),
          channelId: chQuran,
        ));
      }
    } catch (e, s) {
      AppLogger.e('AyahPlan', e, s);
    }
    return out;
  }

  /// Friday reminders. Thursday night + Friday, split between the Salawat verse and Al-Kahf:
  ///   Thu after Isha → Al-Kahf     Fri before Fajr → Salawat   Fri at sunrise → Al-Kahf
  ///   Fri after Dhuhr → Salawat    Fri after Asr   → Al-Kahf (last chance before Maghrib)
  /// [isha] is used on Thursday; the others on Friday. Every time is a real prayer instant.
  static List<NotificationPlan> fridayForDay(
    DateTime date,
    bool arabic,
    ReminderSettings r, {
    DateTime? fajr,
    DateTime? sunrise,
    DateTime? dhuhr,
    DateTime? asr,
    DateTime? maghrib,
    DateTime? isha,
  }) {
    final out = <NotificationPlan>[];
    if (!r.fridayEnabled) return out;
    final now = DateTime.now();
    final sound = r.fridaySound == 'silent' ? NotificationSound.silent : NotificationSound.short;

    void add(int slot, DateTime? t, String title, String body) {
      if (t == null || !t.isAfter(now)) return;
      out.add(NotificationPlan(
        id: NotificationIds.friday(date, slot),
        title: title,
        body: body,
        when: t,
        sound: sound,
        channelId: chFriday,
        islamicStyle: true,
      ));
    }

    String ar(String a, String e) => arabic ? a : e;

    if (date.weekday == DateTime.thursday) {
      add(
        0,
        isha?.add(const Duration(minutes: 20)),
        ar('🌙 ليلة الجمعة · سورة الكهف', '🌙 Jumu\'ah eve · Surat Al-Kahf'),
        ar('دخلت ليلة الجمعة، وهذا وقت طيب لقراءة سورة الكهف. قال ﷺ: «مَنْ قَرَأَ سُورَةَ الْكَهْفِ يَوْمَ الْجُمُعَةِ أَضَاءَ لَهُ مِنَ النُّورِ مَا بَيْنَ الْجُمُعَتَيْنِ».',
            'Jumu\'ah eve begins — a blessed time to read Surat Al-Kahf. The Prophet ﷺ said: “Whoever reads Surat Al-Kahf on Friday, a light will shine for him until the next Friday.”'),
      );
    } else if (date.weekday == DateTime.friday) {
      final salawatTitle = ar('ﷺ يوم الجمعة · أكثِروا من الصلاة على النبي', 'ﷺ Friday · Send blessings upon the Prophet');
      add(1, fajr?.subtract(const Duration(minutes: 30)), salawatTitle, salawatVerse);
      add(
        2,
        sunrise?.add(const Duration(minutes: 2)),
        ar('☀️ جمعة مباركة · سورة الكهف', '☀️ Blessed Friday · Surat Al-Kahf'),
        ar('أشرقت شمس يوم الجمعة. لا تنسَ قراءة سورة الكهف، فنورها يمتدّ إلى الجمعة القادمة.',
            'The sun has risen on Friday. Don\'t forget Surat Al-Kahf — its light lasts until next Friday.'),
      );
      add(3, dhuhr?.add(const Duration(minutes: 45)), salawatTitle, salawatVerse);
      var t = asr?.add(const Duration(minutes: 25));
      if (t != null && maghrib != null) {
        final latest = maghrib.subtract(const Duration(minutes: 15));
        if (t.isAfter(latest)) t = latest;
      }
      add(
        4,
        t,
        ar('⏳ لم تقرأ الكهف بعد؟', '⏳ Haven\'t read Al-Kahf yet?'),
        ar('ما زال في اليوم متّسع قبل المغرب — اقرأ سورة الكهف الآن، وأكثِر من الدعاء فهذه ساعة الاستجابة.',
            'There is still time before Maghrib — read Surat Al-Kahf now, and make plenty of du\'a: this is the hour of response.'),
      );
    }
    return out;
  }

  /// Daily Quran wird reminder: [KhatmaRemind.afterFajrMin] after Fajr (06:00 when the times are unknown).
  /// Skipped when the plan is finished / not started / over, and when today's goal is already reached.
  static List<NotificationPlan> khatmaForDay(
    DateTime date,
    bool ar,
    KhatmaPlan plan,
    KhatmaRemind r, {
    DateTime? fajr,
  }) {
    if (!r.on || plan.finished) return const [];
    final d = plan.dayNumber(date);
    if (d < 1 || d > plan.days) return const [];
    final now = DateTime.now();
    final isToday = DateTime(now.year, now.month, now.day) == DateTime(date.year, date.month, date.day);
    if (isToday && plan.today(now).achieved) return const [];
    final t = fajr != null ? fajr.add(Duration(minutes: r.afterFajrMin)) : _at(date, 6, 0);
    if (!t.isAfter(now)) return const [];

    var from = plan.dueEnd(d - 1);
    final to = plan.dueEnd(d);
    if (isToday && plan.readPages > from) from = plan.readPages.clamp(0, to);
    final pages = plan.pagesLabel(from, to, ar);
    final range = plan.rangeLabel(from, to, ar);
    return [
      NotificationPlan(
        id: NotificationIds.khatma(date),
        title: ar ? '📖 وردك من القرآن' : '📖 Your Quran wird',
        body: pages.isEmpty ? (ar ? 'افتح المصحف وأكمل ورد اليوم.' : 'Open the Mushaf and complete today’s wird.') : '$pages\n$range',
        when: t,
        sound: NotificationSound.short,
        channelId: chQuran,
        islamicStyle: true,
        route: 'khatma',
      ),
    ];
  }

  /// Memorisation reminders (at most 3 a day, each one switchable):
  ///  0 · the day's new portion (follows the goal) · 1 · reviews waiting · 2 · streak at risk / comeback.
  /// Everything is computed from the current state; the plan is rebuilt after every session, so a
  /// reminder for something the user already did is cancelled the moment they finish.
  static List<NotificationPlan> hifzForDay(DateTime date, bool ar, HifzStore h) {
    if (!h.hasAnything) return const [];
    final set = h.settings;
    final now = DateTime.now();
    final day = DateTime(date.year, date.month, date.day);
    final todayD = DateTime(now.year, now.month, now.day);
    final isToday = day == todayD;
    final seed = day.difference(DateTime(2024, 1, 1)).inDays;
    final (verseAr, verseEn) = HifzMessages.motivationFor(day);
    final verse = ar ? verseAr : verseEn;
    final out = <NotificationPlan>[];

    // 0 ── today's new portion
    final goal = h.goal;
    if (set.planOn && goal != null) {
      final st = h.goalStatus(day);
      final inWindow = !day.isBefore(HifzDates.parse(goal.startedKey)) && !day.isAfter(HifzDates.parse(goal.deadlineKey));
      if (st != null && !st.finished && inWindow && !goal.rest.contains(day.weekday)) {
        final at = _at(day, set.planH, set.planM);
        final done = isToday && h.today.newAyahs >= st.perDay && st.perDay > 0;
        final sug = h.nextPortion(maxAyahs: st.perDay.clamp(1, 15));
        if (at.isAfter(now) && !done && sug != null) {
          final name = ar ? QuranTextSource.meta(sug.surah).name : QuranTextSource.meta(sug.surah).englishName;
          out.add(NotificationPlan(
            id: NotificationIds.hifz(day, 0),
            title: ar ? '🌱 وردك الجديد اليوم' : '🌱 Today’s new portion',
            body: ar
                ? '$name — الآيات ${sug.from}–${sug.to}\nمتبقٍّ ${st.remaining} آية على هدفك (${st.daysLeft} يوم).'
                : '$name — ayahs ${sug.from}–${sug.to}\n${st.remaining} ayahs left to your goal (${st.daysLeft} days).',
            when: at,
            sound: NotificationSound.short,
            channelId: chQuran,
            islamicStyle: true,
            route: 'hifz:learn',
          ));
        }
      }
    }

    // 1 ── reviews waiting
    if (set.reviewOn && h.itemCount > 0) {
      final due = h.dueCountOn(day);
      final at = _at(day, set.reviewH, set.reviewM);
      if (due > 0 && at.isAfter(now)) {
        final mins = (h.dueAyahsOn(day) * 0.3).ceil().clamp(1, 90);
        out.add(NotificationPlan(
          id: NotificationIds.hifz(day, 1),
          title: ar ? '🔁 مراجعة محفوظك' : '🔁 Time to review',
          body: ar
              ? 'عندك $due ${due == 1 ? 'مقطع' : 'مقاطع'} تنتظر المراجعة (≈ $mins د).\n$verse'
              : '$due ${due == 1 ? 'portion is' : 'portions are'} waiting (≈ $mins min).\n$verse',
          when: at,
          sound: NotificationSound.short,
          channelId: chQuran,
          islamicStyle: true,
          route: 'hifz:review',
        ));
      }
    }

    // 2 ── streak at risk, or a gentle comeback after days away
    final last = h.lastActiveDay;
    if (last != null && h.itemCount > 0) {
      final gap = HifzDates.daysBetween(last, day);
      if (gap == 1 && set.streakOn && h.streak > 0) {
        final at = _at(day, set.streakH, set.streakM);
        if (at.isAfter(now)) {
          out.add(NotificationPlan(
            id: NotificationIds.hifz(day, 2),
            title: HifzMessages.streakTitle(h.streak, ar),
            body: ar ? 'دقيقتان من المراجعة تكفي لتحافظ عليها. ما قلّ ودام خير مما كثر وانقطع.' : 'Two minutes of review keeps it alive. Small and steady beats big and rare.',
            when: at,
            sound: NotificationSound.short,
            channelId: chQuran,
            islamicStyle: true,
            route: 'hifz:review',
          ));
        }
      } else if (set.comebackOn && const [2, 4, 7, 14, 21, 30].contains(gap)) {
        final at = _at(day, set.reviewH, set.reviewM);
        if (at.isAfter(now)) {
          final (t, b) = HifzMessages.comeback(gap, ar, seed);
          out.add(NotificationPlan(
            id: NotificationIds.hifz(day, 2),
            title: t,
            body: b,
            when: at,
            sound: NotificationSound.short,
            channelId: chQuran,
            islamicStyle: true,
            route: 'hifz:review',
          ));
        }
      }
    }
    return out;
  }

  /// Last ten nights of Ramadan: one calm reminder after Isha, odd nights highlighted
  /// ("seek Laylat al-Qadr in the odd nights of the last ten" — al-Bukhari).
  /// Uses the app's Hijri calendar, which can differ by a day from the official announcement.
  static List<NotificationPlan> ramadanNightForDay(DateTime date, bool ar, {DateTime? isha}) {
    final h = HijriCalendar.fromGregorian(date);
    if (h.month != 9 || h.day < 20) return const [];
    final night = h.day + 1; // the night that starts at this evening's Maghrib
    if (night > HijriCalendar.monthLength(h.year, h.month)) return const [];
    final now = DateTime.now();
    var at = isha != null ? isha.add(const Duration(minutes: 30)) : _at(date, 21, 0);
    final cap = _at(date, 23, 0);
    if (at.isAfter(cap)) at = cap;
    if (!at.isAfter(now)) return const [];
    final odd = night.isOdd;
    final n = night.toString();
    return [
      NotificationPlan(
        id: NotificationIds.ramadanNight(date),
        title: odd
            ? (ar ? '🌙 ليلة $n من رمضان — من الليالي الوتر' : '🌙 Night $n of Ramadan — an odd night')
            : (ar ? '🌙 ليلة $n من العشر الأواخر' : '🌙 Night $n of the last ten'),
        body: odd
            ? (ar
                ? 'قال ﷺ: «تَحَرَّوْا لَيْلَةَ الْقَدْرِ فِي الْوِتْرِ مِنَ الْعَشْرِ الْأَوَاخِرِ». أكثِر من: «اللهم إنك عفوٌّ تحب العفو فاعفُ عني».'
                : 'The Prophet ﷺ said: “Seek Laylat al-Qadr in the odd nights of the last ten.” Say often: “O Allah, You are Pardoning and love to pardon, so pardon me.”')
            : (ar
                ? 'اجتهد في القيام والقرآن والدعاء — ليالي العشر كلها فرصة. افتح المصحف الآن.'
                : 'Strive in prayer, Quran and du’a — every night of the ten is an opportunity. Open the Mushaf now.'),
        when: at,
        sound: NotificationSound.short,
        channelId: chQuran,
        islamicStyle: true,
        route: 'khatma',
      ),
    ];
  }

  /// Rajab: one welcome on the 1st (morning) and, in every Hijri month, a calm reminder on the evening
  /// BEFORE each White Day (12th, 13th, 14th) so the person can make the fasting intention at night.
  /// Skipped in Ramadan (already fasting) and Dhu al-Hijjah (the 13th is a Tashreeq day: fasting is not allowed).
  /// Uses the app's Hijri calendar, which can differ by a day from the official announcement.
  static List<NotificationPlan> rajabForDay(DateTime date, bool ar, {DateTime? isha, bool whiteDays = true}) {
    final h = HijriCalendar.fromGregorian(date);
    final now = DateTime.now();
    final out = <NotificationPlan>[];

    if (h.month == 7 && h.day == 1) {
      final at = _at(date, 9, 0);
      if (at.isAfter(now)) {
        out.add(NotificationPlan(
          id: NotificationIds.rajabDay(date),
          title: ar ? '🌙 حلّ شهر رجب' : '🌙 Rajab has begun',
          body: ar
              ? 'من الأشهر الحُرم. ازرع اليوم عادة صغيرة تبلغ بها رمضان وهي مثمرة. افتح رحلتك.'
              : 'One of the sacred months. Plant a small habit today and reach Ramadan in fruit. Open your journey.',
          when: at,
          sound: NotificationSound.short,
          channelId: chQuran,
          islamicStyle: true,
          route: 'rajab',
        ));
      }
      return out;
    }

    if (!whiteDays || h.month == 9 || h.month == 12) return out;
    if (h.day < 12 || h.day > 14) return out;
    final next = h.day + 1; // the white day that starts this evening
    var at = isha != null ? isha.add(const Duration(minutes: 30)) : _at(date, 21, 0);
    final cap = _at(date, 23, 0);
    if (at.isAfter(cap)) at = cap;
    if (!at.isAfter(now)) return out;
    final first = next == 13;
    out.add(NotificationPlan(
      id: NotificationIds.rajabDay(date),
      title: ar
          ? (first ? '🌕 غدًا أول الأيام البيض' : '🌕 غدًا من الأيام البيض ($next)')
          : (first ? '🌕 Tomorrow begins the White Days' : '🌕 Tomorrow is a White Day ($next)'),
      body: ar
          ? 'انوِ الصيام من الليل. قال ﷺ: «إذا صمتَ من الشهر ثلاثة أيام فصم ثلاث عشرة وأربع عشرة وخمس عشرة».'
          : 'Make your intention tonight. The Prophet ﷺ said: “If you fast three days of the month, fast the 13th, 14th and 15th.”',
      when: at,
      sound: NotificationSound.short,
      channelId: chQuran,
      islamicStyle: true,
      route: 'rajab',
    ));
    return out;
  }

}
