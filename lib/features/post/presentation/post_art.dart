import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

double seg(double t, double a, double b) =>
    ((t - a) / (b - a)).clamp(0.0, 1.0).toDouble();
double ease(double x) =>
    Curves.easeInOut.transform(x.clamp(0.0, 1.0).toDouble());
double easeOut(double x) =>
    Curves.easeOutCubic.transform(x.clamp(0.0, 1.0).toDouble());
double easeIn(double x) =>
    Curves.easeInCubic.transform(x.clamp(0.0, 1.0).toDouble());

// ════════════════════════════════════════════════════════════════════ sky
class PostSky {
  const PostSky(this.top, this.mid, this.bottom, this.night);
  final Color top, mid, bottom;

  /// 0 = full day … 1 = deep night.
  final double night;

  static PostSky _lerp(PostSky a, PostSky b, double t) => PostSky(
    Color.lerp(a.top, b.top, t)!,
    Color.lerp(a.mid, b.mid, t)!,
    Color.lerp(a.bottom, b.bottom, t)!,
    lerpDouble(a.night, b.night, t)!,
  );

  static const _night = PostSky(
    Color(0xFF0B1030),
    Color(0xFF1B2A5E),
    Color(0xFF3B4A8C),
    1,
  );
  static const _dawn = PostSky(
    Color(0xFF5B5AA6),
    Color(0xFFE79A8A),
    Color(0xFFFFD9A0),
    0.45,
  );
  static const _day = PostSky(
    Color(0xFF6FB6E8),
    Color(0xFFA9D6F2),
    Color(0xFFFFF0C8),
    0,
  );
  static const _dusk = PostSky(
    Color(0xFF3E3C86),
    Color(0xFFE07A5F),
    Color(0xFFF6C177),
    0.5,
  );

  /// Optional hook so the scenes use the app's own living sky (SkyTheme, driven by real prayer times).
  /// Set it once where the prayer timings are available, e.g.
  ///   PostSky.resolver = (now) { final s = SkyTheme.compute(now, timings, lat);
  ///     return PostSky.fromColors(s.top, s.mid, s.bottom, stars: s.stars, moon: s.moonT != null); };
  static PostSky Function(DateTime now)? resolver;

  static PostSky fromColors(Color top, Color mid, Color bottom, {required double stars, required bool moon}) =>
      PostSky(top, mid, bottom, moon ? (stars < 0.75 ? 0.75 : stars) : stars * 0.5);

  /// App sky when available, otherwise the real clock; dimmed toward night in dark mode so it never glares.
  static PostSky forTheme(DateTime now, {required bool dark}) {
    final base = resolver?.call(now) ?? at(now);
    return dark ? _lerp(base, _night, resolver == null ? 0.85 : 0.35) : base;
  }

  /// The sky follows the real clock.
  static PostSky at(DateTime now) {
    final h = now.hour + now.minute / 60.0;
    const keys = <(double, PostSky)>[
      (0, _night),
      (4.5, _night),
      (6.2, _dawn),
      (8.5, _day),
      (15.5, _day),
      (17.8, _dusk),
      (19.6, _night),
      (24, _night),
    ];
    for (var i = 0; i < keys.length - 1; i++) {
      final a = keys[i], b = keys[i + 1];
      if (h >= a.$1 && h <= b.$1)
        return _lerp(a.$2, b.$2, (h - a.$1) / (b.$1 - a.$1));
    }
    return _night;
  }
}

// ════════════════════════════════════════════════════════════════════ city (sky + parallax skyline + ledge)
/// Sky, sun/moon/stars, clouds, three parallax skyline layers with a mosque in the middle one,
/// and the stone ledge Bushra works on. [scroll] (px) drives the parallax; [ledge] 1 → 0 slides the ledge away.
class PostCityPainter extends CustomPainter {
  const PostCityPainter({
    required this.sky,
    required this.scroll,
    required this.time,
    this.ledge = 1,
  });
  final PostSky sky;
  final double scroll;
  final double time;
  final double ledge;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final u = w / 390.0;

