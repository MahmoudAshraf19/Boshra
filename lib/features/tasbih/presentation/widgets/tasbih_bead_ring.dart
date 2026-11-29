import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../data/tasbih_data.dart';

/// A real-looking misbaha drawn on a canvas: a loop of 33 shaded beads on a string, with a larger
/// guide bead (the "imam") and a tassel.
///
///  * [spin] is the ring position in *bead units* (it keeps growing; one tap = +1). The bead that
///    was just counted sits under the glowing slot at the top.
///  * beads near the slot swell slightly (a "lens"), so the ring feels pulled through the fingers.
///  * beads already counted in this lap are lit; [flashing] lights the whole ring for a flourish.
///  * [progress] is the round's progress, drawn as an arc inside the ring.
class TsbBeadPainter extends CustomPainter {
  static const int n = 33;

  final Animation<double> spin;
  final Animation<double> pop; // 0 → 1 after every tap
  final Animation<double> flash; // 0 → 1 wave around the ring
  final TsbTheme theme;
  final int lit;
  final double progress;
  final bool flashing;

  TsbBeadPainter({
    required this.spin,
    required this.pop,
    required this.flash,
    required this.theme,
    required this.lit,
    required this.progress,
    required this.flashing,
  }) : super(repaint: Listenable.merge([spin, pop, flash]));

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    final ringR = r * 0.76;
    final beadR = ringR * math.sin(math.pi / n) * 0.90;
    final step = 2 * math.pi / n;
    final u = spin.value;
    final popT = Curves.easeOut.transform(pop.value.clamp(0.0, 1.0).toDouble());
    final wave = flash.value;

    // 1 — the star ornament behind the counter (turns slowly with the beads)
    _star(canvas, c, ringR * 0.72, u * step * 0.35);

