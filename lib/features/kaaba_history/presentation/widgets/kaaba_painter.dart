import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/kaaba_history_data.dart';

/// How the Kaaba looks in a given era (all values are visual simplifications, not measurements).
class _Look {
  /// Height relative to the width of the front face.
  final double h;
  final bool roof;

  /// Alternating courses of stone and wood (Qurayshi construction).
  final bool bands;

  /// 0 = bare stone, 1 = striped cloth, 2 = black kiswa.
  final int kiswa;
  final bool belt;

  /// 0 = ground-level door, 1 = raised door, 2 = two ground-level doors, 3 = raised golden door.
  final int door;
  final bool hijr;
  final bool mataf;
  final bool crowd;
  final bool minarets;
  final bool arcade;

  const _Look({
    required this.h,
    this.roof = true,
    this.bands = false,
    this.kiswa = 0,
    this.belt = false,
    this.door = 0,
    this.hijr = false,
    this.mataf = false,
    this.crowd = false,
    this.minarets = false,
    this.arcade = false,
  });
}

const Map<String, _Look> _looks = {
  'ibrahim': _Look(h: 0.55, roof: false),
  'early': _Look(h: 0.60, roof: false, kiswa: 1),
  'quraysh': _Look(h: 0.88, bands: true, door: 1, hijr: true),
  'prophet': _Look(h: 0.88, kiswa: 1, door: 1, hijr: true),
  'zubayr': _Look(h: 1.04, kiswa: 1, door: 2),
  'hajjaj': _Look(h: 1.00, kiswa: 1, door: 1, hijr: true),
  'ottoman': _Look(h: 1.00, kiswa: 2, belt: true, door: 1, hijr: true, mataf: true, arcade: true),
  'photo': _Look(h: 1.00, kiswa: 2, belt: true, door: 1, hijr: true, mataf: true, crowd: true, arcade: true),
  'modern': _Look(h: 1.00, kiswa: 2, belt: true, door: 3, hijr: true, mataf: true, crowd: true, minarets: true),
  'today': _Look(h: 1.00, kiswa: 2, belt: true, door: 3, hijr: true, mataf: true, crowd: true, minarets: true),
};

/// Draws a simplified, stylised Kaaba for a given era.
///
/// The picture is an ILLUSTRATION: for the early eras it is an artistic reimagining (no contemporary
/// image exists); for later eras it is a simplified drawing of what the sources describe.
/// Colours follow the current theme brightness; "documented" eras get a sepia, engraving-like tone.
class KaabaPainter extends CustomPainter {
  final String scene;
  final KaabaImageKind kind;
  final bool dark;

  const KaabaPainter({required this.scene, required this.kind, required this.dark});

  _Look get _look => _looks[scene] ?? _looks['today']!;