    // sky gradient
    final rect = Offset.zero & s;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [sky.top, sky.mid, sky.bottom],
          stops: const [0, 0.55, 1],
        ).createShader(rect),
    );

    // stars
    if (sky.night > 0.2) {
      final rnd = math.Random(7);
      final p = Paint();
      for (var i = 0; i < 46; i++) {
        final x = rnd.nextDouble() * w,
            y = rnd.nextDouble() * h * 0.55,
            r = (0.6 + rnd.nextDouble() * 1.3) * u;
        final tw = 0.5 + 0.5 * math.sin(time * 1.6 + i * 1.7);
        p.color = Colors.white.withValues(
          alpha: (sky.night - 0.2) * (0.35 + 0.65 * tw),
        );
        canvas.drawCircle(Offset(x, y), r, p);
      }
    }

    // sun / moon
    if (sky.night > 0.7) {
      final c = Offset(w * 0.80, h * 0.14);
      canvas.drawCircle(
        c,
        46 * u,
        Paint()..color = const Color(0xFFFFF3C4).withValues(alpha: 0.10),
      );
      final moon = Path()..addOval(Rect.fromCircle(center: c, radius: 19 * u));
      final cut = Path()
        ..addOval(
          Rect.fromCircle(center: c.translate(8 * u, -4 * u), radius: 17 * u),
        );
      canvas.drawPath(
        Path.combine(PathOperation.difference, moon, cut),
        Paint()..color = const Color(0xFFFFF8DC),
      );
    } else {
      final c = Offset(w * 0.78, h * (0.13 + 0.14 * sky.night));
      final glow = Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFF4C2).withValues(alpha: 0.85),
            const Color(0x00FFF4C2),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: 90 * u));
      canvas.drawCircle(c, 90 * u, glow);
      canvas.drawCircle(c, 20 * u, Paint()..color = const Color(0xFFFFF9DB));
    }

    // clouds
    final cp = Paint()
      ..color = Colors.white.withValues(alpha: 0.34 * (1 - sky.night * 0.75));
    for (var i = 0; i < 5; i++) {
      final speed = 0.012 + i * 0.003;
      final x = ((i * 0.27 + time * speed + scroll * 0.00025) % 1.4 - 0.2) * w;
      final y = h * (0.10 + (i % 3) * 0.07);
      final k = (0.8 + (i % 3) * 0.25) * u;
      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, y), width: 90 * k, height: 20 * k),
        cp,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x + 22 * k, y - 9 * k),
          width: 56 * k,
          height: 22 * k,
        ),
        cp,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x - 24 * k, y - 5 * k),
          width: 48 * k,
          height: 18 * k,
        ),
        cp,
      );
    }

    // skyline (far → near). Colours fade toward the horizon colour for depth.
    final night = sky.night;
    Color tone(double depth) => Color.lerp(
      Color.lerp(sky.bottom, const Color(0xFF3B2E58), 0.55 + 0.25 * night),
      const Color(0xFF0E1330),
      depth,
    )!;
    final horizon = h * 0.78;
    _layer(
      canvas,
      s,
      scroll: scroll * 0.18,
      base: horizon,
      seed: 11,
      color: tone(0.05),
      hMin: 0.04,
      hMax: 0.10,
      night: night,
      windows: false,
      u: u,
    );
    _layer(
      canvas,
      s,
      scroll: scroll * 0.42,
      base: horizon + 6 * u,
      seed: 23,
      color: tone(0.28),
      hMin: 0.05,
      hMax: 0.13,
      night: night,
      mosque: true,
      u: u,
    );
    _layer(
      canvas,
      s,
      scroll: scroll * 0.9,
      base: horizon + 16 * u,
      seed: 37,
      color: tone(0.55),
      hMin: 0.03,
      hMax: 0.09,
      night: night,
      palms: true,
      u: u,
    );

    // ground behind the ledge
    canvas.drawRect(
      Rect.fromLTWH(0, horizon + 16 * u, w, h - horizon),
      Paint()..color = tone(0.62),
    );

    // ledge (slides down and away)
    if (ledge > 0.001) {
      final top = h * (0.82 + 0.20 * (1 - ledge));
      final r = Rect.fromLTWH(-4, top, w + 8, h - top + 40);
      canvas.drawRect(
        Rect.fromLTWH(0, top - 14 * u, w, 14 * u),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withValues(alpha: 0.18)],
          ).createShader(Rect.fromLTWH(0, top - 14 * u, w, 14 * u)),
      );
      canvas.drawRect(
        r,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(
                const Color(0xFFB59A78),
                const Color(0xFF5B4A63),
                night,
              )!,
              Color.lerp(
                const Color(0xFF7C6548),
                const Color(0xFF2B2438),
                night,
              )!,
            ],
          ).createShader(r),
      );
      canvas.drawRect(
        Rect.fromLTWH(0, top, w, 4 * u),
        Paint()..color = Colors.white.withValues(alpha: 0.18),
      );
      // stone joints
      final j = Paint()
        ..color = Colors.black.withValues(alpha: 0.12)
        ..strokeWidth = 1.2 * u;
      for (var i = 0; i < 6; i++) {
        final x = w * (i + 0.5) / 6;
        canvas.drawLine(Offset(x, top + 4 * u), Offset(x, h), j);
      }
    }
  }

  void _layer(
    Canvas c,
    Size s, {
    required double scroll,
    required double base,
    required int seed,
    required Color color,
    required double hMin,
    required double hMax,
    required double night,
    required double u,
    bool mosque = false,
    bool palms = false,
    bool windows = true,
  }) {
    final w = s.width;
    final period = math.max(w * 1.7, 640.0);
    final off = -(scroll % period);
    final fill = Paint()..color = color;
    final win = Paint()
      ..color = const Color(0xFFFFD27A).withValues(alpha: 0.75 * night);
    for (var copy = 0; copy < 3; copy++) {
      final ox = off + copy * period;
      if (ox > w || ox + period < 0) continue;
      final rnd = math.Random(seed);
      var x = 0.0;
      final mosqueX = period * 0.36;
      while (x < period) {
        final bw = (24 + rnd.nextDouble() * 38) * u;
        final bh = (hMin + rnd.nextDouble() * (hMax - hMin)) * s.height;
        final style = rnd.nextInt(5);
        final left = ox + x;
        final top = base - bh;
        c.drawRect(Rect.fromLTWH(left, top, bw + 0.8, bh + 40), fill);
        if (style == 0) {
          c.drawArc(
            Rect.fromLTWH(left + bw * 0.1, top - bw * 0.35, bw * 0.8, bw * 0.7),
            math.pi,
            math.pi,
            true,
            fill,
          );
        } else if (style == 1) {
          c.drawRect(
            Rect.fromLTWH(left + bw * 0.2, top - 7 * u, bw * 0.6, 7 * u),
            fill,
          );
        } else if (style == 2) {
          final tri = Path()
            ..moveTo(left + bw * 0.5, top - bw * 0.55)
            ..lineTo(left + bw, top)
            ..lineTo(left, top)
            ..close();
          c.drawPath(tri, fill);
        }
        if (windows && night > 0.15 && bh > 16 * u) {
          for (var wy = top + 8 * u; wy < base - 6 * u; wy += 12 * u) {
            for (var wx = left + 5 * u; wx < left + bw - 6 * u; wx += 10 * u) {
              if (rnd.nextDouble() < 0.4)
                c.drawRect(Rect.fromLTWH(wx, wy, 4 * u, 5 * u), win);
            }
          }
        }
        x += bw + (rnd.nextDouble() * 6) * u;
        if (mosque && x > mosqueX - 80 * u && x < mosqueX + 80 * u)
          x = mosqueX + 80 * u;
      }
      if (mosque) _mosque(c, ox + mosqueX, base, u * 1.05, fill, night);
      if (palms) {
        for (final px in [0.12, 0.55, 0.83]) {
          _palm(
            c,
            Offset(ox + period * px, base + 4 * u),
            u * (0.9 + (px * 10 % 3) * 0.1),
            fill,
          );
        }
      }
    }
  }

  void _mosque(
    Canvas c,
    double x,
    double base,
    double u,
    Paint fill,
    double night,
  ) {
    final win = Paint()
      ..color = const Color(0xFFFFD27A).withValues(alpha: 0.85 * night);
    // prayer hall
    c.drawRect(Rect.fromLTWH(x - 62 * u, base - 64 * u, 124 * u, 70 * u), fill);
    // main dome
    c.drawArc(
      Rect.fromCenter(
        center: Offset(x, base - 64 * u),
        width: 86 * u,
        height: 92 * u,
      ),
      math.pi,
      math.pi,
      true,
      fill,
    );
    c.drawRect(
      Rect.fromLTWH(x - 3 * u, base - 64 * u - 52 * u, 6 * u, 10 * u),
      fill,
    );
    _crescent(c, Offset(x, base - 64 * u - 62 * u), 6 * u, fill);
    // side domes
    for (final dx in [-44.0, 44.0]) {
      c.drawArc(
        Rect.fromCenter(
          center: Offset(x + dx * u, base - 64 * u),
          width: 34 * u,
          height: 38 * u,
        ),
        math.pi,
        math.pi,
        true,
        fill,
      );
    }
    // minarets
    for (final dx in [-84.0, 84.0]) {
      final mx = x + dx * u;
      c.drawRect(
        Rect.fromLTWH(mx - 6 * u, base - 150 * u, 12 * u, 156 * u),
        fill,
      );
      c.drawRect(
        Rect.fromLTWH(mx - 9 * u, base - 118 * u, 18 * u, 5 * u),
        fill,
      );
      final cap = Path()
        ..moveTo(mx - 7 * u, base - 150 * u)
        ..quadraticBezierTo(mx, base - 182 * u, mx, base - 186 * u)
        ..quadraticBezierTo(mx, base - 182 * u, mx + 7 * u, base - 150 * u)
        ..close();
      c.drawPath(cap, fill);
      _crescent(c, Offset(mx, base - 192 * u), 4 * u, fill);
      if (night > 0.2)
        c.drawRect(
          Rect.fromLTWH(mx - 1.5 * u, base - 135 * u, 3 * u, 8 * u),
          win,
        );
    }
    // arched windows glow at night
    if (night > 0.2) {
      for (var i = -2; i <= 2; i++) {
        c.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x + i * 22 * u - 4 * u, base - 36 * u, 8 * u, 18 * u),
            Radius.circular(4 * u),
          ),
          win,
        );
      }
    }
  }

  void _crescent(Canvas c, Offset o, double r, Paint fill) {
    final a = Path()..addOval(Rect.fromCircle(center: o, radius: r));
    final b = Path()
      ..addOval(
        Rect.fromCircle(
          center: o.translate(r * 0.5, -r * 0.1),
          radius: r * 0.82,
        ),
      );
    c.drawPath(Path.combine(PathOperation.difference, a, b), fill);
  }

  void _palm(Canvas c, Offset base, double u, Paint fill) {
    final trunk = Paint()
      ..color = fill.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5 * u
      ..strokeCap = StrokeCap.round;
    final top = base.translate(8 * u, -78 * u);
    final path = Path()
      ..moveTo(base.dx, base.dy)
      ..quadraticBezierTo(base.dx - 6 * u, base.dy - 40 * u, top.dx, top.dy);
    c.drawPath(path, trunk);
    final frond = Paint()
      ..color = fill.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3 * u
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 7; i++) {
      final a = -math.pi * (0.1 + 0.8 * i / 6);
      final end =
          top + Offset(math.cos(a) * 34 * u, math.sin(a) * 18 * u + 16 * u);
      final mid =
          top + Offset(math.cos(a) * 18 * u, math.sin(a) * 26 * u - 2 * u);
      c.drawPath(
        Path()
          ..moveTo(top.dx, top.dy)
          ..quadraticBezierTo(mid.dx, mid.dy, end.dx, end.dy),
        frond,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PostCityPainter old) => true;
}

