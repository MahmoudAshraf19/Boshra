import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../data/ib_lessons.dart';

const _skin = Color(0xFFFFD9B3);
const _skinDark = Color(0xFFE9B98A);
const _water = Color(0xFF4FC3F7);
const _robe = Color(0xFF606C38);
const _gold = Color(0xFFDDA15E);

/// Picks and animates the right scene for a step.
class IbSceneView extends StatelessWidget {
  final IbScene scene;
  const IbSceneView({super.key, required this.scene});

  @override
  Widget build(BuildContext context) {
    switch (scene.kind) {
      case IbSceneKind.wudu:
        return _Looping(builder: (t) => CustomPaint(painter: _WuduPainter(scene.index, t), size: Size.infinite));
      case IbSceneKind.prayer:
        return _PrayerScene(pose: scene.index);
      case IbSceneKind.icon:
        return _IconScene(icon: scene.icon!, color: scene.color!);
      case IbSceneKind.kaaba:
        return _Looping(builder: (t) => CustomPaint(painter: _KaabaPainter(t), size: Size.infinite));
    }
  }
}

class _Looping extends StatefulWidget {
  final Widget Function(double t) builder;
  final Duration duration = const Duration(seconds: 3);
  const _Looping({required this.builder});
  @override
  State<_Looping> createState() => _LoopingState();
}

class _LoopingState extends State<_Looping> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration)..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: _c, builder: (_, __) => widget.builder(_c.value));
}

// ───────────────────────── icon scene ─────────────────────────
class _IconScene extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _IconScene({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return _Looping(
      builder: (t) {
        final pulse = 1 + 0.06 * math.sin(t * 2 * math.pi);
        return Stack(alignment: Alignment.center, children: [
          CustomPaint(painter: _RaysPainter(t, color), size: Size.infinite),
          Transform.scale(
            scale: pulse,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: 0.18), border: Border.all(color: color.withValues(alpha: 0.5), width: 3)),
              child: Icon(icon, size: 72, color: color),
            ),
          ),
        ]);
      },
    );
  }
}

class _RaysPainter extends CustomPainter {
  final double t;
  final Color color;
  _RaysPainter(this.t, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final p = Paint()..color = color.withValues(alpha: 0.10);
    final R = size.shortestSide * 0.5;
    for (var i = 0; i < 12; i++) {
      final a = t * 2 * math.pi * 0.25 + i * math.pi / 6;
      final path = Path()
        ..moveTo(c.dx, c.dy)
        ..lineTo(c.dx + math.cos(a - 0.1) * R, c.dy + math.sin(a - 0.1) * R)
        ..lineTo(c.dx + math.cos(a + 0.1) * R, c.dy + math.sin(a + 0.1) * R)
        ..close();
      canvas.drawPath(path, p);
    }
  }

  @override
  bool shouldRepaint(covariant _RaysPainter o) => o.t != t;
}

// ───────────────────────── kaaba ─────────────────────────
class _KaabaPainter extends CustomPainter {
  final double t;
  _KaabaPainter(this.t);
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final c = size.center(Offset.zero);
    _RaysPainter(t, _gold).paint(canvas, size);
    final bob = math.sin(t * 2 * math.pi) * s * 0.01;
    final box = Rect.fromCenter(center: c.translate(0, bob), width: s * 0.38, height: s * 0.42);
    final p = Paint()..color = const Color(0xFF1B1B1B);
    canvas.drawRRect(RRect.fromRectAndRadius(box, Radius.circular(s * 0.015)), p);
    p.color = _gold; // kiswa band
    canvas.drawRect(Rect.fromLTWH(box.left, box.top + box.height * 0.18, box.width, box.height * 0.07), p);
    p.color = _gold.withValues(alpha: 0.9); // door
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(box.left + box.width * 0.62, box.top + box.height * 0.5, box.width * 0.2, box.height * 0.4), Radius.circular(s * 0.01)), p);
    // people circling (tawaf)
    final dot = Paint()..color = Colors.white.withValues(alpha: 0.9);
    for (var i = 0; i < 14; i++) {
      final a = (t + i / 14) * 2 * math.pi;
      final pos = c.translate(math.cos(a) * s * 0.36, math.sin(a) * s * 0.12 + s * 0.2 + bob);
      canvas.drawCircle(pos, s * 0.014, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _KaabaPainter o) => o.t != t;
}

