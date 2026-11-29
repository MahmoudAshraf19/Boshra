import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/services/telemetry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../../data/hijri_calendar.dart';
import '../../data/prayer_tracker.dart';
import '../widgets/garden_plants.dart';

/// "Ornament of the month": a geometric Islamic rosette drawn from YOUR month. Five rings = the five
/// prayers (each in its tree's colour), one petal per Hijri day: a prayer you kept lights its
/// petal. The star in the centre and the rotation are derived from the month, so every month is a
/// different artwork. Shareable as an image (also a nice phone wallpaper).
class MonthOrnamentScreen extends StatefulWidget {
  final int hijriYear;
  final int hijriMonth;
  const MonthOrnamentScreen({super.key, required this.hijriYear, required this.hijriMonth});

  @override
  State<MonthOrnamentScreen> createState() => _MonthOrnamentScreenState();
}

class _MonthOrnamentScreenState extends State<MonthOrnamentScreen> {
  late int _hy = widget.hijriYear;
  late int _hm = widget.hijriMonth;
  List<int> _masks = const [];
  int _len = 30;
  bool _loaded = false;
  bool _sharing = false;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await HijriCalendar.load();
    final map = await PrayerTracker.load();
    final len = HijriCalendar.monthLength(_hy, _hm);
    final first = HijriCalendar.toGregorian(_hy, _hm, 1);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final masks = <int>[];
    for (var d = 0; d < len; d++) {
      final dt = DateTime(first.year, first.month, first.day + d);
      masks.add(dt.isAfter(today) ? -1 : (map[PrayerTracker.dayKey(dt)] ?? 0));
    }
    if (!mounted) return;
    setState(() {
      _masks = masks;
      _len = len;
      _loaded = true;
    });
  }

  int get _prayed => _masks.fold<int>(0, (a, m) {
        if (m < 0) return a;
        var c = 0;
        for (var i = 0; i < 5; i++) {
          c += (m >> i) & 1;
        }
        return a + c;
      });

  int get _possible => _masks.where((m) => m >= 0).length * 5;

  void _go(int delta) {
    final (y, m) = HijriCalendar.shift(_hy, _hm, delta);
    final cur = HijriCalendar.fromGregorian(DateTime.now());
    if (y * 12 + m > cur.year * 12 + cur.month) return;
    setState(() {
      _hy = y;
      _hm = m;
      _loaded = false;
    });
    _load();
  }

  Future<void> _share(List<String> names) async {
    if (_sharing) return;
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    setState(() => _sharing = true);
    try {
      final Uint8List bytes = await ScreenshotController()
          .captureFromWidget(
            Material(
              type: MaterialType.transparency,
              child: MediaQuery(
                data: const MediaQueryData(size: Size(OrnamentShareCard.width, OrnamentShareCard.height), devicePixelRatio: 1.0),
                child: OrnamentShareCard(masks: _masks, len: _len, hy: _hy, hm: _hm, names: names, ar: _ar, prayed: _prayed, possible: _possible),
              ),
            ),
            context: context,
            pixelRatio: 1.0,
            delay: const Duration(milliseconds: 300),
            targetSize: const Size(OrnamentShareCard.width, OrnamentShareCard.height),
          )
          .timeout(const Duration(seconds: 15));
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/boshra_ornament_${_hy}_$_hm.png');
      await file.writeAsBytes(bytes, flush: true);
      final code = await SadaqaJariyaScreen.inviteCode();
      Telemetry.log('ornament_share');
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'image/png')],
        text: '${t('زخرفة', 'Ornament of')} ${HijriCalendar.monthName(_hm, _ar)} $_hy ${t('هـ', 'AH')}\n${SadaqaJariyaScreen.link(code)}',
        sharePositionOrigin: origin,
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('تعذّر إنشاء الصورة', 'Could not create the image'))));
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final names = [l.fajr, l.dhuhr, l.asr, l.maghrib, l.isha];
    final cs = Theme.of(context).colorScheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Scaffold(
      appBar: AppBar(
        title: Text(t('زخرفة الشهر', 'Ornament of the month')),
        actions: [
          IconButton(
            onPressed: !_loaded || _sharing ? null : () => _share(names),
            icon: _sharing ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.share_rounded),
          ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(children: [
                  IconButton(onPressed: () => _go(rtl ? 1 : -1), icon: Icon(rtl ? Icons.chevron_right_rounded : Icons.chevron_left_rounded)),
                  Expanded(
                    child: Text('${HijriCalendar.monthName(_hm, _ar)} $_hy ${t('هـ', 'AH')}',
                        textAlign: TextAlign.center, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                  ),
                  IconButton(onPressed: () => _go(rtl ? -1 : 1), icon: Icon(rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded)),
                ]),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(26),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: CustomPaint(painter: OrnamentPainter(masks: _masks, len: _len, hy: _hy, hm: _hm, monthName: HijriCalendar.monthName(_hm, _ar), year: '$_hy')),
                  ),
                ),
                const SizedBox(height: 12),
                Center(child: Text(t('أضأت $_prayed من $_possible صلاة هذا الشهر', 'You lit $_prayed of $_possible prayers this month'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
                const SizedBox(height: 10),
                Wrap(alignment: WrapAlignment.center, spacing: 12, runSpacing: 6, children: [
                  for (var i = 0; i < 5; i++)
                    Row(mainAxisSize: MainAxisSize.min, children: [
                      Container(width: 12, height: 12, decoration: BoxDecoration(color: Species.accent[i], shape: BoxShape.circle)),
                      const SizedBox(width: 5),
                      Text(names[i], style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant)),
                    ]),
                ]),
                const SizedBox(height: 12),
                Text(
                  t('كل حلقة صلاة، وكل بتلة يوم. كل ما تواظب تنوّر الزخرفة أكتر — وشكلها بيختلف كل شهر. شاركها أو خزّنها واستخدمها كخلفية للموبايل.',
                      'Each ring is a prayer, each petal a day. The more you keep, the more it glows — and it looks different every month. Share it or save it as a phone wallpaper.'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, height: 1.45),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _sharing ? null : () => _share(names),
                  icon: const Icon(Icons.ios_share_rounded),
                  label: Text(t('شارك / احفظ كصورة', 'Share / save as image')),
                ),
              ],
            ),
    );
  }
}