// ════════════════════════════════════════════════════════════════════ paper → scroll
/// Layout of the handwritten text on the paper (computed once per size).
class PostPaperLayout {
  PostPaperLayout._(this.tp, this.lines, this.pad, this.size, this.rtl);
  final TextPainter tp;
  final List<LineMetrics> lines;
  final double pad;
  final Size size;
  final bool rtl;

  static const ink = Color(0xFF3B2A1A);

  static PostPaperLayout compute({
    required String text,
    required bool rtl,
    required double width,
    required double maxHeight,
  }) {
    const pad = 22.0;
    final inner = width - pad * 2;
    late TextPainter tp;
    for (var fs = 21.0; fs >= 12.0; fs -= 1) {
      tp = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: 'Amiri',
            fontSize: fs,
            height: 1.7,
            color: ink,
          ),
        ),
        textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
        textAlign: TextAlign.start,
      )..layout(maxWidth: inner);
      if (tp.height + pad * 2 <= maxHeight) break;
    }
    final h = (tp.height + pad * 2).clamp(130.0, maxHeight).toDouble();
    return PostPaperLayout._(
      tp,
      tp.computeLineMetrics(),
      pad,
      Size(width, h),
      rtl,
    );
  }

  double get _total => lines.fold<double>(0, (a, l) => a + l.width + 26);

  /// Where the pen is (paper coordinates) when [reveal] (0‥1) of the text is written.
  Offset tip(double reveal) {
    if (lines.isEmpty) return Offset(size.width / 2, size.height / 2);
    var target = reveal.clamp(0.0, 1.0) * _total;
    for (final l in lines) {
      final span = l.width + 26;
      if (target <= span || identical(l, lines.last)) {
        final f = (target / math.max(l.width, 1)).clamp(0.0, 1.0).toDouble();
        final x = rtl ? l.left + l.width - l.width * f : l.left + l.width * f;
        return Offset(pad + x, pad + l.baseline);
      }
      target -= span;
    }
    return Offset(size.width / 2, size.height / 2);
  }

  /// The part of the text already written, as a clip path in text coordinates.
  Path revealPath(double reveal) {
    final path = Path();
    var target = reveal.clamp(0.0, 1.0) * _total;
    for (final l in lines) {
      final span = l.width + 26;
      final f = (target / math.max(l.width, 1)).clamp(0.0, 1.0).toDouble();
      if (f <= 0) break;
      final top = l.baseline - l.ascent - 2, h = l.ascent + l.descent + 4;
      final r = rtl
          ? Rect.fromLTWH(
              l.left + l.width - l.width * f - 2,
              top,
              l.width * f + 4,
              h,
            )
          : Rect.fromLTWH(l.left - 2, top, l.width * f + 4, h);
      path.addRect(r);
      target -= span;
      if (target <= 0) break;
    }
    return path;
  }
}

