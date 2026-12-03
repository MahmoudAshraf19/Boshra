import 'dart:math' as math;

import 'package:flutter/material.dart';

/// How the eyes are drawn.
enum PostEyes { open, wink, happy, closed, lookDown }

/// Everything that can change in Bushra's body while she works on a letter.
class PostBirdPose {
  const PostBirdPose({
    this.flap = 0.2,
    this.tilt = 0,
    this.eyes = PostEyes.open,
    this.perched = true,
    this.pointAngle = double.nan,
    this.quillTo,
    this.holdScroll = false,
    this.sparkle = false,
  });

  /// 0 = wings down … 1 = wings up.
  final double flap;

  /// Whole-body rotation (radians), around her feet.
  final double tilt;
  final PostEyes eyes;

  /// Feet + ground shadow (false when she hovers / flies).
  final bool perched;

  /// Direction (radians, screen space) her right wing points to. NaN = not pointing.
  final double pointAngle;

  /// Position of the quill tip relative to the top-left of the bird's box, in pixels. null = no quill.
  final Offset? quillTo;

  /// A rolled letter held against her belly.
  final bool holdScroll;

  /// Little star next to the winking eye.
  final bool sparkle;
}

/// Bushra drawn with the same palette and proportions as the rest of the app, with the extra poses
/// the post needs. Pure painting – animate by passing a new [pose] every frame.
class PostBirdPainter extends CustomPainter {
  const PostBirdPainter(this.pose);
  final PostBirdPose pose;

  static const _body = Color(0xFFFFD54F);
  static const _belly = Color(0xFFFFF3C4);
  static const _wing = Color(0xFFFFB300);
  static const _wingDark = Color(0xFFF59E0B);
  static const _beak = Color(0xFFFF7043);
  static const _ink = Color(0xFF3E2723);

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final p = pose;
    canvas.save();
    canvas.translate(w / 2, w * 0.92);
    canvas.rotate(p.tilt);
    canvas.translate(-w / 2, -w * 0.92);

