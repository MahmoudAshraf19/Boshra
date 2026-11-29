import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/sky_theme.dart';
import '../../data/models/quran_models.dart';

/// Looks for the shared ayah card. [sky] paints the REAL sky above the user right now
/// (same engine as the Living Sky on Home), so the card changes with the time of day.
enum ShareTemplate { classic, sky, parchment, emerald, night, royal, light, dark }

extension ShareTemplateInfo on ShareTemplate {
  String get ar => switch (this) {
        ShareTemplate.classic => 'كلاسيكي',
        ShareTemplate.sky => 'سماء الآن',
        ShareTemplate.parchment => 'مخطوطة',
        ShareTemplate.emerald => 'زمرّد',
        ShareTemplate.night => 'ليل',
        ShareTemplate.royal => 'ذهبي',
        ShareTemplate.light => 'بسيط فاتح',
        ShareTemplate.dark => 'بسيط داكن',
      };
  String get en => switch (this) {
        ShareTemplate.classic => 'Classic',
        ShareTemplate.sky => 'Sky now',
        ShareTemplate.parchment => 'Parchment',
        ShareTemplate.emerald => 'Emerald',
        ShareTemplate.night => 'Night',
        ShareTemplate.royal => 'Golden',
        ShareTemplate.light => 'Minimal light',
        ShareTemplate.dark => 'Minimal dark',
      };

  /// Colours for the picker swatch.
  List<Color> swatch(SkyState? sky) => switch (this) {
        ShareTemplate.classic => const [Color(0xFF283618), Color(0xFF606C38)],
        ShareTemplate.sky => sky == null ? const [Color(0xFF2A86C5), Color(0xFFA9DCF0)] : [sky.top, sky.bottom],
        ShareTemplate.parchment => const [Color(0xFFF4ECD8), Color(0xFFE2D2AA)],
        ShareTemplate.emerald => const [Color(0xFF0B3D2E), Color(0xFF1F6B4F)],
        ShareTemplate.night => const [Color(0xFF0B1026), Color(0xFF1D2A4D)],
        ShareTemplate.royal => const [Color(0xFF000000), Color(0xFF2A210F)],
        ShareTemplate.light => const [Color(0xFFFFFFFF), Color(0xFFF1EFE6)],
        ShareTemplate.dark => const [Color(0xFF14181A), Color(0xFF222A2D)],
      };
}

class _Look {
  final Color text;
  final Color sub;
  final Color accent;
  const _Look(this.text, this.sub, this.accent);
}

_Look _lookOf(ShareTemplate t, SkyState? sky) {
  switch (t) {
    case ShareTemplate.classic:
      return const _Look(Color(0xFFE2D6B5), Color(0xFF908A7E), Color(0xFFB58F58));
    case ShareTemplate.sky:
      final night = sky != null && sky.stars > 0.4;
      return night
          ? const _Look(Color(0xFFF3EEDB), Color(0xFFC9C3AE), Color(0xFFE9C46A))
          : const _Look(Color(0xFFFFFFFF), Color(0xE6FFFFFF), Color(0xFFFFE9A8));
    case ShareTemplate.parchment:
      return const _Look(Color(0xFF3B2F1E), Color(0xFF7A6A52), Color(0xFF8A5A2B));
    case ShareTemplate.emerald:
      return const _Look(Color(0xFFF6EFD6), Color(0xFFBFD6C6), Color(0xFFE0B65A));
    case ShareTemplate.night:
      return const _Look(Color(0xFFF3EEDB), Color(0xFFA9B2D0), Color(0xFFE9C46A));
    case ShareTemplate.royal:
      return const _Look(Color(0xFFF2D58A), Color(0xFFB99A55), Color(0xFFD4AF37));
    case ShareTemplate.light:
      return const _Look(Color(0xFF1E2A12), Color(0xFF6B705C), Color(0xFF606C38));
    case ShareTemplate.dark:
      return const _Look(Color(0xFFF1EDE0), Color(0xFF9AA39B), Color(0xFFDDA15E));
  }
}

class AyahShareWidget extends StatelessWidget {
  final AyahModel ayah;
  final SurahModel surah;

  /// Ayah text without the repeated Bismillah (falls back to [ayah.text]).
  final String? displayText;

  /// Localized "Ayah N" label.
  final String? ayahLabel;
  final ShareTemplate template;
  final SkyState? sky;

  const AyahShareWidget({
    super.key,
    required this.ayah,
    required this.surah,
    this.displayText,
    this.ayahLabel,
    this.template = ShareTemplate.classic,
    this.sky,
  });