/// The paper. [roll] 0 → flat sheet, 1 → rolled scroll with a red ribbon. [reveal] handwriting progress.
class PostPaperPainter extends CustomPainter {
  const PostPaperPainter({
    required this.layout,
    required this.reveal,
    required this.roll,
    this.showText = true,
  });
  final PostPaperLayout layout;
  final double reveal;
  final double roll;
  final bool showText;

  @override
  void paint(Canvas canvas, Size s) {
    final r = ease(roll);
    final w = s.width, h = s.height;
    final rolledH = math.min(h * 0.6, w * 0.27); // a fat little scroll, not a stick
    final ph = lerpDouble(h, rolledH, r)!;
    final pw = lerpDouble(w, w * 0.94, r)!;
    final rect = Rect.fromCenter(
      center: Offset(w / 2, h / 2),
      width: pw,
      height: ph,
    );

    // soft shadow
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rect.shift(const Offset(0, 6)),
        const Radius.circular(8),
      ),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.22)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );

    // paper body with slightly torn top / bottom edges
    final body = Path();
    const step = 7.0;
    final wobble = (1 - r) * 1.6;
    body.moveTo(rect.left, rect.top + 2);
    for (var x = rect.left; x <= rect.right; x += step) {
      body.lineTo(
        x,
        rect.top +
            1 +
            wobble * math.sin(x * 0.37) +
            wobble * 0.5 * math.sin(x * 1.3),
      );
    }
    body.lineTo(rect.right, rect.bottom - 2);
    for (var x = rect.right; x >= rect.left; x -= step) {
      body.lineTo(
        x,
        rect.bottom -
            1 +
            wobble * math.sin(x * 0.41 + 1) +
            wobble * 0.5 * math.sin(x * 1.1),
      );
    }
    body.close();
    canvas.drawPath(
      body,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBEFD0), Color(0xFFF2DDAA), Color(0xFFEAD08F)],
        ).createShader(rect),
    );

    // ageing stains
    if (r < 0.6) {
      final st = Paint()
        ..color = const Color(0xFFB98B4A).withValues(alpha: 0.07 * (1 - r));
      canvas.drawCircle(
        Offset(rect.left + rect.width * 0.18, rect.top + rect.height * 0.25),
        rect.height * 0.22,
        st,
      );
      canvas.drawCircle(
        Offset(rect.right - rect.width * 0.14, rect.bottom - rect.height * 0.2),
        rect.height * 0.26,
        st,
      );
    }

    // ruled lines + handwriting
    if (showText && r < 0.65) {
      final fade = (1 - r * 1.6).clamp(0.0, 1.0).toDouble();
      canvas.save();
      canvas.clipPath(body);
      canvas.translate(rect.left, rect.top);
      final rule = Paint()
        ..color = const Color(0xFF8D6E63).withValues(alpha: 0.16 * fade)
        ..strokeWidth = 1;
      for (final l in layout.lines) {
        canvas.drawLine(
          Offset(layout.pad * 0.7, layout.pad + l.baseline + 5),
          Offset(rect.width - layout.pad * 0.7, layout.pad + l.baseline + 5),
          rule,
        );
      }
      canvas.saveLayer(
        Offset.zero & rect.size,
        Paint()..color = Colors.white.withValues(alpha: fade),
      );
      canvas.translate(layout.pad, layout.pad);
      canvas.clipPath(layout.revealPath(reveal));
      layout.tp.paint(canvas, Offset.zero);
      canvas.restore();
      canvas.restore();
    }

    // border
    canvas.drawPath(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = const Color(0xFF8D6E63).withValues(alpha: 0.55),
    );

    // cylinder shading + caps + ribbon while rolling
    if (r > 0) {
      canvas.save();
      canvas.clipPath(body);
      canvas.drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.brown.withValues(alpha: 0.45 * r),
              Colors.transparent,
              Colors.white.withValues(alpha: 0.35 * r),
              Colors.transparent,
              Colors.brown.withValues(alpha: 0.5 * r),
            ],
            stops: const [0, 0.28, 0.5, 0.72, 1],
          ).createShader(rect),
      );
      canvas.restore();
    }
    if (r > 0.5) {
      final k = ((r - 0.5) * 2).clamp(0.0, 1.0).toDouble();
      for (final dx in [rect.left, rect.right]) {
        final cap = Rect.fromCenter(
          center: Offset(dx, rect.center.dy),
          width: ph * 0.5 * k,
          height: ph * 0.98,
        );
        canvas.drawOval(cap, Paint()..color = const Color(0xFFE6CF94));
        canvas.drawOval(
          cap,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = const Color(0xFF8D6E63),
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: cap.center,
            width: cap.width * 0.45,
            height: cap.height * 0.45,
          ),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1
            ..color = const Color(0xFF8D6E63).withValues(alpha: 0.7),
        );
      }
    }
    if (r > 0.82) {
      final k = ((r - 0.82) / 0.18).clamp(0.0, 1.0).toDouble();
      final rb = Rect.fromCenter(
        center: rect.center,
        width: pw * 0.075,
        height: ph * 1.12 * k,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rb, const Radius.circular(2)),
        Paint()..color = const Color(0xFFC62828),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rb.deflate(0.5), const Radius.circular(2)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = const Color(0xFF7F1D1D),
      );
    }
    if (r > 0.9) {
      final k = ((r - 0.9) / 0.1).clamp(0.0, 1.0).toDouble();
      final bw = ph * 0.30 * k;
      final cen = rect.center;
      for (final side in [-1.0, 1.0]) {
        canvas.save();
        canvas.translate(cen.dx + side * bw * 0.55, cen.dy);
        canvas.rotate(side * 0.35);
        final lr = Rect.fromCenter(center: Offset.zero, width: bw, height: bw * 0.58);
        canvas.drawOval(lr, Paint()..color = const Color(0xFFD32F2F));
        canvas.drawOval(
          lr,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1
            ..color = const Color(0xFF7F1D1D),
        );
        canvas.restore();
      }
      canvas.drawCircle(cen, bw * 0.2, Paint()..color = const Color(0xFFB71C1C));
    }
  }

  @override
  bool shouldRepaint(covariant PostPaperPainter old) => true;
}

