import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../data/prophets_i18n.dart';
import 'noah_kit.dart';

/// Tap state of the "build the ark" scene (taps = hammer strokes).
class ArkTaps extends ChangeNotifier {
  int taps = 0;
  double last = -10;
  void hit(double sceneTime) {
    taps++;
    last = sceneTime;
    notifyListeners();
  }

  void reset() {
    taps = 0;
    last = -10;
  }
}

/// Paints one of the 10 scenes of the story of Noah (peace be upon him).
/// Scene time [time] is in seconds. No images are used: prophets appear only
/// as a faceless body of light, everybody else as faceless silhouettes.
class NoahScenePainter extends CustomPainter {
  final int scene;
  final ValueListenable<double> time;
  final ArkTaps taps;
  final String lang;
  final double duration;

  NoahScenePainter({
    required this.scene,
    required this.time,
    required this.taps,
    required this.lang,
    required this.duration,
  }) : super(repaint: Listenable.merge([time, taps]));

  bool get _arabicScript => lang == 'ar' || lang == 'fa' || lang == 'ur';

  @override
  bool shouldRepaint(NoahScenePainter old) => old.scene != scene || old.lang != lang || old.duration != duration;

  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value;
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    // slow cinematic push-in
    final z = 1.0 + 0.04 * NK.seg(t, 0, duration);
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(z);
    canvas.translate(-size.width / 2, -size.height / 2);
    switch (scene) {
      case 0:
        _idols(canvas, size, t);
        break;
      case 1:
        _mission(canvas, size, t);
        break;
      case 2:
        _years(canvas, size, t);
        break;
      case 3:
        _rejection(canvas, size, t);
        break;
      case 4:
        _revelation(canvas, size, t);
        break;
      case 5:
        _building(canvas, size, t);
        break;
      case 6:
        _tannur(canvas, size, t);
        break;
      case 7:
        _flood(canvas, size, t);
        break;
      case 8:
        _son(canvas, size, t);
        break;
      default:
        _judi(canvas, size, t);
        break;
    }
    canvas.restore();
    NK.vignette(canvas, size);
  }

  // ───────────────────────── 1. idols ─────────────────────────
  void _idols(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    final dusk = NK.ease(NK.seg(t, 10, 32));
    NK.sky(c, s, NK.mix(const Color(0xFF3E8FB0), NK.night0, dusk), NK.mix(const Color(0xFFF4D79F), const Color(0xFF3A2447), dusk));
    NK.stars(c, s, t, alpha: dusk);
    final sunY = NK.lerp(h * 0.30, h * 0.72, NK.ease(NK.seg(t, 6, 26)));
    NK.glow(c, Offset(w * 0.8, sunY), h * 0.26, const Color(0xFFFFE2A0), 0.5 * (1 - dusk));
    c.drawCircle(Offset(w * 0.8, sunY), h * 0.045, Paint()..color = NK.al(const Color(0xFFFFF4D0), 1 - dusk));
    NK.hills(c, s, h * 0.66, h * 0.07, NK.mix(const Color(0xFF6B8F6A), const Color(0xFF14202B), dusk), phase: 1.2);
    NK.hills(c, s, h * 0.74, h * 0.05, NK.mix(const Color(0xFF557A4F), const Color(0xFF0E1822), dusk));
    c.drawRect(Rect.fromLTWH(0, h * 0.79, w, h * 0.21), Paint()..color = NK.mix(const Color(0xFF486B44), const Color(0xFF0A121B), dusk));

    final fy = h * 0.86;
    final names = _arabicScript
        ? const ['وَدّ', 'سُواع', 'يَغوث', 'يَعوق', 'نَسر']
        : const ['Wadd', 'Suwa‘', 'Yaghuth', 'Ya‘uq', 'Nasr'];
    final xs = [for (var i = 0; i < 5; i++) w * (0.14 + 0.18 * i)];

    // the five righteous men (bodies of light) — then they pass away
    final live = 1 - NK.seg(t, 9, 14);
    for (var i = 0; i < 5; i++) {
      NK.light(c, Offset(xs[i], fy), h * 0.2, t: t + i, alpha: live, tint: const Color(0xFFBFE6FF), rays: false);
      final k = NK.seg(t, 9.5, 15.5);
      if (k > 0 && k < 1) {
        for (var j = 0; j < 5; j++) {
          final o = Offset(xs[i] + (NK.r(i * 7 + j) - 0.5) * 26, fy - h * 0.18 - k * h * 0.4 * (0.6 + NK.r(j, 3)));
          c.drawCircle(o, 2.2, Paint()..color = NK.al(Colors.white, (1 - k) * 0.8));
        }
      }
    }

    // the idols rise
    final a = NK.ease(NK.seg(t, 12, 18));
    if (a > 0) {
      for (var i = 0; i < 5; i++) {
        final ih = h * 0.15 * a;
        final rect = Rect.fromLTWH(xs[i] - h * 0.032, fy - ih, h * 0.064, ih);
        final rr = RRect.fromRectAndCorners(rect, topLeft: Radius.circular(h * 0.03), topRight: Radius.circular(h * 0.03));
        c.drawRRect(
          rr,
          Paint()
            ..shader = const LinearGradient(colors: [Color(0xFF8D8A93), Color(0xFF4A4750)], begin: Alignment.topCenter, end: Alignment.bottomCenter)
                .createShader(rect),
        );
        NK.text(c, names[i], Offset(xs[i], fy + h * 0.045), h * 0.028, Colors.white, rtl: _arabicScript, alpha: a * 0.9);
      }
    }

    // Satan's whisper — dark smoke curling toward the idols
    final sm = NK.seg(t, 17, 22);
    if (sm > 0) {
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9);
      for (var j = 0; j < 3; j++) {
        final tx = xs[1 + j];
        final wob = math.sin(t * 1.3 + j) * 18;
        final path = Path()
          ..moveTo(w * (0.7 + 0.1 * j), -20)
          ..cubicTo(w * 0.9 + wob, h * 0.2, tx + 60 - wob, h * 0.4, tx, fy - h * 0.17);
        p
          ..strokeWidth = 12 + 6 * j.toDouble()
          ..color = NK.al(const Color(0xFF000000), 0.42 * sm);
        c.drawPath(path, p);
      }
    }

    // later generations bow before them
    final g = NK.seg(t, 24, 29);
    if (g > 0) {
      for (var i = 0; i < 5; i++) {
        for (var k = -1; k <= 1; k += 2) {
          NK.person(c, Offset(xs[i] + k * h * 0.085, fy + h * 0.05), h * 0.12,
              alpha: g, bow: 0.7 + 0.25 * math.sin(t * 1.3 + i + k), col: const Color(0xFF150F1E));
        }
      }
    }
  }

  // ───────────────────────── 2. mission ─────────────────────────
  void _mission(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    final dawn = NK.ease(NK.seg(t, 0, 24));
    NK.sky(c, s, NK.mix(const Color(0xFF141A3C), const Color(0xFF5BA6C9), dawn), NK.mix(const Color(0xFF4A2F5E), const Color(0xFFFFD28A), dawn));
    NK.stars(c, s, t, alpha: 1 - dawn);
    final sun = Offset(w * 0.72, NK.lerp(h * 0.78, h * 0.3, dawn));
    NK.glow(c, sun, h * 0.4, const Color(0xFFFFE2A0), 0.55 * (0.3 + 0.7 * dawn));
    c.drawCircle(sun, h * 0.05, Paint()..color = const Color(0xFFFFF4D0));
    NK.mountain(c, Offset(w * 0.82, h * 0.5), w * 0.55, h * 0.3, NK.mix(const Color(0xFF2B2A4A), const Color(0xFF8A8FB5), dawn));
    NK.hills(c, s, h * 0.7, h * 0.05, NK.mix(const Color(0xFF1E2C3A), const Color(0xFF6F9A6B), dawn), phase: 2);
    c.drawRect(Rect.fromLTWH(0, h * 0.76, w, h * 0.24), Paint()..color = NK.mix(const Color(0xFF111B26), const Color(0xFF4F7A4B), dawn));

    // sleeping town
    final hs = [0.0, 0.07, 0.13, 0.2, 0.27, 0.33];
    for (var i = 0; i < hs.length; i++) {
      final lit = NK.seg(t, 12 + i * 2.4, 15 + i * 2.4);
      NK.house(c, Offset(w * (0.6 + hs[i]), h * 0.8), h * (0.06 + 0.02 * NK.r(i)), h * (0.07 + 0.05 * NK.r(i, 2)),
          NK.mix(const Color(0xFF2A2236), const Color(0xFFB9966B), dawn * 0.85), lit: lit, flat: i.isEven ? 1 : 0);
    }

    // Noah's hill + the call spreading as ripples
    final top = h * 0.66;
    final hill = Path()
      ..moveTo(-w * 0.1, h)
      ..quadraticBezierTo(w * 0.05, top, w * 0.3, top - h * 0.03)
      ..quadraticBezierTo(w * 0.55, top, w * 0.7, h)
      ..close();
    c.drawPath(hill, Paint()..color = NK.mix(const Color(0xFF141F2B), const Color(0xFF557F4F), dawn));
    final base = Offset(w * 0.3, top - h * 0.03);
    final up = NK.lerp(0.3, 2.6, NK.ease(NK.seg(t, 5, 10)));
    if (t > 8) {
      for (var i = 0; i < 4; i++) {
        final k = ((t - 8) * 0.26 + i / 4) % 1.0;
        c.drawCircle(
          base + Offset(0, -h * 0.13),
          k * w * 0.9,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.4
            ..color = NK.al(NK.noor, (1 - k) * 0.4),
        );
      }
    }
    NK.light(c, base, h * 0.27, t: t, armL: up, armR: up);
  }

  // ───────────────────────── 3. 950 years ─────────────────────────
  void _years(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    final a = t * 0.9 + 0.5;
    final dl = NK.c01(math.sin(a) * 1.6 + 0.5);
    NK.sky(c, s, NK.mix(NK.night0, const Color(0xFF3E8FB0), dl), NK.mix(const Color(0xFF1B2347), const Color(0xFFF4D79F), dl));
    NK.stars(c, s, t, alpha: 1 - dl);
    final R = w * 0.42, hz = h * 0.66;
    final sun = Offset(w * 0.5 + math.cos(a) * R, hz - math.sin(a) * R * 0.9);
    final moon = Offset(w * 0.5 - math.cos(a) * R, hz + math.sin(a) * R * 0.9);
    if (math.sin(a) > -0.25) {
      NK.glow(c, sun, h * 0.2, const Color(0xFFFFE2A0), 0.55);
      c.drawCircle(sun, h * 0.04, Paint()..color = const Color(0xFFFFF1C0));
    }
    if (math.sin(a) < 0.25) {
      NK.glow(c, moon, h * 0.14, const Color(0xFFCFE3FF), 0.45);
      c.drawCircle(moon, h * 0.032, Paint()..color = const Color(0xFFEFF5FF));
    }
    NK.hills(c, s, h * 0.7, h * 0.06, NK.mix(const Color(0xFF0E1822), const Color(0xFF5F8A5C), dl), phase: 0.6);
    c.drawRect(Rect.fromLTWH(0, h * 0.77, w, h * 0.23), Paint()..color = NK.mix(const Color(0xFF0A121B), const Color(0xFF4A7347), dl));

    // generations passing by — born, grow old, gone
    for (var i = 0; i < 8; i++) {
      final sp = 0.03 + 0.02 * NK.r(i, 50);
      final q = (t * sp + NK.r(i, 51)) % 1.0;
      final x = w * (1.12 - q * 1.3);
      final fade = math.min(NK.seg(q, 0, 0.1), 1 - NK.seg(q, 0.85, 1.0));
      NK.person(c, Offset(x, h * (0.87 + 0.03 * NK.r(i, 52))), h * (0.1 + 0.04 * NK.r(i, 53)),
          alpha: fade * 0.9, sway: math.sin(t * 2 + i) * 0.03, col: NK.mix(const Color(0xFF150F1E), const Color(0xFF3B2E4A), dl));
    }

    // Noah stays steady
    final nb = Offset(w * 0.3, h * 0.84);
    NK.light(c, nb, h * 0.32, t: t, armL: 0.5, armR: 1.0 + 0.45 * math.sin(t * 1.5));

    // the counter
    final yrs = (950 * NK.ease(NK.seg(t, 3, 36))).round();
    NK.text(c, PL.num(lang, yrs), Offset(w * 0.5, h * 0.12), h * 0.12, Colors.white, rtl: false, w: FontWeight.w800, alpha: NK.seg(t, 1, 3));
    NK.text(c, PL.uiCode('years', lang), Offset(w * 0.5, h * 0.2), h * 0.04, NK.gold, rtl: _arabicScript, alpha: NK.seg(t, 1, 3));
  }

  // ───────────────────────── 4. rejection ─────────────────────────
  void _rejection(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    NK.sky(c, s, const Color(0xFF4B93B5), const Color(0xFFF6E3B4));
    NK.glow(c, Offset(w * 0.2, h * 0.2), h * 0.3, const Color(0xFFFFE2A0), 0.5);
    c.drawCircle(Offset(w * 0.2, h * 0.2), h * 0.04, Paint()..color = const Color(0xFFFFF4D0));
    NK.clouds(c, s, t, NK.al(Colors.white, 0.55), n: 4, speed: 4);
    NK.hills(c, s, h * 0.68, h * 0.05, const Color(0xFF7FA37A), phase: 0.4);
    c.drawRect(Rect.fromLTWH(0, h * 0.76, w, h * 0.24), Paint()..color = const Color(0xFFC9A86C));

    // idol pillars in the background
    for (var i = 0; i < 3; i++) {
      final x = w * (0.68 + 0.12 * i);
      c.drawRRect(
        RRect.fromRectAndCorners(Rect.fromLTWH(x - h * 0.025, h * 0.64, h * 0.05, h * 0.14),
            topLeft: Radius.circular(h * 0.025), topRight: Radius.circular(h * 0.025)),
        Paint()..color = NK.al(const Color(0xFF6B6872), 0.7),
      );
    }

    final fy = h * 0.88;
    final noah = Offset(w * 0.24, fy);
    // the call travels toward them… and fades before it is heard
    for (var i = 0; i < 4; i++) {
      final k = (t * 0.3 + i / 4) % 1.0;
      c.drawArc(
        Rect.fromCircle(center: noah + Offset(0, -h * 0.2), radius: k * w * 0.34),
        -0.8,
        1.6,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round
          ..color = NK.al(NK.noorDeep, (1 - k) * 0.55),
      );
    }
    NK.believerLight(c, Offset(w * 0.08, fy), h * 0.17, t);
    NK.believerLight(c, Offset(w * 0.4, fy), h * 0.16, t + 2);
    NK.light(c, noah, h * 0.3, t: t, armL: 1.15 + 0.1 * math.sin(t * 2), armR: 1.15 + 0.1 * math.sin(t * 2 + 1));

    // the crowd turns away
    NK.person(c, Offset(w * 0.6, fy), h * 0.2, ears: true, sway: math.sin(t * 1.7) * 0.02);
    NK.person(c, Offset(w * 0.71, fy), h * 0.21, cloak: true, bow: 0.15);
    NK.person(c, Offset(w * 0.82, fy), h * 0.27, wealth: true, col: const Color(0xFF2B1B33));
    NK.person(c, Offset(w * 0.92, fy), h * 0.19, ears: true, cloak: true, bow: 0.1);
    if (t > 10) {
      final k = NK.seg(t, 10, 13);
      NK.laugh(c, Offset(w * 0.82, fy - h * 0.3), h * 0.045, t, alpha: k);
      NK.laugh(c, Offset(w * 0.71, fy - h * 0.25), h * 0.035, t + 0.5, alpha: k);
    }
    // dust
    for (var i = 0; i < 16; i++) {
      final x = (NK.r(i) * w + t * 12 * (0.3 + NK.r(i, 2))) % w;
      final y = h * (0.6 + 0.35 * NK.r(i, 3));
      c.drawCircle(Offset(x, y), 1.2 + NK.r(i, 4), Paint()..color = NK.al(const Color(0xFFFFF3D6), 0.35));
    }
  }

  // ───────────────────────── 5. revelation ─────────────────────────
  void _revelation(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    NK.sky(c, s, NK.night0, const Color(0xFF1A2548));
    NK.stars(c, s, t, n: 90, maxY: 0.7);
    NK.glow(c, Offset(w * 0.18, h * 0.16), h * 0.3, const Color(0xFFCFE3FF), 0.35);
    c.drawCircle(Offset(w * 0.18, h * 0.16), h * 0.05, Paint()..color = const Color(0xFFEFF5FF));
    NK.mountain(c, Offset(w * 0.75, h * 0.42), w * 0.9, h * 0.4, const Color(0xFF0B1226));
    NK.hills(c, s, h * 0.74, h * 0.06, const Color(0xFF0A1220), phase: 1);

    final nx = w * 0.4, fy = h * 0.88;
    // beam of light from the sky
    final beam = NK.ease(NK.seg(t, 3.5, 6)) * (1 - 0.55 * NK.seg(t, 20, 30));
    if (beam > 0) {
      final path = Path()
        ..moveTo(nx - w * 0.14, 0)
        ..lineTo(nx + w * 0.14, 0)
        ..lineTo(nx + w * 0.06, fy)
        ..lineTo(nx - w * 0.06, fy)
        ..close();
      final rect = Rect.fromLTWH(nx - w * 0.15, 0, w * 0.3, fy);
      c.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [NK.al(NK.noor, 0.04 * beam), NK.al(NK.noor, 0.34 * beam)],
          ).createShader(rect),
      );
    }

    // the luminous scroll (revelation)
    final sc = NK.ease(NK.seg(t, 5, 7.5));
    final out = NK.seg(t, 14, 19);
    if (sc > 0 && out < 1) {
      final cy = NK.lerp(h * 0.3, h * 0.08, out) + math.sin(t * 1.6) * 5;
      final al = sc * (1 - out);
      final sw = w * 0.36 * sc, sh = h * 0.2 * sc;
      NK.glow(c, Offset(nx, cy), w * 0.4, NK.noor, 0.45 * al);
      c.save();
      c.translate(nx, cy);
      c.rotate(math.sin(t * 1.1) * 0.03);
      final body = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: sw, height: sh), Radius.circular(sh * 0.12));
      c.drawRRect(body, Paint()..color = NK.al(const Color(0xFFF1DFA8), al));
      final roll = Paint()..color = NK.al(const Color(0xFFC9A55A), al);
      c.drawOval(Rect.fromCenter(center: Offset(-sw / 2, 0), width: sh * 0.22, height: sh * 1.06), roll);
      c.drawOval(Rect.fromCenter(center: Offset(sw / 2, 0), width: sh * 0.22, height: sh * 1.06), roll);
      final lp = Paint()
        ..color = NK.al(const Color(0xFF8A6B2E), 0.55 * al)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < 4; i++) {
        final y = -sh * 0.28 + i * sh * 0.14;
        c.drawLine(Offset(-sw * 0.36, y), Offset(sw * (i == 3 ? 0.1 : 0.36), y), lp);
      }
      c.drawCircle(Offset(0, sh * 0.3), sh * 0.1, Paint()..color = NK.al(const Color(0xFFD6A32E), al));
      c.restore();
    }

    // Noah: head bowed, then hands raised in prayer
    final pray = NK.ease(NK.seg(t, 12, 17));
    NK.light(c, Offset(nx, fy), h * 0.3,
        t: t, kneel: 1, armL: NK.lerp(0.35, 2.7, pray), armR: NK.lerp(0.35, 2.7, pray), lean: 0.1 * (1 - pray));
    if (t > 13) {
      for (var i = 0; i < 12; i++) {
        final k = ((t - 13) * 0.2 + i / 12) % 1.0;
        final x = nx + (NK.r(i, 40) - 0.5) * w * 0.25;
        c.drawCircle(Offset(x, fy - h * 0.25 - k * h * 0.5), 1.6, Paint()..color = NK.al(NK.noor, (1 - k) * 0.8));
      }
    }
  }

  // ───────────────────────── 6. building the ark (interactive) ─────────────────────────
  void _building(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    NK.sky(c, s, const Color(0xFF3F8FC0), const Color(0xFFF9E1A8));
    NK.glow(c, Offset(w * 0.85, h * 0.14), h * 0.3, const Color(0xFFFFE2A0), 0.5);
    c.drawCircle(Offset(w * 0.85, h * 0.14), h * 0.04, Paint()..color = const Color(0xFFFFF4D0));
    NK.clouds(c, s, t, NK.al(Colors.white, 0.6), n: 3, speed: 3);
    NK.hills(c, s, h * 0.66, h * 0.05, const Color(0xFFB59A62), phase: 0.8);
    c.drawRect(Rect.fromLTWH(0, h * 0.74, w, h * 0.26), Paint()..color = const Color(0xFFD8B880));
    // dry cracks — no sea anywhere
    final cp = Paint()
      ..color = NK.al(const Color(0xFF7A5A2C), 0.5)
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < 7; i++) {
      final x = w * (0.05 + 0.14 * i);
      final y = h * (0.8 + 0.12 * NK.r(i));
      c.drawPath(Path()
        ..moveTo(x, y)
        ..lineTo(x + 18, y + 6)
        ..lineTo(x + 30, y + 3)
        ..lineTo(x + 46, y + 11), cp);
    }

    final p = (0.1 + 0.9 * NK.ease(NK.seg(t, 2, 36)) + taps.taps * 0.012).clamp(0.0, 1.0).toDouble();
    final arkBase = Offset(w * 0.66, h * 0.86);
    final arkW = w * 0.7;
    // scaffold
    if (p < 0.98) {
      final sp = Paint()
        ..color = NK.al(NK.woodDark, 0.8)
        ..strokeWidth = 3;
      for (var i = 0; i < 4; i++) {
        final x = arkBase.dx - arkW * 0.45 + arkW * 0.3 * i;
        c.drawLine(Offset(x, arkBase.dy), Offset(x, arkBase.dy - arkW * 0.34), sp);
      }
      c.drawLine(Offset(arkBase.dx - arkW * 0.45, arkBase.dy - arkW * 0.32), Offset(arkBase.dx + arkW * 0.45, arkBase.dy - arkW * 0.32), sp);
    }
    NK.ark(c, arkBase, arkW, progress: p, t: t, lit: 0.0);

    // Noah, hammering
    final nb = Offset(w * 0.2, h * 0.9);
    final nh = h * 0.3;
    final swing = 1.55 + 0.75 * math.sin(t * 7);
    NK.light(c, nb, nh, t: t, armL: 0.5, armR: swing);
    final tipX = nb.dx + nh * 0.119 + math.sin(swing) * nh * 0.3;
    final tipY = nb.dy - nh * 0.7375 + math.cos(swing) * nh * 0.3;
    final hammer = Offset(tipX, tipY);
    c.drawLine(hammer, hammer + Offset(nh * 0.07, -nh * 0.07), Paint()
      ..color = NK.woodDark
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round);
    c.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: hammer + Offset(nh * 0.07, -nh * 0.075), width: nh * 0.1, height: nh * 0.055), const Radius.circular(3)),
      Paint()..color = const Color(0xFF6C727A),
    );
    NK.sparks(c, hammer + Offset(nh * 0.12, 0), t - taps.last, nh * 0.3);
    if (taps.taps > 0 && t - taps.last < 0.5) {
      NK.glow(c, arkBase + Offset(-arkW * 0.1, -arkW * 0.15), arkW * 0.4, NK.noorDeep, 0.25 * (1 - (t - taps.last) / 0.5));
    }

    // timber pile
    for (var i = 0; i < 4; i++) {
      c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.36 - i * 4, h * 0.92 - i * 7, w * 0.14, 6), const Radius.circular(2)),
        Paint()..color = NK.mix(NK.wood, NK.woodDark, i * 0.2),
      );
    }

    // mockers pass by, laughing
    for (var i = 0; i < 3; i++) {
      final q = (t - 14 - i * 4.5) / 16;
      if (q < 0 || q > 1) continue;
      final x = w * (1.1 - 1.3 * q);
      final fade = math.min(NK.seg(q, 0, 0.1), 1 - NK.seg(q, 0.9, 1));
      final fy = h * (0.955 + 0.0 * i);
      NK.person(c, Offset(x, fy), h * 0.17, alpha: fade, wealth: i == 1, sway: math.sin(t * 6 + i) * 0.04, col: const Color(0xFF2A1B33));
      NK.laugh(c, Offset(x, fy - h * 0.22), h * 0.04, t + i, alpha: fade);
    }
  }

  // ───────────────────────── 7. the oven boils, boarding ─────────────────────────
  void _tannur(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    final storm = NK.ease(NK.seg(t, 10, 40));
    NK.sky(c, s, NK.mix(const Color(0xFF3A4F80), const Color(0xFF1B2433), storm), NK.mix(const Color(0xFFF0B98A), const Color(0xFF5C6A78), storm));
    NK.clouds(c, s, t, NK.al(const Color(0xFF3B4655), 0.35 + 0.5 * storm), n: 6, speed: 9);
    NK.hills(c, s, h * 0.66, h * 0.05, NK.mix(const Color(0xFF7FA37A), const Color(0xFF34473A), storm), phase: 0.4);
    c.drawRect(Rect.fromLTWH(0, h * 0.74, w, h * 0.26), Paint()..color = NK.mix(const Color(0xFFC9A86C), const Color(0xFF5A5240), storm));

    final arkBase = Offset(w * 0.7, h * 0.8);
    NK.ark(c, arkBase, w * 0.62, progress: 1, t: t, lit: 0.4 + 0.6 * storm);

    // ramp to the ark's door
    final rampA = Offset(w * 0.3, h * 0.86), rampB = Offset(w * 0.62, h * 0.7);
    c.drawLine(rampA, rampB, Paint()
      ..color = NK.woodDark
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round);
    c.drawLine(rampA, rampB, Paint()
      ..color = NK.wood
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round);

    // the clay oven (tannur) and its fountain
    final tp = Offset(w * 0.13, h * 0.88);
    final ov = Path()
      ..moveTo(tp.dx - h * 0.06, tp.dy)
      ..quadraticBezierTo(tp.dx - h * 0.05, tp.dy - h * 0.12, tp.dx - h * 0.03, tp.dy - h * 0.12)
      ..lineTo(tp.dx + h * 0.03, tp.dy - h * 0.12)
      ..quadraticBezierTo(tp.dx + h * 0.05, tp.dy - h * 0.12, tp.dx + h * 0.06, tp.dy)
      ..close();
    c.drawPath(ov, Paint()..color = const Color(0xFF9C5B3C));
    c.drawOval(Rect.fromCenter(center: Offset(tp.dx, tp.dy - h * 0.12), width: h * 0.07, height: h * 0.02), Paint()..color = const Color(0xFF2B1A12));
    _fountain(c, Offset(tp.dx, tp.dy - h * 0.12), h * 0.32, NK.ease(NK.seg(t, 4, 8)), t, 14);
    // springs burst all over the land
    final spr = NK.seg(t, 8, 14);
    if (spr > 0) {
      for (var i = 0; i < 4; i++) {
        final sx = w * [0.3, 0.46, 0.88, 0.97][i];
        _fountain(c, Offset(sx, h * 0.9), h * 0.13, spr, t + i, 7);
      }
    }

    // believers (light) and animal pairs go aboard
    for (var i = 0; i < 4; i++) {
      final q = NK.seg(t, 9 + 2.4 * i, 17 + 2.4 * i);
      if (q <= 0 || q >= 1) continue;
      final pos = Offset.lerp(Offset(w * (0.08 + 0.03 * i), h * 0.9), rampB + const Offset(0, 4), NK.ease(q))!;
      NK.believerLight(c, pos, h * (0.17 - 0.05 * q), t + i, alpha: 1 - NK.seg(q, 0.9, 1));
    }
    const pairs = ['🐘', '🦒', '🐑', '🐪', '🦁', '🦜'];
    for (var i = 0; i < pairs.length; i++) {
      final st = 14 + 3.2 * i;
      final q = NK.seg(t, st, st + 5.5);
      if (q <= 0 || q >= 1) continue;
      final pos = Offset.lerp(Offset(w * 0.36, h * 0.84), rampB, q)!;
      final bob = math.sin(t * 8 + i) * 2;
      final al = 1 - NK.seg(q, 0.88, 1);
      NK.text(c, pairs[i], pos + Offset(-h * 0.035, bob), h * 0.06, Colors.white, rtl: false, alpha: al);
      NK.text(c, pairs[i], pos + Offset(h * 0.035, -bob), h * 0.06, Colors.white, rtl: false, alpha: al);
    }

    // Noah welcomes them at the door
    NK.light(c, Offset(w * 0.66, h * 0.7), h * 0.22, t: t, armL: 1.5, armR: 1.1 + 0.2 * math.sin(t * 2));

    // rain, then rising water
    NK.rain(c, s, t, n: 110, alpha: 0.5 * NK.seg(t, 10, 16));
    final lv = NK.lerp(h * 1.03, h * 0.88, NK.ease(NK.seg(t, 6, 40)));
    NK.sea(c, s, t, lv, h * 0.008, layers: 2, top: const Color(0xFF3C8FA0), bottom: const Color(0xFF14566A));
  }

  void _fountain(Canvas c, Offset at, double height, double strength, double t, int n) {
    if (strength <= 0) return;
    final p = Paint();
    for (var i = 0; i < n; i++) {
      final q = (t * 1.3 + i / n) % 1.0;
      final spread = (NK.r(i, 60) - 0.5) * height * 0.9 * q;
      final lift = 4 * q * (1 - q) * height * (0.55 + 0.7 * NK.r(i, 61)) * strength;
      p.color = NK.al(NK.seaFoam, 0.85 * (1 - q * 0.5) * strength);
      c.drawCircle(at + Offset(spread, -lift), 2.0 + 2.2 * NK.r(i, 62), p);
    }
  }

  // ───────────────────────── 8. the flood ─────────────────────────
  void _flood(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    NK.sky(c, s, const Color(0xFF0B1220), const Color(0xFF22364A));
    NK.clouds(c, s, t, NK.al(const Color(0xFF05080F), 0.7), n: 7, y0: 0.02, spread: 0.32, speed: 22);
    final fl = _lightning(c, s, t, const [4.8, 11.6, 19.2, 27.3]);

    final lvl = h * 0.58, amp = h * 0.045;
    const layers = 5;
    final wl = w * 0.9;
    NK.sea(c, s, t, lvl, amp, layers: layers, wl: wl, speed: 1.2, start: 0, end: 2, top: const Color(0xFF2A93A8), bottom: const Color(0xFF082D3B));
    // the ark rides the 2nd layer
    final ax = w * 0.5;
    double wy(double x) => NK.layerY(s, x, t, lvl, amp, 2, layers: layers, wl: wl, speed: 1.2);
    final tilt = math.atan2(wy(ax + 8) - wy(ax - 8), 16.0).clamp(-0.35, 0.35).toDouble();
    final base = Offset(ax, wy(ax) + h * 0.045);
    c.save();
    c.translate(base.dx, base.dy);
    c.rotate(tilt);
    c.translate(-base.dx, -base.dy);
    final arkW = w * 0.54;
    NK.ark(c, base, arkW, progress: 1, t: t, lit: 1);
    NK.light(c, base + Offset(arkW * 0.3, -arkW * 0.3), h * 0.2, t: t, armL: 2.4, armR: 2.5);
    c.restore();
    NK.sea(c, s, t, lvl, amp, layers: layers, wl: wl, speed: 1.2, start: 2, end: layers, top: const Color(0xFF2A93A8), bottom: const Color(0xFF082D3B));
    NK.foam(c, s, t, lvl + h * 0.05, amp, wl: wl, speed: 1.2);
    NK.rain(c, s, t, n: 150, alpha: 0.55, slant: 0.35);
    if (fl > 0) c.drawRect(Offset.zero & s, Paint()..color = NK.al(Colors.white, 0.35 * fl));
  }

  /// Draws lightning bolts at the given scene times; returns the current flash strength (0..1).
  double _lightning(Canvas c, Size s, double t, List<double> times) {
    var best = 0.0;
    for (var i = 0; i < times.length; i++) {
      final d = t - times[i];
      if (d < 0 || d > 0.4) continue;
      final v = 1 - d / 0.4;
      if (v > best) best = v;
      final x0 = s.width * (0.15 + 0.7 * NK.r(i, 70));
      final path = Path()..moveTo(x0, 0);
      var x = x0, y = 0.0;
      for (var k = 0; k < 6; k++) {
        x += (NK.r(i * 10 + k, 71) - 0.5) * s.width * 0.14;
        y += s.height * 0.07;
        path.lineTo(x, y);
      }
      c.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeJoin = StrokeJoin.round
          ..color = NK.al(Colors.white, v),
      );
    }
    return best;
  }

  // ───────────────────────── 9. Noah and his son ─────────────────────────
  void _son(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    final swell = NK.ease(NK.seg(t, 22, 29));
    final settle = NK.ease(NK.seg(t, 31, 40));
    final lvl = NK.lerp(h * 0.74, h * 0.4, swell) + NK.lerp(0, h * 0.1, settle);
    final bump = math.sin(math.pi * NK.seg(t, 20, 31));
    final amp = h * 0.02 + h * 0.055 * bump;
    NK.sky(c, s, const Color(0xFF111A2B), const Color(0xFF34475C));
    NK.clouds(c, s, t, NK.al(const Color(0xFF05080F), 0.55), n: 6, y0: 0.02, spread: 0.3, speed: 14);
    final fl = _lightning(c, s, t, const [24.2]);

    // the mountain the son hopes will save him
    final peak = Offset(w * 0.8, h * 0.2);
    NK.mountain(c, peak, w * 0.9, h * 0.8, const Color(0xFF263530), snow: const Color(0xFFCFD8DC));

    // the son climbs, then the water takes him
    final climb = NK.ease(NK.seg(t, 0, 12));
    final son = Offset.lerp(Offset(w * 0.62, h * 0.76), Offset(w * 0.74, h * 0.52), climb)!;
    final sonA = 1 - NK.ease(NK.seg(t, 26.5, 30));
    NK.person(c, son, h * 0.11, alpha: sonA, col: const Color(0xFF0C0A12), ears: false, sway: math.sin(t * 3) * 0.03);

    const layers = 4;
    final wl = w * 0.8;
    NK.sea(c, s, t, lvl, amp, layers: layers, wl: wl, speed: 1.1, start: 0, end: 2, top: const Color(0xFF2A93A8), bottom: const Color(0xFF082D3B));
    final ax = w * 0.27;
    double wy(double x) => NK.layerY(s, x, t, lvl, amp, 1, layers: layers, wl: wl, speed: 1.1);
    final tilt = math.atan2(wy(ax + 8) - wy(ax - 8), 16.0).clamp(-0.3, 0.3).toDouble();
    final base = Offset(ax, wy(ax) + h * 0.04);
    final arkW = w * 0.46;
    c.save();
    c.translate(base.dx, base.dy);
    c.rotate(tilt);
    c.translate(-base.dx, -base.dy);
    NK.ark(c, base, arkW, progress: 1, t: t, lit: 1);
    final grief = NK.ease(NK.seg(t, 29, 34));
    final reach = (t > 4 && t < 29) ? 1.9 + 0.12 * math.sin(t * 2) : 0.3;
    NK.light(c, base + Offset(arkW * 0.36, -arkW * 0.3), h * 0.19,
        t: t, armL: 0.4, armR: reach, kneel: 0.6 * grief, alpha: 1 - 0.12 * grief, lean: 0.12 * (1 - grief));
    c.restore();
    NK.sea(c, s, t, lvl, amp, layers: layers, wl: wl, speed: 1.1, start: 2, end: layers, top: const Color(0xFF2A93A8), bottom: const Color(0xFF082D3B));
    NK.foam(c, s, t, lvl + h * 0.05, amp, wl: wl, speed: 1.1);
    NK.rain(c, s, t, n: 110, alpha: 0.45 * (1 - 0.7 * settle), slant: 0.3);
    if (fl > 0) c.drawRect(Offset.zero & s, Paint()..color = NK.al(Colors.white, 0.3 * fl));
  }

  // ───────────────────────── 10. al-Judi and a new dawn ─────────────────────────
  void _judi(Canvas c, Size s, double t) {
    final w = s.width, h = s.height;
    final clear = NK.ease(NK.seg(t, 6, 34));
    NK.sky(c, s, NK.mix(const Color(0xFF1B2A38), const Color(0xFF5AA7D0), clear), NK.mix(const Color(0xFF3B4A55), const Color(0xFFFFD79A), clear));
    NK.clouds(c, s, t, NK.al(const Color(0xFF2B3642), 0.6 * (1 - clear)), n: 5, speed: 10);
    final sun = Offset(w * 0.82, NK.lerp(h * 0.55, h * 0.24, NK.ease(NK.seg(t, 14, 36))));
    if (clear > 0.2) {
      NK.glow(c, sun, h * 0.42, const Color(0xFFFFE2A0), 0.6 * clear);
      c.drawCircle(sun, h * 0.045, Paint()..color = NK.al(const Color(0xFFFFF4D0), clear));
      // rays breaking through
      final rays = NK.seg(t, 20, 28);
      for (var i = 0; i < 5; i++) {
        final a = 2.2 + i * 0.2 + math.sin(t * 0.4 + i) * 0.03;
        final p = Path()
          ..moveTo(sun.dx, sun.dy)
          ..lineTo(sun.dx + math.cos(a - 0.04) * h * 1.2, sun.dy + math.sin(a - 0.04) * h * 1.2)
          ..lineTo(sun.dx + math.cos(a + 0.04) * h * 1.2, sun.dy + math.sin(a + 0.04) * h * 1.2)
          ..close();
        c.drawPath(p, Paint()..color = NK.al(const Color(0xFFFFE9B0), 0.1 * rays));
      }
    }

    // al-Judi
    final green = NK.seg(t, 26, 46);
    final peak = Offset(w * 0.5, h * 0.44);
    NK.mountain(c, peak, w * 1.0, h * 0.7, NK.mix(const Color(0xFF3B4A44), const Color(0xFF5E7F4F), green), snow: NK.al(Colors.white, 0.0));

    // the receding water
    final lvl = NK.lerp(h * 0.47, h * 0.86, NK.ease(NK.seg(t, 2, 30)));
    final amp = h * NK.lerp(0.03, 0.008, NK.seg(t, 2, 30));
    const layers = 3;
    NK.sea(c, s, t, lvl, amp, layers: layers, speed: 0.9, start: 0, end: 1, top: const Color(0xFF2A93A8), bottom: const Color(0xFF0F4A5E));

    // the ark settles on the mountain
    final bob = math.sin(t * 1.4) * h * 0.006 * (1 - NK.seg(t, 18, 28));
    final settleTilt = NK.lerp(-0.05, 0.06, NK.ease(NK.seg(t, 12, 28)));
    final base = Offset(w * 0.5, h * 0.47 + bob);
    final arkW = w * 0.46;
    c.save();
    c.translate(base.dx, base.dy);
    c.rotate(settleTilt);
    c.translate(-base.dx, -base.dy);
    NK.ark(c, base, arkW, progress: 1, t: t, lit: 1 - 0.7 * clear);
    c.restore();
    NK.sea(c, s, t, lvl, amp, layers: layers, speed: 0.9, start: 1, end: layers, top: const Color(0xFF2A93A8), bottom: const Color(0xFF0F4A5E));

    // the name of the mountain
    final lab = NK.seg(t, 14, 18);
    if (lab > 0) {
      NK.text(c, _arabicScript ? 'الجُودي' : 'Al-Judi', Offset(w * 0.5, h * 0.1), h * 0.07, NK.gold, rtl: _arabicScript, alpha: lab);
      c.drawLine(Offset(w * 0.5, h * 0.15), Offset(w * 0.5, h * 0.27), Paint()
        ..color = NK.al(NK.gold, 0.6 * lab)
        ..strokeWidth = 1.5);
    }

    // new life: grass on the freed land
    final gr = NK.seg(t, 30, 46);
    if (gr > 0) {
      final gp = Paint()
        ..color = NK.al(const Color(0xFF7BC25A), 0.9)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < 46; i++) {
        final x = NK.r(i, 80) * w;
        final y = h * (0.9 + 0.09 * NK.r(i, 81));
        final bh = h * 0.035 * gr * (0.5 + NK.r(i, 82));
        c.drawLine(Offset(x, y), Offset(x + math.sin(t + i) * 3, y - bh), gp);
      }
    }

    // Noah and the believers descend in peace
    final from = Offset(w * 0.45, h * 0.47);
    final to = Offset(w * 0.3, h * 0.9);
    for (var i = 0; i < 4; i++) {
      final q = NK.seg(t, 37 + i * 1.6, 47);
      if (q <= 0) continue;
      final pos = Offset.lerp(from, to + Offset(i * w * 0.07, 0), NK.ease(q))!;
      final hh = h * (0.09 + 0.1 * q);
      if (i == 0) {
        NK.light(c, pos, hh * 1.4, t: t, armL: 0.6, armR: 0.6);
      } else {
        NK.believerLight(c, pos, hh, t + i);
      }
    }
    // blessings (floating motes of light)
    final bl = NK.seg(t, 38, 44);
    if (bl > 0) {
      for (var i = 0; i < 24; i++) {
        final k = (t * 0.1 + NK.r(i, 90)) % 1.0;
        c.drawCircle(Offset(NK.r(i, 91) * w, h * 0.95 - k * h * 0.7), 1.5 + NK.r(i, 92) * 1.5,
            Paint()..color = NK.al(NK.noor, (1 - k) * 0.7 * bl));
      }
    }
  }
}