// ───────────────────────── wudu ─────────────────────────
class _WuduPainter extends CustomPainter {
  final int step;
  final double t;
  _WuduPainter(this.step, this.t);

  late Canvas cv;
  late double s;
  late Offset c;

  @override
  void paint(Canvas canvas, Size size) {
    cv = canvas;
    s = size.shortestSide;
    c = size.center(Offset.zero);
    switch (step) {
      case 0:
        _tap();
        break;
      case 1:
        _hands();
        break;
      case 2:
        _mouth();
        break;
      case 3:
        _nose();
        break;
      case 4:
        _faceStep();
        break;
      case 5:
        _arms();
        break;
      case 6:
        _headEars();
        break;
      case 7:
        _feet();
        break;
      default:
        _dua();
    }
  }

  // helpers
  void _drops(Offset origin, double spread, double fall, {int n = 8, Offset dir = const Offset(0, 1)}) {
    final p = Paint();
    for (var i = 0; i < n; i++) {
      final ph = (t * 1.6 + i / n) % 1;
      final dx = ((i * 37) % 11 - 5) / 5 * spread;
      final pos = origin + Offset(dx, 0) + dir * (ph * fall);
      p.color = _water.withValues(alpha: (1 - ph) * 0.9);
      cv.drawOval(Rect.fromCenter(center: pos, width: s * 0.022, height: s * 0.034), p);
    }
  }

  void _glow(Rect r, {bool oval = true}) {
    final k = 0.5 + 0.5 * math.sin(t * 2 * math.pi * 2);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.012
      ..color = _water.withValues(alpha: 0.4 + 0.5 * k);
    if (oval) {
      cv.drawOval(r.inflate(s * 0.01 * k), p);
    } else {
      cv.drawRRect(RRect.fromRectAndRadius(r.inflate(s * 0.01 * k), Radius.circular(s * 0.03)), p);
    }
  }