// ════════════════════════════════════════════════════════════════════ inkwell
class PostInkwellPainter extends CustomPainter {
  const PostInkwellPainter({this.dip = 0});

  /// 0‥1: ripple when the quill is dipped.
  final double dip;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    // shadow
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w / 2, h * 0.96),
        width: w * 0.9,
        height: h * 0.12,
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.18),
    );
    // glass body
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.1, h * 0.38, w * 0.8, h * 0.58),
      Radius.circular(w * 0.22),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF1B1F3B), Color(0xFF2E3A7A), Color(0xFF151A33)],
        ).createShader(body.outerRect),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Colors.white.withValues(alpha: 0.35),
    );
    // highlight
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.2, h * 0.48, w * 0.1, h * 0.34),
        const Radius.circular(4),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.22),
    );
    // neck + opening
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.24, w * 0.44, h * 0.18),
        Radius.circular(w * 0.08),
      ),
      Paint()..color = const Color(0xFF3B4170),
    );
    final mouth = Rect.fromCenter(
      center: Offset(w / 2, h * 0.26),
      width: w * 0.40,
      height: h * 0.10,
    );
    canvas.drawOval(mouth, Paint()..color = const Color(0xFF0B0E22));
    if (dip > 0) {
      final k = Curves.easeOut.transform(dip);
      canvas.drawOval(
        Rect.fromCenter(
          center: mouth.center,
          width: mouth.width * (0.5 + k * 0.7),
          height: mouth.height * (0.5 + k * 0.7),
        ),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = const Color(0xFF9FA8DA).withValues(alpha: 1 - k),
      );
    }
  }

  @override
  bool shouldRepaint(covariant PostInkwellPainter old) => old.dip != dip;
}

// ════════════════════════════════════════════════════════════════════ map
/// An old explorer's map: stained parchment with burnt edges and fold creases, hand-inked coastlines with
/// ripples, hatched land, mountains, a ship, an ornate compass rose, a double frame, wooden rollers, a dashed
/// route and a red X that marks the spot. Pins are decorative (no real places are claimed).
/// A brass magnifier hops between the towns and settles on the X ([found]).
class PostMapPainter extends CustomPainter {
  const PostMapPainter({
    required this.search,
    required this.found,
    required this.time,
  });
  final double search; // 0‥1 magnifier travel
  final double found; // 0‥1 final X mark
  final double time;

  static const pins = <Offset>[
    Offset(0.22, 0.32),
    Offset(0.66, 0.24),
    Offset(0.78, 0.62),
    Offset(0.36, 0.72),
    Offset(0.28, 0.22),
  ];

  /// The spot Bushra finally chooses.
  static const target = Offset(0.52, 0.48);

  static Offset pinAt(Size s, Offset n) =>
      Offset(s.width * n.dx, s.height * n.dy);

  static const _sepia = Color(0xFF6D4C41);
  static const _ink = Color(0xFF5A3A24);

