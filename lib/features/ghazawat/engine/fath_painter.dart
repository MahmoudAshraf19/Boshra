import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'badr_painter.dart' show BadrColors;
import 'fath_geometry.dart';
import 'fath_sim.dart';
import 'fath_terrain.dart';
import 'uhud_terrain.dart' show hash01u;

class _Ck {
  final double t, x, y, z;
  const _Ck(this.t, this.x, this.y, this.z);
}

double _sm(double x) {
  x = x.clamp(0.0, 1.0);
  return x * x * (3 - 2 * x);
}

double _step(double a, double b, double t) => _sm((t - a) / (b - a));

class FathPainter extends CustomPainter {
  final ValueListenable<double> time;
  final bool ar;
  final double insetTop, insetBottom;

  FathPainter({required this.time, required this.ar, required this.insetTop, required this.insetBottom})
      : super(repaint: time);

  static final FFrame _frame = FFrame();
  static final Map<String, TextPainter> _tp = {};

  static const List<Color> _groupColors = [
    Color(0xFFFF9F6F), // Ghifar
    Color(0xFFFFE06F), // Juhayna
    Color(0xFF9FA8FF), // Aslam
    Color(0xFFB7FF6F), // Muzayna
    Color(0xFF6FE3FF), // Sulaym
    Color(0xFFFF6FD0), // Ashja'
    Color(0xFF3DDC97), // Ansar
    Color(0xFF59E6B0), // Zubayr's horsemen
    Color(0xFF7CF5C0), // Ahl al-Suffa
    Color(0xFF2FBF7A), // the Green Battalion
  ];
  static const Color _khuzaa = Color(0xFF63B3FF);
  static const Color _bakr = Color(0xFFD08A4A);
  static const Color _gold = Color(0xFFFFE6A8);

  // ───────────────────────── camera ─────────────────────────
  static const List<_Ck> _keys = [
    _Ck(0, 512, 382, 1.0),
    _Ck(8, 512, 382, 1.05),
    _Ck(10, -150, 545, 2.0),
    _Ck(16, -150, 545, 2.8),
    _Ck(24, -80, 530, 2.0),
    _Ck(30, 40, 380, 1.6),
    _Ck(40, 380, -280, 1.5),
    _Ck(46, 520, 120, 1.5),
    _Ck(50, 540, -200, 1.6),
    _Ck(54, 500, -395, 2.6),
    _Ck(62, 500, -410, 3.2),
    _Ck(70, 520, -430, 2.6),
    _Ck(76, 600, -500, 1.5),
    _Ck(82, 450, -330, 2.2),
    _Ck(92, 410, -278, 3.4),
    _Ck(100, 520, -390, 2.0),
    _Ck(108, 430, -300, 1.7),
    _Ck(118, 260, -190, 1.5),
    _Ck(124, 112, -150, 1.8),
    _Ck(132, 112, -150, 2.7),
    _Ck(136, 180, -110, 1.6),
    _Ck(140, 262, -90, 2.6),
    _Ck(146, 200, -120, 2.0),
    _Ck(152, 112, -150, 3.0),
    _Ck(160, 240, -95, 2.4),
    _Ck(168, 190, -30, 1.5),
    _Ck(178, 190, 100, 1.6),
    _Ck(186, 190, 175, 2.1),
    _Ck(194, 280, 80, 1.3),
    _Ck(200, 512, 300, 1.1),
    _Ck(206, 700, 610, 2.4),
    _Ck(214, 760, 600, 2.6),
    _Ck(220, 512, 320, 1.5),
    _Ck(238, 540, 370, 4.5),
    _Ck(242, 527, 376, 7.5),
    _Ck(258, 527, 376, 8.5),
    _Ck(263, 527, 376, 9.5),
    _Ck(268, 527, 376, 9.0),
    _Ck(273, 530, 378, 6.5),
    _Ck(277, 527, 366, 7.5),
    _Ck(288, 540, 376, 5.5),
    _Ck(297, 538, 376, 5.5),
    _Ck(304, 526, 380, 3.4),
    _Ck(316, 526, 380, 3.0),
    _Ck(322, 524, 430, 2.6),
    _Ck(330, 512, 382, 1.1),
    _Ck(338, 512, 382, 0.8),
    _Ck(346, 512, 382, 0.75),
    _Ck(350, 512, 382, 1.0),
    _Ck(358, 512, 382, 1.0),
  ];

  static ({double x, double y, double z}) camAt(double t, FathSim sim) {
    var a = _keys.first, b = _keys.last;
    for (var i = 0; i < _keys.length - 1; i++) {
      if (t >= _keys[i].t && t <= _keys[i + 1].t) {
        a = _keys[i];
        b = _keys[i + 1];
        break;
      }
    }
    final f = b.t == a.t ? 0.0 : _sm((t - a.t) / (b.t - a.t));
    var x = a.x + (b.x - a.x) * f, y = a.y + (b.y - a.y) * f, z = a.z + (b.z - a.z) * f;

    // ride with 'Amr ibn Salim toward Madinah
    final wr = _step(29, 32, t) * (1 - _step(42, 46, t));
    if (wr > 0) {
      final p = FathSim.amrIbnSalim.at(t);
      x += (p.dx - x) * wr;
      y += (p.dy - y) * wr;
      z += (1.9 - z) * wr;
    }
    // follow the Prophet's light as he enters
    final wp = _step(224, 228, t) * (1 - _step(237, 241, t));
    if (wp > 0) {
      final p = sim.prophetAt(t);
      x += (p.dx - x) * wp * 0.85;
      y += (p.dy - y) * wp * 0.85;
      z += (3.0 - z) * wp * 0.5;
    }
    // a slow drift around the Ka'ba as the idols fall
    final wl = _step(241, 244, t) * (1 - _step(262, 265, t));
    if (wl > 0) {
      final p = sim.prophetAt(t);
      x += (p.dx - x) * wl * 0.16;
      y += (p.dy - y) * wl * 0.16;
    }
    return (x: x, y: y, z: z);
  }

