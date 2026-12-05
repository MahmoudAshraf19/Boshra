import 'dart:math' as math;
import '../../../../core/notifications/notification_coordinator.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/astro/qibla_shadow.dart';
import '../../../../core/utils/date_text.dart';
import '../../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../../../tracker/data/hijri_calendar.dart';

/// "Qibla by the Sun's shadow": twice a year the Sun is exactly above the Kaaba, and for that minute the
/// shadow of any vertical object points exactly away from the Qibla — anywhere the Sun is visible.
class QiblaShadowScreen extends StatefulWidget {
  const QiblaShadowScreen({super.key});

  @override
  State<QiblaShadowScreen> createState() => _QiblaShadowScreenState();
}

class _QiblaShadowScreenState extends State<QiblaShadowScreen> {
  double _lat = 30.0444, _lng = 31.2357;
  bool _loaded = false;
  bool _notify = true;
  bool _savingNotify = false;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await HijriCalendar.load();
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _lat = p.getDouble('home_loc_lat') ?? p.getDouble('last_latitude') ?? _lat;
      _lng = p.getDouble('home_loc_lng') ?? p.getDouble('last_longitude') ?? _lng;
      _notify = p.getBool('shadow_notify') ?? true;
      _loaded = true;
    });
  }

  String _compass(double deg) {
    const ar = ['شمال', 'شمال شرق', 'شرق', 'جنوب شرق', 'جنوب', 'جنوب غرب', 'غرب', 'شمال غرب'];
    const en = ['north', 'north-east', 'east', 'south-east', 'south', 'south-west', 'west', 'north-west'];
    final i = (((deg + 22.5) % 360) ~/ 45).clamp(0, 7).toInt();
    return (_ar ? ar : en)[i];
  }

  String _hm(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  String _hijri(DateTime d) {
    final h = HijriCalendar.fromGregorian(d);
    return '${h.day} ${HijriCalendar.monthName(h.month, _ar)} ${h.year} ${t('هـ', 'AH')}';
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final cs = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final ev = QiblaShadow.next(now);
    final local = ev.utc.toLocal();
    final vis = QiblaShadow.at(ev, _lat, _lng);
    final diff = local.difference(now);
    final following = QiblaShadow.next(ev.utc.add(const Duration(days: 2)));
    final folLocal = following.utc.toLocal();
    final folVis = QiblaShadow.at(following, _lat, _lng);

    String countdown() {
      if (diff.inDays >= 2) return t('بعد ${diff.inDays} يوم', 'in ${diff.inDays} days');
      if (diff.inHours >= 1) return t('بعد ${diff.inHours} ساعة', 'in ${diff.inHours} hours');
      return t('بعد ${diff.inMinutes} دقيقة', 'in ${diff.inMinutes} minutes');
    }

    return Scaffold(
      appBar: AppBar(title: Text(t('ظل القبلة', 'Qibla shadow'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFEF8A2B), Color(0xFF7A3E1D)]),
            ),
            child: Column(children: [
              const Text('☀️🕋', style: TextStyle(fontSize: 42)),
              const SizedBox(height: 6),
              Text(t('الشمس فوق الكعبة', 'The Sun is above the Kaaba'), style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('${DateText.weekday(local, _ar)} ${DateText.date(local, _ar)}', style: const TextStyle(color: Colors.white, fontSize: 17)),
              Text(_hijri(local), style: const TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 6),
              Text(_hm(local), textDirection: TextDirection.ltr, style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
              Text(countdown(), style: const TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: (vis.visible ? Colors.green : Colors.blueGrey).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(18)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 96, height: 96, child: CustomPaint(painter: _DialPainter(vis.qiblaBearing, vis.shadowBearing, vis.visible, cs.primary))),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(
                    vis.visible
                        ? t('ظاهرة عندك ✓ (ارتفاع الشمس ${vis.sunAltitude.round()}°)', 'Visible to you ✓ (Sun ${vis.sunAltitude.round()}° high)')
                        : t('غير ظاهرة عندك وقتها (الشمس منخفضة أو تحت الأفق)', 'Not visible at your place then (Sun low or below the horizon)'),
                    style: const TextStyle(fontWeight: FontWeight.bold, height: 1.35),
                  ),
                  const SizedBox(height: 6),
                  Text(t('اتجاه القبلة عندك: ${vis.qiblaBearing.round()}° (${_compass(vis.qiblaBearing)})', 'Qibla from you: ${vis.qiblaBearing.round()}° (${_compass(vis.qiblaBearing)})'), style: const TextStyle(fontSize: 13)),
                  Text(t('الظل يشير إلى: ${vis.shadowBearing.round()}° (${_compass(vis.shadowBearing)}) — عكس القبلة', 'The shadow points to: ${vis.shadowBearing.round()}° (${_compass(vis.shadowBearing)}) — opposite the Qibla'), style: const TextStyle(fontSize: 13)),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          Text(t('إزاي تجرّبها؟', 'How to try it'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          for (final s in [
            t('1) ثبّت عودًا أو قلمًا رأسيًا على أرض مستوية في الشمس قبل الموعد بدقيقتين (استخدم ميزان خيط/ميزان ماء).', '1) Stand a stick or pen vertically on level ground in the Sun two minutes early (use a plumb line or level).'),
            t('2) في الدقيقة المحددة بالظبط، ظل العود بيشير عكس القبلة. اتجاه القبلة هو الاتجاه المقابل للظل.', '2) In that exact minute the shadow points away from the Qibla; the Qibla is the direction opposite the shadow.'),
            t('3) علّم الاتجاه على الأرض، وقارن بتطبيق القبلة أو بالبوصلة. الدقة ±1–2 دقيقة قبل/بعد الموعد تمام.', '3) Mark it on the ground and compare it with the Qibla compass. The accuracy holds within ±1–2 minutes of the time.'),
          ])
            Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(s, style: TextStyle(color: cs.onSurfaceVariant, height: 1.5))),
          const SizedBox(height: 10),
          Card(
            elevation: 0,
            color: cs.surfaceContainerLow,
            child: ListTile(
              leading: const Icon(Icons.event_rounded),
              title: Text(t('الموعد التالي بعده', 'The one after'), style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${DateText.date(folLocal, _ar)} — ${_hm(folLocal)} ${folVis.visible ? '✓' : t('(غير ظاهرة عندك)', '(not visible to you)')}'),
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.notifications_active_outlined),
            title: Text(t('نبّهني قبلها بـ15 دقيقة', 'Remind me 15 minutes before')),
            subtitle: Text(t('فقط لو كانت الشمس ظاهرة عندك', 'Only if the Sun is visible at your place')),
            value: _notify,
            onChanged: _savingNotify
                ? null
                : (v) async {
                    setState(() => _savingNotify = true);
                    final prev = _notify;
                    try {
                      final p = await SharedPreferences.getInstance();
                      await p.setBool('shadow_notify', v);
                      await NotificationCoordinator.instance.rescheduleAll(force: true);
                      if (mounted) setState(() => _notify = v);
                    } catch (_) {
                      final p = await SharedPreferences.getInstance();
                      await p.setBool('shadow_notify', prev);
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
          const SizedBox(height: 4),
          OutlinedButton.icon(
            onPressed: () async {
              final code = await SadaqaJariyaScreen.inviteCode();
              await Share.share(t(
                  'هل تعلم؟ يوم ${DateText.date(local, true)} الساعة ${_hm(local)} تكون الشمس فوق الكعبة تمامًا، فيشير ظل أي عمود عكس القبلة 🕋☀️\n${SadaqaJariyaScreen.link(code)}',
                  'Did you know? On ${DateText.date(local, false)} at ${_hm(local)} the Sun is exactly above the Kaaba, so any vertical shadow points away from the Qibla 🕋☀️\n${SadaqaJariyaScreen.link(code)}'));
            },
            icon: const Icon(Icons.share_rounded),
            label: Text(t('شارك المعلومة', 'Share this fact')),
          ),
          const SizedBox(height: 8),
          Text(t('الوقت بتوقيت جهازك. الحساب فلكي دقيق لموضع الشمس، ويفضّل تأكيده من جهة موثوقة قبل الاعتماد عليه في تحديد القبلة.',
              'Time is in your device time zone. The Sun position is computed astronomically; confirm with a trusted source before relying on it to set the Qibla.'),
              style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant, height: 1.4)),
        ],
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  final double qibla;
  final double shadow;
  final bool visible;
  final Color accent;
  _DialPainter(this.qibla, this.shadow, this.visible, this.accent);

  @override
  void paint(Canvas canvas, Size s) {
    final c = Offset(s.width / 2, s.height / 2);
    final r = s.width / 2 - 4;
    canvas.drawCircle(c, r, Paint()..color = Colors.black.withValues(alpha: 0.05));
    canvas.drawCircle(c, r, Paint()..color = Colors.black26..style = PaintingStyle.stroke..strokeWidth = 1.4);
    final tp = TextPainter(text: const TextSpan(text: 'N', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black54)), textDirection: TextDirection.ltr)..layout();
    tp.paint(canvas, Offset(c.dx - tp.width / 2, c.dy - r + 1));
    Offset dir(double deg, double len) {
      final a = (deg - 90) * math.pi / 180;
      return c + Offset(math.cos(a), math.sin(a)) * len;
    }
    // shadow (grey) and qibla (green)
    canvas.drawLine(c, dir(shadow, r * 0.78), Paint()..color = Colors.blueGrey..strokeWidth = 4..strokeCap = StrokeCap.round);
    canvas.drawLine(c, dir(qibla, r * 0.78), Paint()..color = Colors.green.shade700..strokeWidth = 4..strokeCap = StrokeCap.round);
    canvas.drawCircle(dir(qibla, r * 0.78), 5, Paint()..color = Colors.green.shade700);
    canvas.drawCircle(c, 4, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(_DialPainter o) => o.qibla != qibla || o.shadow != shadow;
}
