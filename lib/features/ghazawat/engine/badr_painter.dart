import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'badr_geometry.dart';
import 'badr_sim.dart';
import 'badr_static_layer.dart';

class _CamKey {
  final double t, x, y, z;
  const _CamKey(this.t, this.x, this.y, this.z);
}

double _sm(double x) {
  x = x.clamp(0.0, 1.0);
  return x * x * (3 - 2 * x);
}

double _step(double a, double b, double t) => _sm((t - a) / (b - a));

/// Colours of the film.
class BadrColors {
  BadrColors._();
  static const Color muslim = Color(0xFF3DDC97);
  static const Color quraysh = Color(0xFFFF5D5D);
  static const Color captive = Color(0xFFFFC857);
  static const Color gold = Color(0xFFE6C877);
  static const Color water = Color(0xFF4CC9F0);
  static const Color bg0 = Color(0xFF060A16);
  static const Color bg1 = Color(0xFF0D1428);
}

class BadrPainter extends CustomPainter {
  final ValueListenable<double> time;
  final bool ar;
  final double insetTop, insetBottom;

  BadrPainter({required this.time, required this.ar, required this.insetTop, required this.insetBottom})
      : super(repaint: time);

  static final BadrFrame _frame = BadrFrame();
  static final Map<String, TextPainter> _tp = {};

  // ───────────────────────── camera ─────────────────────────
  static const List<_CamKey> _keys = [
    _CamKey(0, 168, 145, 1.0),
    _CamKey(7, 168, 145, 1.06),
    _CamKey(8.5, 150, 62, 1.7),
    _CamKey(15, 142, 108, 1.9),
    _CamKey(19, 130, 142, 2.3),
    _CamKey(26, 150, 140, 2.2),
    _CamKey(34, 172, 136, 2.7),
    _CamKey(38, 132, 150, 2.2),
    _CamKey(43, 128, 152, 1.9),
    _CamKey(47, 160, 150, 1.35),
    _CamKey(56, 165, 150, 1.3),
    _CamKey(60, 218, 190, 1.5),
    _CamKey(66, 216, 172, 1.55),
    _CamKey(72, 192, 160, 1.8),
    _CamKey(82, 226, 166, 2.0),
    _CamKey(88, 150, 150, 1.8),
    _CamKey(96, 140, 152, 2.0),
    _CamKey(101, 122, 156, 2.7),
    _CamKey(110, 120, 156, 2.9),
    _CamKey(114, 176, 138, 3.0),
    _CamKey(123, 166, 150, 2.6),
    _CamKey(128, 160, 158, 3.0),
    _CamKey(141, 160, 160, 2.8),
    _CamKey(146, 168, 160, 1.9),
    _CamKey(151, 138, 158, 2.4),
    _CamKey(157, 160, 162, 2.4),
    _CamKey(166, 172, 168, 2.9),
    _CamKey(176, 176, 170, 2.6),
    _CamKey(202, 205, 190, 1.7),
    _CamKey(208, 215, 205, 1.3),
    _CamKey(214, 170, 160, 1.5),
    _CamKey(224, 150, 160, 1.7),
    _CamKey(228, 146, 190, 2.2),
    _CamKey(233, 163, 208, 1.7),
    _CamKey(238, 150, 120, 1.4),
    _CamKey(248, 146, 55, 1.3),
    _CamKey(258, 168, 145, 1.0),
    _CamKey(264, 168, 145, 1.0),
  ];

  static ({double x, double y, double z}) camAt(double t, BadrSim sim) {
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

    // Follow Abu Jahl through the decisive moments.
    final w = _step(178, 181, t) * (1 - _step(197, 200, t));
    if (w > 0) {
      final abu = sim.qurayshBase(0, math.min(t, BadrT.abuFall));
      x = x + (abu.dx - x) * w * 0.9;
      y = y + (abu.dy - y) * w * 0.9;
      z = z + (3.0 - z) * w;
    }
    return (x: x, y: y, z: z);
  }

  // ───────────────────────── paint ─────────────────────────
  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value;
    final st = BadrStatic.instance..ensureBuilt();
    final sim = BadrSim.instance;
    sim.fill(t, _frame);

