import 'dart:math' as math;
import '../../../../core/notifications/notification_coordinator.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/astro/moon.dart';
import '../../../../core/utils/date_text.dart';
import '../../../prayer/data/repositories/prayer_repository.dart';
import '../../../prayer/domain/prayer_settings.dart';
import '../../../tracker/data/hijri_calendar.dart';

/// The Moon as it is tonight, the next full moon, and the "crescent-watching night" (the evening of the
/// 29th of each Hijri month). The Moon's age is computed from the MEAN lunar cycle (a few hours' error):
/// it helps you understand and prepare — it never replaces the official announcement.
class MoonScreen extends StatefulWidget {
  const MoonScreen({super.key});

  @override
  State<MoonScreen> createState() => _MoonScreenState();
}

class _MoonScreenState extends State<MoonScreen> {
  bool _loaded = false;
  bool _notify = true;
  bool _savingNotify = false;
  DateTime? _watchDate; // the evening of the next 29th
  DateTime? _sunset;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void initState() {
    super.initState();
    _load();
  }

  DateTime? _parse(DateTime day, String raw) {
    final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
    if (m == null) return null;
    return DateTime(day.year, day.month, day.day, int.parse(m.group(1)!), int.parse(m.group(2)!));
  }

  Future<void> _load() async {
    await HijriCalendar.load();
    final p = await SharedPreferences.getInstance();
    final now = DateTime.now();
    DateTime? watch;
    for (var i = 0; i < 31; i++) {
      final d = DateTime(now.year, now.month, now.day + i);
      if (HijriCalendar.fromGregorian(d).day == 29) {
        watch = d;
        break;
      }
    }
    DateTime? sunset;
    if (watch != null) {
      final st = await PrayerSettings.load();
      final m = await PrayerRepository().getPrayerTimesForDate(watch, skipLocationFetch: true, method: st.calcMethod, school: st.asrSchool);
      if (m != null) sunset = _parse(watch, m.timings.sunset.isNotEmpty ? m.timings.sunset : m.timings.maghrib);
    }
    if (!mounted) return;
    setState(() {
      _watchDate = watch;
      _sunset = sunset;
      _notify = p.getBool('moon_notify') ?? true;
      _loaded = true;
    });
  }

