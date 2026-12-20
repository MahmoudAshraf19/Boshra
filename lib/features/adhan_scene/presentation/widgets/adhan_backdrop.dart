import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Geometry shared by the backdrop painter and the widgets stacked above it.
class AdhanGeo {
  final Size size;
  final double terraceY; // top of the bottom panel = the "ground" the characters stand on
  final Rect sheikhRect;
  final Offset mouth;
  final double charH;
  const AdhanGeo({
    required this.size,
    required this.terraceY,
    required this.sheikhRect,
    required this.mouth,
    required this.charH,
  });
}

/// Sky + sun/moon + stars + clouds + mosque + minaret + Adhan sound waves.
/// Everything is drawn in code, so it adapts to light/dark theme and every language.
class AdhanBackdropPainter extends CustomPainter {
  final int prayer; // 0 Fajr … 4 Isha
  final bool dark;
  final AdhanGeo geo;
  final Animation<double> bg; // 0..1 loop (40 s) – clouds / twinkle
  final Animation<double> wave; // 0..1 loop (2.6 s) – sound waves
  final Animation<double> waveAmount; // 0..1 – fades the waves in/out

  AdhanBackdropPainter({
    required this.prayer,
    required this.dark,
    required this.geo,
    required this.bg,
    required this.wave,
    required this.waveAmount,
  }) : super(repaint: Listenable.merge([bg, wave, waveAmount]));

  static const _skies = <List<Color>>[
    [Color(0xFF1B2250), Color(0xFF4B4585), Color(0xFFE59A7A)], // Fajr
    [Color(0xFF2A86C5), Color(0xFF5BB5E0), Color(0xFFCDEBF7)], // Dhuhr
    [Color(0xFF3B7FB0), Color(0xFF8DBBC9), Color(0xFFF0DDA8)], // Asr
    [Color(0xFF3A3A78), Color(0xFFD9603B), Color(0xFFF6AE5E)], // Maghrib
    [Color(0xFF0B1026), Color(0xFF141B3A), Color(0xFF283A66)], // Isha
  ];

  // star visibility per prayer
  static const _starAlpha = [0.75, 0.0, 0.0, 0.25, 1.0];

  static final List<_Star> _stars = () {
    final rnd = math.Random(11);
    return List.generate(70, (_) => _Star(rnd.nextDouble(), rnd.nextDouble() * 0.85, rnd.nextDouble(), 0.8 + rnd.nextDouble() * 1.6));
  }();

  Color _tone(Color c) => dark ? Color.lerp(c, Colors.black, prayer == 4 ? 0.1 : 0.3)! : c;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final ty = geo.terraceY;
    final sky = _skies[prayer.clamp(0, 4)].map(_tone).toList();
    final p = Paint()..isAntiAlias = true;
    final tau = math.pi * 2;
    final bgT = bg.value;