  void _hand(Offset center, double scale, double angle, {bool wet = true}) {
    cv.save();
    cv.translate(center.dx, center.dy);
    cv.rotate(angle);
    final u = s * 0.1 * scale;
    final p = Paint()..color = _skin;
    cv.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: u * 1.6, height: u * 1.7), Radius.circular(u * 0.5)), p);
    for (var i = 0; i < 4; i++) {
      final x = (i - 1.5) * u * 0.4;
      final hgt = u * (i == 1 || i == 2 ? 1.1 : 0.95);
      cv.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x - u * 0.17, -u * 0.85 - hgt * 0.8, u * 0.34, hgt), Radius.circular(u * 0.17)), p);
    }
    cv.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(u * 0.62, -u * 0.45, u * 0.5, u * 0.3), Radius.circular(u * 0.15)), p); // thumb
    if (wet) {
      cv.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: u * 1.6, height: u * 1.7), Radius.circular(u * 0.5)),
        Paint()..color = _water.withValues(alpha: 0.22),
      );
    }
    cv.restore();
  }

  void _face(Offset fc, double r, {double mouthOpen = 0, double cheek = 0}) {
    final p = Paint()..color = _skin;
    cv.drawCircle(fc, r, p);
    // ears
    p.color = _skinDark;
    cv.drawCircle(fc.translate(-r, r * 0.05), r * 0.16, p);
    cv.drawCircle(fc.translate(r, r * 0.05), r * 0.16, p);
    // cap
    cv.save();
    cv.clipRect(Rect.fromLTRB(0, 0, s * 4, fc.dy - r * 0.45));
    cv.drawCircle(fc, r * 1.03, Paint()..color = Colors.white);
    cv.restore();
    cv.drawRect(Rect.fromLTRB(fc.dx - r * 0.9, fc.dy - r * 0.5, fc.dx + r * 0.9, fc.dy - r * 0.42), Paint()..color = _gold);
    // eyes, nose
    final e = Paint()..color = const Color(0xFF2B2118);
    cv.drawOval(Rect.fromCenter(center: fc.translate(-r * 0.36, -r * 0.1), width: r * 0.16, height: r * 0.24), e);
    cv.drawOval(Rect.fromCenter(center: fc.translate(r * 0.36, -r * 0.1), width: r * 0.16, height: r * 0.24), e);
    cv.drawOval(Rect.fromCenter(center: fc.translate(0, r * 0.2), width: r * 0.16, height: r * 0.2), Paint()..color = _skinDark);
    // cheeks (puff when rinsing)
    final ch = Paint()..color = const Color(0xFFFF9AA2).withValues(alpha: 0.45);
    cv.drawCircle(fc.translate(-r * 0.58, r * 0.35), r * (0.15 + 0.08 * cheek), ch);
    cv.drawCircle(fc.translate(r * 0.58, r * 0.35), r * (0.15 + 0.08 * (1 - cheek)), ch);
    // mouth
    final mc = fc.translate(0, r * 0.55);
    if (mouthOpen < 0.1) {
      cv.drawArc(Rect.fromCenter(center: mc.translate(0, -r * 0.05), width: r * 0.5, height: r * 0.3), 0.2, math.pi - 0.4, false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = r * 0.06
            ..strokeCap = StrokeCap.round
            ..color = const Color(0xFF7A3E2B));
    } else {
      cv.drawOval(Rect.fromCenter(center: mc, width: r * 0.42, height: r * 0.34 * mouthOpen), Paint()..color = const Color(0xFF7A3E2B));
    }
  }

  void _tap() {
    final top = c.dy - s * 0.32;
    final p = Paint()..color = const Color(0xFF9AA5B1);
    cv.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(c.dx - s * 0.06, top), width: s * 0.34, height: s * 0.07), Radius.circular(s * 0.03)), p);
    cv.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(c.dx + s * 0.08, top + s * 0.05), width: s * 0.07, height: s * 0.1), Radius.circular(s * 0.02)), p);
    _drops(Offset(c.dx + s * 0.08, top + s * 0.1), s * 0.01, s * 0.34, n: 6);
    // basin
    final basin = Rect.fromCenter(center: Offset(c.dx, c.dy + s * 0.22), width: s * 0.6, height: s * 0.2);
    cv.drawArc(basin, 0, math.pi, true, Paint()..color = const Color(0xFFB0BEC5));
    cv.drawOval(Rect.fromCenter(center: Offset(c.dx, c.dy + s * 0.22), width: s * 0.6, height: s * 0.05), Paint()..color = _water.withValues(alpha: 0.7));
    // sparkle heart (the intention)
    final k = 1 + 0.12 * math.sin(t * 2 * math.pi * 2);
    _heart(Offset(c.dx - s * 0.22, c.dy - s * 0.05), s * 0.1 * k, const Color(0xFFE57373));
  }

  void _heart(Offset o, double r, Color col) {
    final path = Path()
      ..moveTo(o.dx, o.dy + r * 0.9)
      ..cubicTo(o.dx - r * 1.6, o.dy - r * 0.1, o.dx - r * 0.7, o.dy - r * 1.2, o.dx, o.dy - r * 0.4)
      ..cubicTo(o.dx + r * 0.7, o.dy - r * 1.2, o.dx + r * 1.6, o.dy - r * 0.1, o.dx, o.dy + r * 0.9)
      ..close();
    cv.drawPath(path, Paint()..color = col);
  }

  void _hands() {
    final rub = math.sin(t * 2 * math.pi * 3) * s * 0.025;
    _drops(Offset(c.dx, c.dy - s * 0.38), s * 0.06, s * 0.3, n: 10);
    _hand(Offset(c.dx - s * 0.13, c.dy + s * 0.05 + rub), 1.5, 0.35);
    _hand(Offset(c.dx + s * 0.13, c.dy + s * 0.05 - rub), 1.5, -0.35);
  }

  void _mouth() {
    final fc = c.translate(0, -s * 0.05);
    final r = s * 0.3;
    final k = math.sin(t * 2 * math.pi * 2);
    _face(fc, r, mouthOpen: 0.7, cheek: 0.5 + 0.5 * k);
    _hand(fc.translate(r * 1.25, r * 1.0), 1.0, -0.9);
    for (var i = 0; i < 6; i++) {
      final ph = (t * 1.5 + i / 6) % 1;
      final from = fc.translate(r * 1.0, r * 0.85), to = fc.translate(r * 0.1, r * 0.58);
      final pos = Offset.lerp(from, to, ph)!;
      cv.drawCircle(pos, s * 0.014, Paint()..color = _water.withValues(alpha: 1 - ph * 0.6));
    }
  }

  void _nose() {
    final fc = c.translate(0, -s * 0.05);
    final r = s * 0.3;
    _face(fc, r);
    _glow(Rect.fromCenter(center: fc.translate(0, r * 0.2), width: r * 0.5, height: r * 0.42));
    _hand(fc.translate(r * 1.2, r * 0.9), 1.0, -0.8);
    for (var i = 0; i < 6; i++) {
      final ph = (t * 1.4 + i / 6) % 1;
      final pos = Offset.lerp(fc.translate(r * 0.95, r * 0.8), fc.translate(r * 0.05, r * 0.3), ph)!;
      cv.drawCircle(pos, s * 0.013, Paint()..color = _water.withValues(alpha: 1 - ph * 0.5));
    }
  }

  void _faceStep() {
    final fc = c.translate(0, -s * 0.02);
    final r = s * 0.32;
    _face(fc, r);
    _glow(Rect.fromCenter(center: fc.translate(0, r * 0.12), width: r * 2.1, height: r * 1.75));
    _drops(fc.translate(0, -r * 0.6), r * 0.7, r * 1.6, n: 12);
  }

  void _arms() {
    final firstHalf = t < 0.5;
    final sweep = firstHalf ? t * 2 : (t - 0.5) * 2;
    for (var i = 0; i < 2; i++) {
      final y = c.dy + (i == 0 ? -s * 0.15 : s * 0.15);
      final x0 = c.dx - s * 0.36, x1 = c.dx + s * 0.34;
      final arm = RRect.fromRectAndRadius(Rect.fromLTRB(x0, y - s * 0.055, x1, y + s * 0.055), Radius.circular(s * 0.055));
      cv.drawRRect(arm, Paint()..color = _skin);
      cv.drawCircle(Offset(x0, y), s * 0.07, Paint()..color = _skin); // hand
      for (var f = 0; f < 4; f++) {
        cv.drawCircle(Offset(x0 - s * 0.06, y + (f - 1.5) * s * 0.028), s * 0.018, Paint()..color = _skin);
      }
      cv.drawCircle(Offset(x1, y), s * 0.055, Paint()..color = _skinDark); // elbow
      final active = (i == 0) == firstHalf;
      if (active) {
        final w = (x1 - x0) * sweep;
        cv.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTRB(x0, y - s * 0.055, x0 + w, y + s * 0.055), Radius.circular(s * 0.055)),
          Paint()..color = _water.withValues(alpha: 0.5),
        );
        _drops(Offset(x0 + w * 0.5, y - s * 0.07), w * 0.4, s * 0.12, n: 6);
      }
    }
  }

  void _headEars() {
    final fc = c.translate(0, s * 0.02);
    final r = s * 0.3;
    _face(fc, r);
    if (t < 0.6) {
      final k = (math.sin(t / 0.6 * 2 * math.pi * 2) + 1) / 2;
      _hand(fc.translate(0, -r * (0.85 + 0.45 * k)), 1.0, 0, wet: true);
    } else {
      _glow(Rect.fromCenter(center: fc.translate(-r, r * 0.05), width: r * 0.45, height: r * 0.6));
      _glow(Rect.fromCenter(center: fc.translate(r, r * 0.05), width: r * 0.45, height: r * 0.6));
    }
  }

  void _foot(Offset center, bool glowOn) {
    final p = Paint()..color = _skin;
    cv.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: center.translate(0, s * 0.19), width: s * 0.1, height: s * 0.2), Radius.circular(s * 0.05)), p); // ankle/leg
    cv.drawOval(Rect.fromCenter(center: center, width: s * 0.2, height: s * 0.34), p);
    for (var i = 0; i < 5; i++) {
      cv.drawCircle(center.translate((i - 2) * s * 0.034, -s * 0.18 + (i == 0 || i == 4 ? s * 0.02 : 0)), s * 0.022, p);
    }
    if (glowOn) {
      final h = s * 0.55 * ((t * 1.0) % 1);
      cv.save();
      cv.clipRect(Rect.fromLTWH(center.dx - s * 0.2, center.dy - s * 0.2, s * 0.4, h));
      cv.drawOval(Rect.fromCenter(center: center, width: s * 0.2, height: s * 0.34), Paint()..color = _water.withValues(alpha: 0.5));
      cv.restore();
    }
  }

  void _feet() {
    _foot(Offset(c.dx - s * 0.17, c.dy - s * 0.1), t < 0.5);
    _foot(Offset(c.dx + s * 0.17, c.dy - s * 0.1), t >= 0.5);
    _drops(Offset(c.dx + (t < 0.5 ? -s * 0.17 : s * 0.17), c.dy - s * 0.38), s * 0.04, s * 0.3, n: 6);
  }

  void _dua() {
    final k = 1 + 0.08 * math.sin(t * 2 * math.pi * 2);
    // sparkles
    for (var i = 0; i < 8; i++) {
      final a = t * 2 * math.pi + i * math.pi / 4;
      final o = c.translate(math.cos(a) * s * 0.34, math.sin(a) * s * 0.26 - s * 0.05);
      _star(o, s * 0.03 * (1 + 0.5 * math.sin(a * 3)), _gold);
    }
    _hand(c.translate(-s * 0.1, s * 0.08), 1.7 * k, -0.45, wet: false);
    _hand(c.translate(s * 0.1, s * 0.08), 1.7 * k, 0.45, wet: false);
    _heart(c.translate(0, -s * 0.2), s * 0.07 * k, const Color(0xFFE57373));
  }

  void _star(Offset o, double r, Color col) {
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final rad = i.isEven ? r : r * 0.4;
      final a = i * math.pi / 4;
      final pt = o + Offset(math.cos(a) * rad, math.sin(a) * rad);
      i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    path.close();
    cv.drawPath(path, Paint()..color = col);
  }

  @override
  bool shouldRepaint(covariant _WuduPainter o) => o.t != t || o.step != step;
}