  Path _torn(Rect r) {
    double j(double x, double k) =>
        1.4 * math.sin(x * 0.45 + k) + 0.9 * math.sin(x * 1.7 + k * 2);
    const step = 9.0;
    final path = Path()..moveTo(r.left, r.top + j(0, 1));
    for (var x = r.left; x <= r.right; x += step) {
      path.lineTo(x, r.top + j(x, 1));
    }
    for (var y = r.top; y <= r.bottom; y += step) {
      path.lineTo(r.right + j(y, 2), y);
    }
    for (var x = r.right; x >= r.left; x -= step) {
      path.lineTo(x, r.bottom + j(x, 3));
    }
    for (var y = r.bottom; y >= r.top; y -= step) {
      path.lineTo(r.left + j(y, 4), y);
    }
    return path..close();
  }

  Path _blob(double w, double h, List<double> p) => Path()
    ..moveTo(w * p[0], h * p[1])
    ..cubicTo(w * p[2], h * p[3], w * p[4], h * p[5], w * p[6], h * p[7])
    ..cubicTo(w * p[8], h * p[9], w * p[10], h * p[11], w * p[12], h * p[13])
    ..cubicTo(w * p[14], h * p[15], w * p[16], h * p[17], w * p[0], h * p[1]);

  static const _lands = <List<double>>[
    [.08, .30, .15, .18, .35, .16, .40, .30, .44, .42, .30, .52, .20, .50, .10, .48, .04, .40],
    [.50, .22, .60, .12, .82, .15, .90, .30, .95, .42, .84, .55, .72, .52, .60, .50, .52, .40],
    [.22, .60, .30, .55, .46, .60, .48, .72, .50, .84, .36, .90, .26, .84, .16, .78, .14, .66],
    [.60, .66, .68, .60, .84, .66, .86, .76, .88, .86, .74, .90, .66, .84, .58, .80, .54, .72],
  ];

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final u = (math.min(w, h) / 300).clamp(0.6, 1.6).toDouble();
    final sheet = Rect.fromLTWH(0, h * 0.04, w, h * 0.92);
    final paper = _torn(sheet);

    canvas.drawPath(
      paper.shift(const Offset(0, 6)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.30)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );
    canvas.drawPath(
      paper,
      Paint()
        ..shader = const RadialGradient(
          radius: 0.9,
          colors: [Color(0xFFF6E5B8), Color(0xFFEBD49A), Color(0xFFD2AC6C)],
          stops: [0, 0.6, 1],
        ).createShader(sheet),
    );

    canvas.save();
    canvas.clipPath(paper);

    // age stains
    void stain(Offset o, double r, double a) => canvas.drawCircle(
      o,
      r,
      Paint()..color = const Color(0xFF9A6B2F).withValues(alpha: a),
    );
    stain(Offset(w * 0.18, h * 0.20), h * 0.16, 0.06);
    stain(Offset(w * 0.74, h * 0.80), h * 0.20, 0.07);
    stain(Offset(w * 0.90, h * 0.18), h * 0.10, 0.05);
    stain(Offset(w * 0.40, h * 0.55), h * 0.12, 0.04);

    // graticule + rhumb lines
    final grid = Paint()
      ..color = _sepia.withValues(alpha: 0.12)
      ..strokeWidth = 0.8 * u;
    for (var i = 1; i < 7; i++) {
      canvas.drawLine(Offset(w * i / 7, 0), Offset(w * i / 7, h), grid);
      canvas.drawLine(Offset(0, h * i / 7), Offset(w, h * i / 7), grid);
    }
    final rhumb = Paint()
      ..color = _sepia.withValues(alpha: 0.10)
      ..strokeWidth = 0.7 * u;
    for (final c0 in [Offset(w * 0.86, h * 0.80), Offset(w * 0.16, h * 0.18)]) {
      for (var i = 0; i < 16; i++) {
        final a = i * math.pi / 8;
        canvas.drawLine(c0, c0 + Offset(math.cos(a), math.sin(a)) * (w + h), rhumb);
      }
    }

    // frame
    final f1 = sheet.deflate(w * 0.025), f2 = sheet.deflate(w * 0.025 + 4 * u);
    canvas.drawRect(
      f1,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2 * u
        ..color = _sepia.withValues(alpha: 0.7),
    );
    canvas.drawRect(
      f2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8 * u
        ..color = _sepia.withValues(alpha: 0.5),
    );
    for (final c0 in [f1.topLeft, f1.topRight, f1.bottomLeft, f1.bottomRight]) {
      canvas.drawCircle(c0, 3.2 * u, Paint()..color = _sepia.withValues(alpha: 0.8));
    }

    // land: sea ripples → tint → hatching → coast line
    for (final raw in _lands) {
      final land = _blob(w, h, raw);
      for (final (wd, al) in [(14.0, 0.05), (8.0, 0.07)]) {
        canvas.drawPath(
          land,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = wd * u
            ..strokeJoin = StrokeJoin.round
            ..color = _sepia.withValues(alpha: al),
        );
      }
      canvas.drawPath(land, Paint()..color = const Color(0xFFC9A25D).withValues(alpha: 0.42));
      canvas.save();
      canvas.clipPath(land);
      final hatch = Paint()
        ..color = _sepia.withValues(alpha: 0.14)
        ..strokeWidth = 0.9 * u;
      for (var x = -h; x < w; x += 7 * u) {
        canvas.drawLine(Offset(x, h), Offset(x + h, 0), hatch);
      }
      canvas.restore();
      canvas.drawPath(
        land,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5 * u
          ..strokeJoin = StrokeJoin.round
          ..color = _ink.withValues(alpha: 0.8),
      );
    }