    // --- sky
    p.shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: sky,
      stops: const [0.0, 0.55, 1.0],
    ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), p);
    p.shader = null;

    // --- stars
    final sa = _starAlpha[prayer.clamp(0, 4)];
    if (sa > 0) {
      for (final s in _stars) {
        final a = sa * (0.5 + 0.5 * math.sin(bgT * tau * 2 + s.phase * tau));
        p.color = Colors.white.withValues(alpha: math.min(1.0, math.max(0.0, a)));
        canvas.drawCircle(Offset(s.x * w, s.y * ty * 0.9), s.r, p);
      }
    }

    // --- sun / moon
    _celestial(canvas, p, w, ty, bgT);

    // --- clouds (day prayers)
    if (prayer != 4) {
      final ca = dark ? 0.16 : (prayer == 3 ? 0.28 : 0.5);
      for (var i = 0; i < 3; i++) {
        final x = (((i * 0.37) + bgT * (i + 1)) % 1.0) * 1.5 - 0.25;
        final y = ty * (0.12 + i * 0.12);
        p.color = (prayer == 3 ? const Color(0xFFFFD2A8) : Colors.white).withValues(alpha: ca);
        final cx = x * w;
        final s = w * (0.09 + 0.03 * i);
        canvas.drawOval(Rect.fromCenter(center: Offset(cx, y), width: s * 2.6, height: s * 0.8), p);
        canvas.drawOval(Rect.fromCenter(center: Offset(cx - s * 0.5, y - s * 0.22), width: s * 1.4, height: s * 0.8), p);
        canvas.drawOval(Rect.fromCenter(center: Offset(cx + s * 0.55, y - s * 0.12), width: s * 1.2, height: s * 0.7), p);
      }
    }

    // --- sound waves from the muezzin's mouth
    final amt = waveAmount.value;
    if (amt > 0.01) {
      final m = geo.mouth;
      final maxR = w * 0.95;
      for (var k = 0; k < 4; k++) {
        final ph = (wave.value + k / 4) % 1.0;
        final r = 24 + ph * maxR;
        final a = (1 - ph) * 0.55 * amt;
        p.style = PaintingStyle.stroke;
        p.strokeWidth = 2.6 * (1 - ph) + 0.8;
        p.color = const Color(0xFFFFE9B0).withValues(alpha: a);
        canvas.drawArc(Rect.fromCircle(center: m, radius: r), math.pi * 1.04, math.pi * 0.92, false, p);
      }
      p.style = PaintingStyle.fill;
    }

    // --- mosque silhouette
    final sil = Color.lerp(sky[2], const Color(0xFF0A1020), dark ? 0.82 : 0.7)!;
    final silLight = Color.lerp(sil, sky[2], 0.12)!;
    final base = ty + 6;
    _mosque(canvas, p, w, base, sil, silLight);

    // --- minaret under the sheikh (tower + balcony platform)
    final sr = geo.sheikhRect;
    final cx = sr.center.dx;
    final towerW = w * 0.12;
    final balconyY = sr.bottom;
    // upper slim tower + cone behind the sheikh
    p.color = sil;
    canvas.drawRect(Rect.fromLTRB(cx - towerW * 0.38, sr.top - sr.height * 0.02, cx + towerW * 0.38, balconyY), p);
    final capY = sr.top - sr.height * 0.02;
    canvas.drawPath(
      Path()
        ..moveTo(cx - towerW * 0.5, capY)
        ..lineTo(cx, capY - sr.height * 0.2)
        ..lineTo(cx + towerW * 0.5, capY)
        ..close(),
      p,
    );
    // crescent finial
    final crY = capY - sr.height * 0.2;
    p.color = const Color(0xFFDDA15E);
    canvas.drawLine(Offset(cx, crY), Offset(cx, crY - 12), p..strokeWidth = 1.6..style = PaintingStyle.stroke);
    p.style = PaintingStyle.fill;
    _crescent(canvas, p, Offset(cx, crY - 18), 6, const Color(0xFFDDA15E));
    // shaft below the balcony
    p.color = sil;
    canvas.drawRect(Rect.fromLTRB(cx - towerW * 0.5, balconyY, cx + towerW * 0.5, base + 4), p);
    // balcony platform
    p.color = silLight;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(sr.left - 6, balconyY - 2, sr.right + 6, balconyY + 12),
        const Radius.circular(5),
      ),
      p,
    );
    // lit windows (evening / night)
    final glow = (prayer == 4 ? 1.0 : prayer == 3 ? 0.8 : prayer == 0 ? 0.7 : 0.0);
    if (glow > 0) {
      p.color = const Color(0xFFFFD27A).withValues(alpha: 0.9 * glow);
      for (var i = 0; i < 3; i++) {
        final y = balconyY + 28 + i * 34.0;
        if (y + 14 < base) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, y), width: 7, height: 14), const Radius.circular(3)),
            p,
          );
        }
      }
    }
  }

  void _celestial(Canvas canvas, Paint p, double w, double ty, double bgT) {
    // positions as fractions of (w, terrace)
    const pos = [
      Offset(0.84, 0.30), // Fajr – fading moon
      Offset(0.80, 0.14), // Dhuhr – sun high
      Offset(0.84, 0.28), // Asr – sun lower
      Offset(0.80, 0.58), // Maghrib – sun at the horizon
      Offset(0.80, 0.22), // Isha – moon
    ];
    final c = Offset(pos[prayer].dx * w, pos[prayer].dy * ty);
    final sun = prayer == 1 || prayer == 2 || prayer == 3;
    if (sun) {
      final glowR = w * (prayer == 3 ? 0.34 : 0.26);
      p.shader = RadialGradient(
        colors: [const Color(0xFFFFE9A8).withValues(alpha: prayer == 3 ? 0.9 : 0.75), const Color(0xFFFFE9A8).withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: c, radius: glowR));
      canvas.drawCircle(c, glowR, p);
      p.shader = null;
      p.color = prayer == 3 ? const Color(0xFFFFB347) : const Color(0xFFFFE27A);
      canvas.drawCircle(c, w * 0.062, p);
      // slowly rotating rays
      if (prayer != 3) {
        p.color = const Color(0xFFFFF3C4).withValues(alpha: 0.35);
        p.style = PaintingStyle.stroke;
        p.strokeWidth = 2.2;
        p.strokeCap = StrokeCap.round;
        for (var i = 0; i < 12; i++) {
          final a = i * math.pi / 6 + bgT * math.pi * 2;
          canvas.drawLine(c + Offset(math.cos(a), math.sin(a)) * (w * 0.085), c + Offset(math.cos(a), math.sin(a)) * (w * 0.115), p);
        }
        p.style = PaintingStyle.fill;
      }
    } else {
      final fade = prayer == 0 ? 0.7 : 1.0;
      p.shader = RadialGradient(
        colors: [const Color(0xFFFFF6D6).withValues(alpha: 0.35 * fade), const Color(0xFFFFF6D6).withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: c, radius: w * 0.2));
      canvas.drawCircle(c, w * 0.2, p);
      p.shader = null;
      _crescent(canvas, p, c, w * 0.062, const Color(0xFFFFF6D6).withValues(alpha: fade));
    }
  }

  void _crescent(Canvas canvas, Paint p, Offset c, double r, Color color) {
    final path = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: c, radius: r)),
      Path()..addOval(Rect.fromCircle(center: c + Offset(r * 0.42, -r * 0.12), radius: r * 0.86)),
    );
    p.color = color;
    canvas.drawPath(path, p);
  }

  void _mosque(Canvas canvas, Paint p, double w, double base, Color sil, Color silLight) {
    // main dome (right)
    final cx = w * 0.72;
    final R = w * 0.2;
    final bodyH = math.min(70.0, math.max(24.0, base * 0.1));
    p.color = sil;
    canvas.drawRect(Rect.fromLTRB(cx - R * 1.12, base - bodyH, cx + R * 1.12, base + 4), p);
    canvas.drawPath(
      Path()..addArc(Rect.fromCenter(center: Offset(cx, base - bodyH), width: R * 2, height: R * 2.1), math.pi, math.pi),
      p,
    );
    // finial
    p.color = const Color(0xFFDDA15E);
    p.style = PaintingStyle.stroke;
    p.strokeWidth = 1.6;
    canvas.drawLine(Offset(cx, base - bodyH - R * 1.05), Offset(cx, base - bodyH - R * 1.05 - 12), p);
    p.style = PaintingStyle.fill;
    _crescent(canvas, p, Offset(cx, base - bodyH - R * 1.05 - 18), 6, const Color(0xFFDDA15E));
    // arches on the body
    p.color = silLight;
    for (var i = -2; i <= 2; i++) {
      final ax = cx + i * R * 0.38;
      canvas.drawPath(
        Path()
          ..moveTo(ax - R * 0.1, base + 4)
          ..lineTo(ax - R * 0.1, base - bodyH * 0.55)
          ..arcToPoint(Offset(ax + R * 0.1, base - bodyH * 0.55), radius: Radius.circular(R * 0.1))
          ..lineTo(ax + R * 0.1, base + 4)
          ..close(),
        p,
      );
    }
    // small side dome (left of the big one)
    final c2 = w * 0.5;
    final r2 = w * 0.075;
    p.color = sil;
    canvas.drawRect(Rect.fromLTRB(c2 - r2 * 1.1, base - bodyH * 0.8, c2 + r2 * 1.1, base + 4), p);
    canvas.drawPath(
      Path()..addArc(Rect.fromCenter(center: Offset(c2, base - bodyH * 0.8), width: r2 * 2, height: r2 * 2.1), math.pi, math.pi),
      p,
    );
    // far right small minaret
    final mx = w * 0.95;
    p.color = sil;
    canvas.drawRect(Rect.fromLTRB(mx - w * 0.025, base - bodyH * 3.2, mx + w * 0.025, base + 4), p);
    canvas.drawPath(
      Path()
        ..moveTo(mx - w * 0.032, base - bodyH * 3.2)
        ..lineTo(mx, base - bodyH * 3.2 - w * 0.07)
        ..lineTo(mx + w * 0.032, base - bodyH * 3.2)
        ..close(),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant AdhanBackdropPainter old) =>
      old.prayer != prayer || old.dark != dark || old.geo != geo;
}

