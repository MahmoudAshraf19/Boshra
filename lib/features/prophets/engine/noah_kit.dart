import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Drawing toolkit for the prophet scenes. Everything is painted with code —
/// no image assets. Prophets are drawn ONLY as a faceless body of light.
class NK {
  NK._();

  static const Color noor = Color(0xFFFFF1C2); // Noah's light
  static const Color noorDeep = Color(0xFFFFC95C);
  static const Color believer = Color(0xFF9FF0D4);
  static const Color gold = Color(0xFFE6C877);
  static const Color night0 = Color(0xFF050818);
  static const Color night1 = Color(0xFF0C1630);
  static const Color seaDeep = Color(0xFF0A3A4C);
  static const Color seaMid = Color(0xFF1B7F95);
  static const Color seaFoam = Color(0xFFBFF3FF);
  static const Color wood = Color(0xFF9A6A3A);
  static const Color woodDark = Color(0xFF5B3A1E);

  // ───────────────────────── math helpers ─────────────────────────

  /// Deterministic pseudo-random in [0, 1).
  static double r(int i, [int s = 0]) {
    final x = math.sin(i * 127.1 + s * 311.7 + 17.3) * 43758.5453;
    return x - x.floorToDouble();
  }

  static double c01(double v) => v < 0 ? 0.0 : (v > 1 ? 1.0 : v);
  static double ease(double v) {
    final x = c01(v);
    return x * x * (3 - 2 * x);
  }

  /// 0..1 progress of [t] between [a] and [b].
  static double seg(double t, double a, double b) => c01((t - a) / (b - a));

  static double lerp(double a, double b, double k) => a + (b - a) * k;

  static Color al(Color c, double o) => c.withAlpha((c01(o) * 255).round());

  static Color mix(Color a, Color b, double k) => Color.lerp(a, b, c01(k))!;

  // ───────────────────────── backdrop ─────────────────────────