  String _hm(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final cs = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final m = Moon.at(now);
    final full = Moon.nextFullMoon(now);
    final nx = Moon.nextNewMoon(now);
    final h = HijriCalendar.fromGregorian(now);

    String? sighting;
    if (_watchDate != null && _sunset != null) {
      final hrs = Moon.ageHoursAt(_sunset!);
      final String verdict;
      if (hrs < 8) {
        verdict = t('غالبًا يستحيل رؤيته', 'almost certainly impossible to see');
      } else if (hrs < 15) {
        verdict = t('صعبة جدًا', 'very difficult');
      } else if (hrs < 20) {
        verdict = t('ممكنة بالمنظار فقط', 'possible with optical aid only');
      } else {
        verdict = t('ممكنة بالعين المجرّدة', 'possible with the naked eye');
      }
      sighting = t('عمر القمر عند الغروب تقريبًا ${hrs.round()} ساعة — الرؤية: $verdict', 'Moon age at sunset ≈ ${hrs.round()} h — visibility: $verdict');
    }

    return Scaffold(
      appBar: AppBar(title: Text(t('هلال الشهر', 'The Moon'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0B1330), Color(0xFF1B2850)]),
            ),
            child: Column(children: [
              SizedBox(width: 190, height: 190, child: CustomPaint(painter: MoonPainter(m.fraction))),
              const SizedBox(height: 12),
              Text(Moon.phaseName(m.phase, _ar), style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(t('مضيء ${(m.illumination * 100).round()}% · عمر القمر ${m.ageDays.toStringAsFixed(1)} يوم', '${(m.illumination * 100).round()}% lit · age ${m.ageDays.toStringAsFixed(1)} days'),
                  style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 2),
              Text('${h.day} ${HijriCalendar.monthName(h.month, _ar)} ${h.year} ${t('هـ', 'AH')}', style: const TextStyle(color: Color(0xFFE9C46A))),
            ]),
          ),
          const SizedBox(height: 14),
          Card(
            elevation: 0,
            color: cs.surfaceContainerLow,
            child: Column(children: [
              ListTile(
                leading: const Text('🌕', style: TextStyle(fontSize: 24)),
                title: Text(t('البدر القادم', 'Next full moon'), style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${DateText.weekday(full, _ar)} ${DateText.date(full, _ar)}'),
              ),
              ListTile(
                leading: const Text('🌑', style: TextStyle(fontSize: 24)),
                title: Text(t('الاقتران القادم (قمر جديد)', 'Next new moon (conjunction)'), style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${DateText.weekday(nx, _ar)} ${DateText.date(nx, _ar)} — ${_hm(nx)}'),
              ),
            ]),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF3E2A6B).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(18)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t('🌙 ليلة تحري الهلال', '🌙 The crescent-watching night'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              if (_watchDate == null)
                Text(t('لا توجد ليلة تحرٍّ خلال الشهر القادم.', 'No watching night in the coming month.'))
              else ...[
                Builder(builder: (_) {
                  final hw = HijriCalendar.fromGregorian(_watchDate!);
                  final nm = HijriCalendar.shift(hw.year, hw.month, 1).$2;
                  return Text(
                    t('مساء ${DateText.weekday(_watchDate!, true)} ${DateText.date(_watchDate!, true)} (29 ${HijriCalendar.monthName(hw.month, true)}) — لتحري هلال ${HijriCalendar.monthName(nm, true)}',
                        'Evening of ${DateText.weekday(_watchDate!, false)} ${DateText.date(_watchDate!, false)} (29 ${HijriCalendar.monthName(hw.month, false)}) — to look for the crescent of ${HijriCalendar.monthName(nm, false)}'),
                    style: const TextStyle(height: 1.5),
                  );
                }),
                if (_sunset != null) Text(t('الغروب (الشمس): ${_hm(_sunset!)}', 'Sunset: ${_hm(_sunset!)}')),
                if (sighting != null) ...[const SizedBox(height: 6), Text(sighting, style: TextStyle(color: cs.onSurfaceVariant, height: 1.45))],
              ],
              const SizedBox(height: 8),
              Text(t('تقدير تقريبي من متوسط دورة القمر (خطأ ساعات). المعتمد هو إعلان دار الإفتاء والجهات الفلكية الرسمية.',
                  'A rough estimate from the mean lunar cycle (hours of error). The official announcement is what counts.'),
                  style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant, height: 1.4)),
            ]),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.notifications_active_outlined),
            title: Text(t('نبّهني في ليلة التحري', 'Remind me on the watching night')),
            subtitle: Text(t('إشعار واحد قبل المغرب في 29 كل شهر هجري', 'One notification before sunset on the 29th of every Hijri month')),
            value: _notify,
            onChanged: _savingNotify
                ? null
                : (v) async {
                    setState(() => _savingNotify = true);
                    final prev = _notify;
                    try {
                      final p = await SharedPreferences.getInstance();
                      await p.setBool('moon_notify', v);
                      await NotificationCoordinator.instance.rescheduleAll(force: true);
                      if (mounted) setState(() => _notify = v);
                    } catch (_) {
                      final p = await SharedPreferences.getInstance();
                      await p.setBool('moon_notify', prev);
                      if (mounted) {
                        setState(() => _notify = prev);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(t(
                              'تعذّر تحديث التنبيه، تحقق من صلاحية الإشعارات.',
                              'Could not update reminder. Please check notification permissions.',
                            )),
                          ),
                        );
                      }
                    } finally {
                      if (mounted) setState(() => _savingNotify = false);
                    }
                  },
          ),
        ],
      ),
    );
  }
}

/// A moon with its real phase: lit side on the right while waxing (northern-hemisphere view), left while waning.
class MoonPainter extends CustomPainter {
  final double fraction; // 0..1 of the cycle
  MoonPainter(this.fraction);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.42;
    final disc = Rect.fromCircle(center: c, radius: r);

    // soft glow
    canvas.drawCircle(c, r * 1.35, Paint()..shader = RadialGradient(colors: [const Color(0x33F3EBD0), const Color(0x00F3EBD0)]).createShader(Rect.fromCircle(center: c, radius: r * 1.35)));
    // dark side
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFF232B40));

    final waxing = fraction < 0.5;
    final k = math.cos(2 * math.pi * fraction); // 1 new … -1 full
    final ew = r * k.abs();
    final path = Path()..moveTo(c.dx, c.dy - r);
    path.arcTo(disc, -math.pi / 2, math.pi, false); // right semicircle, top → bottom
    final ell = Rect.fromCenter(center: c, width: ew * 2, height: r * 2);
    path.arcTo(ell, math.pi / 2, k > 0 ? -math.pi : math.pi, false); // terminator, bottom → top
    path.close();

    canvas.save();
    if (!waxing) {
      canvas.translate(c.dx * 2, 0);
      canvas.scale(-1, 1);
    }
    canvas.drawPath(path, Paint()..color = const Color(0xFFF3EBD0));
    canvas.restore();

    // a few craters
    final cr = Paint()..color = Colors.black.withValues(alpha: 0.07);
    for (final o in const [Offset(-0.3, -0.25), Offset(0.25, 0.1), Offset(-0.1, 0.4), Offset(0.35, -0.4)]) {
      canvas.drawCircle(c + o * r, r * 0.12, cr);
    }
    canvas.drawCircle(c, r, Paint()..color = Colors.white.withValues(alpha: 0.08)..style = PaintingStyle.stroke..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(MoonPainter o) => o.fraction != fraction;
}
