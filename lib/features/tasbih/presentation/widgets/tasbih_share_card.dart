import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/services/telemetry.dart';
import '../../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../../data/tasbih_data.dart';
import '../../data/tasbih_store.dart';
import 'tasbih_bead_ring.dart';

/// 1080×1350 card: today's tasbih on a lit bead ring, ready for Stories / WhatsApp.
class TasbihShareCard extends StatelessWidget {
  static const width = 1080.0;
  static const height = 1350.0;

  final TsbTheme theme;
  final int today;
  final int streak;
  final int lifetime;
  final String dhikr; // the dhikr counted the most today (display text)
  final bool ar;

  const TasbihShareCard({
    super.key,
    required this.theme,
    required this.today,
    required this.streak,
    required this.lifetime,
    required this.dhikr,
    required this.ar,
  });

  @override
  Widget build(BuildContext context) {
    final still = const AlwaysStoppedAnimation<double>(0);
    final spin = AlwaysStoppedAnimation<double>(today % TsbBeadPainter.n + 0.0);
    return Directionality(
      textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
      child: SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [theme.bg1, theme.bg2]),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(70, 90, 70, 60),
            child: Column(
              children: [
                Text(
                  ar ? 'مسبحتي في بُشرى' : 'My tasbih on Boshra',
                  style: TextStyle(color: theme.glow, fontSize: 52, fontWeight: FontWeight.bold, decoration: TextDecoration.none, fontFamily: ar ? 'IBMPlexSansArabic' : null),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: 800,
                  height: 800,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(800, 800),
                        painter: TsbBeadPainter(
                          spin: spin,
                          pop: const AlwaysStoppedAnimation<double>(1),
                          flash: still,
                          theme: theme,
                          lit: today % TsbBeadPainter.n,
                          progress: 1,
                          flashing: false,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            tsbNum(today, ar),
                            style: TextStyle(color: theme.ink, fontSize: 150, fontWeight: FontWeight.bold, decoration: TextDecoration.none, fontFamily: ar ? 'IBMPlexSansArabic' : null),
                          ),
                          Text(
                            ar ? 'تسبيحة اليوم' : 'tasbih today',
                            style: TextStyle(color: theme.ink.withValues(alpha: 0.75), fontSize: 40, decoration: TextDecoration.none, fontFamily: ar ? 'IBMPlexSansArabic' : null),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                Text(
                  dhikr,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: theme.ink, fontSize: 50, height: 1.6, decoration: TextDecoration.none, fontFamily: 'AmiriQuran'),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _Stat(value: tsbNum(streak, ar), label: ar ? 'أيام متتالية' : 'day streak', theme: theme, ar: ar),
                    const SizedBox(width: 90),
                    _Stat(value: tsbNum(lifetime, ar), label: ar ? 'إجمالي التسبيح' : 'all-time', theme: theme, ar: ar),
                  ],
                ),
                const SizedBox(height: 40),
                Text(
                  'بشرى | Boshra',
                  style: TextStyle(color: theme.ink.withValues(alpha: 0.6), fontSize: 30, letterSpacing: 1.2, decoration: TextDecoration.none, fontFamily: 'IBMPlexSansArabic'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  final TsbTheme theme;
  final bool ar;
  const _Stat({required this.value, required this.label, required this.theme, required this.ar});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: theme.glow, fontSize: 66, fontWeight: FontWeight.bold, decoration: TextDecoration.none, fontFamily: ar ? 'IBMPlexSansArabic' : null)),
        Text(label, style: TextStyle(color: theme.ink.withValues(alpha: 0.7), fontSize: 30, decoration: TextDecoration.none, fontFamily: ar ? 'IBMPlexSansArabic' : null)),
      ],
    );
  }
}

/// Renders the card off-screen and opens the system share sheet (same flow as the other cards,
/// and the text carries the invite link).
class TasbihShare {
  TasbihShare._();

  static Future<void> today(BuildContext context, {required bool ar}) async {
    final s = TasbihStore.I;
    if (!s.loaded) await s.load();
    if (!context.mounted) return;

    // the dhikr counted the most today
    String top = '';
    var best = -1;
    s.todayBy.forEach((id, v) {
      if (v > best) {
        best = v;
        top = id;
      }
    });
    final d = top.isEmpty ? s.current : s.byId(top);

    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    try {
      final Uint8List bytes = await ScreenshotController()
          .captureFromWidget(
            Material(
              type: MaterialType.transparency,
              child: MediaQuery(
                data: const MediaQueryData(size: Size(TasbihShareCard.width, TasbihShareCard.height), devicePixelRatio: 1.0),
                child: TasbihShareCard(
                  theme: tsbThemeById(s.themeId),
                  today: s.today,
                  streak: s.streak,
                  lifetime: s.lifetimeTotal,
                  dhikr: d.ar,
                  ar: ar,
                ),
              ),
            ),
            context: context,
            pixelRatio: 1.0,
            delay: const Duration(milliseconds: 300),
            targetSize: const Size(TasbihShareCard.width, TasbihShareCard.height),
          )
          .timeout(const Duration(seconds: 15));
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/boshra_tasbih_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes, flush: true);
      final code = await SadaqaJariyaScreen.inviteCode();
      Telemetry.log('tasbih_share');
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'image/png')],
        text: SadaqaJariyaScreen.link(code),
        sharePositionOrigin: origin,
      );
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ar ? 'تعذّر إنشاء الصورة' : 'Could not create the image')),
        );
      }
    }
  }
}