class _Star {
  final double x, y, phase, r;
  const _Star(this.x, this.y, this.phase, this.r);
}

// ---------------------------------------------------------------------------
// Tap sparkles / floating hearts
// ---------------------------------------------------------------------------

enum SparkKind { star, heart, crescent }

class SceneParticle {
  final Offset origin;
  final Offset dir; // unit-ish vector
  final int bornMs;
  final SparkKind kind;
  final Color color;
  final double size;
  const SceneParticle(this.origin, this.dir, this.bornMs, this.kind, this.color, this.size);
}

class ParticlePainter extends CustomPainter {
  final List<SceneParticle> parts;
  final Stopwatch clock;
  static const lifeMs = 1400;
  ParticlePainter(this.parts, this.clock, Listenable repaint) : super(repaint: repaint);

  @override
  void paint(Canvas canvas, Size size) {
    final now = clock.elapsedMilliseconds;
    final p = Paint()..isAntiAlias = true;
    for (final s in parts) {
      final age = (now - s.bornMs) / lifeMs;
      if (age < 0 || age > 1) continue;
      final fade = age < 0.15 ? age / 0.15 : (1 - age) / 0.85;
      p.color = s.color.withValues(alpha: math.min(1.0, math.max(0.0, fade * 0.95)));
      final ease = 1 - (1 - age) * (1 - age);
      Offset pos = s.origin;
      switch (s.kind) {
        case SparkKind.heart:
          pos = s.origin + Offset(math.sin(age * 7 + s.dir.dx * 5) * 10 + s.dir.dx * 24 * ease, -ease * 110);
          break;
        case SparkKind.star:
        case SparkKind.crescent:
          pos = s.origin + s.dir * (ease * 78);
          break;
      }
      final sz = s.size * (0.7 + 0.5 * math.sin(age * math.pi));
      switch (s.kind) {
        case SparkKind.star:
          canvas.drawPath(_star(pos, sz), p);
          break;
        case SparkKind.heart:
          canvas.drawPath(_heart(pos, sz), p);
          break;
        case SparkKind.crescent:
          canvas.drawPath(
            Path.combine(
              PathOperation.difference,
              Path()..addOval(Rect.fromCircle(center: pos, radius: sz)),
              Path()..addOval(Rect.fromCircle(center: pos + Offset(sz * 0.42, -sz * 0.12), radius: sz * 0.86)),
            ),
            p,
          );
          break;
      }
    }
  }

  Path _star(Offset c, double r) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final rad = i.isEven ? r : r * 0.45;
      final a = -math.pi / 2 + i * math.pi / 5;
      final pt = c + Offset(math.cos(a) * rad, math.sin(a) * rad);
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    return path..close();
  }

  Path _heart(Offset c, double s) {
    return Path()
      ..moveTo(c.dx, c.dy + s * 0.9)
      ..cubicTo(c.dx - s * 1.6, c.dy - s * 0.2, c.dx - s * 0.8, c.dy - s * 1.3, c.dx, c.dy - s * 0.45)
      ..cubicTo(c.dx + s * 0.8, c.dy - s * 1.3, c.dx + s * 1.6, c.dy - s * 0.2, c.dx, c.dy + s * 0.9)
      ..close();
  }

  @override
  bool shouldRepaint(covariant ParticlePainter old) => true;
}