  // ───────────────────────── paint ─────────────────────────
  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value;
    final st = FathStatic.instance..ensureBuilt();
    final sim = FathSim.instance;
    sim.fill(t, _frame);

    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = ui.Gradient.linear(Offset.zero, Offset(0, size.height), const [BadrColors.bg0, BadrColors.bg1]),
    );

    final bodyH = math.max(100.0, size.height - insetTop - insetBottom);
    final fit = math.min(size.width / FathGeo.w, bodyH / FathGeo.h) * 0.98;
    final cam = camAt(t, sim);
    final s = fit * cam.z;

    var shake = Offset.zero;
    var amp = 0.0;
    for (final f in sim.flashes) {
      final dt = t - f.t;
      if (dt >= 0 && dt < 0.45) amp += (1 - dt / 0.45) * 2.0 * f.size;
    }
    final burst = t - 262.3;
    if (burst > 0 && burst < 1.4) amp += (1 - burst / 1.4) * 5;
    if (amp > 0) shake = Offset(math.sin(t * 61) * amp, math.cos(t * 53) * amp);

    final focus = Offset(size.width / 2, insetTop + bodyH / 2) + shake;
    final cp = Offset(cam.x, cam.y);
    Offset w2s(Offset w) => Offset((w.dx - cp.dx) * s + focus.dx, (w.dy - cp.dy) * s + focus.dy);

    canvas.save();
    canvas.translate(focus.dx, focus.dy);
    canvas.scale(s);
    canvas.translate(-cp.dx, -cp.dy);
    _drawMap(canvas, st, t);
    _drawWorld(canvas, st, sim, t);
    canvas.restore();

    _drawNight(canvas, size, t);
    _drawSoldiers(canvas, size, t, s, w2s, sim);
    _drawEffects(canvas, size, t, s, w2s, sim);
    _drawBanners(canvas, t, s, w2s, sim);
    _drawProphet(canvas, t, s, w2s, sim);
    _drawMapLabels(canvas, size, t, cam.z, w2s);
    _drawTags(canvas, size, t, s, w2s, sim);
    _drawShouts(canvas, t, s, w2s, sim);
    _drawAtmosphere(canvas, size, t);
  }

  // ───────────────────────── map ─────────────────────────
  void _drawMap(Canvas canvas, FathStatic st, double t) {
    final drawP = _step(0.4, 4.6, t);
    final fillA = _step(3.2, 6.2, t);
    if (fillA >= 0.999) {
      canvas.drawPicture(st.picture);
    } else {
      if (fillA > 0) {
        canvas.saveLayer(FathGeo.world.inflate(10), Paint()..color = Color.fromRGBO(255, 255, 255, fillA));
        canvas.drawPicture(st.picture);
        canvas.restore();
      }
      final pen = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.6
        ..strokeCap = StrokeCap.round
        ..color = BadrColors.gold.withAlpha((255 * (1 - fillA)).round());
      for (final m in st.outlines) {
        canvas.drawPath(m.extractPath(0, m.length * drawP), pen);
      }
    }
  }

  // ───────────────────────── world-space effects ─────────────────────────
  void _drawWorld(Canvas canvas, FathStatic st, FathSim sim, double t) {
    final pulse = 0.5 + 0.5 * math.sin(t * 3);

    // the glow of ten thousand fires over the valley
    final fires = _step(114, 128, t) * (1 - _step(142, 150, t));
    if (fires > 0) {
      canvas.drawRect(
        Rect.fromCenter(center: FathGeo.marrFloor, width: 640, height: 320),
        Paint()
          ..shader = ui.Gradient.radial(FathGeo.marrFloor, 230, [
            Color.fromRGBO(255, 140, 50, 0.38 * fires),
            const Color(0x00FF8C32),
          ]),
      );
    }

    // spies: the eyes that God was asked to take away
    final spies = _step(56, 59, t) * (1 - _step(68, 73, t));
    if (spies > 0) {
      for (var i = 0; i < 14; i++) {
        final p = FathGeo.madinah + Offset((hash01u(i + 3) - 0.5) * 250, (hash01u(i + 8) - 0.5) * 90 + 30);
        canvas.drawOval(
          Rect.fromCenter(center: p, width: 8, height: 4.4),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1
            ..color = Color.fromRGBO(255, 190, 90, 0.9 * spies),
        );
        canvas.drawCircle(p, 1.4, Paint()..color = Color.fromRGBO(255, 190, 90, spies));
      }
    }

    // Umm Habiba folds the Prophet's bed away
    final bed = _step(54, 56, t) * (1 - _step(66, 71, t));
    if (bed > 0) {
      final fold = _step(56, 60, t);
      final p = FathGeo.ummHabiba + const Offset(12, 6);
      final h = 11 * (1 - 0.78 * fold);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: p, width: 20, height: h), const Radius.circular(2)),
        Paint()..color = Color.fromRGBO(244, 238, 220, bed),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: p, width: 20, height: h), const Radius.circular(2)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = Color.fromRGBO(230, 200, 119, bed),
      );
    }

    // the safe house of Abu Sufyan, and the Haram: places of refuge
    final safe = _step(156, 160, t) * (1 - _step(184, 192, t));
    if (safe > 0) {
      for (var k = 0; k < 2; k++) {
        final ph = (t * 0.4 + k * 0.5) % 1.0;
        canvas.drawCircle(
          FathGeo.abuSufyanHouse,
          10 + 22 * ph,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6
            ..color = Color.fromRGBO(255, 226, 150, 0.7 * (1 - ph) * safe),
        );
      }
      canvas.drawCircle(FathGeo.center, 56 + 3 * pulse, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = Color.fromRGBO(255, 226, 150, 0.45 * safe));
    }

    // the four columns, drawn as glowing arrows
    final cols = _step(186, 190, t) * (1 - _step(226, 236, t));
    if (cols > 0) {
      final up = _step(186, 222, t);
      for (final e in [
        (st.colKhalid, const Color(0xFFFF8A4C)),
        (st.colSaad, const Color(0xFF6FE3FF)),
        (st.colAbuUbayda, const Color(0xFF8BF0C0)),
        (st.colZubayr, const Color(0xFFFFD66E)),
      ]) {
        final path = e.$1.dashes(dash: 14, gap: 9, phase: t * 30, upTo: up);
        canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 7
            ..strokeCap = StrokeCap.round
            ..color = e.$2.withAlpha((60 * cols).round()),
        );
        canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.6
            ..strokeCap = StrokeCap.round
            ..color = e.$2.withAlpha((240 * cols).round()),
        );
        final tip = e.$1.at(e.$1.length * up);
        final from = e.$1.at(math.max(0.0, e.$1.length * up - 10));
        final d = tip - from;
        if (d.distance > 0.1) {
          final n = d / d.distance, nr = Offset(-n.dy, n.dx);
          final a1 = tip - n * 14 + nr * 7, a2 = tip - n * 14 - nr * 7;
          canvas.drawPath(
            Path()
              ..moveTo(tip.dx + n.dx * 4, tip.dy + n.dy * 4)
              ..lineTo(a1.dx, a1.dy)
              ..lineTo(a2.dx, a2.dy)
              ..close(),
            Paint()..color = e.$2.withAlpha((240 * cols).round()),
          );
        }
      }
    }

    // ── the Ka'ba and the 360 idols ──
    final aura = _step(236, 242, t) * (1 - _step(274, 284, t));
    if (aura > 0) {
      canvas.drawCircle(
        FathGeo.kaaba,
        96 + 6 * pulse,
        Paint()
          ..shader = ui.Gradient.radial(FathGeo.kaaba, 100, [
            Color.fromRGBO(255, 226, 150, 0.30 * aura),
            const Color(0x00FFE296),
          ]),
      );
      // a ripple of light at the start of each lap
      for (var k = 0; k < 7; k++) {
        final dt = t - (FathT.lapStart + k * FathT.lapDur);
        if (dt < 0 || dt > 1.6) continue;
        final x = dt / 1.6;
        canvas.drawCircle(
          FathGeo.kaaba,
          20 + 56 * x,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6
            ..color = Color.fromRGBO(255, 226, 150, 0.55 * (1 - x)),
        );
      }
    }
    _drawIdols(canvas, sim, t);

    // the last idol falls: a blaze of light across Makkah
    final blast = t - 262.3;
    if (blast > 0 && blast < 4) {
      final x = blast / 4;
      for (var i = 0; i < 3; i++) {
        final xx = (x - i * 0.1).clamp(0.0, 1.0);
        canvas.drawCircle(
          FathGeo.kaaba,
          14 + 330 * xx,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3.2
            ..color = Color.fromRGBO(255, 232, 170, 0.8 * (1 - xx)),
        );
      }
      for (var k = 0; k < 16; k++) {
        final ang = k * math.pi / 8 + 0.2;
        final d = Offset(math.cos(ang), math.sin(ang));
        canvas.drawLine(
          FathGeo.kaaba + d * (20 + 40 * x),
          FathGeo.kaaba + d * (30 + 190 * x),
          Paint()
            ..strokeWidth = 2.4
            ..strokeCap = StrokeCap.round
            ..color = Color.fromRGBO(255, 240, 190, 0.75 * (1 - x)),
        );
      }
    }
    // the Prophet prays inside the Ka'ba
    final inside = _step(266, 268, t) * (1 - _step(272, 275, t));
    if (inside > 0) {
      canvas.drawCircle(FathGeo.kaaba, 18, Paint()..color = Color.fromRGBO(255, 232, 160, 0.55 * inside));
      canvas.drawRect(
        Rect.fromLTRB(FathGeo.kaaba.dx - 6, FathGeo.kaaba.dy - 90, FathGeo.kaaba.dx + 6, FathGeo.kaaba.dy),
        Paint()
          ..shader = ui.Gradient.linear(FathGeo.kaaba, FathGeo.kaaba + const Offset(0, -90), [
            Color.fromRGBO(255, 232, 160, 0.5 * inside),
            const Color(0x00FFE8A0),
          ]),
      );
    }

    // the first adhan in Makkah: rings of sound and lights in the houses
    for (var k = 0; k < 4; k++) {
      final x = ((t - 277 - k * 1.7) / 7.5);
      if (x < 0 || x > 1) continue;
      canvas.drawCircle(
        FathGeo.kaaba + const Offset(0, -8),
        18 + 620 * x,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..color = Color.fromRGBO(255, 226, 150, 0.5 * (1 - x)),
      );
    }
    if (t > 277) {
      final fade = 1 - _step(332, 346, t);
      for (var i = 0; i < FathGeo.houses.length; i++) {
        final p = FathGeo.houses[i];
        final ta = 277 + (p - FathGeo.kaaba).distance / 85;
        final a = _step(ta, ta + 1.3, t) * fade;
        if (a <= 0) continue;
        canvas.drawCircle(p, 6.5, Paint()..color = Color.fromRGBO(255, 190, 90, 0.20 * a));
        canvas.drawCircle(p + const Offset(1, 0), 1.5, Paint()..color = Color.fromRGBO(255, 232, 150, 0.95 * a));
      }
    }

    // the pardon: golden rays from the door of the Ka'ba
    final rays = _step(309, 313, t) * (1 - _step(326, 340, t));
    if (rays > 0) {
      canvas.drawCircle(
        FathGeo.kaabaDoor,
        130,
        Paint()
          ..shader = ui.Gradient.radial(FathGeo.kaabaDoor, 130, [
            Color.fromRGBO(255, 236, 180, 0.32 * rays),
            const Color(0x00FFECB4),
          ]),
      );
      for (var k = 0; k < 18; k++) {
        final ang = k * math.pi / 9 + t * 0.06;
        final d = Offset(math.cos(ang), math.sin(ang));
        canvas.drawLine(
          FathGeo.kaabaDoor + d * 18,
          FathGeo.kaabaDoor + d * (70 + 70 * ((hash01u(k) + t * 0.1) % 1.0)),
          Paint()
            ..strokeWidth = 1.8
            ..strokeCap = StrokeCap.round
            ..color = Color.fromRGBO(255, 240, 190, 0.4 * rays),
        );
      }
    }
    // al-Safa: the pledge of men and women
    final safa = _step(318, 322, t) * (1 - _step(336, 344, t));
    if (safa > 0) {
      for (var k = 0; k < 2; k++) {
        final ph = (t * 0.35 + k * 0.5) % 1.0;
        canvas.drawCircle(
          FathGeo.safa,
          10 + 30 * ph,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6
            ..color = Color.fromRGBO(255, 226, 150, 0.6 * (1 - ph) * safa),
        );
      }
    }

    // idols broken beyond Makkah
    for (final e in const [
      (Offset(1262, 150), 340.0),
      (Offset(-302, -100), 342.0),
      (Offset(-252, -382), 344.0),
    ]) {
      final vis = _step(328, 334, t);
      if (vis <= 0) continue;
      _bigIdol(canvas, e.$1, t - e.$2, vis);
    }
  }

  void _drawIdols(Canvas canvas, FathSim sim, double t) {
    final show = _step(228, 238, t) * (1 - _step(334, 344, t));
    if (show <= 0) return;
    final idols = FathGeo.idols;
    for (var i = 0; i < idols.length; i++) {
      final p = idols[i];
      final ft = sim.idolFall[i];
      if (t < ft) {
        canvas.drawRect(Rect.fromCenter(center: p + const Offset(0.4, 0.5), width: 1.6, height: 3.6), Paint()..color = Color.fromRGBO(0, 0, 0, 0.5 * show));
        canvas.drawRect(Rect.fromCenter(center: p, width: 1.6, height: 3.6), Paint()..color = Color.fromRGBO(34, 24, 36, show));
        canvas.drawRect(Rect.fromCenter(center: p + const Offset(0, -1.4), width: 1.6, height: 1.1), Paint()..color = Color.fromRGBO(230, 200, 119, show));
      } else {
        final dt = t - ft;
        if (dt < 1.4) {
          final k = dt / 1.4;
          canvas.save();
          canvas.translate(p.dx, p.dy);
          canvas.rotate((i.isEven ? 1 : -1) * k * 1.5);
          canvas.scale(1 - 0.5 * k);
          canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: 1.6, height: 3.6), Paint()..color = Color.fromRGBO(34, 24, 36, (1 - k) * show));
          canvas.restore();
          canvas.drawCircle(p, 1.8 + 5.5 * k, Paint()..color = Color.fromRGBO(255, 226, 150, 0.55 * (1 - k) * show));
        } else {
          canvas.drawCircle(p, 0.7, Paint()..color = Color.fromRGBO(217, 201, 160, 0.35 * show));
        }
      }
    }
  }

  void _bigIdol(Canvas canvas, Offset p, double dt, double vis) {
    if (dt < 0) {
      canvas.drawRect(Rect.fromCenter(center: p + const Offset(1, 1.5), width: 8, height: 15), Paint()..color = Color.fromRGBO(0, 0, 0, 0.5 * vis));
      canvas.drawRect(Rect.fromCenter(center: p, width: 7, height: 14), Paint()..color = Color.fromRGBO(34, 24, 36, vis));
      canvas.drawRect(Rect.fromCenter(center: p + const Offset(0, -5.5), width: 7, height: 3.4), Paint()..color = Color.fromRGBO(230, 200, 119, vis));
      return;
    }
    if (dt < 2) {
      final k = dt / 2;
      for (var i = 0; i < 9; i++) {
        final ang = i * 0.7 + 0.3;
        final d = Offset(math.cos(ang), math.sin(ang));
        canvas.save();
        canvas.translate(p.dx + d.dx * 16 * k, p.dy + d.dy * 16 * k);
        canvas.rotate(ang + k * 3);
        canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: 3.4, height: 2.2), Paint()..color = Color.fromRGBO(60, 44, 56, (1 - k) * vis));
        canvas.restore();
      }
      canvas.drawCircle(p, 8 + 50 * k, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.4..color = Color.fromRGBO(255, 226, 150, 0.8 * (1 - k)));
      canvas.drawCircle(p, 12 * (1 - k), Paint()..color = Color.fromRGBO(255, 240, 190, 0.8 * (1 - k)));
    } else {
      canvas.drawCircle(p, 3, Paint()..color = Color.fromRGBO(217, 201, 160, 0.4 * vis));
    }
  }

  // ───────────────────────── night, soldiers, fire ─────────────────────────
  double _h(int n) => hash01u(n);

  void _drawNight(Canvas canvas, Size size, double t) {
    final night = FathT.night(t);
    if (night <= 0) return;
    canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(4, 8, 28, 0.64 * night));
    for (var i = 0; i < 90; i++) {
      final tw = 0.4 + 0.6 * math.sin(t * (1 + _h(i) * 2) + i);
      canvas.drawCircle(
        Offset(_h(i + 1) * size.width, _h(i + 2) * size.height * 0.5),
        0.5 + _h(i + 3) * 0.9,
        Paint()..color = Color.fromRGBO(220, 230, 255, 0.55 * night * tw.abs()),
      );
    }
    final mc = Offset(size.width * 0.84, insetTop + 26);
    canvas.drawCircle(mc, 26, Paint()..color = Color.fromRGBO(200, 215, 255, 0.10 * night));
    canvas.drawCircle(mc, 9, Paint()..color = Color.fromRGBO(235, 240, 255, 0.85 * night));
    canvas.drawCircle(mc + const Offset(3.5, -2), 8, Paint()..color = Color.fromRGBO(6, 10, 30, 0.95 * night));
  }

  void _drawSoldiers(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, FathSim sim) {
    final f = _frame;
    final r = (s * 2.3).clamp(1.3, 4.8);
    final rect = Rect.fromLTWH(-12, -12, size.width + 24, size.height + 24);
    final night = FathT.night(t);
    final lit = night > 0.12;
    final groups = List.generate(10, (_) => <Offset>[]);
    final glint = <Offset>[];
    final mDead = <Offset>[];
    final fireA = <Offset>[], fireB = <Offset>[];
    final qRed = <Offset>[], qGold = <Offset>[], qDead = <Offset>[];
    final wBlue = <Offset>[], wBrown = <Offset>[], wDead = <Offset>[];

    for (var i = 0; i < kFMuslims; i++) {
      final stt = f.mSt[i];
      if (stt == fHidden) continue;
      final sp = w2s(f.mPos[i]);
      if (!rect.contains(sp)) continue;
      final g = fGroup(i);
      final a = f.mAl[i];
      if (a < 0.97) {
        canvas.drawCircle(sp, r, Paint()..color = _groupColors[g].withAlpha((255 * a * (stt == fDead ? 0.4 : 1)).round()));
        continue;
      }
      if (stt == fDead) {
        mDead.add(sp);
        continue;
      }
      groups[g].add(sp);
      if (g == 9 && i % 9 == 0 && math.sin(t * 5 + i) > 0.78) glint.add(sp);
      if (lit) (i.isEven ? fireA : fireB).add(sp);
    }

    final rWave = (t - 309.5) * 95;
    for (var i = 0; i < kFQuraysh; i++) {
      final stt = f.qSt[i];
      if (stt == fHidden) continue;
      final sp = w2s(f.qPos[i]);
      if (!rect.contains(sp)) continue;
      final a = f.qAl[i];
      final gold = t > 309.5 && (rWave - (f.qPos[i] - FathGeo.kaabaDoor).distance) > 14;
      if (a < 0.97) {
        canvas.drawCircle(sp, r, Paint()..color = (gold ? _gold : BadrColors.quraysh).withAlpha((255 * a * (stt == fDead ? 0.4 : 1)).round()));
        continue;
      }
      if (stt == fDead) {
        qDead.add(sp);
      } else if (gold) {
        qGold.add(sp);
      } else {
        qRed.add(sp);
      }
    }
    for (var i = 0; i < kFRefugees; i++) {
      final stt = f.wSt[i];
      if (stt == fHidden) continue;
      final sp = w2s(f.wPos[i]);
      if (!rect.contains(sp)) continue;
      final a = f.wAl[i];
      if (a < 0.97) {
        canvas.drawCircle(sp, r, Paint()..color = (i < 90 ? _khuzaa : _bakr).withAlpha((255 * a * (stt == fDead ? 0.4 : 1)).round()));
        continue;
      }
      if (stt == fDead) {
        wDead.add(sp);
      } else if (i < 90) {
        wBlue.add(sp);
      } else {
        wBrown.add(sp);
        if (lit) fireA.add(sp);
      }
    }

    final dot = Paint()
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    void pts(List<Offset> p, Color c, double a, double w) {
      if (p.isEmpty) return;
      canvas.drawPoints(ui.PointMode.points, p, dot
        ..strokeWidth = w
        ..color = c.withAlpha((255 * a).round()));
    }

    pts(mDead, BadrColors.muslim, 0.45, r * 2.4);
    pts(qDead, BadrColors.quraysh, 0.45, r * 2.4);
    pts(wDead, _khuzaa, 0.45, r * 2.4);
    for (var g = 0; g < 10; g++) {
      pts(groups[g], _groupColors[g], g == 9 ? 0.16 : 0.10, r * 5);
    }
    pts(qRed, BadrColors.quraysh, 0.10, r * 5);
    pts(qGold, _gold, 0.14, r * 5);
    for (var g = 0; g < 10; g++) {
      pts(groups[g], _groupColors[g], 1.0, r * 2);
    }
    pts(glint, Colors.white, 0.95, r * 1.7);
    pts(qRed, BadrColors.quraysh, 1.0, r * 2);
    pts(qGold, _gold, 1.0, r * 2);
    pts(wBlue, _khuzaa, 1.0, r * 2);
    pts(wBrown, _bakr, 1.0, r * 2);

    // fires and torches: every soldier lit one
    if (lit) {
      final fl = (0.55 + 0.35 * math.sin(t * 11)).clamp(0.2, 1.0);
      final fl2 = (0.55 + 0.35 * math.sin(t * 9 + 2)).clamp(0.2, 1.0);
      final all = [...fireA, ...fireB];
      pts(all, const Color(0xFFFF7A22), 0.12 * night, r * 9);
      pts(fireA, const Color(0xFFFF9A3A), 0.32 * fl * night, r * 4.2);
      pts(fireB, const Color(0xFFFF9A3A), 0.32 * fl2 * night, r * 4.2);
      pts(all, const Color(0xFFFFE08A), 0.95 * night, r * 1.7);
    }
  }

  // ───────────────────────── prophet, banners ─────────────────────────
  void _drawProphet(Canvas canvas, double t, double s, Offset Function(Offset) w2s, FathSim sim) {
    if (t < 20) return;
    final a = _step(20, 24, t);
    final p = w2s(sim.prophetAt(t));
    // he bows his head in humility as he enters Makkah
    final humble = _step(224, 228, t) * (1 - _step(262, 266, t));
    final rr = (s * 4.6).clamp(6.0, 15.0) * (1 - 0.22 * humble);
    final pulse = 0.5 + 0.5 * math.sin(t * 2.6);
    canvas.drawCircle(p, rr * 3.0, Paint()..color = Color.fromRGBO(255, 224, 140, 0.13 * a));
    canvas.drawCircle(p, rr * 1.8, Paint()..color = Color.fromRGBO(255, 224, 140, 0.28 * a));
    final ray = Paint()
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..color = Color.fromRGBO(255, 236, 170, 0.65 * a);
    for (var k = 0; k < 8; k++) {
      final ang = k * math.pi / 4 + t * 0.4;
      canvas.drawLine(
        p + Offset(math.cos(ang), math.sin(ang)) * rr * 1.1,
        p + Offset(math.cos(ang), math.sin(ang)) * rr * (1.7 + 0.5 * pulse),
        ray,
      );
    }
    canvas.drawCircle(p, rr * 0.8, Paint()..color = Color.fromRGBO(255, 214, 110, a));
    canvas.drawCircle(p, rr * 0.38, Paint()..color = Color.fromRGBO(255, 255, 240, a));
    // the supplication: a column of light
    final dua = _step(66, 69, t) * (1 - _step(74, 78, t));
    if (dua > 0) {
      canvas.drawRect(
        Rect.fromLTRB(p.dx - rr * 0.9, p.dy - rr * 9, p.dx + rr * 0.9, p.dy),
        Paint()
          ..shader = ui.Gradient.linear(p, p + Offset(0, -rr * 9), [
            Color.fromRGBO(255, 230, 160, 0.30 * dua),
            const Color(0x00FFE6A0),
          ]),
      );
    }
  }

  void _flag(Canvas canvas, Offset p, Color c, double s, double a) {
    final len = (s * 24).clamp(11.0, 32.0);
    final top = p + Offset(0, -len);
    canvas.drawLine(
      p,
      top,
      Paint()
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round
        ..color = Color.fromRGBO(240, 236, 224, a),
    );
    final path = Path()
      ..moveTo(top.dx, top.dy)
      ..lineTo(top.dx + len * 0.75, top.dy + len * 0.18)
      ..lineTo(top.dx, top.dy + len * 0.45)
      ..close();
    canvas.drawPath(path, Paint()..color = c.withAlpha((255 * a).round()));
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Color.fromRGBO(20, 14, 20, 0.8 * a),
    );
  }

  void _drawBanners(Canvas canvas, double t, double s, Offset Function(Offset) w2s, FathSim sim) {
    final pb = sim.prophetBanner(t);
    if (pb != null) _flag(canvas, w2s(pb), const Color(0xFFF4FFF8), s, _step(186, 189, t));
    final ab = sim.ansarBanner(t);
    if (ab != null) _flag(canvas, w2s(ab), const Color(0xFF8BF0C0), s, _step(186, 189, t) * (1 - _step(230, 234, t)));
  }

  // ───────────────────────── screen-space effects ─────────────────────────
  void _arrow(Canvas canvas, Offset a, Offset b, double s, double alpha, Color c) {
    final d = b - a;
    final len = d.distance;
    if (len < 0.01) return;
    final n = d / len;
    canvas.drawLine(
      a,
      a - n * math.max(5.0, s * 8),
      Paint()
        ..strokeWidth = math.max(1.0, s * 0.8)
        ..strokeCap = StrokeCap.round
        ..color = c.withAlpha((255 * alpha).round()),
    );
  }

  void _spark(Canvas canvas, Offset p, double r, double a) {
    if (a <= 0) return;
    final paint = Paint()
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..color = Color.fromRGBO(255, 240, 200, a.clamp(0.0, 1.0));
    for (var k = 0; k < 6; k++) {
      final ang = k * math.pi / 3 + 0.4;
      canvas.drawLine(p + Offset(math.cos(ang), math.sin(ang)) * r * 0.3, p + Offset(math.cos(ang), math.sin(ang)) * r, paint);
    }
  }

  void _glowRider(Canvas canvas, Offset sp, double s, double a, String ar1, String en1) {
    canvas.drawCircle(sp, math.max(5.0, s * 9), Paint()..color = Color.fromRGBO(255, 236, 170, 0.22 * a));
    canvas.drawCircle(sp, math.max(2.4, s * 3.4), Paint()..color = Color.fromRGBO(255, 250, 225, a));
    _pill(canvas, ar ? ar1 : en1, sp + const Offset(0, -18), BadrColors.gold, a);
  }

  void _drawEffects(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, FathSim sim) {
    final cl = s.clamp(0.6, 1.8);

    // 'Amr ibn Salim races to Madinah
    if (t > 28 && t < 48) {
      final a = _step(28, 30, t) * (1 - _step(44, 48, t));
      for (var k = 1; k <= 10; k++) {
        final q = w2s(FathSim.amrIbnSalim.at(t - k * 0.4));
        canvas.drawCircle(q, math.max(1.2, s * 3.2) * (1 - k * 0.08), Paint()..color = Color.fromRGBO(255, 236, 170, 0.35 * a * (1 - k / 11)));
      }
      _glowRider(canvas, w2s(FathSim.amrIbnSalim.at(t)), s, a, 'عمرو بن سالم الخزاعي', '‘Amr ibn Salim of Khuza‘a');
    }
    // Hatib's letter on its way
    if (t > 76 && t < 98) {
      final a = _step(76, 78, t) * (1 - _step(94, 98, t));
      _glowRider(canvas, w2s(FathSim.letterRider.at(t)), s, a, 'رسالة حاطب', 'Hatib’s letter');
    }

    // arrows at al-Khandama
    if (t > 203 && t < 214) {
      final fade = _step(203, 205, t) * (1 - _step(211, 214, t));
      for (var j = 0; j < 60; j++) {
        final h1 = _h(j + 700), h2 = _h(j + 760), h3 = _h(j + 820);
        final launch = 203 + h1 * 7;
        final x = (t - launch) / 0.8;
        if (x < 0 || x > 1) continue;
        final from = FathGeo.khandama + Offset((h2 - 0.5) * 36, (h3 - 0.5) * 20 - 10);
        final to = Offset(716 + (h1 - 0.5) * 40, 648 + (h3 - 0.5) * 24);
        final pos = Offset.lerp(from, to, x)! + Offset(0, -math.sin(x * math.pi) * 9);
        _arrow(canvas, w2s(pos), w2s(to), s, math.sin(x * math.pi) * 0.9 * fade, const Color(0xFFFFE0B0));
      }
    }

    // peace rising over the pardoned crowd
    final peace = _step(310, 316, t) * (1 - _step(330, 344, t));
    if (peace > 0) {
      for (var i = 0; i < 70; i++) {
        final ph = (t * (0.08 + _h(i) * 0.08) + _h(i + 40)) % 1.0;
        final base = FathGeo.kaaba + Offset((_h(i + 7) - 0.5) * 130, (_h(i + 13) - 0.5) * 110);
        final p = w2s(base + Offset(math.sin(t * 0.8 + i) * 2, -ph * 46));
        final a = math.sin(ph * math.pi) * peace;
        canvas.drawCircle(p, math.max(1.2, s * 1.3), Paint()..color = Color.fromRGBO(255, 248, 215, 0.85 * a));
        canvas.drawCircle(p, math.max(3.0, s * 3.8), Paint()..color = Color.fromRGBO(255, 236, 170, 0.12 * a));
      }
    }

    // the key is handed back
    final key = t - 285;
    if (key > 0 && key < 4.5) {
      final x = _sm(key / 3.5);
      final from = w2s(sim.prophetAt(t));
      final to = w2s(sim.meccanPos(fUthman, t));
      final p = Offset.lerp(from, to, x)! + Offset(0, -math.sin(x * math.pi) * 12);
      final a = 1 - _step(3.5, 4.5, key);
      canvas.drawCircle(p, 9, Paint()..color = Color.fromRGBO(255, 226, 150, 0.25 * a));
      canvas.drawCircle(p + const Offset(-3, 0), 2.6, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.6..color = Color.fromRGBO(255, 226, 150, a));
      canvas.drawLine(p + const Offset(-0.4, 0), p + const Offset(6, 0), Paint()..strokeWidth = 1.8..strokeCap = StrokeCap.round..color = Color.fromRGBO(255, 226, 150, a));
      canvas.drawLine(p + const Offset(4, 0), p + const Offset(4, 3.4), Paint()..strokeWidth = 1.6..color = Color.fromRGBO(255, 226, 150, a));
    }

    // Hunayn on the horizon
    final omen = _step(342, 348, t);
    if (omen > 0) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = ui.Gradient.linear(Offset(size.width, size.height * 0.4), Offset(size.width * 0.55, size.height * 0.4), [
            Color.fromRGBO(255, 120, 60, 0.20 * omen),
            const Color(0x00FF783C),
          ]),
      );
    }

    // sparks at the skirmish and at the intercepting of the letter
    for (final fx in sim.flashes) {
      final dt = t - fx.t;
      if (dt < 0 || dt > 0.8) continue;
      final k = dt / 0.8;
      final p = w2s(fx.at);
      canvas.drawCircle(p, (10 + 34 * k) * cl * fx.size, Paint()..color = Color.fromRGBO(255, 235, 190, 0.28 * (1 - k)));
      _spark(canvas, p, 26 * cl * fx.size * (0.5 + k), 1 - k);
      canvas.drawCircle(p, 6 * cl * fx.size * (1 - k), Paint()..color = Color.fromRGBO(255, 255, 255, 0.95 * (1 - k)));
    }

    // names of the columns when they set out
    final nm = _step(187, 190, t) * (1 - _step(204, 208, t));
    if (nm > 0) {
      _pill(canvas, ar ? 'خالد بن الوليد — الجنوب (كُدى)' : 'Khalid — south (Kuda)', w2s(const Offset(330, 742)), const Color(0xFFFF8A4C), nm);
      _pill(canvas, ar ? 'سعد بن عبادة ثم قيس — الغرب' : 'Sa‘d, then Qays — west', w2s(const Offset(46, 452)), const Color(0xFF6FE3FF), nm);
      _pill(canvas, ar ? 'أبو عبيدة — الوسط' : 'Abu ‘Ubayda — centre', w2s(const Offset(300, 200)), const Color(0xFF8BF0C0), nm);
      _pill(canvas, ar ? 'الزبير ومعه الراية — الشمال (كَداء)' : 'al-Zubayr with the banner — north (Kada’)', w2s(const Offset(420, -218)), const Color(0xFFFFD66E), nm);
    }
    if (t > 328) {
      final v = _step(328, 334, t) * (1 - _step(346, 352, t));
      _pill(canvas, ar ? 'العزّى — خالد' : 'al-‘Uzza — Khalid', w2s(const Offset(1262, 124)), BadrColors.gold, v);
      _pill(canvas, ar ? 'سُواع — عمرو بن العاص' : 'Suwa‘ — ‘Amr ibn al-‘As', w2s(const Offset(-302, -126)), BadrColors.gold, v);
      _pill(canvas, ar ? 'مناة — سعد الأشهلي' : 'Manat — Sa‘d al-Ashhali', w2s(const Offset(-252, -408)), BadrColors.gold, v);
    }
  }

  void _pill(Canvas canvas, String text, Offset at, Color col, double a, {double size = 11}) {
    if (a <= 0) return;
    final tp = _text(text, size, Colors.white.withAlpha((255 * a).round()), halo: false);
    final w = tp.width + 14, h = tp.height + 7;
    final rect = Rect.fromCenter(center: at, width: w, height: h);
    final rr = RRect.fromRectAndRadius(rect, const Radius.circular(9));
    canvas.drawRRect(rr, Paint()..color = const Color(0xE60A1020).withAlpha((215 * a).round()));
    canvas.drawRRect(
      rr,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = col.withAlpha((220 * a).round()),
    );
    tp.paint(canvas, rect.center - Offset(tp.width / 2, tp.height / 2));
  }

  void _drawShouts(Canvas canvas, double t, double s, Offset Function(Offset) w2s, FathSim sim) {
    for (final sh in sim.shouts) {
      if (t < sh.t0 || t > sh.t1) continue;
      final a = _step(sh.t0, sh.t0 + 0.5, t) * (1 - _step(sh.t1 - 0.8, sh.t1, t));
      final col = switch (sh.kind) {
        0 => BadrColors.muslim,
        1 => BadrColors.quraysh,
        2 => BadrColors.gold,
        _ => const Color(0xFFFF7A5C),
      };
      final rise = (t - sh.t0) * 1.2;
      final p = w2s(sh.at(t)) + Offset(0, -rise);
      final k = ((t - sh.t0) / 1.6).clamp(0.0, 1.0);
      canvas.drawCircle(
        p + const Offset(0, 22),
        s * 34 * k,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = col.withAlpha((120 * (1 - k) * a).round()),
      );
      _pill(canvas, ar ? sh.ar : sh.en, p, col, a, size: 12.5);
    }
  }

  // ───────────────────────── labels & tags ─────────────────────────
  TextPainter _text(String text, double size, Color color, {FontWeight w = FontWeight.w600, bool halo = true}) {
    final key = '$text|${size.toStringAsFixed(1)}|${color.toARGB32()}|${w.index}|$ar|$halo';
    return _tp.putIfAbsent(key, () {
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: 'IBMPlexSansArabic',
            fontSize: size,
            fontWeight: w,
            color: color,
            height: 1.15,
            shadows: halo
                ? const [Shadow(color: Color(0xFF05070F), blurRadius: 3), Shadow(color: Color(0xFF05070F), blurRadius: 7)]
                : null,
          ),
        ),
        textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
        textAlign: TextAlign.center,
      )..layout(maxWidth: 280);
      if (_tp.length > 500) _tp.clear();
      return tp;
    });
  }

  static const List<(String, String, Offset, int, double)> _labels = [
    ('جبل الحجون', 'Jabal al-Hujun', Offset(547, 62), 3, 1.35),
    ('منطقة ذي طوى', 'Dhi Tuwa', Offset(160, 112), 3, 1.25),
    ('ثنية كداء', 'Thaniyyat Kada’', Offset(512, 160), 0, 1.0),
    ('الأبطح', 'al-Abtah', Offset(722, 130), 0, 1.0),
    ('معسكر النبي ﷺ', 'The Prophet’s camp', Offset(818, 158), 3, 1.0),
    ('مكة المكرمة', 'Makkah', Offset(690, 352), 3, 1.6),
    ('أبو عبيدة بن الجراح\n(المشاة)', 'Abu ‘Ubayda ibn al-Jarrah\n(the infantry)', Offset(112, 325), 1, 1.0),
    ('الزبير بن العوام\n(الميمنة)', 'al-Zubayr ibn al-‘Awwam\n(the right wing)', Offset(632, 204), 1, 1.0),
    ('سعد بن عبادة\nثم قيس بن سعد\n(الأنصار)', 'Sa‘d ibn ‘Ubada,\nthen Qays ibn Sa‘d\n(the Ansar)', Offset(255, 586), 1, 1.0),
    ('الحطيم', 'al-Hatim', Offset(432, 592), 0, 1.0),
    ('جبل عمر', 'Jabal ‘Umar', Offset(498, 668), 0, 1.0),
    ('ثنية كُدى', 'Thaniyyat Kuda', Offset(664, 722), 0, 1.15),
    ('خالد بن الوليد\n(الميسرة)', 'Khalid ibn al-Walid\n(the left wing)', Offset(692, 566), 2, 1.0),
    ('الثنايا', 'al-Thanaya', Offset(708, 484), 0, 0.9),
    ('الخندمة\n(موقع اشتباك خالد)', 'al-Khandama\n(where Khalid clashed)', Offset(886, 642), 2, 1.0),
    ('الشمال', 'North', Offset(80, 614), 0, 0.95),
    ('المدينة المنورة', 'Madinah', Offset(520, -492), 3, 1.4),
    ('مرّ الظهران', 'Marr al-Zahran', Offset(110, -262), 3, 1.3),
    ('روضة خاخ', 'Rawdat Khakh', Offset(405, -306), 0, 0.95),
    ('الوتير (خزاعة)', 'al-Watir (Khuza‘a)', Offset(-150, 502), 0, 1.0),
    ('بنو بكر', 'Banu Bakr', Offset(-330, 478), 2, 1.0),
  ];

  void _drawMapLabels(Canvas canvas, Size size, double t, double zoom, Offset Function(Offset) w2s) {
    final reveal = _step(5.6, 8.2, t);
    if (reveal <= 0) return;
    final fade = (1 - _step(1.9, 3.2, zoom) * 0.9) * reveal;
    final base = (9.0 + 1.5 * math.sqrt(zoom)).clamp(9.0, 13.5);
    for (final l in _labels) {
      final color = switch (l.$4) {
        1 => const Color(0xFF8BF0C0),
        2 => const Color(0xFFFF9C9C),
        3 => const Color(0xFFF2D98A),
        _ => const Color(0xFFEFE8D8),
      };
      final tp = _text(ar ? l.$1 : l.$2, base * l.$5, color.withAlpha((255 * fade).round()), w: l.$5 > 1.3 ? FontWeight.w800 : FontWeight.w600);
      final p = w2s(l.$3);
      tp.paint(canvas, p - Offset(tp.width / 2, tp.height / 2));
    }
    // inside the Haram, only when close
    final near = _step(4.0, 5.5, zoom);
    if (near > 0) {
      final c1 = (ar ? 'المسجد الحرام' : 'The Sacred Mosque');
      final tp1 = _text(c1, 9.5, const Color(0xFFF2D98A).withAlpha((200 * near).round()));
      final p1 = w2s(FathGeo.center + const Offset(0, -62));
      tp1.paint(canvas, p1 - Offset(tp1.width / 2, tp1.height / 2));
      final tp2 = _text(ar ? 'الكعبة' : 'The Ka‘ba', 9.5, Colors.white.withAlpha((220 * near).round()));
      final p2 = w2s(FathGeo.kaaba + const Offset(0, 17));
      tp2.paint(canvas, p2 - Offset(tp2.width / 2, tp2.height / 2));
    }
  }

  void _drawTags(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, FathSim sim) {
    final f = _frame;
    final r = (s * 2.3).clamp(1.3, 4.8);
    for (final tag in sim.tags) {
      if (t < tag.t0 || t > tag.t1) continue;
      final fadeIn = _step(tag.t0, tag.t0 + 0.6, t) * (1 - _step(tag.t1 - 0.6, tag.t1, t));
      final Offset pos;
      final int stt;
      if (tag.army == 0) {
        pos = f.mPos[tag.index];
        stt = f.mSt[tag.index];
      } else if (tag.army == 1) {
        pos = f.qPos[tag.index];
        stt = f.qSt[tag.index];
      } else {
        pos = f.wPos[tag.index];
        stt = f.wSt[tag.index];
      }
      if (stt == fHidden) continue;
      final p = w2s(pos);
      final col = tag.army == 0 ? BadrColors.muslim : (tag.army == 1 ? BadrColors.quraysh : _khuzaa);
      canvas.drawCircle(p, r * 3.0, Paint()..color = col.withAlpha((55 * fadeIn).round()));
      canvas.drawCircle(
        p,
        r * 2.1,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3
          ..color = Colors.white.withAlpha((230 * fadeIn).round()),
      );
      _pill(canvas, ar ? tag.ar : tag.en, p + Offset(0, -(r * 3.0 + 16)), col, fadeIn);
    }
  }

  // ───────────────────────── atmosphere ─────────────────────────
  void _drawAtmosphere(Canvas canvas, Size size, double t) {
    final dawn = math.max(_step(142, 148, t) * (1 - _step(152, 162, t)), _step(204, 210, t) * (1 - _step(220, 232, t)));
    if (dawn > 0) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = ui.Gradient.linear(Offset(0, size.height), Offset.zero, [
            Color.fromRGBO(255, 170, 90, 0.28 * dawn),
            const Color(0x00FFAA5A),
          ]),
      );
    }
    final dusk = _step(166, 174, t) * (1 - _step(180, 186, t));
    if (dusk > 0) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = ui.Gradient.linear(Offset(0, size.height), Offset.zero, [
            Color.fromRGBO(255, 120, 60, 0.26 * dusk),
            Color.fromRGBO(60, 30, 70, 0.20 * dusk),
          ]),
      );
    }
    final glow = _step(318, 340, t) * 0.12;
    if (glow > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(255, 214, 120, glow * 0.5));
    }
    final slow = 1 - FathT.paceAt(t);
    if (slow > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(20, 30, 70, 0.28 * (slow / 0.45)));
    }
    final flash = t - 262.3;
    if (flash > 0 && flash < 0.9) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(255, 248, 225, 0.38 * (1 - flash / 0.9)));
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.radial(size.center(Offset.zero), size.longestSide * 0.72, [
          const Color(0x00000000),
          Color.fromRGBO(0, 0, 0, 0.60 + 0.25 * (slow / 0.45)),
        ], const [0.55, 1.0]),
    );
  }

  @override
  bool shouldRepaint(covariant FathPainter old) =>
      old.ar != ar || old.insetTop != insetTop || old.insetBottom != insetBottom;
}