    if (p.perched) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(w * 0.5, w * 0.93),
          width: w * 0.55,
          height: w * 0.07,
        ),
        Paint()..color = Colors.black.withValues(alpha: 0.14),
      );
      final foot = Paint()
        ..color = _beak
        ..strokeWidth = w * 0.035
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(w * 0.40, w * 0.86),
        Offset(w * 0.40, w * 0.93),
        foot,
      );
      canvas.drawLine(
        Offset(w * 0.60, w * 0.86),
        Offset(w * 0.60, w * 0.93),
        foot,
      );
    }

    // tail
    final tail = Path()
      ..moveTo(w * 0.20, w * 0.66)
      ..quadraticBezierTo(w * 0.02, w * 0.62, w * 0.04, w * 0.50)
      ..quadraticBezierTo(w * 0.17, w * 0.54, w * 0.28, w * 0.58)
      ..close();
    canvas.drawPath(tail, Paint()..color = _wing);

    // body + belly
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, w * 0.60),
        width: w * 0.64,
        height: w * 0.58,
      ),
      Paint()..color = _body,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.52, w * 0.69),
        width: w * 0.40,
        height: w * 0.30,
      ),
      Paint()..color = _belly,
    );

    if (p.holdScroll) _scroll(canvas, w, flying: !p.perched);

    // wings (hinged at the shoulders). With a quill, the wing on the pen's side reaches out and holds it.
    final flapAngle = -0.85 + 1.9 * p.flap.clamp(0.0, 1.0);
    final len = p.perched ? 0.27 : 0.34, wid = p.perched ? 0.15 : 0.19;
    // quillTo is given in the (unrotated) box; convert it into the body's tilted frame so the nib lands exactly there
    final qt = p.quillTo == null ? null : _toBodyFrame(p.quillTo!, w);
    final quillRight = qt == null || qt.dx >= w * 0.5;
    double quillAngle = 0;
    Offset? quillStart;
    if (qt != null) {
      final shoulder = Offset(w * (quillRight ? 0.69 : 0.31), w * 0.60);
      quillAngle = math.atan2(qt.dy - shoulder.dy, qt.dx - shoulder.dx);
      quillStart =
          shoulder +
          Offset(math.cos(quillAngle), math.sin(quillAngle)) * (w * 0.33);
    }
    final hug = p.holdScroll && p.perched && qt == null && p.pointAngle.isNaN;
    if (hug) {
      _wingShape(
        canvas,
        w,
        Offset(w * 0.30, w * 0.60),
        -1.20,
        mirror: false,
        len: 0.25,
        wid: 0.14,
      );
    } else if (qt != null && !quillRight) {
      _wingShape(
        canvas,
        w,
        Offset(w * 0.31, w * 0.60),
        quillAngle + math.pi,
        mirror: false,
        len: 0.36,
        wid: 0.15,
      );
    } else {
      _wingShape(
        canvas,
        w,
        Offset(w * 0.31, w * 0.60),
        flapAngle,
        mirror: false,
        len: len,
        wid: wid,
      );
    }
    if (hug) {
      _wingShape(
        canvas,
        w,
        Offset(w * 0.70, w * 0.60),
        -1.02,
        mirror: true,
        len: 0.26,
        wid: 0.14,
      );
    } else if (qt != null && quillRight) {
      _wingShape(
        canvas,
        w,
        Offset(w * 0.69, w * 0.60),
        -quillAngle,
        mirror: true,
        len: 0.36,
        wid: 0.15,
      );
    } else if (!p.pointAngle.isNaN) {
      _wingShape(
        canvas,
        w,
        Offset(w * 0.69, w * 0.60),
        -p.pointAngle,
        mirror: true,
        len: 0.36,
        wid: 0.15,
      );
    } else {
      _wingShape(
        canvas,
        w,
        Offset(w * 0.69, w * 0.60),
        flapAngle,
        mirror: true,
        len: len,
        wid: wid,
      );
    }

    // head tuft + cheeks
    final tuft = Paint()
      ..color = _wing
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.47, w * 0.30),
      Offset(w * 0.44, w * 0.22),
      tuft,
    );
    canvas.drawLine(
      Offset(w * 0.52, w * 0.30),
      Offset(w * 0.54, w * 0.21),
      tuft,
    );
    canvas.drawLine(
      Offset(w * 0.57, w * 0.32),
      Offset(w * 0.62, w * 0.25),
      tuft,
    );
    final cheek = Paint()
      ..color = const Color(0xFFFF8A65).withValues(alpha: 0.55);
    canvas.drawCircle(Offset(w * 0.30, w * 0.60), w * 0.045, cheek);
    canvas.drawCircle(Offset(w * 0.70, w * 0.60), w * 0.045, cheek);

    _eyes(canvas, w);

    // beak
    final beak = Path()
      ..moveTo(w * 0.455, w * 0.575)
      ..lineTo(w * 0.545, w * 0.575)
      ..lineTo(w * 0.50, w * 0.640)
      ..close();
    canvas.drawPath(beak, Paint()..color = _beak);

    if (qt != null && quillStart != null) _quill(canvas, w, quillStart, qt);
    canvas.restore();
  }

  Offset _toBodyFrame(Offset q, double w) {
    final pivot = Offset(w / 2, w * 0.92);
    final d = q - pivot;
    final c = math.cos(-pose.tilt), sn = math.sin(-pose.tilt);
    return pivot + Offset(d.dx * c - d.dy * sn, d.dx * sn + d.dy * c);
  }

  void _wingShape(
    Canvas c,
    double w,
    Offset pivot,
    double angle, {
    required bool mirror,
    required double len,
    required double wid,
  }) {
    c.save();
    c.translate(pivot.dx, pivot.dy);
    if (mirror) c.scale(-1, 1);
    c.rotate(angle);
    final r = Rect.fromLTWH(-w * len, -w * wid / 2, w * len, w * wid);
    c.drawOval(r, Paint()..color = _wing);
    // feather lines
    final line = Paint()
      ..color = _wingDark
      ..strokeWidth = w * 0.012
      ..strokeCap = StrokeCap.round;
    for (var i = 1; i <= 3; i++) {
      final x = -w * len * (0.25 + 0.2 * i);
      c.drawLine(
        Offset(x, -w * wid * 0.22),
        Offset(x + w * 0.03, w * wid * 0.22),
        line,
      );
    }
    c.restore();
  }

  void _eyes(Canvas c, double w) {
    final eyeL = Offset(w * 0.40, w * 0.49);
    final eyeR = Offset(w * 0.60, w * 0.49);
    final dark = Paint()..color = _ink;
    final line = Paint()
      ..color = _ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.028
      ..strokeCap = StrokeCap.round;

    void open(Offset e, {double dy = 0}) {
      c.drawCircle(e.translate(0, dy), w * 0.036, dark);
      c.drawCircle(
        e.translate(-w * 0.011, dy - w * 0.012),
        w * 0.012,
        Paint()..color = Colors.white,
      );
    }

    void closedArc(Offset e, {required bool up}) {
      c.drawArc(
        Rect.fromCenter(center: e, width: w * 0.09, height: w * 0.07),
        up ? math.pi : 0,
        math.pi,
        false,
        line,
      );
    }

    switch (pose.eyes) {
      case PostEyes.open:
        open(eyeL);
        open(eyeR);
      case PostEyes.lookDown:
        open(eyeL, dy: w * 0.014);
        open(eyeR, dy: w * 0.014);
      case PostEyes.closed:
        closedArc(eyeL, up: false);
        closedArc(eyeR, up: false);
      case PostEyes.happy:
        closedArc(eyeL, up: true);
        closedArc(eyeR, up: true);
      case PostEyes.wink:
        open(eyeL);
        closedArc(eyeR, up: false);
        if (pose.sparkle) _star(c, Offset(w * 0.74, w * 0.40), w * 0.05);
    }
  }

  void _star(Canvas c, Offset o, double r) {
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final rr = i.isEven ? r : r * 0.32;
      final a = -math.pi / 2 + i * math.pi / 4;
      final pt = Offset(o.dx + rr * math.cos(a), o.dy + rr * math.sin(a));
      i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    path.close();
    c.drawPath(path, Paint()..color = const Color(0xFFFFF176));
    c.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.12
        ..color = const Color(0xFFFFB300),
    );
  }

  /// A feather held in the wing; it starts at [a] (the wing tip) and the nib touches [to].
  void _quill(Canvas c, double w, Offset a, Offset to) {
    final d = to - a;
    final len = d.distance;
    if (len < 1) return;
    final u = d / len;
    final n = Offset(-u.dy, u.dx);
    Offset at(double k, double side) => a + u * (len * k) + n * (side);
    final vane = Path()
      ..moveTo(at(0.05, 0).dx, at(0.05, 0).dy)
      ..quadraticBezierTo(
        at(0.30, w * 0.075).dx,
        at(0.30, w * 0.075).dy,
        at(0.66, 0).dx,
        at(0.66, 0).dy,
      )
      ..quadraticBezierTo(
        at(0.30, -w * 0.075).dx,
        at(0.30, -w * 0.075).dy,
        at(0.05, 0).dx,
        at(0.05, 0).dy,
      )
      ..close();
    c.drawPath(vane, Paint()..color = const Color(0xFFFFFDF5));
    c.drawPath(
      vane,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.008
        ..color = const Color(0xFF8D6E63),
    );
    c.drawLine(
      a,
      to,
      Paint()
        ..color = const Color(0xFF6D4C41)
        ..strokeWidth = w * 0.014
        ..strokeCap = StrokeCap.round,
    );
    c.drawCircle(to, w * 0.014, Paint()..color = _ink);
  }

  /// A parchment scroll with a red ribbon bow and a golden wax seal (held against the belly).
  void _scroll(Canvas c, double w, {required bool flying}) {
    c.save();
    c.translate(w * 0.52, w * (flying ? 0.84 : 0.80));
    c.rotate(-0.10);
    final sw = w * 0.66, sh = w * 0.19;
    final rect = Rect.fromCenter(center: Offset.zero, width: sw, height: sh);
    final rr = RRect.fromRectAndRadius(rect, Radius.circular(sh / 2));
    // soft shadow on the belly
    c.drawRRect(
      rr.shift(Offset(0, w * 0.022)),
      Paint()
        ..color = const Color(0xFF3E2723).withValues(alpha: 0.22)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.015),
    );
    // body (cylinder shading)
    c.drawRRect(
      rr,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFAEB),
            Color(0xFFF4E2B0),
            Color(0xFFE3C88C),
            Color(0xFFC9A465),
          ],
          stops: [0, 0.35, 0.75, 1],
        ).createShader(rect),
    );
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.009
      ..color = const Color(0xFF8D6E63);
    c.drawRRect(rr, edge);
    // faint lines of writing
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.006
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFF8D6E63).withValues(alpha: 0.25);
    for (final k in [-0.18, 0.02, 0.20]) {
      c.drawLine(Offset(-sw * 0.30, sh * k), Offset(sw * 0.30, sh * k), line);
    }
    // end caps with a spiral
    final capEdge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.008
      ..color = const Color(0xFF8D6E63);
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.006
      ..color = const Color(0xFF8D6E63).withValues(alpha: 0.7);
    for (final sgn in [-1.0, 1.0]) {
      final cx = sgn * (sw / 2 - sh * 0.30);
      final cap = Rect.fromCenter(
        center: Offset(cx, 0),
        width: sh * 0.52,
        height: sh * 0.94,
      );
      c.drawOval(
        cap,
        Paint()
          ..shader =
              const RadialGradient(
                colors: [Color(0xFFF8EBC7), Color(0xFFD8BC80)],
              ).createShader(
                Rect.fromCircle(center: Offset(cx, 0), radius: sh * 0.5),
              ),
      );
      c.drawOval(cap, capEdge);
      c.drawOval(
        Rect.fromCenter(
          center: Offset(cx, 0),
          width: sh * 0.30,
          height: sh * 0.56,
        ),
        ring,
      );
      c.drawOval(
        Rect.fromCenter(
          center: Offset(cx, 0),
          width: sh * 0.10,
          height: sh * 0.20,
        ),
        ring,
      );
    }
    // ribbon band
    final band = Rect.fromLTWH(-w * 0.034, -sh * 0.55, w * 0.068, sh * 1.10);
    c.drawRect(
      band,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFE05A5A), Color(0xFFC62828), Color(0xFF9E1B1B)],
        ).createShader(band),
    );
    // bow
    final red = Paint()..color = const Color(0xFFD32F2F);
    final redDark = Paint()..color = const Color(0xFFC62828);
    final outline = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.006
      ..color = const Color(0xFF8E1B1B);
    for (final sgn in [-1.0, 1.0]) {
      final loop = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(
          sgn * w * 0.10,
          -w * 0.085,
          sgn * w * 0.115,
          -w * 0.015,
        )
        ..quadraticBezierTo(sgn * w * 0.10, w * 0.05, 0, 0)
        ..close();
      c.drawPath(loop, red);
      c.drawPath(loop, outline);
      final tail = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(
          sgn * w * 0.035,
          w * 0.07,
          sgn * w * 0.07,
          w * 0.105,
        )
        ..lineTo(sgn * w * 0.045, w * 0.115)
        ..quadraticBezierTo(sgn * w * 0.02, w * 0.07, 0, 0)
        ..close();
      c.drawPath(tail, redDark);
      c.drawPath(tail, outline);
    }
    // golden wax seal
    final sealRect = Rect.fromCircle(center: Offset.zero, radius: w * 0.034);
    c.drawCircle(
      Offset.zero,
      w * 0.034,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.2, -0.25),
          colors: [Color(0xFFFFE082), Color(0xFFE0A526), Color(0xFFB77A12)],
        ).createShader(sealRect),
    );
    c.drawCircle(
      Offset.zero,
      w * 0.034,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.006
        ..color = const Color(0xFF8D5A0B),
    );
    c.drawCircle(
      Offset.zero,
      w * 0.019,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.005
        ..color = const Color(0xFF8D5A0B).withValues(alpha: 0.55),
    );
    c.restore();
  }

  @override
  bool shouldRepaint(covariant PostBirdPainter old) => true;
}