int _gcd(int a, int b) => b == 0 ? a : _gcd(b, a % b);

/// The artwork. [masks] has one entry per day: the prayer bit-mask, or -1 for a day not reached yet.
class OrnamentPainter extends CustomPainter {
  final List<int> masks;
  final int len;
  final int hy;
  final int hm;
  final String monthName;
  final String year;
  OrnamentPainter({required this.masks, required this.len, required this.hy, required this.hm, required this.monthName, required this.year});

  static const _gold = Color(0xFFE9C46A);

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final c = Offset(size.width / 2, size.height / 2);
    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = const RadialGradient(colors: [Color(0xFF1B4332), Color(0xFF0B1F17)]).createShader(Offset.zero & size),
    );

    final rot = (hm / 12) * math.pi * 2 + (hy % 5) * 0.12;

    // outer frame + beads
    canvas.drawCircle(c, s * 0.486, Paint()..color = _gold.withValues(alpha: 0.85)..style = PaintingStyle.stroke..strokeWidth = s * 0.004);
    canvas.drawCircle(c, s * 0.472, Paint()..color = _gold.withValues(alpha: 0.35)..style = PaintingStyle.stroke..strokeWidth = s * 0.002);
    for (var k = 0; k < len; k++) {
      final a = rot - math.pi / 2 + k * 2 * math.pi / len;
      final p = c + Offset(math.cos(a), math.sin(a)) * s * 0.479;
      canvas.drawCircle(p, s * 0.0045, Paint()..color = _gold);
    }

    // rings: Fajr (inner) … Isha (outer)
    final rIn = s * 0.175, ringW = s * 0.052, gap = s * 0.005;
    final gapA = 0.012;
    for (var p = 0; p < 5; p++) {
      final r0 = rIn + p * (ringW + gap), r1 = r0 + ringW;
      final col = Species.accent[p];
      for (var k = 0; k < len; k++) {
        final a0 = rot - math.pi / 2 + k * 2 * math.pi / len + gapA;
        final a1 = rot - math.pi / 2 + (k + 1) * 2 * math.pi / len - gapA;
        final path = Path()
          ..moveTo(c.dx + math.cos(a0) * r0, c.dy + math.sin(a0) * r0)
          ..arcTo(Rect.fromCircle(center: c, radius: r1), a0, a1 - a0, false)
          ..lineTo(c.dx + math.cos(a1) * r0, c.dy + math.sin(a1) * r0)
          ..arcTo(Rect.fromCircle(center: c, radius: r0), a1, a0 - a1, false)
          ..close();
        final m = k < masks.length ? masks[k] : -1;
        final done = m >= 0 && (m >> p) & 1 == 1;
        if (done) {
          canvas.drawPath(path, Paint()..color = col);
          final mid = (a0 + a1) / 2, rm = (r0 + r1) / 2;
          canvas.drawCircle(c + Offset(math.cos(mid), math.sin(mid)) * rm, ringW * 0.13, Paint()..color = Colors.white.withValues(alpha: 0.55));
        } else {
          canvas.drawPath(path, Paint()..color = col.withValues(alpha: m < 0 ? 0.07 : 0.13));
          canvas.drawPath(path, Paint()..color = col.withValues(alpha: m < 0 ? 0.20 : 0.30)..style = PaintingStyle.stroke..strokeWidth = 0.7);
        }
      }
    }

    // star polygons in the centre, derived from the month
    const steps = [5, 7, 8, 9, 11, 13];
    var step = steps[(hm + hy) % steps.length];
    while (_gcd(len, step) != 1) {
      step++;
    }
    final line = Paint()
      ..color = _gold.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.0028;
    Offset pt(int k, double r) {
      final a = rot - math.pi / 2 + k * 2 * math.pi / len;
      return c + Offset(math.cos(a), math.sin(a)) * r;
    }

    final rStar = rIn - s * 0.012;
    final star = Path();
    var k = 0;
    star.moveTo(pt(0, rStar).dx, pt(0, rStar).dy);
    for (var i = 0; i < len; i++) {
      k = (k + step) % len;
      star.lineTo(pt(k, rStar).dx, pt(k, rStar).dy);
    }
    canvas.drawPath(star, line);
    canvas.drawCircle(c, rStar * 0.46, Paint()..color = const Color(0xFF0B1F17));
    canvas.drawCircle(c, rStar * 0.46, line);

    // title in the centre
    void text(String t, double dy, double size, FontWeight w, Color col) {
      final tp = TextPainter(
        text: TextSpan(text: t, style: TextStyle(color: col, fontSize: size, fontWeight: w, decoration: TextDecoration.none)),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      )..layout(maxWidth: rStar * 0.9);
      tp.paint(canvas, c + Offset(-tp.width / 2, dy - tp.height / 2));
    }

    text(monthName, -s * 0.012, s * 0.034, FontWeight.bold, _gold);
    text(year, s * 0.028, s * 0.024, FontWeight.w500, Colors.white70);
  }

  @override
  bool shouldRepaint(OrnamentPainter o) => o.masks != masks || o.len != len || o.hm != hm || o.hy != hy;
}

