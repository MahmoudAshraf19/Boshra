import 'dart:math' as math;
import 'package:flutter/material.dart';

/// The muezzin: an Azhari sheikh (red tarboosh + white turban, white beard) drawn entirely in
/// code – no image assets – so it is crisp on every screen, in light and dark mode.
///
/// While [singing] the mouth opens and closes in rhythm, the eyes are gently closed, the head
/// sways a little and a soft golden halo glows behind him; one hand is raised to the ear (the
/// sunnah gesture of the Adhan). The bottom 14 % of the widget is the balcony railing.
class SheikhMuezzin extends StatefulWidget {
  final double width;
  final bool singing;
  const SheikhMuezzin({super.key, this.width = 190, this.singing = false});

  /// Height is always 1.25 × width.
  static double heightFor(double width) => width * 1.25;

  @override
  State<SheikhMuezzin> createState() => _SheikhMuezzinState();
}

class _SheikhMuezzinState extends State<SheikhMuezzin> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: SheikhMuezzin.heightFor(widget.width),
      child: CustomPaint(painter: _SheikhPainter(_c, widget.singing)),
    );
  }
}

class _SheikhPainter extends CustomPainter {
  final Animation<double> anim;
  final bool singing;
  _SheikhPainter(this.anim, this.singing) : super(repaint: anim);

  static const _cloak = Color(0xFF1F2A44);
  static const _cloakLight = Color(0xFF2C3A5E);
  static const _cream = Color(0xFFFBEFD5);
  static const _skin = Color(0xFFE6B48A);
  static const _skinShade = Color(0xFFD39F74);
  static const _beard = Color(0xFFF4F1EA);
  static const _beardShade = Color(0xFFD9D4C8);
  static const _tarboosh = Color(0xFFB3261E);
  static const _gold = Color(0xFFDDA15E);
  static const _ink = Color(0xFF2B2118);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final t = anim.value; // 0..1 over 6 s, every frequency below is an integer → seamless loop
    final p = Paint()..isAntiAlias = true;
    final tau = math.pi * 2;

    final bob = math.sin(t * tau * 2) * h * 0.005;
    final sway = singing ? math.sin(t * tau * 2) * 0.035 : math.sin(t * tau) * 0.012;

    // Head centre / radius (everything about the face is relative to these two).
    final hc = Offset(w * 0.5, w * 0.45);
    final r = w * 0.19;

    canvas.save();
    canvas.translate(0, bob);

    // --- golden halo (only while he is calling)
    if (singing) {
      final pulse = 0.75 + 0.25 * math.sin(t * tau * 3);
      p.shader = RadialGradient(
        colors: [_gold.withValues(alpha: 0.38 * pulse), _gold.withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: hc, radius: r * 3.1));
      canvas.drawCircle(hc, r * 3.1, p);
      p.shader = null;
    }