    // background
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.linear(Offset.zero, Offset(0, size.height), const [BadrColors.bg0, BadrColors.bg1]),
    );

    final bodyH = math.max(100.0, size.height - insetTop - insetBottom);
    final fit = math.min(size.width / BadrGeo.w, bodyH / BadrGeo.h) * 0.98;
    final cam = camAt(t, sim);
    final s = fit * cam.z;

    // camera shake from impacts
    var shake = Offset.zero;
    double amp = 0;
    for (final f in sim.flashes) {
      final dt = t - f.t;
      if (dt >= 0 && dt < 0.4) amp += (1 - dt / 0.4) * 2.2 * f.size;
    }
    if (t > BadrT.surge && t < BadrT.surge + 1.3) amp += (1 - (t - BadrT.surge) / 1.3) * 4;
    if (amp > 0) {
      shake = Offset(math.sin(t * 61) * amp, math.cos(t * 53) * amp);
    }

    final focus = Offset(size.width / 2, insetTop + bodyH / 2) + shake;
    final camPos = Offset(cam.x, cam.y);
    Offset w2s(Offset w) => Offset((w.dx - camPos.dx) * s + focus.dx, (w.dy - camPos.dy) * s + focus.dy);

    // ── world layer ──
    canvas.save();
    canvas.translate(focus.dx, focus.dy);
    canvas.scale(s);
    canvas.translate(-camPos.dx, -camPos.dy);

    _drawMap(canvas, st, t);
    _drawGround(canvas, st, t);
    _drawRoutes(canvas, st, t);
    _drawStructures(canvas, t);
    canvas.restore();

    _drawEffectsUnder(canvas, size, t, s, w2s, sim);
    _drawSoldiers(canvas, size, t, s, w2s, sim);
    _drawEffectsOver(canvas, size, t, s, w2s, sim);
    _drawMapLabels(canvas, size, t, cam.z, w2s);
    _drawTags(canvas, size, t, s, w2s, sim);
    _drawAtmosphere(canvas, size, t);
  }

  // ───────────────────────── map ─────────────────────────
  void _drawMap(Canvas canvas, BadrStatic st, double t) {
    // Intro: the ridges are drawn stroke by stroke, then the map fills in.
    final drawP = _step(0.4, 4.2, t);
    final fillA = _step(3.0, 5.6, t);
    if (fillA >= 0.999) {
      canvas.drawPicture(st.picture);
    } else {
      if (fillA > 0) {
        canvas.saveLayer(
          const Rect.fromLTWH(-20, -20, 400, 330),
          Paint()..color = Color.fromRGBO(255, 255, 255, fillA),
        );
        canvas.drawPicture(st.picture);
        canvas.restore();
      }
      final pen = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round
        ..color = BadrColors.gold.withAlpha((255 * (1 - fillA)).round());
      for (final m in st.outlines) {
        canvas.drawPath(m.extractPath(0, m.length * drawP), pen);
      }
    }
  }

  void _drawGround(Canvas canvas, BadrStatic st, double t) {
    // mud (Quraysh) & firm sand (Muslims) after the rain
    final mud = _step(42, 52, t) * 0.55 + (t > 56 ? 0.0 : 0.0);
    if (mud > 0 && t < 160) {
      final p = Paint()..color = Color.fromRGBO(92, 62, 36, 0.38 * mud);
      for (var i = 0; i < st.mudBlobs.length; i++) {
        canvas.drawCircle(st.mudBlobs[i], 6 + hash01(i) * 10, p);
      }
    }
    final firm = _step(42, 50, t) * (1 - _step(86, 92, t));
    if (firm > 0) {
      for (var i = 0; i < st.sparkles.length; i++) {
        final tw = 0.5 + 0.5 * math.sin(t * 2.2 + i * 1.7);
        canvas.drawCircle(
          st.sparkles[i],
          0.45 + 0.25 * tw,
          Paint()..color = Color.fromRGBO(255, 233, 170, 0.55 * firm * tw),
        );
      }
    }

    // battlefield rectangle pulses during combat
    final pulse = _step(112, 118, t) * (1 - _step(196, 204, t));
    if (pulse > 0) {
      final a = 0.10 + 0.08 * math.sin(t * 3);
      canvas.drawPath(BadrGeo.fieldPath(), Paint()..color = Color.fromRGBO(255, 255, 255, a * pulse));
    }

    // wells: covered ones, and the new basin
    for (var i = 0; i < BadrGeo.coveredWells.length; i++) {
      final c = BadrGeo.coveredWells[i];
      final cover = _step(BadrT.wellCover[i], BadrT.wellCover[i] + 1.2, t);
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = Color.fromRGBO(120, 200, 235, 0.9 * (1 - cover) + 0.2);
      canvas.drawCircle(c, 3.4, Paint()..color = Color.lerp(const Color(0xFF1D5E7A), const Color(0xFF6B5636), cover)!);
      canvas.drawCircle(c, 3.4, ring);
      // dust puff when buried
      final dt = t - BadrT.wellCover[i];
      if (dt > 0 && dt < 1.6) {
        final k = dt / 1.6;
        canvas.drawCircle(c, 3 + 9 * k, Paint()..color = Color.fromRGBO(200, 170, 120, 0.4 * (1 - k)));
      }
    }
    final pg = _step(BadrT.poolStart, BadrT.poolEnd, t);
    final base = _step(0, 1, pg);
    if (base > 0) {
      final r = 5.6 * base;
      canvas.drawCircle(BadrGeo.pool, r * 2.4, Paint()..color = Color.fromRGBO(76, 201, 240, 0.12));
      canvas.drawCircle(BadrGeo.pool, r, Paint()..color = const Color(0xFF2AA9D8));
      for (var k = 0; k < 2; k++) {
        final ph = ((t * 0.5) + k * 0.5) % 1.0;
        canvas.drawCircle(
          BadrGeo.pool,
          r * (0.6 + ph * 1.0),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.5
            ..color = Color.fromRGBO(190, 240, 255, 0.7 * (1 - ph)),
        );
      }
    }
  }

  void _drawRoutes(Canvas canvas, BadrStatic st, double t) {
    final up = _step(4.2, 7.2, t);
    if (up <= 0) return;
    final phase = t * 9;
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..color = const Color(0x33E6C877);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFF1E3B0);
    for (final r in [st.mainRoute, st.madinahRoute]) {
      final path = r.dashes(phase: phase, upTo: up);
      canvas.drawPath(path, glow);
      canvas.drawPath(path, line);
    }
    if (up > 0.98) {
      _arrowHead(canvas, st.mainRoute.at(st.mainRoute.length), st.mainRoute.at(st.mainRoute.length - 4), line);
      _arrowHead(canvas, st.mainRoute.at(0), st.mainRoute.at(4), line);
      _arrowHead(canvas, st.madinahRoute.at(st.madinahRoute.length), st.madinahRoute.at(st.madinahRoute.length - 4), line);
    }
  }

  void _arrowHead(Canvas canvas, Offset tip, Offset from, Paint p) {
    final d = tip - from;
    final len = d.distance;
    if (len == 0) return;
    final n = d / len;
    final nrm = Offset(-n.dy, n.dx);
    final a = tip - n * 6 + nrm * 3.2;
    final b = tip - n * 6 - nrm * 3.2;
    canvas.drawPath(
      Path()
        ..moveTo(tip.dx, tip.dy)
        ..lineTo(a.dx, a.dy)
        ..lineTo(b.dx, b.dy)
        ..close(),
      Paint()..color = p.color,
    );
  }

  /// 'Arish (command post), graves glow.
  void _drawStructures(Canvas canvas, double t) {
    // the 'arish: a golden tent on the leaf-shaped hill
    final built = _step(BadrT.arishStart, BadrT.arishEnd, t);
    if (built > 0) {
      final c = BadrGeo.arish;
      var glowBoost = 0.0;
      glowBoost += _step(BadrT.duaStart, BadrT.duaStart + 6, t) * (1 - _step(BadrT.duaEnd, BadrT.duaEnd + 2, t));
      final out = (t - 153.5).abs() < 2 ? 1 - (t - 153.5).abs() / 2 : 0.0;
      final pulse = 0.5 + 0.5 * math.sin(t * 2.4);
      final gr = 9 + 8 * glowBoost + 4 * out + 1.5 * pulse;
      canvas.drawCircle(c, gr * built, Paint()..color = Color.fromRGBO(230, 200, 119, 0.10 + 0.14 * glowBoost + 0.1 * out));
      canvas.drawCircle(c, gr * 0.55 * built, Paint()..color = Color.fromRGBO(255, 230, 160, 0.16 + 0.1 * glowBoost));
      final k = built;
      final tent = Path()
        ..moveTo(c.dx - 5.5 * k, c.dy + 3.5 * k)
        ..lineTo(c.dx, c.dy - 5.5 * k)
        ..lineTo(c.dx + 5.5 * k, c.dy + 3.5 * k)
        ..close();
      canvas.drawPath(tent, Paint()..color = const Color(0xFFE6C877));
      canvas.drawPath(
        tent,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.7
          ..color = const Color(0xFFFFF4CC),
      );
      canvas.drawLine(
        Offset(c.dx, c.dy - 5.5 * k),
        Offset(c.dx, c.dy - 9 * k),
        Paint()
          ..strokeWidth = 0.7
          ..color = const Color(0xFFFFF4CC),
      );
    }

    // graves glow after burial
    final g = _step(230, 236, t);
    if (g > 0) {
      final p = 0.5 + 0.5 * math.sin(t * 1.6);
      canvas.drawCircle(BadrGeo.muslimGraves, 9 + 2 * p, Paint()..color = Color.fromRGBO(61, 220, 151, 0.16 * g));
      canvas.drawCircle(BadrGeo.qalib, 11 + 2 * p, Paint()..color = Color.fromRGBO(255, 93, 93, 0.10 * g));
    }
  }

  // ───────────────────────── soldiers ─────────────────────────
  void _drawSoldiers(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, BadrSim sim) {
    final f = _frame;
    final r = (s * 1.0).clamp(1.5, 5.0);
    final mAlive = <Offset>[], mDead = <Offset>[], qAlive = <Offset>[], qDead = <Offset>[], caps = <Offset>[];
    final rect = Rect.fromLTWH(-12, -12, size.width + 24, size.height + 24);

    void collect(List<Offset> pos, List<int> st, List<double> al, Color col, List<Offset> alive, List<Offset> dead) {
      for (var i = 0; i < pos.length; i++) {
        final state = st[i];
        if (state == stHidden) continue;
        final sp = w2s(pos[i]);
        if (!rect.contains(sp)) continue;
        final a = al[i];
        if (a < 0.97) {
          final base = state == stDead ? 0.38 : 1.0;
          canvas.drawCircle(sp, r, Paint()..color = (state == stCaptive ? BadrColors.captive : col).withAlpha((255 * a * base).round()));
          continue;
        }
        switch (state) {
          case stDead:
            dead.add(sp);
          case stCaptive:
            caps.add(sp);
          default:
            alive.add(sp);
        }
      }
    }

    collect(f.mPos, f.mSt, f.mAl, BadrColors.muslim, mAlive, mDead);
    collect(f.qPos, f.qSt, f.qAl, BadrColors.quraysh, qAlive, qDead);

    final dot = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = r * 2
      ..style = PaintingStyle.stroke;
    final glow = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = r * 5.2
      ..style = PaintingStyle.stroke;

    void pts(List<Offset> p, Color c, double a, Paint base) {
      if (p.isEmpty) return;
      canvas.drawPoints(ui.PointMode.points, p, base..color = c.withAlpha((255 * a).round()));
    }

    // dead first (under), then glows, then living dots
    pts(mDead, BadrColors.muslim, 0.38, dot);
    pts(qDead, BadrColors.quraysh, 0.38, dot);
    pts(mAlive, BadrColors.muslim, 0.10, glow);
    pts(qAlive, BadrColors.quraysh, 0.10, glow);
    pts(caps, BadrColors.captive, 0.12, glow);
    pts(mAlive, BadrColors.muslim, 1.0, dot);
    pts(qAlive, BadrColors.quraysh, 1.0, dot);
    pts(caps, BadrColors.captive, 1.0, dot);

    // wounded rings
    for (var i = 0; i < kMuslims; i++) {
      if (f.mSt[i] == stWounded) _ring(canvas, w2s(f.mPos[i]), r, BadrColors.captive, t);
    }
    for (var i = 0; i < kQuraysh; i++) {
      if (f.qSt[i] == stWounded) _ring(canvas, w2s(f.qPos[i]), r, BadrColors.quraysh, t);
    }

    // spears of Abu Jahl's guards
    final spearT = _step(178, 181, t) * (1 - _step(187, 190, t));
    if (spearT > 0) {
      final abu = f.qPos[0];
      final sp = Paint()
        ..strokeWidth = math.max(0.8, s * 0.35)
        ..strokeCap = StrokeCap.round
        ..color = Color.fromRGBO(220, 228, 245, 0.85 * spearT);
      for (final g in sim.qGuards) {
        final p = f.qPos[g];
        var d = p - abu;
        final len = d.distance;
        if (len < 0.01) continue;
        d = d / len;
        canvas.drawLine(w2s(p), w2s(p + d * 4.2), sp);
      }
    }

    // scout on horseback
    if (t > 66 && t < 77) {
      final p = w2s(f.qPos[5]);
      canvas.drawCircle(p, r * 1.9, Paint()..color = Color.fromRGBO(255, 160, 100, 0.9));
      canvas.drawCircle(
        p,
        r * 3.2,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = Color.fromRGBO(255, 190, 140, 0.6),
      );
      for (var k = 1; k <= 9; k++) {
        final tp = w2s(sim.qurayshPos(5, t - k * 0.28));
        canvas.drawCircle(tp, r * (1.1 - k * 0.09), Paint()..color = Color.fromRGBO(255, 190, 140, 0.35 * (1 - k / 10)));
      }
    }
  }

  void _ring(Canvas canvas, Offset p, double r, Color c, double t) {
    final k = 0.5 + 0.5 * math.sin(t * 5);
    canvas.drawCircle(
      p,
      r * (2.2 + 0.8 * k),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = c.withAlpha((255 * (0.6 + 0.3 * k)).round()),
    );
  }

  // ───────────────────────── effects ─────────────────────────
  void _drawEffectsUnder(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, BadrSim sim) {
    // du'a: golden motes rising from the 'arish
    final dua = _step(BadrT.duaStart, BadrT.duaStart + 4, t) * (1 - _step(BadrT.duaEnd, BadrT.duaEnd + 3, t));
    if (dua > 0) {
      for (var i = 0; i < 46; i++) {
        final ph = (t * (0.18 + hash01(i) * 0.15) + hash01(i + 90)) % 1.0;
        final base = BadrGeo.arish + Offset((hash01(i + 5) - 0.5) * 9, 0);
        final p = w2s(base + Offset(math.sin(t + i) * 1.5, -ph * 42));
        final a = math.sin(ph * math.pi) * dua;
        canvas.drawCircle(p, math.max(1.0, s * 0.45) * (1 - ph * 0.4), Paint()..color = Color.fromRGBO(255, 232, 160, 0.8 * a));
      }
      // a soft column of light
      final top = w2s(BadrGeo.arish + const Offset(0, -46));
      final bot = w2s(BadrGeo.arish);
      canvas.drawRect(
        Rect.fromLTRB(bot.dx - s * 4, top.dy, bot.dx + s * 4, bot.dy),
        Paint()
          ..shader = ui.Gradient.linear(bot, top, [
            Color.fromRGBO(255, 230, 160, 0.20 * dua),
            const Color(0x00FFE6A0),
          ]),
      );
    }

    // exit of the 'arish: golden shockwave
    final ex = t - 153.5;
    if (ex > 0 && ex < 2.2) {
      final k = ex / 2.2;
      canvas.drawCircle(
        w2s(BadrGeo.arish),
        s * 62 * k,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..color = Color.fromRGBO(255, 225, 140, 0.55 * (1 - k)),
      );
    }

    // dispute lightning between Utba and Abu Jahl
    if (t > 78.5 && t < 84) {
      final a = w2s(sim.qurayshPos(1, t));
      final b = w2s(sim.qurayshPos(0, t));
      final flick = (math.sin(t * 22) > 0) ? 1.0 : 0.35;
      final path = Path()..moveTo(a.dx, a.dy);
      final d = b - a;
      final nrm = Offset(-d.dy, d.dx) / math.max(d.distance, 1);
      for (var k = 1; k <= 4; k++) {
        final p = a + d * (k / 5) + nrm * ((k.isEven ? 1 : -1) * 5.0);
        path.lineTo(p.dx, p.dy);
      }
      path.lineTo(b.dx, b.dy);
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..color = Color.fromRGBO(255, 110, 90, 0.8 * flick),
      );
    }

    // 'Abd al-Rahman points out Abu Jahl
    if (t > 181 && t < 183) {
      final a = w2s(sim.muslimPos(18, t));
      final b = w2s(sim.qurayshPos(0, t));
      final k = _step(181, 181.8, t) * (1 - _step(182.2, 183, t));
      canvas.drawLine(
        a,
        b,
        Paint()
          ..strokeWidth = 1.2
          ..color = Color.fromRGBO(255, 225, 140, 0.8 * k),
      );
    }

    // Bilal's cry
    final cry = t - 190.2;
    if (cry > 0 && cry < 1.8) {
      final k = cry / 1.8;
      final p = w2s(sim.muslimPos(17, t));
      for (var i = 0; i < 2; i++) {
        final kk = (k - i * 0.18).clamp(0.0, 1.0);
        canvas.drawCircle(
          p,
          s * 26 * kk,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6
            ..color = Color.fromRGBO(170, 220, 255, 0.6 * (1 - kk)),
        );
      }
    }
  }

  void _drawEffectsOver(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, BadrSim sim) {
    // arrow volleys
    if (t > BadrT.arrowsStart - 0.2 && t < BadrT.arrowsEnd + 1.2) {
      const interval = 0.5;
      final first = ((t - 1.2 - BadrT.arrowsStart) / interval).floor();
      final last = ((t - BadrT.arrowsStart) / interval).floor();
      for (var v = math.max(first, 0); v <= last; v++) {
        final vt = BadrT.arrowsStart + v * interval;
        if (vt > BadrT.arrowsEnd) break;
        for (var j = 0; j < 26; j++) {
          final h1 = hash01(v * 31 + j), h2 = hash01(v * 17 + j * 3 + 1), h3 = hash01(v * 7 + j * 5 + 2);
          final launch = vt + h1 * 0.18;
          final x = (t - launch) / 1.0;
          if (x < 0 || x > 1) continue;
          final l = (h2 - 0.5) * 92;
          final from = BadrGeo.p(-21, l);
          final to = BadrGeo.p(sim.qFrontS(launch + 0.6) + h3 * 7, l + (h3 - 0.5) * 8);
          final pos = Offset.lerp(from, to, x)! + Offset(0, -math.sin(x * math.pi) * 5);
          final dir = (to - from);
          final d = dir / dir.distance;
          final a = math.sin(x * math.pi);
          final p0 = w2s(pos), p1 = w2s(pos - d * 4);
          canvas.drawLine(
            p0,
            p1,
            Paint()
              ..strokeWidth = math.max(0.9, s * 0.3)
              ..strokeCap = StrokeCap.round
              ..color = Color.fromRGBO(255, 244, 200, 0.9 * a),
          );
        }
      }
    }

    // handful of dust thrown at the enemy
    if (t > BadrT.dustStart && t < BadrT.dustEnd + 1.8) {
      for (var j = 0; j < 80; j++) {
        final h1 = hash01(j + 400), h2 = hash01(j + 500), h3 = hash01(j + 600);
        final x = (t - (BadrT.dustStart + h1 * 1.6)) / 1.9;
        if (x < 0 || x > 1) continue;
        final from = BadrGeo.arish + Offset((h2 - 0.5) * 4, (h3 - 0.5) * 4);
        final to = BadrGeo.p(2 + h3 * 14, (h2 - 0.5) * 70);
        final k = _sm(x);
        final p = w2s(Offset.lerp(from, to, k)! + Offset(0, -math.sin(x * math.pi) * 4));
        canvas.drawCircle(p, math.max(1.0, s * (0.35 + h1 * 0.45)), Paint()..color = Color.fromRGBO(236, 208, 160, 0.75 * (1 - x)));
      }
    }

    // angels: slow beams of white-gold light descending on the Muslim ranks
    final ang = _step(BadrT.angelsStart, BadrT.angelsStart + 3, t) * (1 - _step(BadrT.angelsEnd - 4, BadrT.angelsEnd, t));
    if (ang > 0) {
      for (var i = 0; i < 64; i++) {
        final ph = (t * (0.16 + hash01(i + 40) * 0.12) + hash01(i)) % 1.0;
        final center = BadrGeo.p(-10 + hash01(i + 7) * 30, (hash01(i + 13) - 0.5) * 100);
        final p = w2s(center + Offset(math.sin(t * 0.7 + i) * 2, -(1 - ph) * 36));
        final a = math.sin(ph * math.pi) * ang;
        final rr = math.max(1.3, s * 0.55);
        canvas.drawCircle(p, rr * 3, Paint()..color = Color.fromRGBO(255, 244, 200, 0.10 * a));
        canvas.drawCircle(p, rr, Paint()..color = Color.fromRGBO(255, 252, 235, 0.9 * a));
        canvas.drawLine(
          p,
          p + Offset(0, -rr * 6),
          Paint()
            ..strokeWidth = 0.8
            ..color = Color.fromRGBO(255, 244, 200, 0.35 * a),
        );
      }
    }

    // generic melee sparks
    final melee = _step(157.5, 160, t) * (1 - _step(176, 180, t));
    if (melee > 0) {
      for (var i = 0; i < 46; i++) {
        final per = 0.7 + hash01(i + 70) * 0.8;
        final ph = ((t + hash01(i + 71) * 5) % per) / per;
        if (ph > 0.3) continue;
        final k = ph / 0.3;
        final centre = BadrGeo.p(-2 + (hash01(i + 72) - 0.5) * 8, (hash01(i + 73) - 0.5) * 90);
        _spark(canvas, w2s(centre), s * 1.8 * (0.6 + k * 0.6), 0.8 * (1 - k) * melee);
      }
    }

    // named impacts
    for (final fx in sim.flashes) {
      final dt = t - fx.t;
      if (dt < 0 || dt > 0.7) continue;
      final k = dt / 0.7;
      final p = w2s(fx.at);
      canvas.drawCircle(p, s * (2 + 9 * k) * fx.size, Paint()..color = Color.fromRGBO(255, 235, 190, 0.28 * (1 - k)));
      _spark(canvas, p, s * 5 * fx.size * (0.5 + k), 1 - k);
      canvas.drawCircle(p, s * 1.4 * fx.size * (1 - k), Paint()..color = Color.fromRGBO(255, 255, 255, 0.95 * (1 - k)));
    }
  }

  void _spark(Canvas canvas, Offset p, double r, double a) {
    if (a <= 0) return;
    final paint = Paint()
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..color = Color.fromRGBO(255, 240, 200, a.clamp(0.0, 1.0));
    for (var k = 0; k < 6; k++) {
      final ang = k * math.pi / 3 + 0.4;
      canvas.drawLine(p + Offset(math.cos(ang), math.sin(ang)) * r * 0.3, p + Offset(math.cos(ang), math.sin(ang)) * r, paint);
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
            height: 1.1,
            shadows: halo
                ? const [Shadow(color: Color(0xFF05070F), blurRadius: 3), Shadow(color: Color(0xFF05070F), blurRadius: 6)]
                : null,
          ),
        ),
        textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
        textAlign: TextAlign.center,
      )..layout(maxWidth: 200);
      if (_tp.length > 400) _tp.clear();
      return tp;
    });
  }

  static const List<(String, String, Offset, int)> _labels = [
    ('العدوة الدنيا', 'Near bank', Offset(92, 16), 1),
    ('العدوة القصوى', 'Far bank', Offset(304, 224), 2),
    ('باتجاه الشام', 'Toward Syria', Offset(30, 74), 0),
    ('باتجاه المدينة المنورة', 'Toward Madinah', Offset(150, 26), 0),
    ('باتجاه مكة', 'Toward Makkah', Offset(298, 252), 0),
    ('آبار بدر', 'Wells of Badr', Offset(128, 108), 3),
    ('مخيّم المسلمين', 'Muslim camp', Offset(96, 147), 1),
    ('مخيّم مشركي قريش', 'Quraysh camp', Offset(214, 140), 2),
    ('قبور المشركين', 'Graves of the polytheists', Offset(152, 213), 0),
    ('قبور المسلمين', 'Graves of the Muslims', Offset(206, 242), 0),
    ('جبل الأسفل', 'Jabal al-Asfal', Offset(80, 262), 0),
    ('شمال', 'N', Offset(22, 228), 0),
  ];

  void _drawMapLabels(Canvas canvas, Size size, double t, double zoom, Offset Function(Offset) w2s) {
    final reveal = _step(5.4, 7.6, t);
    if (reveal <= 0) return;
    final fade = (1 - _step(1.7, 2.8, zoom) * 0.88) * reveal;
    final fs = (9.2 + 1.3 * math.sqrt(zoom)).clamp(9.0, 12.5);
    for (final l in _labels) {
      final color = switch (l.$4) {
        1 => const Color(0xFF8BF0C0),
        2 => const Color(0xFFFF9C9C),
        3 => const Color(0xFFE6C877),
        _ => const Color(0xFFE9ECF5),
      };
      final tp = _text(ar ? l.$1 : l.$2, fs, color.withAlpha((255 * fade).round()));
      final p = w2s(l.$3);
      tp.paint(canvas, p - Offset(tp.width / 2, tp.height / 2));
    }
    // dynamic labels
    final dyn = <(String, Offset, Color)>[];
    if (t > BadrT.arishEnd) dyn.add((ar ? 'العريش' : 'The ‘arish', BadrGeo.arish + const Offset(0, -15), BadrColors.gold));
    if (t > BadrT.poolEnd) dyn.add((ar ? 'الحوض' : 'Basin', BadrGeo.pool + const Offset(9, -8), BadrColors.water));
    if (t > 228) dyn.add((ar ? 'القليب' : 'The Qalib', BadrGeo.qalib + const Offset(0, -11), const Color(0xFFFF9C9C)));
    for (final d in dyn) {
      final tp = _text(d.$1, fs, d.$3.withAlpha((255 * math.max(fade, 0.55)).round()));
      final p = w2s(d.$2);
      tp.paint(canvas, p - Offset(tp.width / 2, tp.height / 2));
    }
  }

  void _drawTags(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, BadrSim sim) {
    final f = _frame;
    final r = (s * 1.0).clamp(1.5, 5.0);
    for (final tag in sim.tags) {
      if (t < tag.t0 || t > tag.t1) continue;
      final fadeIn = _step(tag.t0, tag.t0 + 0.6, t) * (1 - _step(tag.t1 - 0.6, tag.t1, t));
      final pos = tag.muslim ? f.mPos[tag.index] : f.qPos[tag.index];
      final st = tag.muslim ? f.mSt[tag.index] : f.qSt[tag.index];
      if (st == stHidden) continue;
      final p = w2s(pos);
      final col = tag.muslim ? BadrColors.muslim : BadrColors.quraysh;
      // highlight halo
      canvas.drawCircle(p, r * 2.6, Paint()..color = col.withAlpha((50 * fadeIn).round()));
      canvas.drawCircle(
        p,
        r * 1.9,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = Colors.white.withAlpha((230 * fadeIn).round()),
      );
      final tp = _text(ar ? tag.ar : tag.en, 11, Colors.white.withAlpha((255 * fadeIn).round()), halo: false);
      final w = tp.width + 14, h = tp.height + 7;
      final rect = Rect.fromCenter(center: p + Offset(0, -(r * 2.6 + h / 2 + 4)), width: w, height: h);
      final rr = RRect.fromRectAndRadius(rect, const Radius.circular(9));
      canvas.drawRRect(rr, Paint()..color = const Color(0xE60A1020).withAlpha((215 * fadeIn).round()));
      canvas.drawRRect(
        rr,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = col.withAlpha((220 * fadeIn).round()),
      );
      tp.paint(canvas, rect.center - Offset(tp.width / 2, tp.height / 2));
    }
  }

  // ───────────────────────── atmosphere ─────────────────────────
  void _drawAtmosphere(Canvas canvas, Size size, double t) {
    final night = _step(BadrT.nightIn, BadrT.nightFull, t) * (1 - _step(BadrT.dawnStart, BadrT.dawnEnd, t));
    if (night > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(4, 8, 28, 0.62 * night));
      // stars
      for (var i = 0; i < 70; i++) {
        final tw = 0.4 + 0.6 * math.sin(t * (1 + hash01(i) * 2) + i);
        canvas.drawCircle(
          Offset(hash01(i + 1) * size.width, hash01(i + 2) * size.height * 0.5),
          0.5 + hash01(i + 3) * 0.9,
          Paint()..color = Color.fromRGBO(220, 230, 255, 0.55 * night * tw.abs()),
        );
      }
      // moon
      final mc = Offset(size.width * 0.84, insetTop + 26);
      canvas.drawCircle(mc, 26, Paint()..color = Color.fromRGBO(200, 215, 255, 0.10 * night));
      canvas.drawCircle(mc, 9, Paint()..color = Color.fromRGBO(235, 240, 255, 0.85 * night));
      canvas.drawCircle(mc + const Offset(3.5, -2), 8, Paint()..color = Color.fromRGBO(6, 10, 30, 0.95 * night));
    }
    // rain
    final rain = _step(41, 44, t) * (1 - _step(50, 53, t));
    if (rain > 0) {
      final p = Paint()
        ..strokeWidth = 1.0
        ..strokeCap = StrokeCap.round
        ..color = Color.fromRGBO(170, 200, 240, 0.35 * rain);
      for (var i = 0; i < 150; i++) {
        final sp = 520 * (0.7 + hash01(i + 9) * 0.6);
        final x = hash01(i) * (size.width + 60) - 30 - ((t * sp * 0.2) % (size.width + 60)) * 0.0;
        final y = ((hash01(i + 5) * size.height) + t * sp) % (size.height + 40) - 20;
        canvas.drawLine(Offset(x, y), Offset(x - 3, y + 13), p);
      }
    }
    // dawn warmth
    final dawn = _step(BadrT.dawnStart, BadrT.dawnEnd, t) * (1 - _step(62, 70, t));
    if (dawn > 0) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = ui.Gradient.linear(Offset(0, size.height), Offset.zero, [
            Color.fromRGBO(255, 170, 90, 0.20 * dawn),
            const Color(0x00FFAA5A),
          ]),
      );
    }
    // vignette
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.radial(size.center(Offset.zero), size.longestSide * 0.72, const [
          Color(0x00000000),
          Color(0x99000000),
        ], const [0.55, 1.0]),
    );
  }

  @override
  bool shouldRepaint(covariant BadrPainter old) =>
      old.ar != ar || old.insetTop != insetTop || old.insetBottom != insetBottom;
}
