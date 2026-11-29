import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'badr_painter.dart' show BadrColors;
import 'uhud_geometry.dart';
import 'uhud_sim.dart';
import 'uhud_terrain.dart';

class _Ck {
  final double t, x, y, z;
  const _Ck(this.t, this.x, this.y, this.z);
}

double _sm(double x) {
  x = x.clamp(0.0, 1.0);
  return x * x * (3 - 2 * x);
}

double _step(double a, double b, double t) => _sm((t - a) / (b - a));

class UhudPainter extends CustomPainter {
  final ValueListenable<double> time;
  final bool ar;
  final double insetTop, insetBottom;

  UhudPainter({required this.time, required this.ar, required this.insetTop, required this.insetBottom})
      : super(repaint: time);

  static final UhudFrame _frame = UhudFrame();
  static final Map<String, TextPainter> _tp = {};

  static const Color _arch = Color(0xFFA6F5D6);
  static const Color _hyp = Color(0xFFD9B36A);
  static const Color _cav = Color(0xFFFF8A4C);
  static const Color _wom = Color(0xFFC77DFF);

  // ───────────────────────── camera ─────────────────────────
  static const List<_Ck> _keys = [
    _Ck(0, 512, 382, 1.0),
    _Ck(8, 512, 382, 1.08),
    _Ck(10, 190, 650, 1.9),
    _Ck(17, 420, 650, 1.5),
    _Ck(23, 520, 690, 1.4),
    _Ck(30, 760, 722, 1.8),
    _Ck(34, 930, 690, 2.8),
    _Ck(40, 934, 680, 3.2),
    _Ck(46, 930, 668, 2.8),
    _Ck(53, 900, 600, 2.0),
    _Ck(62, 852, 520, 2.5),
    _Ck(70, 880, 480, 1.9),
    _Ck(78, 840, 420, 1.8),
    _Ck(86, 660, 350, 1.8),
    _Ck(93, 560, 305, 2.7),
    _Ck(100, 560, 335, 2.0),
    _Ck(104, 440, 420, 2.1),
    _Ck(109, 500, 380, 1.7),
    _Ck(112, 592, 350, 3.6),
    _Ck(124, 600, 345, 4.2),
    _Ck(128, 520, 420, 2.7),
    _Ck(134, 580, 360, 2.9),
    _Ck(142, 560, 420, 2.0),
    _Ck(146, 430, 470, 3.0),
    _Ck(152, 440, 470, 3.0),
    _Ck(158, 372, 420, 2.3),
    _Ck(166, 500, 340, 2.7),
    _Ck(172, 600, 380, 3.4),
    _Ck(196, 590, 340, 3.4),
    _Ck(204, 600, 330, 2.7),
    _Ck(246, 790, 330, 3.0),
    _Ck(252, 780, 340, 3.2),
    _Ck(262, 720, 400, 2.2),
    _Ck(272, 560, 480, 1.5),
    _Ck(280, 700, 420, 2.4),
    _Ck(290, 655, 420, 4.0),
    _Ck(306, 655, 420, 4.0),
    _Ck(311, 560, 360, 2.0),
    _Ck(318, 700, 500, 1.3),
    _Ck(326, 512, 382, 1.0),
  ];

  static ({double x, double y, double z}) camAt(double t, UhudSim sim) {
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

    // Stay with Hamza through his last moments.
    final wh = _step(176, 179, t) * (1 - _step(193, 197, t));
    if (wh > 0) {
      final h = sim.muslimPos(mHamza, math.min(t, UhudT.hamzaFall));
      x += (h.dx - x) * wh;
      y += (h.dy - y) * wh;
      z += (5.6 - z) * wh;
    }
    // Stay with the Prophet ﷺ (light) during the retreat.
    final wp = _step(205, 209, t) * (1 - _step(246, 250, t));
    if (wp > 0) {
      final p = sim.prophetAt(t);
      x += (p.dx - x) * wp * 0.85;
      y += (p.dy - y) * wp * 0.85;
      z += (3.6 - z) * wp * 0.5;
    }
    return (x: x, y: y, z: z);
  }