/// 1080 × 1350 share image: title, the ornament, and the legend.
class OrnamentShareCard extends StatelessWidget {
  static const width = 1080.0;
  static const height = 1350.0;
  final List<int> masks;
  final int len;
  final int hy;
  final int hm;
  final List<String> names;
  final bool ar;
  final int prayed;
  final int possible;
  const OrnamentShareCard({super.key, required this.masks, required this.len, required this.hy, required this.hm, required this.names, required this.ar, required this.prayed, required this.possible});

  @override
  Widget build(BuildContext context) {
    final month = HijriCalendar.monthName(hm, ar);
    return Directionality(
      textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
      child: SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0B1F17), Color(0xFF16382A)])),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(50, 70, 50, 50),
            child: Column(children: [
              Text(ar ? 'زخرفة شهر $month $hy هـ' : 'Ornament of $month $hy AH',
                  style: const TextStyle(color: Color(0xFFE9C46A), fontSize: 52, fontWeight: FontWeight.bold, decoration: TextDecoration.none)),
              const SizedBox(height: 26),
              SizedBox(width: 980, height: 980, child: ClipRRect(borderRadius: BorderRadius.circular(40), child: CustomPaint(painter: OrnamentPainter(masks: masks, len: len, hy: hy, hm: hm, monthName: month, year: '$hy')))),
              const Spacer(),
              Text(ar ? 'أضأت $prayed من $possible صلاة' : 'I lit $prayed of $possible prayers',
                  style: const TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w600, decoration: TextDecoration.none)),
              const SizedBox(height: 10),
              Wrap(alignment: WrapAlignment.center, spacing: 22, children: [
                for (var i = 0; i < 5; i++)
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(width: 18, height: 18, decoration: BoxDecoration(color: Species.accent[i], shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text(names[i], style: const TextStyle(color: Colors.white70, fontSize: 26, decoration: TextDecoration.none)),
                  ]),
              ]),
              const SizedBox(height: 14),
              Text(ar ? 'تطبيق بُشرى' : 'Boshra app', style: const TextStyle(color: Colors.white38, fontSize: 24, decoration: TextDecoration.none)),
            ]),
          ),
        ),
      ),
    );
  }
}
