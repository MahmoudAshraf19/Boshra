import 'dart:math' as math;
import 'dart:ui' as ui;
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
    Color(0xFF1F2F6A),
    Color(0xFF5566AE),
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

  /// The clock's sky – but in dark mode it never gets brighter than a moonlit night, so the screen
  /// does not flash a daylight sky at someone using the app in dark mode.
  static PostSky forTheme(DateTime now, bool dark) {
    final s = at(now);
    if (!dark || s.night >= 0.75) return s;
    final m = _lerp(s, _night, 0.62);
    return PostSky(m.top, m.mid, m.bottom, 0.8);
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

  static const lightInk = Color(0xFF3B2A1A);

  static PostPaperLayout compute({
    required String text,
    required bool rtl,
    required double width,
    required double maxHeight,
    Color ink = lightInk,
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
    this.dark = false,
  });
  final PostPaperLayout layout;
  final double reveal;
  final double roll;
  final bool showText;

  /// Aged, dim paper for dark mode.
  final bool dark;

  @override
  void paint(Canvas canvas, Size s) {
    final r = ease(roll);
    final w = s.width, h = s.height;
    final rolledH = math.min(
      h * 0.6,
      w * 0.27,
    ); // a fat little scroll, not a stick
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
        ).createShader(rect)
        ..colorFilter = dark
            ? const ColorFilter.mode(Color(0x99231A10), BlendMode.srcATop)
            : null,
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
        ..color = (dark ? const Color(0xFFD7C3A0) : const Color(0xFF8D6E63))
            .withValues(alpha: (dark ? 0.12 : 0.16) * fade)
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
        ..color = (dark ? const Color(0xFFBFA67E) : const Color(0xFF8D6E63))
            .withValues(alpha: dark ? 0.4 : 0.55),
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
      final capEdge = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = const Color(0xFF8D6E63);
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = const Color(0xFF8D6E63).withValues(alpha: 0.7);
      for (final sgn in [-1.0, 1.0]) {
        final cx = rect.center.dx + sgn * (pw / 2 - ph * 0.30);
        final cap = Rect.fromCenter(
          center: Offset(cx, rect.center.dy),
          width: ph * 0.52 * k,
          height: ph * 0.94,
        );
        canvas.drawOval(
          cap,
          Paint()
            ..shader =
                const RadialGradient(
                  colors: [Color(0xFFF8EBC7), Color(0xFFD8BC80)],
                ).createShader(
                  Rect.fromCircle(center: cap.center, radius: ph * 0.5),
                )
            ..colorFilter = dark
                ? const ColorFilter.mode(Color(0x99231A10), BlendMode.srcATop)
                : null,
        );
        canvas.drawOval(cap, capEdge);
        canvas.drawOval(
          Rect.fromCenter(
            center: cap.center,
            width: cap.width * 0.58,
            height: cap.height * 0.60,
          ),
          ring,
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: cap.center,
            width: cap.width * 0.19,
            height: cap.height * 0.21,
          ),
          ring,
        );
      }
    }
    if (r > 0.82) {
      final k = ((r - 0.82) / 0.18).clamp(0.0, 1.0).toDouble();
      canvas.save();
      canvas.translate(rect.center.dx, rect.center.dy);
      canvas.scale(k);
      paintRibbonBow(canvas, ph / 0.19, ph);
      canvas.restore();
    }
  }

  /// The red ribbon band, its bow and the golden wax seal – identical to the scroll Bushra holds
  /// ([w] = the bird's size equivalent, [sh] = the scroll's thickness). Drawn around (0, 0).
  static void paintRibbonBow(Canvas c, double w, double sh) {
    final band = Rect.fromLTWH(-w * 0.034, -sh * 0.55, w * 0.068, sh * 1.10);
    c.drawRect(
      band,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFE05A5A), Color(0xFFC62828), Color(0xFF9E1B1B)],
        ).createShader(band),
    );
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
    final seal = Rect.fromCircle(center: Offset.zero, radius: w * 0.034);
    c.drawCircle(
      Offset.zero,
      w * 0.034,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.2, -0.25),
          colors: [Color(0xFFFFE082), Color(0xFFE0A526), Color(0xFFB77A12)],
        ).createShader(seal),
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
/// An old parchment map of imaginary islands: aged paper with folds and stains, coast water-lines, mountains and
/// trees, ships, a compass rose, a dashed route and "X" marks. Nothing on it claims a real place – Bushra only
/// "searches" for a heart to receive the letter: a brass looking-glass hops between the marks and settles on the big red X.
class PostMapPainter extends CustomPainter {
  const PostMapPainter({
    required this.search,
    required this.found,
    required this.time,
    this.dark = false,
  });

