import 'dart:math' as math;
import 'package:flutter/material.dart';

enum IbMascotPose { idle, wave, cheer }

/// "Noor": the friendly cartoon guide of the Ibtada Lillah world, drawn entirely in code
/// (no image assets), so it stays crisp on every screen and in dark mode.
class IbMascot extends StatefulWidget {
  final double size;
  final bool talking;
  final IbMascotPose pose;
  const IbMascot({super.key, this.size = 110, this.talking = false, this.pose = IbMascotPose.idle});

  @override
  State<IbMascot> createState() => _IbMascotState();
}

class _IbMascotState extends State<IbMascot> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size * 1.15,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) => CustomPaint(
          painter: _MascotPainter(t: _c.value, talking: widget.talking, pose: widget.pose),
        ),
      ),
    );
  }
}

class _MascotPainter extends CustomPainter {
  final double t;
  final bool talking;
  final IbMascotPose pose;
  _MascotPainter({required this.t, required this.talking, required this.pose});

  static const _skin = Color(0xFFFFD9B3);
  static const _robe = Color(0xFF606C38);
  static const _robeDark = Color(0xFF283618);
  static const _gold = Color(0xFFDDA15E);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final bob = math.sin(t * 2 * math.pi) * 0.012 * h;
    final p = Paint()..isAntiAlias = true;

    // ground shadow
    p.color = Colors.black.withValues(alpha: 0.12);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.5, h * 0.97), width: w * 0.5, height: h * 0.05), p);

    // body (robe)
    final body = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.74 + bob), width: w * 0.5, height: h * 0.42),
      Radius.circular(w * 0.22),
    );
    p.color = _robe;
    canvas.drawRRect(body, p);
    p.color = _gold; // belt
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.5, h * 0.72 + bob), width: w * 0.5, height: h * 0.04), const Radius.circular(4)),
      p,
    );
    // feet
    p.color = _robeDark;
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.4, h * 0.945), width: w * 0.2, height: h * 0.07), p);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.6, h * 0.945), width: w * 0.2, height: h * 0.07), p);

    // arms
    final shL = Offset(w * 0.27, h * 0.64 + bob);
    final shR = Offset(w * 0.73, h * 0.64 + bob);
    final len = h * 0.2;
    double angL, angR;
    switch (pose) {
      case IbMascotPose.wave:
        angL = math.pi * 0.62;
        angR = -math.pi * 0.35 + math.sin(t * 2 * math.pi * 3) * 0.35;
        break;
      case IbMascotPose.cheer:
        final s = math.sin(t * 2 * math.pi * 2) * 0.2;
        angL = -math.pi * 0.72 - s;
        angR = -math.pi * 0.28 + s;
        break;
      case IbMascotPose.idle:
        angL = math.pi * 0.62;
        angR = math.pi * 0.38;
    }
    _arm(canvas, shL, angL, len, w);
    _arm(canvas, shR, angR, len, w);

    // head
    final hc = Offset(w * 0.5, h * 0.36 + bob);
    final r = w * 0.27;
    p.color = _skin;
    canvas.drawCircle(hc, r, p);

    // kufi cap (top part of the head)
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, w, hc.dy - r * 0.38));
    p.color = Colors.white;
    canvas.drawCircle(hc, r * 1.03, p);
    canvas.restore();
    p.color = _gold;
    canvas.drawRect(Rect.fromLTRB(hc.dx - r * 0.93, hc.dy - r * 0.42, hc.dx + r * 0.93, hc.dy - r * 0.34), p);
    // little crescent on the cap
    final cres = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: Offset(hc.dx, hc.dy - r * 0.7), radius: r * 0.16)),
      Path()..addOval(Rect.fromCircle(center: Offset(hc.dx + r * 0.07, hc.dy - r * 0.72), radius: r * 0.14)),
    );
    p.color = _robe;
    canvas.drawPath(cres, p);

    // cheeks
    p.color = const Color(0xFFFF9AA2).withValues(alpha: 0.45);
    canvas.drawCircle(Offset(hc.dx - r * 0.55, hc.dy + r * 0.25), r * 0.17, p);
    canvas.drawCircle(Offset(hc.dx + r * 0.55, hc.dy + r * 0.25), r * 0.17, p);

    // eyes (blink once every ~1.5s)
    final blink = (t * 2) % 1 > 0.94;
    p.color = const Color(0xFF2B2118);
    for (final sx in [-1.0, 1.0]) {
      final e = Offset(hc.dx + sx * r * 0.38, hc.dy + r * 0.02);
      if (blink) {
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: e, width: r * 0.26, height: r * 0.05), const Radius.circular(3)), p);
      } else {
        canvas.drawOval(Rect.fromCenter(center: e, width: r * 0.2, height: r * 0.28), p);
        p.color = Colors.white;
        canvas.drawCircle(e + Offset(r * 0.035, -r * 0.05), r * 0.045, p);
        p.color = const Color(0xFF2B2118);
      }
    }

    // mouth
    final mc = Offset(hc.dx, hc.dy + r * 0.45);
    final open = talking ? (0.5 + 0.5 * math.sin(t * 2 * math.pi * 12)) : (pose == IbMascotPose.cheer ? 0.8 : 0.0);
    if (open < 0.12) {
      final sp = Paint()
        ..color = const Color(0xFF7A3E2B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.06
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(Rect.fromCenter(center: mc.translate(0, -r * 0.08), width: r * 0.5, height: r * 0.3), 0.2, math.pi - 0.4, false, sp);
    } else {
      p.color = const Color(0xFF7A3E2B);
      canvas.drawOval(Rect.fromCenter(center: mc, width: r * 0.4, height: r * (0.1 + 0.3 * open)), p);
      p.color = const Color(0xFFFF8E8E);
      canvas.drawOval(Rect.fromCenter(center: mc.translate(0, r * 0.06 * open), width: r * 0.22, height: r * 0.1 * open), p);
    }
  }

  void _arm(Canvas canvas, Offset shoulder, double ang, double len, double w) {
    final hand = shoulder + Offset(math.cos(ang), math.sin(ang)) * len;
    final lp = Paint()
      ..color = _robe
      ..strokeWidth = w * 0.11
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(shoulder, hand, lp);
    canvas.drawCircle(hand, w * 0.065, Paint()..color = _skin);
  }

  @override
  bool shouldRepaint(covariant _MascotPainter old) => old.t != t || old.talking != talking || old.pose != pose;
}

/// A speech bubble whose tail points toward the mascot.
class IbBubble extends StatelessWidget {
  final Widget child;
  final Color? color;
  const IbBubble({super.key, required this.child, this.color});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color ?? cs.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.primary.withValues(alpha: 0.25)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: child,
    );
  }
}