    // --- cloak (shoulders + chest)
    final cloak = Path()
      ..moveTo(w * 0.05, h)
      ..cubicTo(w * 0.05, h * 0.78, w * 0.13, h * 0.66, w * 0.34, h * 0.62)
      ..lineTo(w * 0.66, h * 0.62)
      ..cubicTo(w * 0.87, h * 0.66, w * 0.95, h * 0.78, w * 0.95, h)
      ..close();
    p.color = _cloak;
    canvas.drawPath(cloak, p);
    // soft highlight on the right shoulder
    p.color = _cloakLight.withValues(alpha: 0.55);
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.66, h * 0.62)
        ..cubicTo(w * 0.87, h * 0.66, w * 0.95, h * 0.78, w * 0.95, h * 0.9)
        ..cubicTo(w * 0.88, h * 0.78, w * 0.8, h * 0.69, w * 0.66, h * 0.66)
        ..close(),
      p,
    );
    // white inner robe (V neck) + gold trim
    p.color = _cream;
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.39, h * 0.62)
        ..lineTo(w * 0.5, h * 0.86)
        ..lineTo(w * 0.61, h * 0.62)
        ..close(),
      p,
    );
    p.color = _gold;
    p.style = PaintingStyle.stroke;
    p.strokeWidth = w * 0.013;
    p.strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.39, h * 0.62), Offset(w * 0.5, h * 0.86), p);
    canvas.drawLine(Offset(w * 0.61, h * 0.62), Offset(w * 0.5, h * 0.86), p);
    p.style = PaintingStyle.fill;

    // --- neck
    p.color = _skinShade;
    canvas.drawRect(Rect.fromLTWH(w * 0.44, hc.dy + r * 0.9, w * 0.12, h * 0.62 - (hc.dy + r * 0.9) + 2), p);

    // --- head group (sways slightly around the neck)
    canvas.save();
    canvas.translate(hc.dx, hc.dy + r * 1.1);
    canvas.rotate(sway);
    canvas.translate(-hc.dx, -(hc.dy + r * 1.1));

    // ears
    p.color = _skinShade;
    canvas.drawCircle(Offset(hc.dx - r * 1.0, hc.dy + r * 0.05), r * 0.22, p);
    canvas.drawCircle(Offset(hc.dx + r * 1.0, hc.dy + r * 0.05), r * 0.22, p);

    // face
    p.color = _skin;
    canvas.drawOval(Rect.fromCenter(center: hc, width: r * 2.0, height: r * 2.3), p);
    // cheeks
    p.color = const Color(0xFFE88A7A).withValues(alpha: 0.32);
    canvas.drawCircle(Offset(hc.dx - r * 0.55, hc.dy + r * 0.3), r * 0.2, p);
    canvas.drawCircle(Offset(hc.dx + r * 0.55, hc.dy + r * 0.3), r * 0.2, p);

    // beard
    final beard = Path()
      ..moveTo(hc.dx - r * 0.98, hc.dy + r * 0.1)
      ..cubicTo(hc.dx - r * 1.05, hc.dy + r * 1.35, hc.dx - r * 0.35, hc.dy + r * 1.8, hc.dx, hc.dy + r * 1.85)
      ..cubicTo(hc.dx + r * 0.35, hc.dy + r * 1.8, hc.dx + r * 1.05, hc.dy + r * 1.35, hc.dx + r * 0.98, hc.dy + r * 0.1)
      ..cubicTo(hc.dx + r * 0.7, hc.dy + r * 0.5, hc.dx + r * 0.35, hc.dy + r * 0.4, hc.dx, hc.dy + r * 0.44)
      ..cubicTo(hc.dx - r * 0.35, hc.dy + r * 0.4, hc.dx - r * 0.7, hc.dy + r * 0.5, hc.dx - r * 0.98, hc.dy + r * 0.1)
      ..close();
    p.color = _beard;
    canvas.drawPath(beard, p);
    // beard shading strands
    p.color = _beardShade;
    p.style = PaintingStyle.stroke;
    p.strokeWidth = r * 0.05;
    p.strokeCap = StrokeCap.round;
    for (final dx in [-0.5, -0.2, 0.2, 0.5]) {
      canvas.drawLine(
        Offset(hc.dx + r * dx, hc.dy + r * 1.05),
        Offset(hc.dx + r * dx * 1.15, hc.dy + r * 1.6),
        p,
      );
    }
    p.style = PaintingStyle.fill;

    // moustache
    p.color = _beard;
    canvas.drawOval(Rect.fromCenter(center: Offset(hc.dx - r * 0.25, hc.dy + r * 0.4), width: r * 0.62, height: r * 0.22), p);
    canvas.drawOval(Rect.fromCenter(center: Offset(hc.dx + r * 0.25, hc.dy + r * 0.4), width: r * 0.62, height: r * 0.22), p);

    // nose
    p.color = _skinShade;
    canvas.drawOval(Rect.fromCenter(center: Offset(hc.dx, hc.dy + r * 0.16), width: r * 0.26, height: r * 0.3), p);

    // mouth
    final mouthC = Offset(hc.dx, hc.dy + r * 0.66);
    if (singing) {
      final talk = 0.5 + 0.5 * math.sin(t * tau * 18); // ≈ 3 syllables / second
      final env = 0.55 + 0.45 * math.sin(t * tau * 2).abs();
      final open = math.min(1.0, math.max(0.0, talk * env));
      final mh = r * (0.07 + 0.36 * open);
      final mw = r * (0.34 + 0.1 * open);
      p.color = const Color(0xFF3B1612);
      canvas.drawOval(Rect.fromCenter(center: mouthC, width: mw, height: mh), p);
      if (open > 0.35) {
        p.color = const Color(0xFFD9707A);
        canvas.drawOval(
          Rect.fromCenter(center: Offset(mouthC.dx, mouthC.dy + mh * 0.22), width: mw * 0.62, height: mh * 0.5),
          p,
        );
      }
    } else {
      p.color = _ink;
      p.style = PaintingStyle.stroke;
      p.strokeWidth = r * 0.06;
      p.strokeCap = StrokeCap.round;
      canvas.drawArc(Rect.fromCenter(center: mouthC, width: r * 0.42, height: r * 0.2), 0.15, math.pi - 0.3, false, p);
      p.style = PaintingStyle.fill;
    }

    // eyes + brows
    final eyeY = hc.dy - r * 0.12;
    for (final sx in [-1.0, 1.0]) {
      final e = Offset(hc.dx + sx * r * 0.42, eyeY);
      if (singing || (t > 0.5 && t < 0.52) || (t > 0.83 && t < 0.85)) {
        // calm closed eyes "∩" (or a blink)
        p.color = _ink;
        p.style = PaintingStyle.stroke;
        p.strokeWidth = r * 0.07;
        p.strokeCap = StrokeCap.round;
        canvas.drawArc(Rect.fromCenter(center: e, width: r * 0.36, height: r * 0.22), math.pi, math.pi, false, p);
        p.style = PaintingStyle.fill;
      } else {
        p.color = _ink;
        canvas.drawOval(Rect.fromCenter(center: e, width: r * 0.2, height: r * 0.26), p);
        p.color = Colors.white;
        canvas.drawCircle(e + Offset(r * 0.035, -r * 0.05), r * 0.045, p);
      }
      p.color = _beard;
      p.style = PaintingStyle.stroke;
      p.strokeWidth = r * 0.1;
      p.strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(e.dx - r * 0.2, eyeY - r * 0.27 + (sx > 0 ? -r * 0.02 : r * 0.0)),
        Offset(e.dx + r * 0.2, eyeY - r * 0.3),
        p,
      );
      p.style = PaintingStyle.fill;
    }

    // tarboosh (red) + white turban wrap
    final capBase = hc.dy - r * 0.78;
    final capTop = hc.dy - r * 1.95;
    p.color = _tarboosh;
    canvas.drawPath(
      Path()
        ..moveTo(hc.dx - r * 0.98, capBase)
        ..lineTo(hc.dx - r * 0.8, capTop)
        ..quadraticBezierTo(hc.dx, capTop - r * 0.2, hc.dx + r * 0.8, capTop)
        ..lineTo(hc.dx + r * 0.98, capBase)
        ..close(),
      p,
    );
    final wrap = RRect.fromRectAndRadius(
      Rect.fromLTRB(hc.dx - r * 1.08, capBase - r * 0.55, hc.dx + r * 1.08, capBase + r * 0.16),
      Radius.circular(r * 0.32),
    );
    p.color = _cream;
    canvas.drawRRect(wrap, p);
    p.color = const Color(0xFFE3D6B5);
    p.style = PaintingStyle.stroke;
    p.strokeWidth = r * 0.06;
    p.strokeCap = StrokeCap.round;
    for (var i = -2; i <= 2; i++) {
      final x = hc.dx + i * r * 0.36;
      canvas.drawLine(Offset(x - r * 0.1, capBase - r * 0.5), Offset(x + r * 0.16, capBase + r * 0.1), p);
    }
    p.style = PaintingStyle.fill;

    canvas.restore(); // head group

    // --- raised hand to the ear (viewer's left)
    final sh = Offset(w * 0.2, h * 0.71);
    final el = Offset(w * 0.075, h * 0.6);
    final wobble = singing ? math.sin(t * tau * 3) * r * 0.04 : 0.0;
    final hand = Offset(hc.dx - r * 1.5, hc.dy + r * 0.12 + wobble);
    p.color = _cloak;
    p.style = PaintingStyle.stroke;
    p.strokeWidth = w * 0.115;
    p.strokeCap = StrokeCap.round;
    p.strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      Path()
        ..moveTo(sh.dx, sh.dy)
        ..lineTo(el.dx, el.dy)
        ..lineTo(hand.dx - r * 0.15, hand.dy + r * 0.45),
      p,
    );
    p.style = PaintingStyle.fill;
    // palm + fingers
    p.color = _skin;
    canvas.drawCircle(hand, r * 0.3, p);
    for (var i = -1; i <= 1; i++) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(hand.dx + i * r * 0.17, hand.dy - r * 0.32), width: r * 0.15, height: r * 0.34),
        p,
      );
    }

    // --- balcony railing in front of the lower body
    final railTop = h * 0.865;
    p.color = const Color(0xFF3C4766);
    canvas.drawRect(Rect.fromLTRB(0, railTop, w, h), p);
    p.color = _gold;
    canvas.drawRect(Rect.fromLTRB(0, railTop, w, railTop + h * 0.016), p);
    p.color = const Color(0xFF2A3350);
    p.style = PaintingStyle.stroke;
    p.strokeWidth = w * 0.012;
    final n = 9;
    for (var i = 1; i < n; i++) {
      final x = w * i / n;
      canvas.drawLine(Offset(x, railTop + h * 0.03), Offset(x, h), p);
    }
    p.style = PaintingStyle.fill;

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SheikhPainter old) => old.singing != singing;
}