  /// 0‥1: the looking-glass travels through the marks.
  final double search;

  /// 0‥1: the final X appears and pulses.
  final double found;
  final double time;
  final bool dark;

  /// The marks the glass visits, then [target] (normalised to the map's size).
  static const pins = <Offset>[
    Offset(0.24, 0.31),
    Offset(0.70, 0.26),
    Offset(0.76, 0.66),
    Offset(0.30, 0.70),
  ];

  /// The mark Bushra finally chooses.
  static const target = Offset(0.52, 0.48);

  static Offset pinAt(Size s, Offset n) =>
      Offset(s.width * n.dx, s.height * n.dy);

  // cx, cy, rx, ry (normalised), seed
  static const _islands = <(double, double, double, double, int)>[
    (0.27, 0.31, 0.20, 0.15, 1),
    (0.73, 0.27, 0.17, 0.12, 2),
    (0.30, 0.71, 0.17, 0.13, 3),
    (0.74, 0.67, 0.19, 0.13, 4),
    (0.52, 0.48, 0.075, 0.055, 5),
  ];

  static const _ink = Color(0xFF5A3E22);
  static const _red = Color(0xFFB23A48);

  /// Deterministic pseudo-random 0‥1 (the same map every time).
  static double _h(double n) {
    final x = math.sin(n * 12.9898) * 43758.5453;
    return x - x.floorToDouble();
  }

  static Path _smooth(List<Offset> pts) {
    final n = pts.length;
    final p = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (var i = 0; i < n; i++) {
      final p0 = pts[(i - 1 + n) % n],
          p1 = pts[i],
          p2 = pts[(i + 1) % n],
          p3 = pts[(i + 2) % n];
      final c1 = p1 + (p2 - p0) / 6, c2 = p2 - (p3 - p1) / 6;
      p.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }
    return p..close();
  }

  static List<Offset> _islandPts(
    (double, double, double, double, int) isl,
    Size s, [
    double scale = 1,
  ]) {
    final (cx, cy, rx, ry, seed) = isl;
    const n = 34;
    final a = _h(seed * 1.1) * 6.28,
        b = _h(seed * 2.3) * 6.28,
        c = _h(seed * 3.7) * 6.28;
    final pts = <Offset>[];
    for (var i = 0; i < n; i++) {
      final t = 2 * math.pi * i / n;
      final r =
          1 +
          0.20 * math.sin(3 * t + a) +
          0.13 * math.sin(5 * t + b) +
          0.07 * math.sin(9 * t + c) +
          0.06 * (_h(i + seed * 17.0) - 0.5);
      pts.add(
        Offset(
          (cx + rx * r * math.cos(t) * scale) * s.width,
          (cy + ry * r * math.sin(t) * scale) * s.height,
        ),
      );
    }
    return pts;
  }