  static void sky(Canvas c, Size s, Color top, Color bottom) {
    final rect = Offset.zero & s;
    c.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top, bottom],
        ).createShader(rect),
    );
  }

  static void stars(Canvas c, Size s, double t, {int n = 70, double alpha = 1, double maxY = 0.6}) {
    if (alpha <= 0.01) return;
    final p = Paint();
    for (var i = 0; i < n; i++) {
      final x = r(i) * s.width;
      final y = r(i, 1) * s.height * maxY;
      final tw = 0.45 + 0.55 * (0.5 + 0.5 * math.sin(t * (1.2 + r(i, 3) * 2) + i));
      p.color = al(Colors.white, alpha * tw * (0.4 + 0.6 * r(i, 2)));
      c.drawCircle(Offset(x, y), 0.6 + r(i, 4) * 1.3, p);
    }
  }

  static void glow(Canvas c, Offset o, double radius, Color col, double alpha) {
    if (alpha <= 0.01 || radius <= 0) return;
    c.drawCircle(
      o,
      radius,
      Paint()
        ..shader = RadialGradient(colors: [al(col, alpha), al(col, 0)])
            .createShader(Rect.fromCircle(center: o, radius: radius)),
    );
  }

  /// Soft rolling hills (filled down to the bottom of the canvas).
  static void hills(Canvas c, Size s, double baseY, double amp, Color col, {double phase = 0, double freq = 1.4}) {
    final p = Path()..moveTo(0, s.height);
    for (double x = 0; x <= s.width + 8; x += 8) {
      final y = baseY - amp * (0.5 + 0.5 * math.sin(x / s.width * math.pi * freq + phase));
      p.lineTo(x, y);
    }
    p
      ..lineTo(s.width, s.height)
      ..close();
    c.drawPath(p, Paint()..color = col);
  }

  static void mountain(Canvas c, Offset peak, double baseW, double h, Color col, {Color? snow}) {
    final p = Path()
      ..moveTo(peak.dx - baseW / 2, peak.dy + h)
      ..quadraticBezierTo(peak.dx - baseW * 0.18, peak.dy + h * 0.35, peak.dx, peak.dy)
      ..quadraticBezierTo(peak.dx + baseW * 0.22, peak.dy + h * 0.4, peak.dx + baseW / 2, peak.dy + h)
      ..close();
    c.drawPath(p, Paint()..color = col);
    if (snow != null) {
      final sp = Path()
        ..moveTo(peak.dx - baseW * 0.07, peak.dy + h * 0.2)
        ..lineTo(peak.dx, peak.dy)
        ..lineTo(peak.dx + baseW * 0.07, peak.dy + h * 0.22)
        ..quadraticBezierTo(peak.dx, peak.dy + h * 0.15, peak.dx - baseW * 0.07, peak.dy + h * 0.2)
        ..close();
      c.drawPath(sp, Paint()..color = snow);
    }
  }

  static void clouds(Canvas c, Size s, double t, Color col, {int n = 5, double y0 = 0.08, double spread = 0.28, double speed = 6}) {
    final p = Paint()..color = col;
    for (var i = 0; i < n; i++) {
      final w = s.width * (0.22 + 0.2 * r(i, 5));
      final x = ((r(i, 6) * (s.width + w) + t * speed * (0.5 + r(i, 7))) % (s.width + w * 2)) - w;
      final y = s.height * (y0 + spread * r(i, 8));
      c.drawOval(Rect.fromCenter(center: Offset(x, y), width: w, height: w * 0.28), p);
      c.drawOval(Rect.fromCenter(center: Offset(x - w * 0.18, y + w * 0.03), width: w * 0.6, height: w * 0.22), p);
      c.drawOval(Rect.fromCenter(center: Offset(x + w * 0.2, y + w * 0.04), width: w * 0.55, height: w * 0.2), p);
    }
  }

  static void house(Canvas c, Offset base, double w, double h, Color body, {double lit = 0, double flat = 1}) {
    final rect = Rect.fromLTWH(base.dx - w / 2, base.dy - h, w, h);
    c.drawRect(rect, Paint()..color = body);
    if (flat < 0.5) {
      final roof = Path()
        ..moveTo(rect.left - w * 0.06, rect.top)
        ..lineTo(base.dx, rect.top - h * 0.45)
        ..lineTo(rect.right + w * 0.06, rect.top)
        ..close();
      c.drawPath(roof, Paint()..color = mix(body, Colors.black, 0.25));
    }
    final win = Rect.fromCenter(center: Offset(base.dx, base.dy - h * 0.55), width: w * 0.22, height: h * 0.24);
    c.drawRect(win, Paint()..color = lit > 0 ? al(noorDeep, 0.25 + 0.75 * lit) : al(Colors.black, 0.35));
    if (lit > 0.3) glow(c, win.center, w * 0.8, noorDeep, 0.3 * lit);
  }

  // ───────────────────────── water ─────────────────────────

  /// Surface height of the wave field at [x] (used so objects can ride the water).
  static double waveY(double x, double t, double level, double amp, double wl, {double speed = 1.0, double phase = 0}) {
    final k = 2 * math.pi / wl;
    return level +
        amp * math.sin(k * x + t * speed * 1.6 + phase) +
        amp * 0.45 * math.sin(k * 2.3 * x - t * speed * 2.1 + phase * 1.7);
  }

  /// Layered sea. Returns nothing; layers go from back (lighter) to front (darker).
  static void sea(Canvas c, Size s, double t, double level, double amp,
      {int layers = 4, Color? top, Color? bottom, double wl = 0, double speed = 1.0, int start = 0, int? end}) {
    final w = wl <= 0 ? s.width * 0.8 : wl;
    final topC = top ?? seaMid;
    final botC = bottom ?? seaDeep;
    for (var i = start; i < (end ?? layers); i++) {
      final k = layers == 1 ? 1.0 : i / (layers - 1);
      final lv = level + k * s.height * 0.035;
      final col = mix(topC, botC, 0.15 + 0.85 * k);
      final p = Path()..moveTo(0, s.height);
      for (double x = 0; x <= s.width + 6; x += 6) {
        p.lineTo(x, waveY(x, t, lv, amp * (0.7 + 0.5 * k), w * (1.0 - 0.12 * i), speed: speed, phase: i * 1.9));
      }
      p
        ..lineTo(s.width, s.height)
        ..close();
      c.drawPath(p, Paint()..color = col);
    }
  }

  /// Surface height of layer [i] of [sea] at [x] — lets objects ride exactly that layer.
  static double layerY(Size s, double x, double t, double level, double amp, int i,
      {int layers = 4, double wl = 0, double speed = 1.0}) {
    final w = wl <= 0 ? s.width * 0.8 : wl;
    final k = layers == 1 ? 1.0 : i / (layers - 1);
    final lv = level + k * s.height * 0.035;
    return waveY(x, t, lv, amp * (0.7 + 0.5 * k), w * (1.0 - 0.12 * i), speed: speed, phase: i * 1.9);
  }

  static void foam(Canvas c, Size s, double t, double level, double amp, {int n = 26, double wl = 0, double speed = 1.0}) {
    final w = wl <= 0 ? s.width * 0.8 : wl;
    final p = Paint();
    for (var i = 0; i < n; i++) {
      final x = ((r(i, 9) * s.width + t * 14 * (0.4 + r(i, 10))) % s.width);
      final y = waveY(x, t, level, amp, w, speed: speed, phase: 0) - 1.5;
      p.color = al(seaFoam, 0.25 + 0.4 * r(i, 11));
      c.drawCircle(Offset(x, y), 1.2 + 1.8 * r(i, 12), p);
    }
  }

  static void rain(Canvas c, Size s, double t, {int n = 90, double alpha = 0.5, double slant = 0.25, double speed = 520}) {
    if (alpha <= 0.01) return;
    final p = Paint()
      ..color = al(const Color(0xFFCFEFFF), alpha)
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < n; i++) {
      final yy = ((r(i, 13) * s.height + t * speed * (0.8 + 0.5 * r(i, 14))) % (s.height + 30)) - 15;
      final xx = (r(i) * (s.width + 80) - 40) + slant * yy * 0.3;
      final len = 10 + 12 * r(i, 15);
      c.drawLine(Offset(xx, yy), Offset(xx - slant * len, yy + len), p);
    }
  }

  // ───────────────────────── Noor: the body of light ─────────────────────────

  /// A faceless body of light. [base] = feet centre, [h] = full height.
  /// [armL]/[armR]: 0 = hanging down, π/2 = horizontal, π = straight up.
  static void light(
    Canvas c,
    Offset base,
    double h, {
    double t = 0,
    double armL = 0.28,
    double armR = 0.28,
    double kneel = 0,
    double alpha = 1,
    double lean = 0,
    Color tint = noor,
    bool rays = true,
  }) {
    if (alpha <= 0.01) return;
    c.save();
    c.translate(base.dx, base.dy);
    if (lean != 0) c.rotate(lean);

    final k = 1 - 0.30 * kneel;
    final bodyH = h * 0.78 * k;
    final headR = h * 0.085;
    final shW = h * 0.14;
    final hemW = h * (0.2 + 0.07 * kneel);
    final headC = Offset(0, -bodyH - headR * 1.15);
    final pulse = 0.88 + 0.12 * math.sin(t * 2.2);

    // 1) aura
    glow(c, Offset(0, -bodyH * 0.62), h * 0.95, tint, 0.34 * alpha * pulse);

    // robe path
    final robe = Path()
      ..moveTo(-hemW, 0)
      ..quadraticBezierTo(-hemW * 0.86, -bodyH * 0.55, -shW, -bodyH)
      ..quadraticBezierTo(0, -bodyH - headR * 0.9, shW, -bodyH)
      ..quadraticBezierTo(hemW * 0.86, -bodyH * 0.55, hemW, 0)
      ..quadraticBezierTo(0, h * 0.025, -hemW, 0)
      ..close();

    final armLen = h * 0.30 * (1 - 0.1 * kneel);
    final shL = Offset(-shW * 0.85, -bodyH + headR * 0.5);
    final shR = Offset(shW * 0.85, -bodyH + headR * 0.5);
    // arm direction: a=0 -> down (+y), a=pi/2 -> sideways, a=pi -> up (-y)
    final tipL = shL + Offset(-math.sin(armL) * armLen, math.cos(armL) * armLen);
    final tipR = shR + Offset(math.sin(armR) * armLen, math.cos(armR) * armLen);

    // 2) soft outer glow
    final blur = Paint()
      ..color = al(tint, 0.55 * alpha)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * 0.07);
    c.drawPath(robe, blur);
    c.drawCircle(headC, headR * 1.15, blur);
    final armBlur = Paint()
      ..color = al(tint, 0.5 * alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.07
      ..strokeCap = StrokeCap.round
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * 0.05);
    c.drawLine(shL, tipL, armBlur);
    c.drawLine(shR, tipR, armBlur);

    // 3) core body: white at the head -> tint at the hem
    final rect = Rect.fromLTWH(-hemW, -bodyH - headR * 2.4, hemW * 2, bodyH + headR * 2.4);
    final core = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [al(Colors.white, 0.98 * alpha), al(mix(tint, Colors.white, 0.45), 0.92 * alpha), al(tint, 0.78 * alpha)],
      ).createShader(rect);
    c.drawPath(robe, core);
    c.drawCircle(headC, headR, Paint()..color = al(Colors.white, alpha));
    final armP = Paint()
      ..color = al(mix(tint, Colors.white, 0.6), 0.95 * alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.045
      ..strokeCap = StrokeCap.round;
    c.drawLine(shL, tipL, armP);
    c.drawLine(shR, tipR, armP);
    c.drawCircle(tipL, h * 0.028, Paint()..color = al(Colors.white, alpha));
    c.drawCircle(tipR, h * 0.028, Paint()..color = al(Colors.white, alpha));

    // 4) crown of light rays (no face — only light)
    if (rays) {
      final rp = Paint()
        ..color = al(Colors.white, 0.4 * alpha * pulse)
        ..strokeWidth = math.max(1.0, h * 0.008)
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < 10; i++) {
        final a = i / 10 * math.pi * 2 + t * 0.25;
        final inner = headR * 1.6;
        final outer = headR * (2.4 + 0.5 * math.sin(t * 2 + i * 1.7));
        c.drawLine(headC + Offset(math.cos(a) * inner, math.sin(a) * inner),
            headC + Offset(math.cos(a) * outer, math.sin(a) * outer), rp);
      }
    }

    // 5) rising motes along the body
    final mp = Paint();
    for (var i = 0; i < 7; i++) {
      final f = (t * 0.22 + i / 7 + r(i, 20) * 0.3) % 1.0;
      final x = (r(i, 21) - 0.5) * hemW * 1.4 * (1 - f * 0.4);
      final y = -f * (bodyH + headR * 3);
      mp.color = al(Colors.white, (1 - f) * 0.7 * alpha);
      c.drawCircle(Offset(x, y), h * 0.012 * (1 - f * 0.5) + 0.6, mp);
    }
    c.restore();
  }

  // ───────────────────────── silhouettes (faceless) ─────────────────────────

  /// A faceless silhouette. [ears]: hands over the ears. [cloak]: head covered.
  /// [bow]: lean forward (0..1). [wealth]: gold ornament (a chief).
  static void person(
    Canvas c,
    Offset base,
    double h, {
    Color col = const Color(0xFF20172B),
    double alpha = 1,
    bool ears = false,
    bool cloak = false,
    double bow = 0,
    bool wealth = false,
    double sway = 0,
    bool glowing = false,
  }) {
    if (alpha <= 0.01) return;
    c.save();
    c.translate(base.dx, base.dy);
    c.rotate(bow * 0.45 + sway);
    final bodyH = h * 0.78;
    final headR = h * 0.08;
    final shW = h * 0.12;
    final hemW = h * 0.17;
    final headC = Offset(0, -bodyH - headR * 1.1);
    final fill = Paint()..color = al(col, alpha);
    final robe = Path()
      ..moveTo(-hemW, 0)
      ..quadraticBezierTo(-hemW * 0.85, -bodyH * 0.55, -shW, -bodyH)
      ..quadraticBezierTo(0, -bodyH - headR * 0.8, shW, -bodyH)
      ..quadraticBezierTo(hemW * 0.85, -bodyH * 0.55, hemW, 0)
      ..close();
    if (glowing) glow(c, Offset(0, -bodyH * 0.6), h * 0.7, col, 0.25 * alpha);
    c.drawPath(robe, fill);
    c.drawCircle(headC, headR, fill);
    if (cloak) {
      final cp = Path()
        ..moveTo(-shW * 1.15, -bodyH + headR)
        ..quadraticBezierTo(-headR * 2.2, headC.dy - headR * 1.7, 0, headC.dy - headR * 1.5)
        ..quadraticBezierTo(headR * 2.2, headC.dy - headR * 1.7, shW * 1.15, -bodyH + headR)
        ..close();
      c.drawPath(cp, Paint()..color = al(mix(col, Colors.black, 0.2), alpha));
    }
    if (ears) {
      final ap = Paint()
        ..color = al(col, alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.04
        ..strokeCap = StrokeCap.round;
      c.drawLine(Offset(-shW * 0.9, -bodyH + headR * 0.4), Offset(-headR * 1.1, headC.dy + headR * 0.2), ap);
      c.drawLine(Offset(shW * 0.9, -bodyH + headR * 0.4), Offset(headR * 1.1, headC.dy + headR * 0.2), ap);
    }
    if (wealth) {
      final gp = Paint()
        ..color = al(gold, alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.025
        ..strokeCap = StrokeCap.round;
      c.drawArc(Rect.fromCenter(center: Offset(0, -bodyH + headR * 0.6), width: shW * 1.6, height: shW * 1.2), 0.2, math.pi - 0.4, false, gp);
      c.drawArc(Rect.fromCenter(center: headC, width: headR * 2.6, height: headR * 1.2), math.pi, math.pi, false, gp);
    }
    c.restore();
  }

  /// A faint, calm, teal body of light for a believer (still faceless).
  static void believerLight(Canvas c, Offset base, double h, double t, {double alpha = 1}) =>
      light(c, base, h, t: t, alpha: alpha * 0.85, tint: believer, rays: false);

  // ───────────────────────── the ark ─────────────────────────

  /// Draws the ark. [base] = bottom centre of the hull. [progress] 0..1 = construction.
  static void ark(Canvas c, Offset base, double w, {double progress = 1, double t = 0, double lit = 1}) {
    final hh = w * 0.30; // hull height
    final left = base.dx - w / 2;
    final top = base.dy - hh;
    final hull = Path()
      ..moveTo(left - w * 0.03, top)
      ..quadraticBezierTo(left + w * 0.04, base.dy - hh * 0.1, left + w * 0.22, base.dy)
      ..lineTo(left + w * 0.78, base.dy)
      ..quadraticBezierTo(left + w * 0.96, base.dy - hh * 0.1, left + w * 1.03, top)
      ..close();

    final p = c01(progress);
    final ribs = seg(p, 0.0, 0.45);
    final planks = seg(p, 0.35, 0.85);
    final cabin = seg(p, 0.8, 1.0);

    // ribs (frame)
    if (planks < 1) {
      final rp = Paint()
        ..color = woodDark
        ..strokeWidth = math.max(2.0, w * 0.012)
        ..strokeCap = StrokeCap.round;
      const int n = 11;
      for (var i = 0; i <= n; i++) {
        final double f = i / n;
        if (f > ribs + 0.001) break;
        final x = left + w * (0.03 + 0.94 * f);
        final edge = math.min(f, 1 - f);
        final double lift = edge < 0.22 ? hh * (0.22 - edge) * 4.0 : 0.0;
        c.drawLine(Offset(x, top), Offset(x, base.dy - lift), rp);
      }
      c.drawLine(Offset(left, top), Offset(left + w, top), rp);
    }

    // planks (hull body), clipped to the hull, rising from the keel
    if (planks > 0) {
      c.save();
      c.clipPath(hull);
      final fillTop = base.dy - hh * ease(planks);
      c.drawRect(
        Rect.fromLTRB(left - 10, fillTop, left + w + 10, base.dy + 4),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [wood, woodDark],
          ).createShader(Rect.fromLTRB(left, top, left + w, base.dy)),
      );
      final lp = Paint()
        ..color = al(Colors.black, 0.28)
        ..strokeWidth = 1.2;
      for (var i = 1; i < 6; i++) {
        final y = base.dy - hh * i / 6;
        if (y > fillTop) c.drawLine(Offset(left, y), Offset(left + w, y), lp);
      }
      c.restore();
      c.drawPath(
        hull,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = al(woodDark, 0.9),
      );
    }

    // cabin on deck
    if (cabin > 0) {
      final cw = w * 0.56;
      final ch = hh * 0.95 * ease(cabin);
      final cl = base.dx - cw / 2;
      c.drawRect(Rect.fromLTWH(cl, top - ch, cw, ch), Paint()..color = mix(wood, woodDark, 0.25));
      final roof = Path()
        ..moveTo(cl - cw * 0.05, top - ch)
        ..lineTo(base.dx, top - ch - hh * 0.5 * ease(cabin))
        ..lineTo(cl + cw * 1.05, top - ch)
        ..close();
      c.drawPath(roof, Paint()..color = woodDark);
      // windows (warm light)
      for (var i = 0; i < 3; i++) {
        final wc = Offset(cl + cw * (0.2 + 0.3 * i), top - ch * 0.55);
        final fl = 0.75 + 0.25 * math.sin(t * 3 + i * 2);
        glow(c, wc, w * 0.09, noorDeep, 0.35 * lit * cabin * fl);
        c.drawRRect(
          RRect.fromRectAndRadius(Rect.fromCenter(center: wc, width: cw * 0.1, height: ch * 0.28), const Radius.circular(3)),
          Paint()..color = al(noorDeep, (0.55 + 0.4 * fl) * lit * cabin),
        );
      }
    }
  }

  // ───────────────────────── text ─────────────────────────

  static final Map<String, TextPainter> _tp = {};

  static void text(
    Canvas c,
    String s,
    Offset center,
    double size,
    Color col, {
    bool rtl = true,
    FontWeight w = FontWeight.w700,
    double alpha = 1,
  }) {
    if (alpha <= 0.01 || s.isEmpty) return;
    final key = '$s|$size|${col.hashCode}|$rtl|${w.index}';
    var p = _tp[key];
    if (p == null) {
      if (_tp.length > 140) _tp.clear();
      p = TextPainter(
        text: TextSpan(text: s, style: TextStyle(color: col, fontSize: size, fontWeight: w, height: 1.1)),
        textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      )..layout();
      _tp[key] = p;
    }
    final off = center - Offset(p.width / 2, p.height / 2);
    if (alpha < 0.99) {
      c.saveLayer(Rect.fromLTWH(off.dx - 4, off.dy - 4, p.width + 8, p.height + 8), Paint()..color = Color.fromARGB((alpha * 255).round(), 255, 255, 255));
      p.paint(c, off);
      c.restore();
    } else {
      p.paint(c, off);
    }
  }

  // ───────────────────────── effects ─────────────────────────

  static void vignette(Canvas c, Size s, {double strength = 0.55}) {
    final rect = Offset.zero & s;
    c.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 1.0,
          colors: [Colors.transparent, al(Colors.black, strength)],
          stops: const [0.62, 1.0],
        ).createShader(rect),
    );
  }

  /// Laughter marks (curved little arcs) above a mocker.
  static void laugh(Canvas c, Offset at, double size, double t, {double alpha = 1}) {
    final p = Paint()
      ..color = al(Colors.white, 0.55 * alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      final k = (t * 1.6 + i * 0.33) % 1.0;
      final o = at + Offset((i - 1) * size * 0.9, -k * size * 1.2);
      c.drawArc(Rect.fromCenter(center: o, width: size * 0.7, height: size * 0.5), 0.3, math.pi - 0.6, false,
          p..color = al(Colors.white, 0.55 * alpha * (1 - k)));
    }
  }

  static void sparks(Canvas c, Offset at, double age, double size) {
    if (age < 0 || age > 0.55) return;
    final k = age / 0.55;
    final p = Paint()
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 9; i++) {
      final a = -math.pi * (0.1 + 0.8 * r(i, 30));
      final d = size * (0.4 + 1.2 * r(i, 31)) * k;
      final o = at + Offset(math.cos(a) * d, math.sin(a) * d + 6 * k * k * size * 0.4);
      p.color = al(noorDeep, (1 - k));
      c.drawLine(o, o + Offset(math.cos(a) * size * 0.12, math.sin(a) * size * 0.12), p);
    }
  }
}