// ───────────────────────── prayer ─────────────────────────
// pose = [headX, headY, neckX, neckY, hipX, hipY, kneeX, kneeY, ankleX, ankleY, toeX, toeY, elbowX, elbowY, handX, handY]
// Side view, facing right (toward the Qibla).
const List<List<double>> _poses = [
  // 0 stand, arms down (face qibla)
  [0.45, 0.12, 0.45, 0.22, 0.45, 0.48, 0.46, 0.68, 0.45, 0.86, 0.53, 0.88, 0.44, 0.37, 0.47, 0.50],
  // 1 takbir, hands raised
  [0.45, 0.12, 0.45, 0.22, 0.45, 0.48, 0.46, 0.68, 0.45, 0.86, 0.53, 0.88, 0.52, 0.24, 0.52, 0.11],
  // 2 qiyam, hands on chest
  [0.45, 0.12, 0.45, 0.22, 0.45, 0.48, 0.46, 0.68, 0.45, 0.86, 0.53, 0.88, 0.49, 0.38, 0.55, 0.30],
  // 3 ruku
  [0.72, 0.45, 0.62, 0.46, 0.38, 0.46, 0.41, 0.67, 0.40, 0.86, 0.48, 0.88, 0.52, 0.56, 0.44, 0.65],
  // 4 rise (arms down)
  [0.45, 0.12, 0.45, 0.22, 0.45, 0.48, 0.46, 0.68, 0.45, 0.86, 0.53, 0.88, 0.44, 0.37, 0.47, 0.50],
  // 5 sujood
  [0.68, 0.79, 0.55, 0.67, 0.30, 0.58, 0.40, 0.84, 0.16, 0.80, 0.21, 0.87, 0.50, 0.79, 0.64, 0.86],
  // 6 sit between prostrations
  [0.33, 0.35, 0.32, 0.46, 0.30, 0.72, 0.52, 0.80, 0.20, 0.86, 0.12, 0.86, 0.40, 0.60, 0.48, 0.77],
  // 7 tashahhud
  [0.33, 0.35, 0.32, 0.46, 0.30, 0.72, 0.52, 0.80, 0.20, 0.86, 0.12, 0.86, 0.40, 0.61, 0.49, 0.76],
  // 8 tasleem
  [0.33, 0.35, 0.32, 0.46, 0.30, 0.72, 0.52, 0.80, 0.20, 0.86, 0.12, 0.86, 0.40, 0.61, 0.49, 0.76],
];