/// A self-animating Bushra for small places (icon, garden): idle bob + blink, or flapping flight.
class PostBirdLive extends StatefulWidget {
  const PostBirdLive({
    super.key,
    required this.size,
    this.flying = false,
    this.holdScroll = false,
    this.eyes,
    this.bob = true,
  });

  final double size;
  final bool flying;
  final bool holdScroll;
  final PostEyes? eyes;
  final bool bob;

  @override
  State<PostBirdLive> createState() => _PostBirdLiveState();
}

class _PostBirdLiveState extends State<PostBirdLive>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) {
          final t = _c.value * 4.0; // seconds
          final flap = widget.flying
              ? 0.5 + 0.5 * math.sin(t * 2 * math.pi * 2.6)
              : 0.25 + 0.05 * math.sin(t * 2);
          final blink = (t % 3.2) > 3.05;
          final bob = widget.bob
              ? math.sin(t * (widget.flying ? 3.0 : 1.6)) *
                    widget.size *
                    (widget.flying ? 0.03 : 0.012)
              : 0.0;
          final pose = PostBirdPose(
            flap: flap,
            perched: !widget.flying,
            tilt: widget.flying ? -0.08 : 0,
            holdScroll: widget.holdScroll,
            eyes: widget.eyes ?? (blink ? PostEyes.closed : PostEyes.open),
          );
          return Transform.translate(
            offset: Offset(0, bob),
            child: CustomPaint(painter: PostBirdPainter(pose)),
          );
        },
      ),
    );
  }
}