  @override
  Widget build(BuildContext context) {
    // 1080 × 1350 (4:5) is the best size for Instagram / Facebook posts.
    final look = _lookOf(template, sky);
    final classic = template == ShareTemplate.classic;
    return SizedBox(
      width: 1080,
      height: 1350,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: classic
                ? Image.asset('assets/images/share.png', fit: BoxFit.cover)
                : CustomPaint(painter: _Backdrop(template, sky)),
          ),
          Padding(
            padding: EdgeInsets.only(left: 100, right: 100, top: classic ? 300 : 230, bottom: classic ? 250 : 260),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SizedBox(
                        width: 880,
                        child: Text(
                          displayText ?? ayah.text,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontFamily: 'AmiriQuran',
                            fontSize: 54,
                            height: 2.0,
                            color: look.text,
                            shadows: template == ShareTemplate.light || template == ShareTemplate.parchment
                                ? null
                                : const [Shadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 4))],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                Icon(Icons.diamond, color: look.accent, size: 24),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  textDirection: TextDirection.rtl,
                  children: [
                    Text(surah.name, style: TextStyle(fontFamily: 'AmiriQuran', fontSize: 32, color: look.sub)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('•', style: TextStyle(fontSize: 32, color: look.sub)),
                    ),
                    Text(ayahLabel ?? '${ayah.numberInSurah}',
                        style: TextStyle(fontFamily: 'AmiriQuran', fontSize: 32, color: look.sub)),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Icon(Icons.nightlight_round, color: look.accent, size: 32),
                const SizedBox(height: 12),
                Text('بشرى | Boshra',
                    style: TextStyle(fontFamily: 'IBMPlexSansArabic', fontSize: 26, color: look.sub, letterSpacing: 1.2)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Paints the background of every template except [ShareTemplate.classic] (which uses the PNG).
class _Backdrop extends CustomPainter {
  final ShareTemplate t;
  final SkyState? sky;
  _Backdrop(this.t, this.sky);

  void _gradient(Canvas c, Size s, List<Color> colors, {List<double>? stops}) {
    c.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors, stops: stops)
            .createShader(Offset.zero & s),
    );
  }

  void _stars(Canvas c, Size s, double amount, {int seed = 7}) {
    final r = math.Random(seed);
    final paint = Paint();
    final n = (140 * amount).round();
    for (var i = 0; i < n; i++) {
      final x = r.nextDouble() * s.width;
      final y = r.nextDouble() * s.height * 0.8;
      paint.color = Colors.white.withValues(alpha: 0.25 + r.nextDouble() * 0.6);
      c.drawCircle(Offset(x, y), 1 + r.nextDouble() * 2.4, paint);
    }
  }

  void _frame(Canvas c, Size s, Color color, {double inset = 50, double gap = 14, double w = 3}) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..color = color;
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(inset, inset, s.width - 2 * inset, s.height - 2 * inset), const Radius.circular(28)), p);
    p.strokeWidth = w / 2;
    c.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(inset + gap, inset + gap, s.width - 2 * (inset + gap), s.height - 2 * (inset + gap)),
            const Radius.circular(20)),
        p);
  }

  void _starPattern(Canvas c, Size s, Color color) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = color;
    const cell = 150.0;
    for (var y = 0.0; y < s.height + cell; y += cell) {
      for (var x = 0.0; x < s.width + cell; x += cell) {
        final center = Offset(x, y);
        c.save();
        c.translate(center.dx, center.dy);
        const h = 46.0;
        c.drawRect(Rect.fromCenter(center: Offset.zero, width: h * 2, height: h * 2), p);
        c.rotate(math.pi / 4);
        c.drawRect(Rect.fromCenter(center: Offset.zero, width: h * 2, height: h * 2), p);
        c.restore();
      }
    }
  }

  @override
  void paint(Canvas c, Size s) {
    switch (t) {
      case ShareTemplate.classic:
        break;
      case ShareTemplate.sky:
        final k = sky;
        if (k == null) {
          _gradient(c, s, const [Color(0xFF2A86C5), Color(0xFF5BB5E0), Color(0xFFA9DCF0)]);
        } else {
          _gradient(c, s, [k.top, k.mid, k.bottom], stops: const [0, 0.55, 1]);
          if (k.stars > 0.05) _stars(c, s, k.stars);
          final orbT = k.sunT ?? k.moonT;
          if (orbT != null) {
            // sun / moon travelling along an arc in the upper part of the card
            final x = s.width * (0.12 + 0.76 * orbT);
            final y = 190 - math.sin(orbT * math.pi) * 90;
            final isSun = k.sunT != null;
            c.drawCircle(Offset(x, y), isSun ? 70 : 52,
                Paint()..color = (isSun ? const Color(0xFFFFE08A) : const Color(0xFFF4EFD8)).withValues(alpha: 0.35));
            c.drawCircle(Offset(x, y), isSun ? 40 : 30,
                Paint()..color = isSun ? const Color(0xFFFFD45E) : const Color(0xFFF4EFD8));
          }
        }
      case ShareTemplate.parchment:
        _gradient(c, s, const [Color(0xFFF7F0DC), Color(0xFFEADBB4)]);
        _frame(c, s, const Color(0xFF8A5A2B));
      case ShareTemplate.emerald:
        _gradient(c, s, const [Color(0xFF0B3D2E), Color(0xFF12523D), Color(0xFF0B3D2E)]);
        _starPattern(c, s, const Color(0xFFE0B65A).withValues(alpha: 0.10));
        _frame(c, s, const Color(0xFFE0B65A).withValues(alpha: 0.85));
      case ShareTemplate.night:
        _gradient(c, s, const [Color(0xFF0B1026), Color(0xFF141B3A), Color(0xFF1D2A4D)]);
        _stars(c, s, 1.0);
        c.drawCircle(Offset(s.width - 210, 190), 52, Paint()..color = const Color(0xFFF4EFD8));
        c.drawCircle(Offset(s.width - 190, 178), 46, Paint()..color = const Color(0xFF0F1530));
      case ShareTemplate.royal:
        _gradient(c, s, const [Color(0xFF000000), Color(0xFF17120A), Color(0xFF000000)]);
        _frame(c, s, const Color(0xFFD4AF37), inset: 46, gap: 18, w: 4);
      case ShareTemplate.light:
        _gradient(c, s, const [Color(0xFFFFFFFF), Color(0xFFF4F1E6)]);
        c.drawRect(Rect.fromLTWH(s.width / 2 - 60, 190, 120, 4), Paint()..color = const Color(0xFF606C38));
      case ShareTemplate.dark:
        _gradient(c, s, const [Color(0xFF14181A), Color(0xFF1E2427)]);
        c.drawRect(Rect.fromLTWH(s.width / 2 - 60, 190, 120, 4), Paint()..color = const Color(0xFFDDA15E));
    }
  }

  @override
  bool shouldRepaint(covariant _Backdrop old) => old.t != t || old.sky != sky;
}