class _PrayerScene extends StatefulWidget {
  final int pose;
  const _PrayerScene({required this.pose});
  @override
  State<_PrayerScene> createState() => _PrayerSceneState();
}

class _PrayerSceneState extends State<_PrayerScene> with TickerProviderStateMixin {
  late final AnimationController _move = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));
  late final AnimationController _loop = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();
  late int _from;

  @override
  void initState() {
    super.initState();
    _from = widget.pose == 0 ? 0 : widget.pose - 1;
    _move.forward();
  }

  @override
  void didUpdateWidget(covariant _PrayerScene old) {
    super.didUpdateWidget(old);
    if (old.pose != widget.pose) {
      _from = old.pose;
      _move.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _move.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_move, _loop]),
      builder: (_, __) {
        final k = Curves.easeInOutCubic.transform(_move.value);
        final a = _poses[_from], b = _poses[widget.pose];
        final cur = List<double>.generate(16, (i) => a[i] + (b[i] - a[i]) * k);
        return CustomPaint(painter: _PrayerPainter(cur, widget.pose, _loop.value), size: Size.infinite);
      },
    );
  }
}

class _PrayerPainter extends CustomPainter {
  final List<double> pt;
  final int pose;
  final double t;
  _PrayerPainter(this.pt, this.pose, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final ox = (size.width - s) / 2, oy = (size.height - s) / 2;
    Offset P(int i) => Offset(ox + pt[i * 2] * s, oy + pt[i * 2 + 1] * s);
    final head = P(0), neck = P(1), hip = P(2), knee = P(3), ankle = P(4), toe = P(5), elbow = P(6), hand = P(7);
    final ground = oy + 0.885 * s;

    // mat
    final mat = RRect.fromRectAndRadius(Rect.fromLTRB(ox + 0.02 * s, ground - s * 0.01, ox + 0.98 * s, ground + s * 0.05), Radius.circular(s * 0.02));
    canvas.drawRRect(mat, Paint()..color = _robe.withValues(alpha: 0.35));
    canvas.drawRRect(mat.deflate(s * 0.012), Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = _gold.withValues(alpha: 0.8));

    // qibla marker (Kaaba) at the right edge
    final kb = Rect.fromLTWH(ox + 0.89 * s, ground - s * 0.14, s * 0.09, s * 0.1);
    canvas.drawRect(kb, Paint()..color = const Color(0xFF1B1B1B));
    canvas.drawRect(Rect.fromLTWH(kb.left, kb.top + kb.height * 0.2, kb.width, kb.height * 0.12), Paint()..color = _gold);
    final arrowY = kb.top - s * 0.03 + math.sin(t * 2 * math.pi * 2) * s * 0.008;
    final ap = Path()
      ..moveTo(kb.left - s * 0.06, arrowY)
      ..lineTo(kb.left - s * 0.02, arrowY)
      ..moveTo(kb.left - s * 0.035, arrowY - s * 0.015)
      ..lineTo(kb.left - s * 0.02, arrowY)
      ..lineTo(kb.left - s * 0.035, arrowY + s * 0.015);
    canvas.drawPath(ap, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..color = _gold);

    Paint limb(Color c, double w) => Paint()
      ..color = c
      ..strokeWidth = w * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    // legs
    final legPaint = limb(const Color(0xFF3D4A24), 0.085);
    canvas.drawPath(Path()..moveTo(hip.dx, hip.dy)..lineTo(knee.dx, knee.dy)..lineTo(ankle.dx, ankle.dy), legPaint);
    canvas.drawLine(ankle, toe, limb(_skin, 0.05));
    // torso
    canvas.drawLine(hip, neck, limb(_robe, 0.115));
    // back arm
    canvas.drawPath(Path()..moveTo(neck.dx, neck.dy + s * 0.01)..lineTo(elbow.dx, elbow.dy)..lineTo(hand.dx, hand.dy), limb(const Color(0xFF7A8848), 0.055));
    canvas.drawCircle(hand, s * 0.03, Paint()..color = _skin);
    // tashahhud index finger
    if (pose == 7) {
      canvas.drawLine(hand, hand.translate(s * 0.03, -s * 0.045), limb(_skin, 0.016));
    }
    // head + cap
    final hr = s * 0.075;
    canvas.drawCircle(head, hr, Paint()..color = _skin);
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, size.width, head.dy - hr * 0.3));
    canvas.drawCircle(head, hr * 1.04, Paint()..color = Colors.white);
    canvas.restore();
    // eye (looks left/right on tasleem)
    final look = pose == 8 ? math.sin(t * 2 * math.pi * 2) : 1.0;
    canvas.drawCircle(head.translate(hr * 0.35 * look, hr * 0.05), hr * 0.12, Paint()..color = const Color(0xFF2B2118));
  }

  @override
  bool shouldRepaint(covariant _PrayerPainter o) => true;
}
