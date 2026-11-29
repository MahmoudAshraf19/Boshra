import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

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
    this.hug = 0,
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

  /// 0..1 – both wings fold forward and hug the scroll she is holding.
  final double hug;
}

/// [front] paints only the hugging wings, to be drawn on top of the scroll layer.
enum PostBirdLayer { all, front }

/// Bushra drawn with the same palette and proportions as the rest of the app, with the extra poses
/// the post needs. Pure painting – animate by passing a new [pose] every frame.
class PostBirdPainter extends CustomPainter {
  const PostBirdPainter(this.pose, {this.layer = PostBirdLayer.all});
  final PostBirdPose pose;
  final PostBirdLayer layer;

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

    if (layer == PostBirdLayer.front) {
      if (p.hug > 0.01 && p.quillTo == null) _hugWings(canvas, w);
      canvas.restore();
      return;
    }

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

    if (p.holdScroll) _scroll(canvas, w, carried: !p.perched);

    // wings (hinged at the shoulders). With a quill, the wing on the pen's side reaches out and holds it.
    final flapAngle = -0.85 + 1.9 * p.flap.clamp(0.0, 1.0);
    final hug = p.hug.clamp(0.0, 1.0).toDouble();
    final hugAngle = _hugAngle;
    final wingAngle = lerpDouble(flapAngle, hugAngle, hug)!;
    final len = lerpDouble(p.perched ? 0.27 : 0.34, 0.26, hug)!;
    final wid = lerpDouble(p.perched ? 0.15 : 0.19, 0.15, hug)!;
    // quillTo is given in the (unrotated) box; convert it into the body's tilted frame so the nib lands exactly there
    final qt = p.quillTo == null ? null : _toBodyFrame(p.quillTo!, w);
    final quillRight = qt == null || qt.dx >= w * 0.5;
    double quillAngle = 0;
    Offset? quillStart;
    if (qt != null) {
      final shoulder = Offset(w * (quillRight ? 0.69 : 0.31), w * 0.60);
      quillAngle = math.atan2(qt.dy - shoulder.dy, qt.dx - shoulder.dx);
      quillStart = shoulder + Offset(math.cos(quillAngle), math.sin(quillAngle)) * (w * 0.33);
    }
    if (qt != null && !quillRight) {
      _wingShape(canvas, w, Offset(w * 0.31, w * 0.60), quillAngle + math.pi, mirror: false, len: 0.36, wid: 0.15);
    } else {
      _wingShape(canvas, w, Offset(w * 0.31, w * 0.60), wingAngle, mirror: false, len: len, wid: wid);
    }
    if (qt != null && quillRight) {
      _wingShape(canvas, w, Offset(w * 0.69, w * 0.60), -quillAngle, mirror: true, len: 0.36, wid: 0.15);
    } else if (!p.pointAngle.isNaN) {
      _wingShape(canvas, w, Offset(w * 0.69, w * 0.60), -p.pointAngle, mirror: true, len: 0.36, wid: 0.15);
    } else {
      _wingShape(canvas, w, Offset(w * 0.69, w * 0.60), wingAngle, mirror: true, len: len, wid: wid);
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

  double get _hugAngle => -1.32 + 0.35 * (pose.flap.clamp(0.0, 1.0) - 0.25);

  /// The two wings folded over the ends of the scroll (drawn above the scroll layer).
  void _hugWings(Canvas c, double w) {
    final a = lerpDouble(
      -0.85 + 1.9 * pose.flap.clamp(0.0, 1.0),
      _hugAngle,
      pose.hug.clamp(0.0, 1.0).toDouble(),
    )!;
    _wingShape(c, w, Offset(w * 0.31, w * 0.60), a, mirror: false, len: 0.26, wid: 0.15);
    if (pose.pointAngle.isNaN) {
      _wingShape(c, w, Offset(w * 0.69, w * 0.60), a, mirror: true, len: 0.26, wid: 0.15);
    }
  }

  /// A rolled letter tied with a ribbon. Held against the belly when perched,
  /// gripped in her claws when she flies.
  void _scroll(Canvas c, double w, {required bool carried}) {
    c.save();
    if (carried) {
      c.translate(w * 0.5, w * 0.93);
      c.rotate(-0.10);
      c.scale(0.82);
    } else {
      c.translate(w * 0.52, w * 0.80);
      c.rotate(-0.12);
    }
    final sw = w * 0.58, sh = w * 0.16;
    final rect = Rect.fromCenter(center: Offset.zero, width: sw, height: sh);
    const edge = Color(0xFF8D6E63);

    if (carried) {
      // claws gripping the scroll
      final leg = Paint()
        ..color = _beak
        ..strokeWidth = w * 0.03
        ..strokeCap = StrokeCap.round;
      for (final dx in [-w * 0.10, w * 0.10]) {
        c.drawLine(Offset(dx, -sh / 2 - w * 0.06), Offset(dx, -sh / 2 + w * 0.005), leg);
        c.drawLine(Offset(dx - w * 0.025, -sh / 2 + w * 0.012), Offset(dx + w * 0.025, -sh / 2 + w * 0.012), leg);
      }
    }

    // soft contact shadow
    c.drawOval(
      Rect.fromCenter(center: Offset(0, sh * 0.62), width: sw * 0.92, height: sh * 0.34),
      Paint()..color = Colors.black.withValues(alpha: 0.16),
    );

    final rr = RRect.fromRectAndRadius(rect, Radius.circular(sh / 2));
    c.drawRRect(
      rr,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFD9BC7C), Color(0xFFFFF8E1), Color(0xFFF1DDA8), Color(0xFFCDAA66)],
          stops: [0, 0.32, 0.64, 1],
        ).createShader(rect),
    );
    // a hint of the paper winding round the cylinder
    final wind = Paint()
      ..color = edge.withValues(alpha: 0.22)
      ..strokeWidth = w * 0.006
      ..strokeCap = StrokeCap.round;
    for (final k in [-0.22, 0.22]) {
      c.drawLine(Offset(sw * k - sw * 0.05, -sh * 0.40), Offset(sw * k + sw * 0.05, sh * 0.40), wind);
    }
    c.drawRRect(
      rr,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.009
        ..color = edge,
    );

    // end caps with the spiral of the roll
    for (final dx in [-sw / 2 + w * 0.018, sw / 2 - w * 0.018]) {
      final cap = Rect.fromCenter(center: Offset(dx, 0), width: w * 0.062, height: sh * 0.88);
      c.drawOval(cap, Paint()..color = const Color(0xFFE9D39A));
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.006
        ..color = edge;
      c.drawOval(cap, ring);
      c.drawOval(Rect.fromCenter(center: cap.center, width: cap.width * 0.5, height: cap.height * 0.5), ring);
      c.drawCircle(cap.center, w * 0.004, Paint()..color = edge);
    }

    // ribbon + bow
    final band = Rect.fromCenter(center: Offset.zero, width: w * 0.05, height: sh * 1.08);
    c.drawRect(band, Paint()..color = const Color(0xFFC62828));
    c.drawRect(
      band,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.004
        ..color = const Color(0xFF7F1D1D),
    );
    final loop = Paint()..color = const Color(0xFFD32F2F);
    final loopEdge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.005
      ..color = const Color(0xFF7F1D1D);
    for (final side in [-1.0, 1.0]) {
      c.save();
      c.translate(side * w * 0.032, -sh * 0.02);
      c.rotate(side * 0.35);
      final r = Rect.fromCenter(center: Offset.zero, width: w * 0.06, height: w * 0.034);
      c.drawOval(r, loop);
      c.drawOval(r, loopEdge);
      c.restore();
    }
    c.drawCircle(Offset(0, -sh * 0.02), w * 0.013, Paint()..color = const Color(0xFFB71C1C));
    final tail = Paint()
      ..color = const Color(0xFFC62828)
      ..strokeWidth = w * 0.011
      ..strokeCap = StrokeCap.round;
    c.drawLine(Offset(-w * 0.004, 0), Offset(-w * 0.022, sh * 0.60), tail);
    c.drawLine(Offset(w * 0.004, 0), Offset(w * 0.020, sh * 0.62), tail);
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
  void didChangeDependencies() {
    super.didChangeDependencies();
    // "reduce motion": the bird keeps a still pose instead of flapping / bobbing forever
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // its own layer: the bird repaints 60×/s without dragging the form or the skyline with it
    return RepaintBoundary(
      child: Center(
        child: SizedBox(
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
                hug: widget.holdScroll && !widget.flying ? 1.0 : 0.0,
                eyes: widget.eyes ?? (blink ? PostEyes.closed : PostEyes.open),
              );
              return Transform.translate(
                offset: Offset(0, bob),
                child: CustomPaint(painter: PostBirdPainter(pose)),
              );
            },
          ),
        ),
      ),
    );
  }
}
