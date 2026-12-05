import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/season/season_service.dart';
import '../../../core/theme/season_theme.dart';

/// Living night sky of Rajab: soft indigo/teal tint, twinkling stars, a glowing moon, a slow aurora
/// ribbon and a shooting star every few seconds (the "Night Journey").
/// Pure decoration: ignores touches, repaints in its own layer, respects "reduce motion".
class RajabSky extends StatefulWidget {
  final int stars;
  final bool crescent;
  final bool shootingStar;
  final bool tint;
  final double crescentScale;

  /// 0..1 of the lunar cycle (0 = new, 0.5 = full). Null → the season's own moon.
  final double? moonFraction;
  const RajabSky({
    super.key,
    this.stars = 46,
    this.crescent = true,
    this.shootingStar = true,
    this.tint = true,
    this.crescentScale = 1,
    this.moonFraction,
  });

  @override
  State<RajabSky> createState() => _RajabSkyState();
}

class _RajabSkyState extends State<RajabSky> with SingleTickerProviderStateMixin {
  static const _loopSeconds = 36;
  late final AnimationController _c;
  late List<_Star> _stars;

  List<_Star> _make(int n) {
    final r = math.Random(1448);
    return List.generate(n, (_) => _Star(r.nextDouble(), r.nextDouble() * 0.9, 0.5 + r.nextDouble() * 1.3, r.nextDouble(), 1 + r.nextInt(3)));
  }

  @override
  void initState() {
    super.initState();
    _stars = _make(widget.stars);
    _c = AnimationController(vsync: this, duration: const Duration(seconds: _loopSeconds));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant RajabSky old) {
    super.didUpdateWidget(old);
    if (old.stars != widget.stars) _stars = _make(widget.stars);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.seasonPalette ?? SeasonPalette.rajab;
    final frac = widget.moonFraction ?? context.watch<SeasonProvider>().moonFraction;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: RepaintBoundary(
          // the painter listens to the controller itself: no widget rebuild per frame
          child: CustomPaint(size: Size.infinite, painter: _SkyPainter(_c, _stars, p, widget, frac)),
        ),
      ),
    );
  }
}

/// A single phase-accurate moon (with its glow) as a normal widget, so it can live inside scrolling
/// content and move 1:1 with it instead of floating behind the text.
class RajabMoon extends StatelessWidget {
  final double radius;
  final double? moonFraction;
  const RajabMoon({super.key, this.radius = 16, this.moonFraction});

  @override
  Widget build(BuildContext context) {
    final p = context.seasonPalette ?? SeasonPalette.rajab;
    final frac = moonFraction ?? context.watch<SeasonProvider>().moonFraction;
    final side = radius * 5.6;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: SizedBox(
          width: side,
          height: side,
          child: CustomPaint(painter: _MoonPainter(radius, frac, p)),
        ),
      ),
    );
  }
}

class _MoonPainter extends CustomPainter {
  final double r, f;
  final SeasonPalette p;
  _MoonPainter(this.r, this.f, this.p);

  @override
  void paint(Canvas canvas, Size s) => paintPhaseMoon(canvas, s.center(Offset.zero), r, f, p);

  @override
  bool shouldRepaint(covariant _MoonPainter o) => o.r != r || o.f != f || o.p != p;
}

class _Star {
  final double x, y, r, phase;
  final int speed;
  const _Star(this.x, this.y, this.r, this.phase, this.speed);
}

class _SkyPainter extends CustomPainter {
  final Animation<double> anim;
  final List<_Star> stars;
  final SeasonPalette p;
  final RajabSky w;
  final double moon;
  _SkyPainter(this.anim, this.stars, this.p, this.w, this.moon) : super(repaint: anim);

  final Paint _fill = Paint();
  final Paint _line = Paint()..strokeWidth = 0.6;

  double get t => anim.value;