    // mountains, waves, ship
    for (final m in const [
      Offset(.20, .40), Offset(.25, .36), Offset(.31, .42),
      Offset(.78, .24), Offset(.83, .30), Offset(.72, .44),
      Offset(.28, .80), Offset(.78, .74),
    ]) {
      _mountain(canvas, pinAt(s, m), 9 * u);
    }
    for (final o in const [Offset(.47, .11), Offset(.06, .58), Offset(.58, .56), Offset(.94, .70), Offset(.10, .92)]) {
      _wave(canvas, pinAt(s, o), 8 * u);
    }
    _ship(canvas, pinAt(s, const Offset(0.09, 0.74)), 11 * u);
    _rose(canvas, Offset(w * 0.86, h * 0.80), math.min(w, h) * 0.085);

    // route (dashed) + towns
    final sequence = [...pins, target];
    final seqPts = sequence.map((n) => pinAt(s, n)).toList();
    final travel = search * (seqPts.length - 1);
    final idx = travel.floor().clamp(0, seqPts.length - 2);
    final local = Curves.easeInOut.transform((travel - idx).clamp(0.0, 1.0).toDouble());
    final mag = Offset.lerp(seqPts[idx], seqPts[idx + 1], local)!;
    final route = Paint()
      ..color = const Color(0xFF8B2E22).withValues(alpha: 0.85)
      ..strokeWidth = 1.9 * u
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i <= idx; i++) {
      _dashed(canvas, seqPts[i], i == idx ? mag : seqPts[i + 1], route, 6 * u, 5 * u);
    }
    for (var i = 0; i < pins.length; i++) {
      _town(canvas, seqPts[i], 4.2 * u, i <= idx || search >= 1);
    }

    // the red X
    final tp = seqPts.last;
    if (found > 0) {
      final k = Curves.easeOut.transform(found);
      for (var i = 0; i < 2; i++) {
        final pk = (time * 0.9 + i * 0.5) % 1.0;
        canvas.drawCircle(
          tp,
          (10 + pk * 26) * u * k,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2 * u
            ..color = const Color(0xFFB3261E).withValues(alpha: (1 - pk) * 0.6 * k),
        );
      }
      final r = 9 * u * k;
      final x = Paint()
        ..color = const Color(0xFFB3261E)
        ..strokeWidth = 4.4 * u
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(tp + Offset(-r, -r), tp + Offset(r, r), x);
      canvas.drawLine(tp + Offset(r, -r), tp + Offset(-r, r), x);
    }

    // brass magnifier
    if (found < 1) {
      final mr = 13 * u;
      canvas.drawLine(
        mag + Offset(mr * 0.72, mr * 0.72),
        mag + Offset(mr * 1.75, mr * 1.75),
        Paint()
          ..color = const Color(0xFF4E342E)
          ..strokeWidth = mr * 0.36
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(mag, mr, Paint()..color = Colors.white.withValues(alpha: 0.22));
      canvas.drawCircle(
        mag,
        mr,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = mr * 0.26
          ..color = const Color(0xFFB8862B),
      );
      canvas.drawArc(
        Rect.fromCircle(center: mag, radius: mr * 0.68),
        math.pi * 1.05,
        math.pi * 0.45,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = mr * 0.12
          ..strokeCap = StrokeCap.round
          ..color = Colors.white.withValues(alpha: 0.7),
      );
    }

    // fold creases
    for (final dx in [w * 0.5]) {
      canvas.drawLine(Offset(dx, 0), Offset(dx, h), Paint()..color = Colors.black.withValues(alpha: 0.08)..strokeWidth = 1.4);
      canvas.drawLine(Offset(dx + 1.6, 0), Offset(dx + 1.6, h), Paint()..color = Colors.white.withValues(alpha: 0.18)..strokeWidth = 1.2);
    }
    canvas.drawLine(Offset(0, h * 0.5), Offset(w, h * 0.5), Paint()..color = Colors.black.withValues(alpha: 0.07)..strokeWidth = 1.4);
    canvas.drawLine(Offset(0, h * 0.5 + 1.6), Offset(w, h * 0.5 + 1.6), Paint()..color = Colors.white.withValues(alpha: 0.16)..strokeWidth = 1.2);

    // burnt edges
    canvas.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = const RadialGradient(
          radius: 1.0,
          colors: [Color(0x00000000), Color(0x00000000), Color(0x665D3A1A)],
          stops: [0, 0.68, 1],
        ).createShader(Offset.zero & s),
    );
    canvas.restore();

    // wooden rollers
    for (final y in [h * 0.04, h * 0.96]) {
      final r = Rect.fromLTWH(-6, y - 6, w + 12, 12);
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(6)),
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF9A6A3A), Color(0xFFD1A06A), Color(0xFF6F4524)],
          ).createShader(r),
      );
      for (final x in [r.left, r.right]) {
        canvas.drawCircle(Offset(x, y), 7.5, Paint()..color = const Color(0xFF5D3A1A));
        canvas.drawCircle(Offset(x, y), 4, Paint()..color = const Color(0xFFB8862B));
      }
    }
  }

  void _dashed(Canvas c, Offset a, Offset b, Paint p, double dash, double gap) {
    final d = b - a;
    final len = d.distance;
    if (len < 1) return;
    final dir = d / len;
    var t = 0.0;
    while (t < len) {
      final e = math.min(t + dash, len);
      c.drawLine(a + dir * t, a + dir * e, p);
      t += dash + gap;
    }
  }

  void _town(Canvas c, Offset p, double r, bool visited) {
    c.drawCircle(
      p,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.5
        ..color = _ink.withValues(alpha: visited ? 0.9 : 0.5),
    );
    c.drawCircle(p, r * 0.38, Paint()..color = visited ? const Color(0xFF8B2E22) : _ink.withValues(alpha: 0.4));
  }

  void _mountain(Canvas c, Offset p, double s) {
    final tri = Path()
      ..moveTo(p.dx - s, p.dy)
      ..lineTo(p.dx, p.dy - s * 1.2)
      ..lineTo(p.dx + s, p.dy)
      ..close();
    c.drawPath(tri, Paint()..color = const Color(0xFFE8D3A0).withValues(alpha: 0.9));
    c.drawPath(
      Path()
        ..moveTo(p.dx, p.dy - s * 1.2)
        ..lineTo(p.dx + s, p.dy)
        ..lineTo(p.dx + s * 0.1, p.dy)
        ..close(),
      Paint()..color = _sepia.withValues(alpha: 0.35),
    );
    c.drawPath(
      tri,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.1
        ..strokeJoin = StrokeJoin.round
        ..color = _ink.withValues(alpha: 0.85),
    );
  }

  void _wave(Canvas c, Offset p, double s) {
    final path = Path()
      ..moveTo(p.dx - s, p.dy)
      ..quadraticBezierTo(p.dx - s * 0.5, p.dy - s * 0.6, p.dx, p.dy)
      ..quadraticBezierTo(p.dx + s * 0.5, p.dy - s * 0.6, p.dx + s, p.dy);
    c.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.14
        ..strokeCap = StrokeCap.round
        ..color = _sepia.withValues(alpha: 0.5),
    );
  }

  void _ship(Canvas c, Offset p, double s) {
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.1
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = _ink;
    final hull = Path()
      ..moveTo(p.dx - s, p.dy)
      ..lineTo(p.dx + s, p.dy)
      ..lineTo(p.dx + s * 0.6, p.dy + s * 0.5)
      ..lineTo(p.dx - s * 0.6, p.dy + s * 0.5)
      ..close();
    c.drawPath(hull, Paint()..color = const Color(0xFF8D6E63).withValues(alpha: 0.7));
    c.drawPath(hull, stroke);
    c.drawLine(Offset(p.dx, p.dy), Offset(p.dx, p.dy - s * 1.9), stroke);
    for (final (dx, sz) in [(-0.0, 1.0), (0.0, 0.7)]) {
      final top = p.dy - s * 1.8 + (sz == 1.0 ? 0 : s * 0.1);
      final sail = Path()
        ..moveTo(p.dx + s * 0.08, top)
        ..quadraticBezierTo(p.dx + s * 0.9 * sz + dx, top + s * 0.7, p.dx + s * 0.08, top + s * (sz == 1.0 ? 1.5 : 1.1))
        ..close();
      c.drawPath(sail, Paint()..color = const Color(0xFFFFF3D6));
      c.drawPath(sail, stroke);
    }
  }

  void _rose(Canvas c, Offset o, double r) {
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..color = _sepia.withValues(alpha: 0.7);
    c.drawCircle(o, r * 1.18, ring..strokeWidth = 1.4);
    c.drawCircle(o, r * 1.06, ring..strokeWidth = 0.7);
    void points(int n, double len, double wid, double rot, double alpha) {
      for (var i = 0; i < n; i++) {
        final a = rot + i * 2 * math.pi / n;
        final dir = Offset(math.cos(a), math.sin(a));
        final nrm = Offset(-dir.dy, dir.dx);
        final tip = o + dir * len;
        final l = o + nrm * wid, rr = o - nrm * wid;
        c.drawPath(Path()..moveTo(tip.dx, tip.dy)..lineTo(l.dx, l.dy)..lineTo(o.dx, o.dy)..close(), Paint()..color = _ink.withValues(alpha: alpha));
        c.drawPath(Path()..moveTo(tip.dx, tip.dy)..lineTo(rr.dx, rr.dy)..lineTo(o.dx, o.dy)..close(), Paint()..color = const Color(0xFFF2DFB0).withValues(alpha: 0.95));
        c.drawPath(
          Path()..moveTo(tip.dx, tip.dy)..lineTo(l.dx, l.dy)..lineTo(rr.dx, rr.dy)..close(),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.7
            ..color = _ink.withValues(alpha: 0.7),
        );
      }
    }

    points(8, r * 0.78, r * 0.12, -math.pi / 4, 0.55);
    points(4, r * 1.0, r * 0.16, -math.pi / 2, 0.95);
    c.drawCircle(o, r * 0.1, Paint()..color = _ink);
    // north mark
    final n = Path()
      ..moveTo(o.dx, o.dy - r * 1.55)
      ..lineTo(o.dx - r * 0.14, o.dy - r * 1.22)
      ..lineTo(o.dx + r * 0.14, o.dy - r * 1.22)
      ..close();
    c.drawPath(n, Paint()..color = _ink);
  }

  @override
  bool shouldRepaint(covariant PostMapPainter old) => true;
}

/// Golden sparkles trailing behind the flying bird.
class PostTrailPainter extends CustomPainter {
  const PostTrailPainter({required this.points, required this.alpha});

  /// Newest first.
  final List<Offset> points;
  final double alpha;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < points.length; i++) {
      final k = 1 - i / points.length;
      final a = (alpha * k * 0.9).clamp(0.0, 1.0).toDouble();
      if (a <= 0) continue;
      final p = Paint()..color = const Color(0xFFFFE082).withValues(alpha: a);
      final o =
          points[i] + Offset(math.sin(i * 2.3) * 5, math.cos(i * 1.7) * 5);
      canvas.drawCircle(o, 1.5 + 3.2 * k, p);
    }
  }

  @override
  bool shouldRepaint(covariant PostTrailPainter old) => true;
}