    // 2 — progress track + arc inside the ring
    final arcR = ringR - beadR * 2.15;
    final arcW = math.max(3.0, beadR * 0.42);
    canvas.drawCircle(
      c,
      arcR,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = arcW
        ..color = Colors.white.withValues(alpha: 0.07),
    );
    final pr = progress.clamp(0.0, 1.0).toDouble();
    if (pr > 0.001) {
      final rect = Rect.fromCircle(center: c, radius: arcR);
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * pr,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = arcW
          ..color = theme.glow.withValues(alpha: 0.95),
      );
    }

    // 3 — the string
    canvas.drawCircle(
      c,
      ringR,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.6, beadR * 0.14)
        ..color = theme.string.withValues(alpha: 0.75),
    );

    // 4 — the glowing slot at the top (where the counted bead rests)
    final top = c + Offset(0, -ringR);
    final slotR = beadR * 2.7;
    canvas.drawCircle(
      top,
      slotR,
      Paint()
        ..shader = RadialGradient(colors: [
          theme.glow.withValues(alpha: 0.26 + 0.22 * (1 - popT)),
          theme.glow.withValues(alpha: 0),
        ]).createShader(Rect.fromCircle(center: top, radius: slotR)),
    );

    // 5 — beads, drawn from the smallest to the biggest so the swollen ones overlap the rest
    final items = <({int k, double rel, double scale})>[];
    for (var k = 0; k < n; k++) {
      var rel = (k + 1 - u) % n; // Dart's % is never negative
      if (rel > n / 2) rel -= n;
      final scale = 1 + 0.30 * math.exp(-rel * rel / 2.4);
      items.add((k: k, rel: rel, scale: scale));
    }
    items.sort((a, b) => a.scale.compareTo(b.scale));

    for (final it in items) {
      final a = -math.pi / 2 + it.rel * step;
      final imam = it.k == n - 1;
      var rr = beadR * it.scale * (imam ? 1.55 : 1.0);
      if (it.rel.abs() < 0.5) rr *= 1 + 0.22 * (1 - popT);
      final dir = Offset(math.cos(a), math.sin(a));
      final pos = c + dir * (ringR + (it.scale - 1) * beadR * 0.9);

      final counted = flashing || it.k < lit;
      var glowAmt = counted ? 0.55 : 0.0;
      if (wave > 0 && wave < 1) {
        final w = math.max(0.0, 1 - ((it.k / n) - wave).abs() * 6);
        glowAmt = math.max(glowAmt, w);
      }

      if (imam) _tassel(canvas, pos, dir, rr);
      _bead(canvas, pos, rr, counted, glowAmt, imam);
    }
  }

  void _bead(Canvas canvas, Offset p, double r, bool counted, double glowAmt, bool imam) {
    // soft contact shadow
    canvas.drawCircle(p + Offset(0, r * 0.20), r, Paint()..color = Colors.black.withValues(alpha: 0.35));

    if (glowAmt > 0.01) {
      final gr = r * 2.3;
      canvas.drawCircle(
        p,
        gr,
        Paint()
          ..shader = RadialGradient(colors: [
            theme.glow.withValues(alpha: 0.42 * glowAmt),
            theme.glow.withValues(alpha: 0),
          ]).createShader(Rect.fromCircle(center: p, radius: gr)),
      );
    }

    final base = counted ? theme.base : Color.lerp(theme.base, theme.dark, 0.50)!;
    final hi = counted ? theme.light : Color.lerp(theme.light, theme.dark, 0.55)!;
    canvas.drawCircle(
      p,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.40),
          radius: 0.95,
          colors: [hi, base, theme.dark],
          stops: const [0.0, 0.55, 1.0],
        ).createShader(Rect.fromCircle(center: p, radius: r)),
    );
    // specular highlight
    canvas.drawCircle(
      p + Offset(-r * 0.32, -r * 0.36),
      r * 0.22,
      Paint()..color = Colors.white.withValues(alpha: counted ? 0.78 : 0.34),
    );
    // rim
    canvas.drawCircle(
      p,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = theme.dark.withValues(alpha: 0.65),
    );
    if (imam) {
      canvas.drawCircle(
        p,
        r * 0.72,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(1.2, r * 0.07)
          ..color = theme.string.withValues(alpha: 0.9),
      );
    }
  }

  /// Gold cap + a fan of thread strands hanging outward from the guide bead.
  void _tassel(Canvas canvas, Offset p, Offset dir, double r) {
    final perp = Offset(-dir.dy, dir.dx);
    final capC = p + dir * (r * 1.12);
    final len = r * 2.0;
    final strand = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = math.max(1.2, r * 0.08)
      ..color = theme.string.withValues(alpha: 0.95);
    for (var i = -2; i <= 2; i++) {
      final s = capC + perp * (i * r * 0.10);
      final e = capC + dir * len + perp * (i * r * 0.30);
      final mid = capC + dir * (len * 0.55) + perp * (i * r * 0.20);
      final path = Path()
        ..moveTo(s.dx, s.dy)
        ..quadraticBezierTo(mid.dx, mid.dy, e.dx, e.dy);
      canvas.drawPath(path, strand);
    }
    // knot
    canvas.drawCircle(capC + dir * (len * 0.22), r * 0.26, Paint()..color = theme.string);
    // cap
    canvas.drawCircle(capC, r * 0.34, Paint()..color = theme.string);
    canvas.drawCircle(
      capC + Offset(-r * 0.08, -r * 0.08),
      r * 0.12,
      Paint()..color = Colors.white.withValues(alpha: 0.55),
    );
  }

  /// Eight-pointed star (two squares) — the classic Islamic ornament.
  void _star(Canvas canvas, Offset c, double r, double rot) {
    final path = Path();
    for (var i = 0; i < 2; i++) {
      final off = rot + i * math.pi / 4;
      for (var j = 0; j < 4; j++) {
        final a = off + j * math.pi / 2;
        final p = c + Offset(math.cos(a), math.sin(a)) * r;
        if (j == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      path.close();
    }
    canvas.drawPath(path, Paint()..color = theme.glow.withValues(alpha: 0.035));
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = theme.glow.withValues(alpha: 0.16),
    );
    canvas.drawCircle(
      c,
      r * 0.62,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = theme.glow.withValues(alpha: 0.10),
    );
  }

  @override
  bool shouldRepaint(TsbBeadPainter old) =>
      old.theme != theme || old.lit != lit || old.progress != progress || old.flashing != flashing;
}