  @override
  void paint(Canvas canvas, Size s) {
    final rect = Offset.zero & s;
    if (w.tint) {
      canvas.drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [p.ink.withValues(alpha: 0.72), p.indigo.withValues(alpha: 0.38), p.teal.withValues(alpha: 0.16)],
          ).createShader(rect),
      );
      _aurora(canvas, s);
    }
    for (final st in stars) {
      final tw = 0.5 + 0.5 * math.sin(2 * math.pi * (t * st.speed * 3 + st.phase));
      final c = Offset(st.x * s.width, st.y * s.height);
      _fill.color = Colors.white.withValues(alpha: 0.18 + 0.75 * tw);
      canvas.drawCircle(c, st.r, _fill);
      if (st.r > 1.4 && tw > 0.8) {
        final l = st.r * 3.2;
        _line.color = p.mist.withValues(alpha: 0.35 * tw);
        canvas.drawLine(c.translate(-l, 0), c.translate(l, 0), _line);
        canvas.drawLine(c.translate(0, -l), c.translate(0, l), _line);
      }
    }
    if (w.crescent) _crescent(canvas, s);
    if (w.shootingStar) _shooting(canvas, s);
  }

  /// Two soft ribbons. Filled bands with a vertical fade (no blur filter): same look, a fraction of the cost.
  void _aurora(Canvas canvas, Size s) {
    for (var i = 0; i < 2; i++) {
      final base = s.height * (0.42 + i * 0.12);
      final amp = s.height * (0.05 + i * 0.02);
      final thick = s.height * 0.13;
      final top = <Offset>[];
      for (double x = 0; x <= s.width + 12; x += 12) {
        final y = base + amp * math.sin((x / s.width) * 2 * math.pi * (1.1 + i * 0.4) + t * 2 * math.pi * (i == 0 ? 1 : -1));
        top.add(Offset(x, y));
      }
      final path = Path()..moveTo(top.first.dx, top.first.dy);
      for (var j = 1; j < top.length; j++) {
        path.lineTo(top[j].dx, top[j].dy);
      }
      for (var j = top.length - 1; j >= 0; j--) {
        path.lineTo(top[j].dx, top[j].dy + thick);
      }
      path.close();
      final col = (i == 0 ? p.teal : p.gold).withValues(alpha: i == 0 ? 0.26 : 0.10);
      canvas.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [col.withValues(alpha: 0), col, col.withValues(alpha: 0)],
          ).createShader(Rect.fromLTWH(0, base - amp, s.width, amp * 2 + thick)),
      );
    }
  }

  void _crescent(Canvas canvas, Size s) {
    final r = math.min(s.width, s.height) * 0.085 * w.crescentScale;
    final c = Offset(s.width * 0.80, s.height * 0.22);
    final breathe = 0.85 + 0.15 * math.sin(t * 2 * math.pi * 3);
    paintPhaseMoon(canvas, c, r, moon, p, breathe: breathe);
  }

  /// One streak every 9 s (the loop is 36 s → 4 per loop), always across the upper sky.
  void _shooting(Canvas canvas, Size s) {
    final phase = (t * 4) % 1.0;
    const life = 0.16;
    if (phase > life) return;
    final q = phase / life;
    final idx = (t * 4).floor();
    final r = math.Random(idx * 31 + 7);
    final start = Offset(s.width * (0.05 + r.nextDouble() * 0.45), s.height * (0.04 + r.nextDouble() * 0.18));
    final dir = Offset(s.width * 0.42, s.height * 0.26);
    final head = start + dir * q;
    final tail = head - dir * 0.30;
    final fade = math.sin(q * math.pi);
    canvas.drawLine(
      tail,
      head,
      Paint()
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(colors: [Colors.white.withValues(alpha: 0), Colors.white.withValues(alpha: 0.9 * fade)])
            .createShader(Rect.fromPoints(tail, head)),
    );
    canvas.drawCircle(head, 2.2, _fill..color = Colors.white.withValues(alpha: fade));
  }

  @override
  bool shouldRepaint(covariant _SkyPainter old) => old.anim != anim || old.moon != moon || old.w != w || old.p != p;
}

/// Draws the Moon with its real phase: [f] = 0..1 of the lunar cycle (0 new, 0.25 first quarter, 0.5 full).
/// Waxing = lit on the right (northern hemisphere view). The unlit part keeps a faint earthshine so the
/// whole disc is always readable; the glow grows with the illuminated fraction.
void paintPhaseMoon(Canvas canvas, Offset c, double r, double f, SeasonPalette p, {double breathe = 1, double opacity = 1}) {
  final rect = Rect.fromCircle(center: c, radius: r * 2.8);
  if (opacity < 1) canvas.saveLayer(rect, Paint()..color = Colors.white.withValues(alpha: opacity));
  final waxing = f < 0.5;
  final k = math.cos(2 * math.pi * f); // 1 = new … -1 = full
  final lit = (1 - k) / 2;

  canvas.drawCircle(
    c,
    r * 2.6,
    Paint()
      ..shader = RadialGradient(colors: [p.gold.withValues(alpha: (0.10 + 0.36 * lit) * breathe), p.gold.withValues(alpha: 0)])
          .createShader(Rect.fromCircle(center: c, radius: r * 2.6)),
  );
  // the unlit disc (earthshine)
  canvas.drawCircle(c, r, Paint()..color = p.mist.withValues(alpha: 0.10));
  canvas.drawCircle(
    c,
    r,
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = p.mist.withValues(alpha: 0.18),
  );

  if (lit > 0.008) {
    canvas.save();
    canvas.translate(c.dx, c.dy);
    if (!waxing) canvas.scale(-1, 1); // waning: lit on the left
    final path = Path()
      ..moveTo(0, -r)
      ..arcToPoint(Offset(0, r), radius: Radius.circular(r), clockwise: true); // right limb
    final rx = r * k.abs();
    if (rx > 0.5) {
      // terminator: bulges right for a crescent (k>0), left for a gibbous (k<0)
      path.arcToPoint(Offset(0, -r), radius: Radius.elliptical(rx, r), clockwise: k < 0);
    }
    path.close();
    canvas.drawPath(
      path,
      Paint()
        ..shader = const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFFFF3CF), Color(0xFFF2D48A)])
            .createShader(Rect.fromCircle(center: Offset.zero, radius: r)),
    );
    canvas.restore();
  }
  if (opacity < 1) canvas.restore();
}