  static void _dash(Canvas c, Path path, Paint paint, double on, double off) {
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        c.drawPath(m.extractPath(d, math.min(d + on, m.length)), paint);
        d += on + off;
      }
    }
  }

  static Paint _stroke(
    Color color,
    double w, {
    StrokeCap cap = StrokeCap.butt,
  }) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = w
    ..strokeCap = cap
    ..color = color;

  static ui.Picture? _under, _over;
  static String _cacheKey = '';

  static ui.Picture _record(
    Size s,
    bool dark,
    void Function(Canvas, Size, bool) draw,
  ) {
    final rec = ui.PictureRecorder();
    draw(Canvas(rec), s, dark);
    return rec.endRecording();
  }

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final card = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, h * 0.03, w, h * 0.94),
      const Radius.circular(8),
    );

    // shadow + aged paper
    canvas.drawRRect(
      card.shift(const Offset(0, 6)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );
    canvas.drawRRect(
      card,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF3E3B8), Color(0xFFE8D09A), Color(0xFFDEC086)],
          stops: [0, 0.5, 1],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    // the static layers are recorded once per size/theme and replayed (cheap per frame)
    final key = '${w.round()}x${h.round()}|$dark';
    if (_cacheKey != key) {
      _under = _record(s, dark, _paintUnder);
      _over = _record(s, dark, _paintOver);
      _cacheKey = key;
    }

    canvas.save();
    canvas.clipRRect(card);
    canvas.drawPicture(_under!);

    // route + marks
    final pts = [for (final p in pins) pinAt(s, p), pinAt(s, target)];
    final travel = search.clamp(0.0, 1.0) * (pts.length - 1);
    final idx = travel.floor().clamp(0, pts.length - 2).toInt();
    final local = Curves.easeInOut.transform(
      (travel - idx).clamp(0.0, 1.0).toDouble(),
    );
    final mag = Offset.lerp(pts[idx], pts[idx + 1], local)!;
    final route = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (var i = 1; i <= idx; i++) {
      route.lineTo(pts[i].dx, pts[i].dy);
    }
    route.lineTo(mag.dx, mag.dy);
    _dash(
      canvas,
      route,
      _stroke(_red.withValues(alpha: 0.85), 1.8, cap: StrokeCap.round),
      6,
      5,
    );
    for (var i = 0; i < pts.length - 1; i++) {
      final done = i <= idx || search >= 1;
      final col = done ? _red : _ink.withValues(alpha: 0.45);
      final p = pts[i];
      canvas.drawLine(
        Offset(p.dx - 4, p.dy - 4),
        Offset(p.dx + 4, p.dy + 4),
        _stroke(col, 2.2, cap: StrokeCap.round),
      );
      canvas.drawLine(
        Offset(p.dx + 4, p.dy - 4),
        Offset(p.dx - 4, p.dy + 4),
        _stroke(col, 2.2, cap: StrokeCap.round),
      );
    }
    final tp = pts.last;
    if (found > 0) {
      final k = Curves.easeOut.transform(found.clamp(0.0, 1.0).toDouble());
      for (var i = 0; i < 2; i++) {
        final pk = (time * 0.9 + i * 0.5) % 1.0;
        canvas.drawCircle(
          tp,
          (6 + pk * 26) * k,
          _stroke(
            const Color(0xFFFFB300).withValues(alpha: (1 - pk) * 0.7 * k),
            2,
          ),
        );
      }
      final sz = 8 + 4 * k;
      final x = _stroke(const Color(0xFFC62828), 3.6, cap: StrokeCap.round);
      canvas.drawLine(
        Offset(tp.dx - sz, tp.dy - sz),
        Offset(tp.dx + sz, tp.dy + sz),
        x,
      );
      canvas.drawLine(
        Offset(tp.dx + sz, tp.dy - sz),
        Offset(tp.dx - sz, tp.dy + sz),
        x,
      );
      canvas.drawCircle(tp, 3, Paint()..color = const Color(0xFFFFF176));
    }
    if (found < 1) _glass(canvas, mag);

    canvas.drawPicture(_over!);
    canvas.restore();

    // the rods the map is rolled on
    for (final y in [h * 0.03, h * 0.97 - 12]) {
      final r = Rect.fromLTWH(-5, y - 2, w + 10, 14);
      final rr = RRect.fromRectAndRadius(r, const Radius.circular(7));
      canvas.drawRRect(
        rr,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFD9BC7C), Color(0xFFF7E8BF), Color(0xFFB8955A)],
          ).createShader(r),
      );
      canvas.drawRRect(rr, _stroke(const Color(0xFF8D6E63), 1));
    }
  }

  static void _paintUnder(Canvas canvas, Size s, bool dark) {
    final w = s.width, h = s.height;
    // stains
    for (var i = 0; i < 9; i++) {
      final x = _h(i * 3.1) * w,
          y = _h(i * 5.7) * h,
          r = (0.05 + _h(i * 7.3) * 0.12) * math.min(w, h);
      canvas.drawCircle(
        Offset(x, y),
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFF9A6B2F).withValues(alpha: 0.16),
              const Color(0x009A6B2F),
            ],
          ).createShader(Rect.fromCircle(center: Offset(x, y), radius: r)),
      );
    }

    // graticule + rhumb lines from the compass rose
    final grid = _stroke(_ink.withValues(alpha: 0.13), 0.6);
    for (var i = 1; i < 6; i++) {
      final y = h * i / 6, x = w * i / 6;
      canvas.drawPath(
        Path()
          ..moveTo(0, y)
          ..quadraticBezierTo(w / 2, y + (i - 3) * 5, w, y),
        grid,
      );
      canvas.drawPath(
        Path()
          ..moveTo(x, 0)
          ..quadraticBezierTo(x + (i - 3) * 5, h / 2, x, h),
        grid,
      );
    }
    final rose = Offset(w * 0.86, h * 0.84);
    final rhumb = _stroke(_ink.withValues(alpha: 0.12), 0.6);
    for (var k = 0; k < 16; k++) {
      final a = k * math.pi / 8;
      _dash(
        canvas,
        Path()
          ..moveTo(rose.dx, rose.dy)
          ..lineTo(
            rose.dx + math.cos(a) * w * 1.4,
            rose.dy + math.sin(a) * w * 1.4,
          ),
        rhumb,
        6,
        5,
      );
    }

    // sea waves
    for (var i = 0; i < 26; i++) {
      final x = _h(i * 2.7 + 1) * w,
          y = _h(i * 4.1 + 2) * h,
          sz = 4 + _h(i.toDouble()) * 3;
      canvas.drawPath(
        Path()
          ..moveTo(x - sz, y)
          ..quadraticBezierTo(x - sz * 0.5, y - sz * 0.45, x, y)
          ..quadraticBezierTo(x + sz * 0.5, y + sz * 0.45, x + sz, y),
        _stroke(_ink.withValues(alpha: 0.35), 0.9, cap: StrokeCap.round),
      );
    }

    // coast water-lines, then the islands
    for (final isl in _islands) {
      for (final e in const [(1.16, 0.11), (1.10, 0.19), (1.05, 0.32)]) {
        canvas.drawPath(
          _smooth(_islandPts(isl, s, e.$1)),
          _stroke(_ink.withValues(alpha: e.$2), 0.9),
        );
      }
    }
    for (final isl in _islands) {
      final path = _smooth(_islandPts(isl, s));
      final cx = isl.$1 * w,
          cy = isl.$2 * h,
          rad = math.max(isl.$3 * w, isl.$4 * h) * 1.2;
      canvas.drawPath(
        path,
        Paint()
          ..shader = const RadialGradient(
            colors: [Color(0xFFE9D3A0), Color(0xFFCFAE72)],
          ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: rad)),
      );
      canvas.save();
      canvas.clipPath(path);
      canvas.drawPath(
        path,
        _stroke(const Color(0xFF7A5226).withValues(alpha: 0.30), 9)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      canvas.restore();
      canvas.drawPath(path, _stroke(_ink, 1.5));
      // mountains and trees
      final count = 2 + isl.$5 % 3 + (isl.$3 > 0.15 ? 1 : 0);
      for (var j = 0; j < count; j++) {
        final ang = _h(isl.$5 * 9.0 + j) * 6.28,
            rr = 0.45 * _h(isl.$5 * 5.0 + j * 2) + 0.1;
        final x = cx + math.cos(ang) * isl.$3 * w * rr,
            y = cy + math.sin(ang) * isl.$4 * h * rr;
        if (j.isEven) {
          _mountain(canvas, x, y + 3, 5 + _h(j + isl.$5.toDouble()) * 3);
        } else {
          _tree(canvas, x, y, 4.2);
        }
      }
    }

    // ships, compass rose
    _ship(canvas, w * 0.50, h * 0.86, 7);
    _ship(canvas, w * 0.90, h * 0.46, 5.5);
    _compass(canvas, rose, math.min(w, h) * 0.075);
  }

  static void _paintOver(Canvas canvas, Size s, bool dark) {
    final w = s.width, h = s.height;
    // aged edges + folds
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 0.78,
          colors: [
            const Color(0x006B4A22),
            const Color(0xFF6B4A22).withValues(alpha: 0.42),
          ],
          stops: const [0.55, 1],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );
    final crease = _stroke(
      const Color(0xFF4A2F12).withValues(alpha: 0.10),
      1.2,
    );
    final lift = _stroke(Colors.white.withValues(alpha: 0.14), 1);
    for (final x in [w / 3, 2 * w / 3]) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), crease);
      canvas.drawLine(Offset(x + 1.3, 0), Offset(x + 1.3, h), lift);
    }
    canvas.drawLine(Offset(0, h / 2), Offset(w, h / 2), crease);
    canvas.drawLine(Offset(0, h / 2 + 1.3), Offset(w, h / 2 + 1.3), lift);

    // frame: double rule + chequered ticks + corner studs
    const m = 7.0;
    final top = h * 0.03 + m, bottom = h * 0.97 - m;
    canvas.drawRect(Rect.fromLTRB(m, top, w - m, bottom), _stroke(_ink, 2));
    canvas.drawRect(
      Rect.fromLTRB(m + 4, top + 4, w - m - 4, bottom - 4),
      _stroke(_ink, 0.8),
    );
    const seg = 10.0;
    for (var x = m + 4, i = 0; x < w - m - 4 - seg; x += seg, i++) {
      if (i.isEven) {
        canvas.drawRect(
          Rect.fromLTWH(x, top + 0.5, seg, 3),
          Paint()..color = _ink,
        );
        canvas.drawRect(
          Rect.fromLTWH(x, bottom - 3.5, seg, 3),
          Paint()..color = _ink,
        );
      }
    }
    for (final c in [
      Offset(m, top),
      Offset(w - m, top),
      Offset(m, bottom),
      Offset(w - m, bottom),
    ]) {
      canvas.drawCircle(c, 4.2, Paint()..color = const Color(0xFFF3E3B8));
      canvas.drawCircle(c, 4.2, _stroke(_ink, 1.2));
      canvas.drawCircle(c, 1.6, Paint()..color = _red);
    }
    if (dark)
      canvas.drawRect(
        Rect.fromLTWH(0, 0, w, h),
        Paint()..color = Colors.black.withValues(alpha: 0.30),
      );
  }

  // ── symbols ─────────────────────────────────────────────────────────────
  static void _mountain(Canvas c, double x, double y, double s) {
    final p = Path()
      ..moveTo(x - s, y)
      ..lineTo(x, y - s * 1.25)
      ..lineTo(x + s, y)
      ..close();
    c.drawPath(p, Paint()..color = const Color(0xFFE4CD9A));
    c.drawPath(
      Path()
        ..moveTo(x, y - s * 1.25)
        ..lineTo(x + s, y)
        ..lineTo(x + s * 0.1, y)
        ..close(),
      Paint()..color = Colors.black.withValues(alpha: 0.18),
    );
    c.drawPath(p, _stroke(_ink, 1));
  }

  static void _tree(Canvas c, double x, double y, double s) {
    c.drawLine(Offset(x, y), Offset(x, y + s * 0.9), _stroke(_ink, 1));
    c.drawCircle(
      Offset(x, y - s * 0.1),
      s * 0.55,
      Paint()..color = const Color(0xFF6F7A3A).withValues(alpha: 0.8),
    );
    c.drawCircle(Offset(x, y - s * 0.1), s * 0.55, _stroke(_ink, 0.8));
  }

  static void _ship(Canvas c, double x, double y, double s) {
    final hull = Path()
      ..moveTo(x - s, y)
      ..quadraticBezierTo(x, y + s * 0.55, x + s, y)
      ..lineTo(x + s * 0.7, y - s * 0.12)
      ..lineTo(x - s * 0.7, y - s * 0.12)
      ..close();
    c.drawPath(hull, Paint()..color = const Color(0xFF6D4C41));
    c.drawLine(
      Offset(x, y - s * 0.1),
      Offset(x, y - s * 1.7),
      _stroke(_ink, 1.2),
    );
    final sail = Path()
      ..moveTo(x + 2, y - s * 1.6)
      ..quadraticBezierTo(x + s * 0.95, y - s * 0.9, x + 2, y - s * 0.3)
      ..close();
    c.drawPath(sail, Paint()..color = const Color(0xFFFFF6DD));
    c.drawPath(sail, _stroke(_ink, 0.9));
    final sail2 = Path()
      ..moveTo(x - 2, y - s * 1.4)
      ..quadraticBezierTo(x - s * 0.8, y - s * 0.9, x - 2, y - s * 0.3)
      ..close();
    c.drawPath(sail2, Paint()..color = const Color(0xFFF3E3BA));
    c.drawPath(sail2, _stroke(_ink, 0.9));
    c.drawLine(
      Offset(x, y - s * 1.7),
      Offset(x + s * 0.45, y - s * 1.55),
      _stroke(_red, 1.4),
    );
  }

  static void _compass(Canvas c, Offset o, double r) {
    c.drawCircle(o, r * 1.18, _stroke(_ink, 0.9));
    c.drawCircle(o, r * 0.92, _stroke(_ink, 0.6));
    for (var i = 0; i < 16; i++) {
      final a = -math.pi / 2 + i * math.pi / 8;
      final long = i % 4 == 0, mid = i % 2 == 0;
      final rr = r * (long ? 1.0 : (mid ? 0.72 : 0.5));
      final wd = long ? 0.16 : 0.12;
      final tip = Offset(o.dx + math.cos(a) * rr, o.dy + math.sin(a) * rr);
      final l = Path()
        ..moveTo(o.dx, o.dy)
        ..lineTo(
          o.dx + math.cos(a - wd) * rr * 0.42,
          o.dy + math.sin(a - wd) * rr * 0.42,
        )
        ..lineTo(tip.dx, tip.dy)
        ..close();
      final rgt = Path()
        ..moveTo(o.dx, o.dy)
        ..lineTo(
          o.dx + math.cos(a + wd) * rr * 0.42,
          o.dy + math.sin(a + wd) * rr * 0.42,
        )
        ..lineTo(tip.dx, tip.dy)
        ..close();
      c.drawPath(l, Paint()..color = long ? _ink : const Color(0xFF8D6E63));
      c.drawPath(rgt, Paint()..color = const Color(0xFFF7E8BF));
      c.drawPath(l, _stroke(_ink, 0.5));
      c.drawPath(rgt, _stroke(_ink, 0.5));
    }
    c.drawCircle(o, r * 0.09, Paint()..color = _red);
    final fleur = Path()
      ..moveTo(o.dx, o.dy - r * 1.32)
      ..quadraticBezierTo(
        o.dx - r * 0.16,
        o.dy - r * 1.18,
        o.dx,
        o.dy - r * 1.05,
      )
      ..quadraticBezierTo(
        o.dx + r * 0.16,
        o.dy - r * 1.18,
        o.dx,
        o.dy - r * 1.32,
      );
    c.drawPath(fleur, Paint()..color = _red);
  }

  /// The brass looking-glass Bushra searches with.
  static void _glass(Canvas c, Offset m) {
    const r = 11.0;
    c.drawLine(
      Offset(m.dx + r * 0.7, m.dy + r * 0.7),
      Offset(m.dx + r * 1.75, m.dy + r * 1.75),
      _stroke(const Color(0xFF4E342E), r * 0.34, cap: StrokeCap.round),
    );
    c.drawCircle(m, r, Paint()..color = Colors.white.withValues(alpha: 0.2));
    c.drawCircle(
      m,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.26
        ..shader = const LinearGradient(
          colors: [Color(0xFFF3D27A), Color(0xFFB8862B), Color(0xFFF3D27A)],
        ).createShader(Rect.fromCircle(center: m, radius: r)),
    );
    c.drawArc(
      Rect.fromCenter(
        center: Offset(m.dx - r * 0.25, m.dy - r * 0.25),
        width: r,
        height: r,
      ),
      3.5,
      1.2,
      false,
      _stroke(Colors.white.withValues(alpha: 0.8), 1.4, cap: StrokeCap.round),
    );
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