  /// Pushes colours towards sepia for "documented" (engraving/miniature) eras.
  Color _tone(Color c) {
    if (kind != KaabaImageKind.documented) return c;
    final l = (0.299 * c.r + 0.587 * c.g + 0.114 * c.b);
    final sepia = Color.fromARGB(255, (l * 255 * 1.07).clamp(0, 255).round(),
        (l * 255 * 0.86).clamp(0, 255).round(), (l * 255 * 0.64).clamp(0, 255).round());
    return Color.lerp(c, sepia, 0.78)!;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final look = _look;
    canvas.save();
    canvas.clipRect(Offset.zero & size);

    // ── sky ──
    final skyTop = _tone(dark ? const Color(0xFF0B1220) : const Color(0xFF8EC5E8));
    final skyBot = _tone(dark ? const Color(0xFF26324A) : const Color(0xFFFCE9C4));
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [skyTop, skyBot])
            .createShader(Offset.zero & size),
    );

    final horizon = h * 0.70;

    // ── stars / sun ──
    if (dark) {
      final rnd = math.Random(11);
      final star = Paint()..color = Colors.white.withValues(alpha: 0.75);
      for (var i = 0; i < 38; i++) {
        canvas.drawCircle(Offset(rnd.nextDouble() * w, rnd.nextDouble() * horizon * 0.8), rnd.nextDouble() * 1.1 + 0.3, star);
      }
      // crescent
      final mc = Offset(w * 0.84, h * 0.17);
      canvas.drawCircle(mc, h * 0.07, Paint()..color = _tone(const Color(0xFFF3E7B8)));
      canvas.drawCircle(mc.translate(h * 0.03, -h * 0.01), h * 0.065, Paint()..color = skyTop);
    } else {
      final sc = Offset(w * 0.84, h * 0.2);
      canvas.drawCircle(
        sc,
        h * 0.2,
        Paint()
          ..shader = RadialGradient(colors: [
            _tone(const Color(0xFFFFF3C4)).withValues(alpha: 0.95),
            _tone(const Color(0xFFFFE08A)).withValues(alpha: 0.0),
          ]).createShader(Rect.fromCircle(center: sc, radius: h * 0.2)),
      );
      canvas.drawCircle(sc, h * 0.06, Paint()..color = _tone(const Color(0xFFFFD66B)));
    }

    // ── mountains of Makkah ──
    final mtn1 = Path()..moveTo(0, horizon);
    final peaks1 = [0.0, 0.12, 0.2, 0.34, 0.46, 0.58, 0.72, 0.86, 1.0];
    final hts1 = [0.0, 0.14, 0.07, 0.20, 0.09, 0.17, 0.08, 0.15, 0.0];
    for (var i = 0; i < peaks1.length; i++) {
      mtn1.lineTo(w * peaks1[i], horizon - h * hts1[i]);
    }
    mtn1.lineTo(w, horizon);
    mtn1.close();
    canvas.drawPath(mtn1, Paint()..color = _tone(dark ? const Color(0xFF1B2433) : const Color(0xFFB59B7B)));
    final mtn2 = Path()..moveTo(0, horizon);
    final peaks2 = [0.0, 0.07, 0.25, 0.40, 0.62, 0.78, 0.93, 1.0];
    final hts2 = [0.0, 0.08, 0.12, 0.05, 0.11, 0.06, 0.1, 0.0];
    for (var i = 0; i < peaks2.length; i++) {
      mtn2.lineTo(w * peaks2[i], horizon - h * hts2[i]);
    }
    mtn2.lineTo(w, horizon);
    mtn2.close();
    canvas.drawPath(mtn2, Paint()..color = _tone(dark ? const Color(0xFF232E3F) : const Color(0xFFA3865F)));

    // ── minarets / arcade ──
    if (look.minarets) _minarets(canvas, w, h, horizon);
    if (look.arcade) _arcade(canvas, w, h, horizon);

    // ── ground ──
    final groundRect = Rect.fromLTRB(0, horizon, w, h);
    canvas.drawRect(
      groundRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _tone(dark ? const Color(0xFF3A3326) : const Color(0xFFE2C896)),
            _tone(dark ? const Color(0xFF241F17) : const Color(0xFFC9A66B)),
          ],
        ).createShader(groundRect),
    );

    // ── Kaaba geometry ──
    final fw = math.min(w * 0.30, h * 0.40);
    final kh = fw * look.h;
    final sd = fw * 0.52; // depth of the visible side face
    final sk = sd * 0.20; // vertical skew of the side face
    final cx = w * 0.5;
    final x0 = cx - (fw + sd) / 2;
    final baseY = h * 0.84;
    final topY = baseY - kh;

    // mataf (marble floor)
    if (look.mataf) {
      final mr = Rect.fromCenter(center: Offset(cx, baseY - sk * 0.2), width: fw * 3.3, height: fw * 0.62);
      canvas.drawOval(
        mr,
        Paint()..color = _tone(dark ? const Color(0xFF8B8576) : const Color(0xFFF4EFE2)).withValues(alpha: 0.92),
      );
      canvas.drawOval(
        mr.deflate(fw * 0.12),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = _tone(const Color(0xFFB9AE93)).withValues(alpha: 0.7),
      );
    }

    // shadow
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx + sd * 0.35, baseY + 2), width: fw * 1.9, height: fw * 0.2),
      Paint()..color = Colors.black.withValues(alpha: dark ? 0.45 : 0.25),
    );

    // Hijr (low curved wall, left of the Kaaba)
    if (look.hijr) _hijr(canvas, x0, baseY, fw, kh);

    // faces
    final stoneFront = _tone(dark ? const Color(0xFF8C7C6A) : const Color(0xFFB09B80));
    final stoneSide = _tone(dark ? const Color(0xFF6A5C4D) : const Color(0xFF8D7A62));
    final stoneTop = _tone(dark ? const Color(0xFF9A8B79) : const Color(0xFFC9B79B));

    Color front, side, top;
    switch (look.kiswa) {
      case 2:
        front = _tone(const Color(0xFF17171A));
        side = _tone(const Color(0xFF0E0E10));
        top = _tone(dark ? const Color(0xFF4A4A4F) : const Color(0xFF7C7C80));
        break;
      case 1:
        front = _tone(const Color(0xFFE8DDC4));
        side = _tone(const Color(0xFFC9BC9C));
        top = stoneTop;
        break;
      default:
        front = stoneFront;
        side = stoneSide;
        top = stoneTop;
    }

    final frontPath = Path()
      ..moveTo(x0, baseY)
      ..lineTo(x0 + fw, baseY)
      ..lineTo(x0 + fw, topY)
      ..lineTo(x0, topY)
      ..close();
    final sidePath = Path()
      ..moveTo(x0 + fw, baseY)
      ..lineTo(x0 + fw + sd, baseY - sk)
      ..lineTo(x0 + fw + sd, topY - sk)
      ..lineTo(x0 + fw, topY)
      ..close();
    final topPath = Path()
      ..moveTo(x0, topY)
      ..lineTo(x0 + fw, topY)
      ..lineTo(x0 + fw + sd, topY - sk)
      ..lineTo(x0 + sd, topY - sk)
      ..close();

    canvas.drawPath(frontPath, Paint()..color = front);
    canvas.drawPath(sidePath, Paint()..color = side);
    if (look.roof) {
      canvas.drawPath(topPath, Paint()..color = top);
    } else {
      // open top: dark interior with a lighter rim
      canvas.drawPath(topPath, Paint()..color = _tone(const Color(0xFF2A2218)));
      canvas.drawPath(
        topPath,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeJoin = StrokeJoin.round
          ..color = stoneTop,
      );
    }

    // stone courses (bare stone) / bands (Qurayshi)
    if (look.kiswa == 0) {
      _courses(canvas, x0, baseY, fw, kh, sd, sk, look.bands);
    }

    // striped cloth
    if (look.kiswa == 1) {
      final stripe = Paint()..color = _tone(const Color(0xFFB4533C)).withValues(alpha: 0.55);
      for (var i = 1; i < 7; i++) {
        final x = x0 + fw * i / 7;
        canvas.drawRect(Rect.fromLTWH(x - 1.5, topY, 3, kh), stripe);
      }
      for (var i = 1; i < 4; i++) {
        final x = x0 + fw + sd * i / 4;
        final yo = sk * i / 4;
        canvas.drawRect(Rect.fromLTWH(x - 1.5, topY - yo, 3, kh), stripe);
      }
    }

    // kiswa belt (hizam)
    if (look.belt) _belt(canvas, x0, topY, fw, kh, sd, sk);

    // doors
    _doors(canvas, look, x0, baseY, fw, kh, sd, sk);

    // Black Stone (corner of the front/side faces, low)
    final bsC = Offset(x0 + fw - fw * 0.035, baseY - kh * 0.2);
    canvas.drawOval(
      Rect.fromCenter(center: bsC, width: fw * 0.1, height: fw * 0.12),
      Paint()..color = _tone(const Color(0xFFC8C8CE)),
    );
    canvas.drawOval(
      Rect.fromCenter(center: bsC, width: fw * 0.065, height: fw * 0.085),
      Paint()..color = _tone(const Color(0xFF0B0B0C)),
    );

    // edges
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = Colors.black.withValues(alpha: 0.35);
    canvas.drawPath(frontPath, edge);
    canvas.drawPath(sidePath, edge);

    // pilgrims (abstract dots circling the Kaaba)
    if (look.crowd) _crowd(canvas, cx, baseY - sk * 0.2, fw);

    // vignette for depth
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = RadialGradient(
          radius: 0.95,
          colors: [Colors.transparent, Colors.black.withValues(alpha: dark ? 0.35 : 0.14)],
          stops: const [0.62, 1.0],
        ).createShader(Offset.zero & size),
    );

    canvas.restore();
  }

  // ───────────────────────── pieces ─────────────────────────

  void _courses(Canvas canvas, double x0, double baseY, double fw, double kh, double sd, double sk, bool bands) {
    final rows = bands ? 8 : 7;
    final line = Paint()
      ..color = Colors.black.withValues(alpha: 0.18)
      ..strokeWidth = 1;
    final wood = Paint()..color = _tone(const Color(0xFF6B4A2B)).withValues(alpha: 0.9);
    final rowH = kh / rows;
    for (var r = 0; r < rows; r++) {
      final yTop = baseY - kh + r * rowH;
      final isWood = bands && (r % 4 == 3);
      if (isWood) {
        canvas.drawRect(Rect.fromLTWH(x0, yTop, fw, rowH), wood);
        final p = Path()
          ..moveTo(x0 + fw, yTop + rowH)
          ..lineTo(x0 + fw + sd, yTop + rowH - sk)
          ..lineTo(x0 + fw + sd, yTop - sk)
          ..lineTo(x0 + fw, yTop)
          ..close();
        canvas.drawPath(p, Paint()..color = _tone(const Color(0xFF53391F)));
      } else {
        canvas.drawLine(Offset(x0, yTop), Offset(x0 + fw, yTop), line);
        canvas.drawLine(Offset(x0 + fw, yTop), Offset(x0 + fw + sd, yTop - sk), line);
        // vertical joints, staggered
        final cols = 5;
        for (var c = 1; c < cols; c++) {
          final dx = fw * (c + (r.isEven ? 0.0 : 0.5)) / cols;
          if (dx >= fw) continue;
          canvas.drawLine(Offset(x0 + dx, yTop), Offset(x0 + dx, yTop + rowH), line);
        }
      }
    }
  }

  void _belt(Canvas canvas, double x0, double topY, double fw, double kh, double sd, double sk) {
    final gold = _tone(const Color(0xFFD9B04A));
    final y0 = topY + kh * 0.22;
    final bh = kh * 0.12;
    canvas.drawRect(Rect.fromLTWH(x0, y0, fw, bh), Paint()..color = gold);
    final p = Path()
      ..moveTo(x0 + fw, y0 + bh)
      ..lineTo(x0 + fw + sd, y0 + bh - sk)
      ..lineTo(x0 + fw + sd, y0 - sk)
      ..lineTo(x0 + fw, y0)
      ..close();
    canvas.drawPath(p, Paint()..color = _tone(const Color(0xFFB88F2F)));
    // calligraphic-looking dashes (abstract — not real text)
    final d = Paint()..color = _tone(const Color(0xFF7A5A12)).withValues(alpha: 0.85);
    final n = 12;
    for (var i = 0; i < n; i++) {
      final x = x0 + fw * (i + 0.5) / n;
      final hh = bh * (i.isEven ? 0.5 : 0.34);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(x, y0 + bh / 2), width: fw / n * 0.55, height: hh), const Radius.circular(1.2)),
        d,
      );
    }
  }

  void _doors(Canvas canvas, _Look look, double x0, double baseY, double fw, double kh, double sd, double sk) {
    final raised = look.door == 1 || look.door == 3;
    final golden = look.door == 3 || look.kiswa == 2;
    final doorW = fw * 0.2;
    final doorH = kh * 0.4;
    final dx = x0 + fw * 0.52;
    final dBottom = raised ? baseY - kh * 0.22 : baseY;
    final dTop = dBottom - doorH;
    final doorColor = look.door == 3
        ? _tone(const Color(0xFFE0B94F))
        : golden
            ? _tone(const Color(0xFF8A6A2C))
            : _tone(const Color(0xFF5B3E22));
    final rr = RRect.fromRectAndCorners(
      Rect.fromLTRB(dx, dTop, dx + doorW, dBottom),
      topLeft: const Radius.circular(2),
      topRight: const Radius.circular(2),
    );
    if (look.door == 3) {
      // golden "burqa" curtain panel above and around the door
      canvas.drawRect(
        Rect.fromLTRB(dx - doorW * 0.35, dTop - doorH * 0.28, dx + doorW * 1.35, dBottom),
        Paint()..color = _tone(const Color(0xFFB88F2F)).withValues(alpha: 0.55),
      );
    }
    canvas.drawRRect(rr, Paint()..color = doorColor);
    canvas.drawRRect(
      rr,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Colors.black.withValues(alpha: 0.45),
    );
    canvas.drawLine(Offset(dx + doorW / 2, dTop), Offset(dx + doorW / 2, dBottom), Paint()..color = Colors.black.withValues(alpha: 0.35));
    if (raised) {
      // a few steps up to the raised door
      final st = Paint()..color = _tone(const Color(0xFFB9AA8A));
      for (var i = 0; i < 3; i++) {
        final sw = doorW * (1.5 - i * 0.18);
        final sy = baseY - kh * 0.22 * (1 - i / 3) + 0;
        canvas.drawRect(Rect.fromLTWH(dx + doorW / 2 - sw / 2, sy, sw, kh * 0.22 / 3), st);
        canvas.drawRect(
          Rect.fromLTWH(dx + doorW / 2 - sw / 2, sy, sw, kh * 0.22 / 3),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.8
            ..color = Colors.black.withValues(alpha: 0.3),
        );
      }
    }
    if (look.door == 2) {
      // second ground-level door on the side face
      final sx = x0 + fw + sd * 0.35;
      final sw = sd * 0.3;
      final yL = baseY - sk * 0.35; // bottom edge follows the skew of the side face
      final yR = yL - sk * 0.3;
      final p = Path()
        ..moveTo(sx, yL)
        ..lineTo(sx + sw, yR)
        ..lineTo(sx + sw, yR - doorH)
        ..lineTo(sx, yL - doorH)
        ..close();
      canvas.drawPath(p, Paint()..color = _tone(const Color(0xFF5B3E22)));
      canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = Colors.black.withValues(alpha: 0.45),
      );
    }
  }

  void _hijr(Canvas canvas, double x0, double baseY, double fw, double kh) {
    final wallH = kh * 0.2;
    final rect = Rect.fromCenter(center: Offset(x0 - fw * 0.02, baseY + 1), width: fw * 1.15, height: fw * 0.36);
    final outer = Path()..arcTo(rect, math.pi / 2, math.pi, true);
    final top = Path()..arcTo(rect.shift(Offset(0, -wallH)), math.pi * 1.5, -math.pi, true);
    final wall = Path()
      ..addPath(outer, Offset.zero)
      ..lineTo(rect.center.dx, rect.top - wallH)
      ..addPath(top, Offset.zero)
      ..close();
    canvas.drawPath(wall, Paint()..color = _tone(dark ? const Color(0xFFCFC8B6) : const Color(0xFFF1ECDD)));
    canvas.drawPath(
      wall,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.black.withValues(alpha: 0.35),
    );
  }

  void _crowd(Canvas canvas, double cx, double cy, double fw) {
    final rnd = math.Random(5);
    final paint = Paint();
    const n = 54;
    for (var i = 0; i < n; i++) {
      final a = 2 * math.pi * i / n + rnd.nextDouble() * 0.08;
      final ring = 1.45 + (i % 3) * 0.12;
      final x = cx + math.cos(a) * fw * ring;
      final y = cy + math.sin(a) * fw * 0.22 * ring + fw * 0.08;
      paint.color = (i % 7 == 0 ? _tone(const Color(0xFF222222)) : _tone(Colors.white)).withValues(alpha: 0.92);
      canvas.drawCircle(Offset(x, y), fw * 0.017 * (0.8 + math.sin(a).abs() * 0.4), paint);
    }
  }

  void _minarets(Canvas canvas, double w, double h, double horizon) {
    final body = Paint()..color = _tone(dark ? const Color(0xFF3A4254) : const Color(0xFFE9E1CF));
    final cap = Paint()..color = _tone(dark ? const Color(0xFF5A6479) : const Color(0xFFB8A87E));
    for (final fx in [0.10, 0.22, 0.78, 0.90]) {
      final x = w * fx;
      final mh = h * (fx == 0.22 || fx == 0.78 ? 0.34 : 0.4);
      canvas.drawRect(Rect.fromLTWH(x - w * 0.007, horizon - mh, w * 0.014, mh), body);
      canvas.drawRect(Rect.fromLTWH(x - w * 0.012, horizon - mh * 0.72, w * 0.024, h * 0.012), cap);
      canvas.drawRect(Rect.fromLTWH(x - w * 0.012, horizon - mh, w * 0.024, h * 0.015), cap);
      final tip = Path()
        ..moveTo(x - w * 0.009, horizon - mh)
        ..lineTo(x, horizon - mh - h * 0.06)
        ..lineTo(x + w * 0.009, horizon - mh)
        ..close();
      canvas.drawPath(tip, cap);
    }
  }

  void _arcade(Canvas canvas, double w, double h, double horizon) {
    final wall = Paint()..color = _tone(dark ? const Color(0xFF4A4558) : const Color(0xFFE6DCC4));
    final arch = Paint()..color = _tone(dark ? const Color(0xFF1E1B26) : const Color(0xFF8E7C5A));
    final top = horizon - h * 0.085;
    canvas.drawRect(Rect.fromLTRB(0, top, w, horizon), wall);
    const n = 15;
    final aw = w / n;
    for (var i = 0; i < n; i++) {
      final x = i * aw + aw * 0.2;
      final r = Rect.fromLTWH(x, top + h * 0.02, aw * 0.6, h * 0.065);
      canvas.drawRRect(
        RRect.fromRectAndCorners(r, topLeft: Radius.circular(aw * 0.3), topRight: Radius.circular(aw * 0.3)),
        arch,
      );
    }
  }

  @override
  bool shouldRepaint(KaabaPainter old) => old.scene != scene || old.kind != kind || old.dark != dark;
}