  // ───────────────────────── paint ─────────────────────────
  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value;
    final st = UhudStatic.instance..ensureBuilt();
    final sim = UhudSim.instance;
    sim.fill(t, _frame);

    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = ui.Gradient.linear(Offset.zero, Offset(0, size.height), const [BadrColors.bg0, BadrColors.bg1]),
    );

    final bodyH = math.max(100.0, size.height - insetTop - insetBottom);
    final fit = math.min(size.width / UhudGeo.w, bodyH / UhudGeo.h) * 0.98;
    final cam = camAt(t, sim);
    final s = fit * cam.z;

    var shake = Offset.zero;
    var amp = 0.0;
    for (final f in sim.flashes) {
      final dt = t - f.t;
      if (dt >= 0 && dt < 0.45) amp += (1 - dt / 0.45) * 2.4 * f.size;
    }
    if (amp > 0) shake = Offset(math.sin(t * 61) * amp, math.cos(t * 53) * amp);

    final focus = Offset(size.width / 2, insetTop + bodyH / 2) + shake;
    final cp = Offset(cam.x, cam.y);
    Offset w2s(Offset w) => Offset((w.dx - cp.dx) * s + focus.dx, (w.dy - cp.dy) * s + focus.dy);

    canvas.save();
    canvas.translate(focus.dx, focus.dy);
    canvas.scale(s);
    canvas.translate(-cp.dx, -cp.dy);
    _drawMap(canvas, st, t);
    _drawFlankRoute(canvas, st, t);
    _drawGroundGlow(canvas, sim, t);
    canvas.restore();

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
  void _drawMap(Canvas canvas, UhudStatic st, double t) {
    final drawP = _step(0.4, 4.6, t);
    final fillA = _step(3.2, 6.2, t);
    if (fillA >= 0.999) {
      canvas.drawPicture(st.picture);
    } else {
      if (fillA > 0) {
        canvas.saveLayer(
          const Rect.fromLTWH(-20, -20, 1070, 810),
          Paint()..color = Color.fromRGBO(255, 255, 255, fillA),
        );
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

  void _drawFlankRoute(Canvas canvas, UhudStatic st, double t) {
    final a = math.max(_step(5, 7, t) * (1 - _step(9, 12, t)), _step(124, 128, t) * (1 - _step(172, 178, t)));
    if (a <= 0) return;
    final path = st.flankRoute.dashes(phase: t * 26);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round
        ..color = Color.fromRGBO(255, 200, 120, 0.22 * a),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round
        ..color = Color.fromRGBO(255, 236, 190, 0.95 * a),
    );
    final tip = st.flankRoute.at(st.flankRoute.length);
    final from = st.flankRoute.at(st.flankRoute.length - 10);
    final d = tip - from;
    final n = d / d.distance;
    final nr = Offset(-n.dy, n.dx);
    final a1 = tip - n * 16 + nr * 8, a2 = tip - n * 16 - nr * 8;
    canvas.drawPath(
      Path()
        ..moveTo(tip.dx, tip.dy)
        ..lineTo(a1.dx, a1.dy)
        ..lineTo(a2.dx, a2.dy)
        ..close(),
      Paint()..color = Color.fromRGBO(255, 236, 190, 0.95 * a),
    );
  }

  /// Soft pulse under the fallen heroes; the archers' hill glows while it is held.
  void _drawGroundGlow(Canvas canvas, UhudSim sim, double t) {
    final p = 0.5 + 0.5 * math.sin(t * 1.7);
    final hz = _step(UhudT.hamzaFall, UhudT.hamzaFall + 3, t) * (1 - _step(296, 304, t));
    if (hz > 0) {
      canvas.drawCircle(const Offset(651, 426), 34 + 5 * p, Paint()..color = Color.fromRGBO(255, 232, 160, 0.14 * hz));
      canvas.drawCircle(const Offset(651, 426), 15 + 2 * p, Paint()..color = Color.fromRGBO(255, 245, 210, 0.20 * hz));
    }
    final held = _step(103, 106, t) * (1 - _step(150, 154, t));
    if (held > 0) {
      canvas.drawOval(
        Rect.fromCenter(center: const Offset(428, 478), width: 190, height: 34 + 4 * p),
        Paint()
          ..color = Color.fromRGBO(120, 255, 200, 0.16 * held)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }
    final gv = _step(UhudT.musabFall, UhudT.musabFall + 3, t) * (1 - _step(296, 304, t));
    if (gv > 0) {
      final mp = sim.muslimBase(mMusab, UhudT.musabFall);
      canvas.drawCircle(mp, 22 + 3 * p, Paint()..color = Color.fromRGBO(255, 232, 160, 0.10 * gv));
    }
  }

  // ───────────────────────── soldiers ─────────────────────────
  void _drawSoldiers(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, UhudSim sim) {
    final f = _frame;
    final r = (s * 2.3).clamp(1.3, 5.2);
    final rect = Rect.fromLTWH(-12, -12, size.width + 24, size.height + 24);
    final mLine = <Offset>[], mArch = <Offset>[], mHyp = <Offset>[], mDead = <Offset>[];
    final qInf = <Offset>[], qCav = <Offset>[], qWom = <Offset>[], qDead = <Offset>[];

    for (var i = 0; i < kUMuslims; i++) {
      final stt = f.mSt[i];
      if (stt == uStHidden) continue;
      final sp = w2s(f.mPos[i]);
      if (!rect.contains(sp)) continue;
      final k = sim.mKind[i];
      final col = k == 1 ? _arch : (k == 2 ? _hyp : BadrColors.muslim);
      final a = f.mAl[i];
      if (a < 0.97) {
        canvas.drawCircle(sp, r, Paint()..color = col.withAlpha((255 * a * (stt == uStDead ? 0.4 : 1)).round()));
        continue;
      }
      if (stt == uStDead) {
        mDead.add(sp);
      } else if (k == 1) {
        mArch.add(sp);
      } else if (k == 2) {
        mHyp.add(sp);
      } else {
        mLine.add(sp);
      }
    }
    for (var i = 0; i < kUQuraysh; i++) {
      final stt = f.qSt[i];
      if (stt == uStHidden) continue;
      final sp = w2s(f.qPos[i]);
      if (!rect.contains(sp)) continue;
      final k = sim.qKind[i];
      final col = k == 1 ? _cav : (k == 2 ? _wom : BadrColors.quraysh);
      final a = f.qAl[i];
      if (a < 0.97) {
        canvas.drawCircle(sp, r * (k == 1 ? 1.35 : 1), Paint()..color = col.withAlpha((255 * a * (stt == uStDead ? 0.4 : 1)).round()));
        continue;
      }
      if (stt == uStDead) {
        qDead.add(sp);
      } else if (k == 1) {
        qCav.add(sp);
      } else if (k == 2) {
        qWom.add(sp);
      } else {
        qInf.add(sp);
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

    pts(mDead, BadrColors.muslim, 0.40, r * 2);
    pts(qDead, BadrColors.quraysh, 0.40, r * 2);
    pts(mLine, BadrColors.muslim, 0.10, r * 5);
    pts(mArch, _arch, 0.12, r * 5);
    pts(qInf, BadrColors.quraysh, 0.10, r * 5);
    pts(qCav, _cav, 0.16, r * 6.5);
    pts(mHyp, _hyp, 1.0, r * 2);
    pts(mLine, BadrColors.muslim, 1.0, r * 2);
    pts(mArch, _arch, 1.0, r * 2);
    pts(qInf, BadrColors.quraysh, 1.0, r * 2);
    pts(qCav, _cav, 1.0, r * 2.7);
    pts(qWom, _wom, 1.0, r * 2);

    // wounded rings: Abu Dujana, Talha
    for (final i in [mAbuDujana, mTalha]) {
      if (f.mSt[i] == uStWounded) _ring(canvas, w2s(f.mPos[i]), r, BadrColors.captive, t);
    }
  }

  void _ring(Canvas canvas, Offset p, double r, Color c, double t) {
    final k = 0.5 + 0.5 * math.sin(t * 5);
    canvas.drawCircle(
      p,
      r * (2.4 + 0.8 * k),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = c.withAlpha((255 * (0.6 + 0.3 * k)).round()),
    );
  }

  // ───────────────────────── prophet, banners ─────────────────────────
  void _drawProphet(Canvas canvas, double t, double s, Offset Function(Offset) w2s, UhudSim sim) {
    if (t < 22 || t > 322) return;
    final a = _step(22, 24, t) * (1 - _step(318, 322, t));
    final p = w2s(sim.prophetAt(t));
    final rr = (s * 4.6).clamp(6.0, 15.0);
    final pulse = 0.5 + 0.5 * math.sin(t * 2.6);
    // a symbol of light — the Prophet ﷺ is never drawn as a figure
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
    // a crack of red when he is struck
    final hit = t - 214;
    if (hit > 0 && hit < 1.4) {
      final k = hit / 1.4;
      canvas.drawCircle(
        p,
        rr * (1.4 + 2 * k),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Color.fromRGBO(255, 90, 90, 0.7 * (1 - k)),
      );
    }
  }

  void _flag(Canvas canvas, Offset p, Color c, double s, double a) {
    final len = (s * 26).clamp(11.0, 30.0);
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

  void _drawBanners(Canvas canvas, double t, double s, Offset Function(Offset) w2s, UhudSim sim) {
    final qf = sim.qFlag(t);
    if (qf != null) _flag(canvas, w2s(qf), const Color(0xFFC2352D), s, _step(34, 36, t));
    final mf = sim.mFlag(t);
    if (mf != null) _flag(canvas, w2s(mf), const Color(0xFFF4FFF8), s, _step(96, 98, t) * (1 - _step(318, 322, t)));
  }

  // ───────────────────────── effects ─────────────────────────
  double _h(int n) => hash01u(n);

  void _arrowStreak(Canvas canvas, Offset a, Offset b, double s, double alpha, Color c) {
    final d = b - a;
    final len = d.distance;
    if (len < 0.01) return;
    final n = d / len;
    canvas.drawLine(
      a,
      a - n * math.max(5.0, s * 9),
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

  void _drawEffects(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, UhudSim sim) {
    final cl = s.clamp(0.6, 1.8);

    // The messenger rides from Makkah to Madinah.
    if (t > 23 && t < 35) {
      final a = _step(23, 24, t) * (1 - _step(33.5, 35, t));
      final p = UhudSim.messenger.at(t);
      for (var k = 1; k <= 10; k++) {
        final q = w2s(UhudSim.messenger.at(t - k * 0.35));
        canvas.drawCircle(q, math.max(1.2, s * 3.2) * (1 - k * 0.08), Paint()..color = Color.fromRGBO(255, 236, 170, 0.35 * a * (1 - k / 11)));
      }
      final sp = w2s(p);
      canvas.drawCircle(sp, math.max(5.0, s * 9), Paint()..color = Color.fromRGBO(255, 236, 170, 0.22 * a));
      canvas.drawCircle(sp, math.max(2.4, s * 3.4), Paint()..color = Color.fromRGBO(255, 250, 225, a));
      _pill(canvas, ar ? 'رسالة العباس' : 'al-‘Abbas’s letter', sp + const Offset(0, -18), BadrColors.gold, a);
    }
    final landed = t - 34;
    if (landed > 0 && landed < 2) {
      final k = landed / 2;
      canvas.drawCircle(
        w2s(UhudGeo.madinah),
        s * 90 * k,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Color.fromRGBO(255, 230, 150, 0.6 * (1 - k)),
      );
    }

    // arrows from the archers' hill at Khalid's feints
    for (final w in const [(127.5, 131.5), (134.5, 138.5), (140.5, 144.5)]) {
      if (t < w.$1 || t > w.$2 + 1.1) continue;
      final first = ((t - 1.1 - w.$1) / 0.45).floor();
      final last = ((t - w.$1) / 0.45).floor();
      for (var v = math.max(first, 0); v <= last; v++) {
        final vt = w.$1 + v * 0.45;
        if (vt > w.$2) break;
        for (var j = 0; j < 24; j++) {
          final h1 = _h(v * 31 + j + (w.$1 * 3).round()), h2 = _h(v * 17 + j * 3 + 1), h3 = _h(v * 7 + j * 5 + 2);
          final launch = vt + h1 * 0.15;
          final x = (t - launch) / 0.9;
          if (x < 0 || x > 1) continue;
          final from = Offset(440 + h2 * 72, 474);
          final to = Offset(462 + (h3 - 0.5) * 36, 448 + h1 * 10);
          final pos = Offset.lerp(from, to, x)! + Offset(0, -math.sin(x * math.pi) * 8);
          _arrowStreak(canvas, w2s(pos), w2s(to), s, math.sin(x * math.pi) * 0.9, const Color(0xFFFFF1C2));
        }
      }
    }

    // arrows loosed at the Prophet's guard
    if (t > 208 && t < 233) {
      final fade = _step(208, 211, t) * (1 - _step(229, 233, t));
      final first = ((t - 1.0 - 208) / 0.5).floor();
      final last = ((t - 208) / 0.5).floor();
      for (var v = math.max(first, 0); v <= last; v++) {
        final vt = 208 + v * 0.5;
        for (var j = 0; j < 14; j++) {
          final h1 = _h(v * 13 + j), h2 = _h(v * 29 + j * 3 + 1), h3 = _h(v * 11 + j * 7 + 2);
          final launch = vt + h1 * 0.2;
          final x = (t - launch) / 0.8;
          if (x < 0 || x > 1) continue;
          final target = sim.prophetAt(launch + 0.5) + Offset((h3 - 0.5) * 16, (h2 - 0.5) * 12);
          final from = target + Offset(70 + h2 * 70, 18 + h1 * 40);
          final pos = Offset.lerp(from, target, x)! + Offset(0, -math.sin(x * math.pi) * 9);
          _arrowStreak(canvas, w2s(pos), w2s(target), s, math.sin(x * math.pi) * 0.9 * fade, const Color(0xFFFFE0B0));
        }
      }
    }

    // Wahshi's spear
    if (t > 184.6 && t < 186.8) {
      final x = ((t - 184.6) / 2.0).clamp(0.0, 1.0);
      final from = UhudGeo.wahshiRock + const Offset(4, 3);
      const to = Offset(649, 425);
      final pos = Offset.lerp(from, to, _sm(x))! + Offset(0, -math.sin(x * math.pi) * 10);
      final sp = w2s(pos);
      final d = w2s(to) - w2s(from);
      final n = d / math.max(d.distance, 1);
      canvas.drawLine(
        sp - n * math.max(14.0, s * 22),
        sp,
        Paint()
          ..strokeWidth = math.max(1.6, s * 1.2)
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFFFFF3D0),
      );
      canvas.drawCircle(sp, math.max(4.0, s * 5), Paint()..color = const Color(0x44FFF3D0));
    }

    // 'Umar's stones on the climbers
    if (t > 248 && t < 258.5) {
      final fade = _step(248, 249, t) * (1 - _step(257, 258.5, t));
      for (var j = 0; j < 30; j++) {
        final h1 = _h(j + 900), h2 = _h(j + 950);
        final launch = 248 + h1 * 9;
        final x = (t - launch) / 0.9;
        if (x < 0 || x > 1) continue;
        final from = UhudGeo.glenRock + Offset((h2 - 0.5) * 20, (h1 - 0.5) * 12);
        final to = Offset(752 + (h1 - 0.5) * 22, 345 + (h2 - 0.5) * 18);
        final pos = Offset.lerp(from, to, x)! + Offset(0, -math.sin(x * math.pi) * 12);
        canvas.drawCircle(w2s(pos), math.max(1.4, s * 1.3), Paint()..color = Color.fromRGBO(210, 190, 160, 0.9 * fade));
      }
    }

    // rising light over the martyrs
    void motes(Offset base, double from, double until, int seed, double strength) {
      final k = _step(from, from + 2.5, t) * (1 - _step(until - 5, until, t));
      if (k <= 0) return;
      for (var i = 0; i < 16; i++) {
        final ph = (t * (0.14 + _h(seed + i) * 0.1) + _h(seed + i + 50)) % 1.0;
        final p = w2s(base + Offset((_h(seed + i + 9) - 0.5) * 14 + math.sin(t + i) * 1.4, -ph * 46));
        final a = math.sin(ph * math.pi) * k * strength;
        canvas.drawCircle(p, math.max(1.2, s * 1.6), Paint()..color = Color.fromRGBO(255, 244, 200, 0.85 * a));
        canvas.drawCircle(p, math.max(3.0, s * 4.4), Paint()..color = Color.fromRGBO(255, 236, 170, 0.12 * a));
      }
    }

    motes(const Offset(651, 426), UhudT.hamzaFall, 300, 100, 1.0);
    motes(sim.muslimBase(mHandhala, UhudT.handhalaFall), UhudT.handhalaFall, 260, 200, 0.8);
    motes(sim.muslimBase(mMusab, UhudT.musabFall), UhudT.musabFall, 260, 300, 0.8);
    motes(const Offset(628, 362), 214.5, 260, 400, 0.7);

    // the rumour spreads like a shockwave
    final rum = t - UhudT.musabFall;
    if (rum > 0 && rum < 12) {
      final k = rum / 12;
      final c = w2s(sim.muslimBase(mMusab, UhudT.musabFall));
      for (var i = 0; i < 2; i++) {
        final kk = (k - i * 0.14).clamp(0.0, 1.0);
        canvas.drawCircle(
          c,
          s * 330 * kk,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3
            ..color = Color.fromRGBO(255, 80, 80, 0.45 * (1 - kk)),
        );
      }
    }

    // clash sparks and impacts
    final melee = _step(134, 138, t) * (1 - _step(146, 150, t)) + _step(160, 166, t) * (1 - _step(176, 180, t)) +
        _step(176, 180, t) * (1 - _step(198, 204, t)) * 0.7;
    if (melee > 0) {
      final centre = t < 150 ? UhudGeo.p(20, 60) : const Offset(598, 364);
      for (var i = 0; i < 60; i++) {
        final per = 0.7 + _h(i + 70) * 0.8;
        final ph = ((t + _h(i + 71) * 5) % per) / per;
        if (ph > 0.3) continue;
        final k = ph / 0.3;
        final pos = centre + Offset((_h(i + 72) - 0.5) * 150, (_h(i + 73) - 0.5) * 110);
        _spark(canvas, w2s(pos), 9 * cl * (0.6 + k * 0.6), 0.75 * (1 - k) * melee.clamp(0.0, 1.0));
      }
    }
    for (final fx in sim.flashes) {
      final dt = t - fx.t;
      if (dt < 0 || dt > 0.8) continue;
      final k = dt / 0.8;
      final p = w2s(fx.at);
      canvas.drawCircle(p, (10 + 40 * k) * cl * fx.size, Paint()..color = Color.fromRGBO(255, 235, 190, 0.28 * (1 - k)));
      _spark(canvas, p, 30 * cl * fx.size * (0.5 + k), 1 - k);
      canvas.drawCircle(p, 7 * cl * fx.size * (1 - k), Paint()..color = Color.fromRGBO(255, 255, 255, 0.95 * (1 - k)));
    }
  }

  void _pill(Canvas canvas, String text, Offset at, Color col, double a, {double size = 11}) {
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

  void _drawShouts(Canvas canvas, double t, double s, Offset Function(Offset) w2s, UhudSim sim) {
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
        s * 38 * k,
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
      )..layout(maxWidth: 260);
      if (_tp.length > 500) _tp.clear();
      return tp;
    });
  }

  static const List<(String, String, Offset, double, int, double)> _labels = [
    ('جبل أحد', 'Jabal Uhud', Offset(480, 92), 0.0, 3, 1.55),
    ('شعب جبل أحد', 'Shi‘b of Uhud', Offset(882, 150), -0.78, 3, 1.0),
    ('معسكر المسلمين', 'Muslim camp', Offset(556, 372), 0.0, 1, 1.0),
    ('معسكر قريش', 'Quraysh camp', Offset(722, 506), -0.48, 2, 1.0),
    ('مشركو قريش', 'Polytheists of Quraysh', Offset(650, 432), -0.48, 2, 0.9),
    ('موقع الرماة', 'Archers’ post', Offset(440, 424), 0.0, 1, 0.9),
    ('جبل الرماة', 'Jabal al-Rumat', Offset(402, 524), 0.0, 0, 1.15),
    ('عينين (الرماة)', '‘Aynayn (the archers)', Offset(412, 556), 0.0, 0, 0.9),
    ('التفاف خيل المشركين\n(خالد بن الوليد)', 'The polytheists’ cavalry\nflank (Khalid ibn al-Walid)', Offset(188, 424), 0.0, 2, 0.95),
    ('وادي قناة', 'Wadi Qanat', Offset(442, 664), 0.0, 0, 1.3),
    ('باتجاه مكة', 'Toward Makkah', Offset(120, 632), 0.0, 0, 0.95),
    ('باتجاه المدينة المنورة', 'Toward Madinah', Offset(774, 708), 0.0, 0, 0.95),
    ('الشمال', 'North', Offset(100, 72), 0.0, 0, 1.0),
    ('المدينة المنورة', 'Madinah', Offset(948, 728), 0.0, 3, 1.0),
  ];

  void _drawMapLabels(Canvas canvas, Size size, double t, double zoom, Offset Function(Offset) w2s) {
    final reveal = _step(5.6, 8.2, t);
    if (reveal <= 0) return;
    final fade = (1 - _step(1.9, 3.2, zoom) * 0.9) * reveal;
    final base = (9.0 + 1.5 * math.sqrt(zoom)).clamp(9.0, 13.5);
    for (final l in _labels) {
      final color = switch (l.$5) {
        1 => const Color(0xFF8BF0C0),
        2 => const Color(0xFFFF9C9C),
        3 => const Color(0xFFF2D98A),
        _ => const Color(0xFFEFE8D8),
      };
      final tp = _text(ar ? l.$1 : l.$2, base * l.$6, color.withAlpha((255 * fade).round()), w: l.$6 > 1.3 ? FontWeight.w800 : FontWeight.w600);
      final p = w2s(l.$3);
      canvas.save();
      canvas.translate(p.dx, p.dy);
      if (l.$4 != 0) canvas.rotate(l.$4);
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
    }
  }

  void _drawTags(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, UhudSim sim) {
    final f = _frame;
    final r = (s * 2.3).clamp(1.3, 5.2);
    for (final tag in sim.tags) {
      if (t < tag.t0 || t > tag.t1) continue;
      final fadeIn = _step(tag.t0, tag.t0 + 0.6, t) * (1 - _step(tag.t1 - 0.6, tag.t1, t));
      final pos = tag.muslim ? f.mPos[tag.index] : f.qPos[tag.index];
      final stt = tag.muslim ? f.mSt[tag.index] : f.qSt[tag.index];
      if (stt == uStHidden) continue;
      final p = w2s(pos);
      final col = tag.muslim ? BadrColors.muslim : BadrColors.quraysh;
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
    // dust of battle
    final dust = (_step(134, 140, t) * (1 - _step(176, 186, t)) + _step(196, 204, t) * (1 - _step(238, 246, t)) * 0.8) *
        (0.5 + 0.5 * math.sin(t * 1.3));
    if (dust > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(150, 110, 60, 0.10 * dust.clamp(0.0, 1.0)));
    }
    // evening light after the battle
    final dusk = _step(268, 306, t) * (1 - _step(320, 326, t) * 0.4);
    if (dusk > 0) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = ui.Gradient.linear(Offset(0, size.height), Offset.zero, [
            Color.fromRGBO(255, 130, 70, 0.26 * dusk),
            Color.fromRGBO(40, 20, 60, 0.20 * dusk),
          ]),
      );
    }
    // time slows as Hamza falls: cooler, quieter, heavier vignette
    final slow = 1 - UhudT.paceAt(t);
    if (slow > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(20, 30, 70, 0.30 * (slow / 0.62)));
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.radial(size.center(Offset.zero), size.longestSide * 0.72, [
          const Color(0x00000000),
          Color.fromRGBO(0, 0, 0, 0.60 + 0.25 * (slow / 0.62)),
        ], const [0.55, 1.0]),
    );
  }

  @override
  bool shouldRepaint(covariant UhudPainter old) =>
      old.ar != ar || old.insetTop != insetTop || old.insetBottom != insetBottom;
}
