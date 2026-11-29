import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'badr_painter.dart' show BadrColors;
import 'khandaq_geometry.dart';
import 'khandaq_sim.dart';
import 'khandaq_terrain.dart';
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

class KhandaqPainter extends CustomPainter {
  final ValueListenable<double> time;
  final bool ar;
  final double insetTop, insetBottom;

  KhandaqPainter({required this.time, required this.ar, required this.insetTop, required this.insetBottom})
      : super(repaint: time);

  static final KhFrame _frame = KhFrame();
  static final Map<String, TextPainter> _tp = {};

  static const Color _ghat = Color(0xFFFF9B3D);
  static const Color _cavQ = Color(0xFFFF8A4C);
  static const Color _cavG = Color(0xFFFFC85A);
  static const Color _qur = Color(0xFFC77DFF);
  static const Color _civ = Color(0xFF8EC8FF);
  static const Color _hyp = Color(0xFFD9B36A);

  // ───────────────────────── camera ─────────────────────────
  static const List<_Ck> _keys = [
    _Ck(0, 512, 382, 1.0),
    _Ck(8, 512, 382, 1.06),
    _Ck(10, 500, 60, 1.6),
    _Ck(14, 300, 90, 1.8),
    _Ck(20, 90, 140, 2.0),
    _Ck(27, 200, 130, 1.8),
    _Ck(33, 470, 60, 1.6),
    _Ck(38, 850, 90, 1.8),
    _Ck(43, 600, 330, 1.25),
    _Ck(47, 510, 530, 2.3),
    _Ck(52, 280, 280, 2.8),
    _Ck(88, 512, 300, 1.8),
    _Ck(95, 520, 320, 2.2),
    _Ck(101, 512, 200, 1.5),
    _Ck(110, 512, 250, 1.8),
    _Ck(121, 512, 250, 1.7),
    _Ck(124, 285, 255, 3.6),
    _Ck(130, 285, 255, 3.6),
    _Ck(132, 520, 252, 3.6),
    _Ck(138, 520, 252, 3.6),
    _Ck(140, 715, 248, 3.6),
    _Ck(145, 715, 248, 3.6),
    _Ck(147, 760, 255, 3.6),
    _Ck(151, 512, 250, 1.7),
    _Ck(152, 336, 236, 3.0),
    _Ck(160, 342, 262, 4.2),
    _Ck(165, 372, 290, 4.8),
    _Ck(181, 372, 296, 5.2),
    _Ck(185, 350, 250, 3.2),
    _Ck(191, 512, 300, 1.8),
    _Ck(197, 880, 420, 1.6),
    _Ck(205, 800, 600, 2.8),
    _Ck(211, 790, 620, 2.6),
    _Ck(215, 600, 430, 1.5),
    _Ck(223, 560, 560, 2.2),
    _Ck(233, 510, 640, 2.0),
    _Ck(241, 515, 330, 3.2),
    _Ck(253, 515, 330, 3.6),
    _Ck(263, 700, 440, 1.5),
    _Ck(271, 560, 300, 1.3),
    _Ck(279, 512, 380, 1.2),
    _Ck(287, 512, 300, 1.3),
    _Ck(323, 512, 300, 1.3),
    _Ck(333, 500, 270, 2.0),
    _Ck(342, 512, 382, 1.0),
    _Ck(350, 512, 382, 1.0),
  ];

  static ({double x, double y, double z}) camAt(double t, KhandaqSim sim, KhandaqStatic st) {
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

    // follow the digging frontier
    final wd = _step(52, 56, t) * (1 - _step(84, 88, t));
    if (wd > 0) {
      final len = st.trenchMetric.length * KhT.dig(t);
      final p = st.trenchMetric.getTangentForOffset(len)!.position;
      x += (p.dx - x) * wd;
      y += (p.dy + 10 - y) * wd;
      z += (3.3 - z) * wd;
    }
    // stay with Hudhayfa in the dark
    final wh = _step(295, 299, t) * (1 - _step(322, 326, t));
    if (wh > 0) {
      final h = sim.muslimPos(mkHudhayfa, t);
      x += (h.dx - x) * wh * 0.9;
      y += (h.dy - y) * wh * 0.9;
      z += (3.4 - z) * wh * 0.6;
    }
    return (x: x, y: y, z: z);
  }

  // ───────────────────────── paint ─────────────────────────
  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value;
    final st = KhandaqStatic.instance..ensureBuilt();
    final sim = KhandaqSim.instance;
    sim.fill(t, _frame);

    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = ui.Gradient.linear(Offset.zero, Offset(0, size.height), const [BadrColors.bg0, BadrColors.bg1]),
    );

    final bodyH = math.max(100.0, size.height - insetTop - insetBottom);
    final fit = math.min(size.width / KhandaqGeo.w, bodyH / KhandaqGeo.h) * 0.98;
    final cam = camAt(t, sim, st);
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
    _drawIntroNotes(canvas, st, t);
    _drawTrench(canvas, st, t);
    _drawTents(canvas, st, t);
    _drawWorldEffects(canvas, st, sim, t);
    canvas.restore();

    _drawSoldiers(canvas, size, t, s, w2s, sim);
    _drawEffects(canvas, size, t, s, w2s, sim, st);
    _drawProphet(canvas, t, s, w2s, sim);
    _drawMapLabels(canvas, size, t, cam.z, w2s);
    _drawTags(canvas, size, t, s, w2s, sim);
    _drawShouts(canvas, t, s, w2s, sim);
    _drawAtmosphere(canvas, size, t);
  }

  // ───────────────────────── map & trench ─────────────────────────
  void _drawMap(Canvas canvas, KhandaqStatic st, double t) {
    final drawP = _step(0.4, 4.6, t);
    final fillA = _step(3.2, 6.2, t);
    if (fillA >= 0.999) {
      canvas.drawPicture(st.picture);
    } else {
      if (fillA > 0) {
        canvas.saveLayer(
          const Rect.fromLTWH(-20, -40, 1070, 830),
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

  /// The annotations of the original sketch, shown while the map is introduced.
  void _drawIntroNotes(Canvas canvas, KhandaqStatic st, double t) {
    final a = _step(5.5, 8, t) * (1 - _step(13, 16.5, t));
    if (a <= 0) return;
    // the trench as sketched
    final band = st.trenchPath;
    canvas.drawPath(
      band,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 13
        ..strokeCap = StrokeCap.round
        ..color = Color.fromRGBO(235, 221, 184, 0.9 * a),
    );
    canvas.drawPath(
      band,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round
        ..color = Color.fromRGBO(60, 44, 30, 0.9 * a),
    );
    // attack arrows pointing north, as drawn
    final ar1 = Paint()
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..color = Color.fromRGBO(241, 227, 176, a);
    for (final x in const [280.0, 325.0, 520.0, 715.0, 735.0, 760.0]) {
      final p = KhandaqGeo.along((x - 238) / 560.0, 8);
      final tip = p + const Offset(0, -44);
      canvas.drawLine(p, tip, ar1);
      canvas.drawPath(
        Path()
          ..moveTo(tip.dx, tip.dy - 6)
          ..lineTo(tip.dx - 5, tip.dy + 4)
          ..lineTo(tip.dx + 5, tip.dy + 4)
          ..close(),
        Paint()..color = Color.fromRGBO(241, 227, 176, a),
      );
    }
    // Banu al-Nadir's dashed approach to the forts of Qurayza
    final path = st.qurayzaRoute.dashes(phase: t * 26);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = Color.fromRGBO(241, 227, 176, 0.85 * a),
    );
  }

  void _drawTrench(Canvas canvas, KhandaqStatic st, double t) {
    // the planned line, as Salman’s idea takes shape
    final gh = _step(43, 47, t) * (1 - _step(52, 58, t));
    if (gh > 0) {
      canvas.drawPath(
        KhandaqGeo.trench.dashes(phase: t * 30, dash: 10, gap: 8),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..color = Color.fromRGBO(255, 226, 150, 0.9 * gh),
      );
    }

    // the single open gap between the lava fields
    final gap = _step(52, 56, t) * (1 - _step(66, 72, t));
    if (gap > 0) {
      final pulse = 0.5 + 0.5 * math.sin(t * 3.4);
      final oval = Rect.fromCenter(center: const Offset(520, 258), width: 600, height: 80);
      canvas.drawOval(oval, Paint()..color = Color.fromRGBO(255, 214, 110, (0.06 + 0.06 * pulse) * gap));
      canvas.drawOval(
        oval,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..color = Color.fromRGBO(255, 214, 110, 0.75 * gap),
      );
    }

    final prog = KhT.dig(t);
    if (prog <= 0) return;
    final m = st.trenchMetric;
    final len = m.length * prog;
    final part = m.extractPath(0, len);
    // spoil heap on the enemy's side
    canvas.drawPath(
      part.shift(const Offset(0, -11)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFF7A6140),
    );
    canvas.drawPath(
      part.shift(const Offset(0, -14)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..color = const Color(0x77E9D3A2),
    );
    // cut, shadowed wall, floor, lit wall
    canvas.drawPath(
      part,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 15
        ..strokeCap = StrokeCap.butt
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFF130C08),
    );
    canvas.drawPath(
      part.shift(const Offset(0, 4)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = const Color(0xFF040201),
    );
    canvas.drawPath(
      part,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = const Color(0xFF3A2A1B),
    );
    canvas.drawPath(
      part.shift(const Offset(0, -7)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = const Color(0xBBD9BE8E),
    );

    // dust at the digging face
    if (prog < 1) {
      final tip = m.getTangentForOffset(len)!.position;
      for (var i = 0; i < 14; i++) {
        final ph = (t * (0.9 + hash01u(i) * 0.7) + hash01u(i + 30)) % 1.0;
        final p = tip + Offset((hash01u(i + 5) - 0.5) * 22 + math.sin(t * 2 + i) * 2, -ph * 20 + 4);
        canvas.drawCircle(p, 1.8 + ph * 3.5, Paint()..color = Color.fromRGBO(210, 180, 130, 0.35 * (1 - ph)));
      }
    }
  }

  // ───────────────────────── tents, fires ─────────────────────────
  void _drawTents(Canvas canvas, KhandaqStatic st, double t) {
    final alive = _step(46, 62, t) * (1 - _step(318, 332, t));
    if (alive <= 0) return;
    final night = KhT.night(t);
    void camp(List<Offset> tents, Color col, int seed) {
      for (var i = 0; i < tents.length; i++) {
        final p = tents[i];
        final h = hash01u(seed + i);
        final fall = _step(284 + h * 10, 292 + h * 10, t);
        final w = 7.0, hh = 6.0;
        canvas.save();
        canvas.translate(p.dx, p.dy);
        if (fall > 0) {
          canvas.rotate((h - 0.5) * 2.4 * fall);
          canvas.scale(1 + 0.4 * fall, 1 - 0.65 * fall);
        }
        final path = Path()
          ..moveTo(-w, hh * 0.5)
          ..lineTo(0, -hh)
          ..lineTo(w, hh * 0.5)
          ..close();
        canvas.drawPath(path, Paint()..color = col.withAlpha((235 * alive).round()));
        canvas.drawPath(
          Path()
            ..moveTo(0, -hh)
            ..lineTo(w, hh * 0.5)
            ..lineTo(0, hh * 0.5)
            ..close(),
          Paint()..color = Color.fromRGBO(0, 0, 0, 0.28 * alive),
        );
        canvas.restore();
        if (i % 3 == 0 && night > 0) {
          final out = _step(286 + h * 8, 292 + h * 8, t);
          final fl = (1 - out) * (0.7 + 0.3 * math.sin(t * 9 + i * 1.7));
          if (fl > 0) {
            canvas.drawCircle(p + const Offset(0, 9), 7, Paint()..color = Color.fromRGBO(255, 150, 60, 0.20 * fl * night * alive));
            canvas.drawCircle(p + const Offset(0, 9), 2.2, Paint()..color = Color.fromRGBO(255, 214, 120, 0.9 * fl * night.clamp(0.4, 1.0) * alive));
          }
        }
      }
    }

    camp(st.tentsQuraysh, const Color(0xFF8E3C30), 100);
    camp(st.tentsGhatafan, const Color(0xFF8E5E30), 300);
  }

  // ───────────────────────── world-space effects ─────────────────────────
  void _thread(Canvas canvas, Offset a, Offset b, double alpha, Color col, double t, {double jitter = 0}) {
    if (alpha <= 0) return;
    final d = b - a;
    final len = d.distance;
    final n = d / len;
    final path = Path();
    final dash = 12.0, gap = 9.0;
    var pos = -((t * 24) % (dash + gap));
    while (pos < len) {
      final s0 = math.max(pos, 0.0), e0 = math.min(pos + dash, len);
      if (e0 > s0) {
        final j = jitter == 0 ? Offset.zero : Offset(math.sin(pos * 0.8 + t * 30) * jitter, math.cos(pos * 0.6 + t * 27) * jitter);
        path.moveTo(a.dx + n.dx * s0 + j.dx, a.dy + n.dy * s0 + j.dy);
        path.lineTo(a.dx + n.dx * e0 + j.dx, a.dy + n.dy * e0 + j.dy);
      }
      pos += dash + gap;
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = col.withAlpha((50 * alpha).round()),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..color = col.withAlpha((235 * alpha).round()),
    );
  }

  void _drawWorldEffects(Canvas canvas, KhandaqStatic st, KhandaqSim sim, double t) {
    // narrowest point of the trench
    final np = _step(146, 150, t) * (1 - _step(162, 168, t));
    if (np > 0) {
      final pulse = 0.5 + 0.5 * math.sin(t * 5);
      canvas.drawCircle(
        KhandaqGeo.narrowPoint,
        16 + 6 * pulse,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..color = Color.fromRGBO(255, 100, 90, 0.85 * np),
      );
      canvas.drawCircle(KhandaqGeo.narrowPoint, 8, Paint()..color = Color.fromRGBO(255, 100, 90, 0.18 * np));
    }
    // dust where the horsemen land
    for (final lt in const [160.6, 161.4, 181.6, 182.2]) {
      final dt = t - lt;
      if (dt < 0 || dt > 1.6) continue;
      final k = dt / 1.6;
      final c = lt < 170 ? const Offset(342, 292) : const Offset(334, 236);
      canvas.drawCircle(c, 6 + 22 * k, Paint()..color = Color.fromRGBO(200, 170, 120, 0.42 * (1 - k)));
    }
    // 'Ikrima's dropped spear
    final sp = _step(182, 184, t) * (1 - _step(196, 200, t));
    if (sp > 0) {
      canvas.drawLine(
        const Offset(334, 292),
        const Offset(352, 304),
        Paint()
          ..strokeWidth = 1.6
          ..strokeCap = StrokeCap.round
          ..color = Color.fromRGBO(240, 232, 210, sp),
      );
    }

    // Banu Qurayza: the forts turn hostile
    final hostile = _step(205, 210, t) * (1 - _step(262, 274, t) * 0.7);
    if (hostile > 0) {
      final pulse = 0.5 + 0.5 * math.sin(t * 3);
      final col = t < 262 ? const Color(0xFFFF5A5A) : const Color(0xFFFFB04D);
      canvas.drawCircle(
        KhandaqGeo.qurayza,
        64 + 5 * pulse,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = col.withAlpha((200 * hostile).round()),
      );
      canvas.drawCircle(KhandaqGeo.qurayza, 62, Paint()..color = col.withAlpha((34 * hostile).round()));
      // threat arrows toward the women's forts
      if (t < 270) {
        for (var k = 0; k < 5; k++) {
          final ph = ((t * 0.55) + k * 0.2) % 1.0;
          final from = KhandaqGeo.qurayza + Offset(-70 - k * 10.0, -24 + k * 12.0);
          final to = KhandaqGeo.city + Offset(90 - k * 20.0, -8 + k * 8.0);
          final p = Offset.lerp(from, to, ph)!;
          final dir = (to - from) / (to - from).distance;
          canvas.drawLine(
            p,
            p - dir * 14,
            Paint()
              ..strokeWidth = 3
              ..strokeCap = StrokeCap.round
              ..color = Color.fromRGBO(255, 90, 90, 0.8 * hostile * math.sin(ph * math.pi)),
          );
        }
      }
    }

    // Huyayy's route to the forts
    final route = _step(196, 200, t) * (1 - _step(212, 220, t));
    if (route > 0) {
      canvas.drawPath(
        st.qurayzaRoute.dashes(phase: t * 30),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..color = Color.fromRGBO(255, 214, 120, 0.8 * route),
      );
    }

    // the web of alliances — and how it unravels
    final web = _step(50, 56, t) * (1 - _step(280, 281.5, t));
    if (web > 0) {
      final trouble = _step(262, 276, t);
      final snapping = trouble > 0.4;
      final col = Color.lerp(const Color(0xFFFFD78A), const Color(0xFFFF5A5A), trouble)!;
      final jit = 2.5 * trouble * (0.5 + 0.5 * math.sin(t * 40));
      _thread(canvas, KhandaqGeo.qurayshCamp, KhandaqGeo.ghatafanCamp, web, col, t, jitter: jit);
      final z = _step(210, 216, t);
      _thread(canvas, KhandaqGeo.qurayshCamp + const Offset(40, 50), KhandaqGeo.qurayza + const Offset(-30, -20), web * z, col, t, jitter: jit);
      _thread(canvas, KhandaqGeo.ghatafanCamp + const Offset(-30, 50), KhandaqGeo.qurayza + const Offset(20, -30), web * z, col, t, jitter: jit);
      if (snapping) {
        canvas.drawCircle(const Offset(500, 110), 6 * trouble, Paint()..color = Color.fromRGBO(255, 90, 90, 0.35 * web));
      }
    }
    final snap = t - 280;
    if (snap > 0 && snap < 1.4) {
      final k = snap / 1.4;
      for (final c in const [Offset(500, 112), Offset(440, 300), Offset(820, 360)]) {
        canvas.drawCircle(c, 10 + 70 * k, Paint()..style = PaintingStyle.stroke..strokeWidth = 3..color = Color.fromRGBO(255, 110, 90, 0.7 * (1 - k)));
        for (var q = 0; q < 8; q++) {
          final ang = q * math.pi / 4 + 0.3;
          canvas.drawLine(c + Offset(math.cos(ang), math.sin(ang)) * 8, c + Offset(math.cos(ang), math.sin(ang)) * (14 + 40 * k), Paint()..strokeWidth = 2..strokeCap = StrokeCap.round..color = Color.fromRGBO(255, 230, 190, 0.9 * (1 - k)));
        }
      }
    }
  }

  // ───────────────────────── soldiers ─────────────────────────
  void _drawSoldiers(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, KhandaqSim sim) {
    final f = _frame;
    final r = (s * 2.3).clamp(1.3, 4.8);
    final rect = Rect.fromLTWH(-12, -12, size.width + 24, size.height + 24);
    final mLine = <Offset>[], mHyp = <Offset>[], mCiv = <Offset>[], mDead = <Offset>[];
    final aQ = <Offset>[], aG = <Offset>[], aCQ = <Offset>[], aCG = <Offset>[], aDead = <Offset>[], zP = <Offset>[];

    for (var i = 0; i < kKMuslims; i++) {
      final stt = f.mSt[i];
      if (stt == kStHidden) continue;
      final sp = w2s(f.mPos[i]);
      if (!rect.contains(sp)) continue;
      final k = sim.mKind[i];
      final col = k == 3 ? _civ : (k == 2 ? _hyp : BadrColors.muslim);
      final a = f.mAl[i];
      if (a < 0.97) {
        canvas.drawCircle(sp, r, Paint()..color = col.withAlpha((255 * a * (stt == kStDead ? 0.4 : 1)).round()));
        continue;
      }
      if (stt == kStDead) {
        mDead.add(sp);
      } else if (k == 3) {
        mCiv.add(sp);
      } else if (k == 2) {
        mHyp.add(sp);
      } else {
        mLine.add(sp);
      }
    }
    for (var i = 0; i < kKAhzab; i++) {
      final stt = f.aSt[i];
      if (stt == kStHidden) continue;
      final sp = w2s(f.aPos[i]);
      if (!rect.contains(sp)) continue;
      final cav = sim.aKind[i] == 1, q = sim.aTribe[i] == 0;
      final col = cav ? (q ? _cavQ : _cavG) : (q ? BadrColors.quraysh : _ghat);
      final a = f.aAl[i];
      if (a < 0.97) {
        canvas.drawCircle(sp, r * (cav ? 1.35 : 1), Paint()..color = col.withAlpha((255 * a * (stt == kStDead ? 0.4 : 1)).round()));
        continue;
      }
      if (stt == kStDead) {
        aDead.add(sp);
      } else if (cav) {
        (q ? aCQ : aCG).add(sp);
      } else {
        (q ? aQ : aG).add(sp);
      }
    }
    for (var i = 0; i < kKQurayza; i++) {
      if (f.zSt[i] == kStHidden) continue;
      final sp = w2s(f.zPos[i]);
      if (!rect.contains(sp)) continue;
      final a = f.zAl[i];
      if (a < 0.97) {
        canvas.drawCircle(sp, r, Paint()..color = _qur.withAlpha((255 * a).round()));
      } else {
        zP.add(sp);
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
    pts(aDead, BadrColors.quraysh, 0.45, r * 2.4);
    pts(mLine, BadrColors.muslim, 0.09, r * 5);
    pts(aQ, BadrColors.quraysh, 0.08, r * 5);
    pts(aG, _ghat, 0.08, r * 5);
    pts(aCQ, _cavQ, 0.14, r * 6.5);
    pts(aCG, _cavG, 0.14, r * 6.5);
    pts(zP, _qur, 0.14, r * 5);
    pts(mCiv, _civ, 1.0, r * 1.7);
    pts(mHyp, _hyp, 1.0, r * 2);
    pts(mLine, BadrColors.muslim, 1.0, r * 2);
    pts(aQ, BadrColors.quraysh, 1.0, r * 2);
    pts(aG, _ghat, 1.0, r * 2);
    pts(aCQ, _cavQ, 1.0, r * 2.7);
    pts(aCG, _cavG, 1.0, r * 2.7);
    pts(zP, _qur, 1.0, r * 2.2);
  }

  // ───────────────────────── prophet ─────────────────────────
  void _drawProphet(Canvas canvas, double t, double s, Offset Function(Offset) w2s, KhandaqSim sim) {
    if (t < 30) return;
    final a = _step(30, 33, t);
    final p = w2s(sim.prophetAt(t));
    final rr = (s * 4.6).clamp(6.0, 15.0);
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
    // supplication during the siege: a gentle column of light
    final dua = _step(136, 139, t) * (1 - _step(146, 150, t));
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

  // ───────────────────────── screen-space effects ─────────────────────────
  double _h(int n) => hash01u(n);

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

  /// One volley schedule: arrows loosed across the trench between two sectors.
  void _volleys(Canvas canvas, double t, double s, Offset Function(Offset) w2s,
      {required double t0, required double t1, required double intensity, required double pLo, required double pHi, required int seed}) {
    if (t < t0 || t > t1 + 1.0) return;
    const interval = 0.5;
    final first = ((t - 1.0 - t0) / interval).floor();
    final last = ((t - t0) / interval).floor();
    final n = (18 * intensity).round().clamp(3, 60);
    for (var v = math.max(first, 0); v <= last; v++) {
      final vt = t0 + v * interval;
      if (vt > t1) break;
      final fade = _step(t0, t0 + 1.5, vt) * (1 - _step(t1 - 1.5, t1, vt));
      for (var j = 0; j < n; j++) {
        final h1 = _h(seed + v * 31 + j), h2 = _h(seed + v * 17 + j * 3 + 1), h3 = _h(seed + v * 7 + j * 5 + 2);
        final launch = vt + h1 * 0.2;
        final x = (t - launch) / 0.9;
        if (x < 0 || x > 1) continue;
        final p = pLo + (pHi - pLo) * h2;
        final fromNorth = j.isEven; // the Ahzab shoot more than they are shot at
        final from = fromNorth ? KhandaqGeo.along(p, 30 + h3 * 26) : KhandaqGeo.along(p - 0.01, -(14 + h3 * 12));
        final to = fromNorth ? KhandaqGeo.along(p + 0.01, -(6 + h1 * 16)) : KhandaqGeo.along(p, 20 + h2 * 14);
        final pos = Offset.lerp(from, to, x)! + Offset(0, -math.sin(x * math.pi) * 9);
        _arrow(canvas, w2s(pos), w2s(to), s, math.sin(x * math.pi) * 0.9 * fade, fromNorth ? const Color(0xFFFFE0B0) : const Color(0xFFCFFFE6));
      }
    }
  }

  void _drawEffects(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, KhandaqSim sim, KhandaqStatic st) {
    final cl = s.clamp(0.6, 1.8);

    // volleys across the trench
    _volleys(canvas, t, s, w2s, t0: 118, t1: 152, intensity: 1.0, pLo: 0.02, pHi: 0.98, seed: 10);
    _volleys(canvas, t, s, w2s, t0: 152, t1: 282, intensity: 0.4, pLo: 0.02, pHi: 0.98, seed: 40);
    for (var g = 0; g < KhandaqSim.attempts.length; g++) {
      final p = KhandaqSim.attempts[g].$1, t0 = KhandaqSim.attempts[g].$2;
      _volleys(canvas, t, s, w2s, t0: t0 + 1.6, t1: t0 + 6, intensity: 1.5, pLo: p - 0.05, pHi: p + 0.05, seed: 100 + g * 50);
    }

    // messenger from Khuza'a
    if (t > 34 && t < 45) {
      final a = _step(34, 35, t) * (1 - _step(43, 45, t));
      for (var k = 1; k <= 10; k++) {
        final q = w2s(KhandaqSim.messenger.at(t - k * 0.35));
        canvas.drawCircle(q, math.max(1.2, s * 3.2) * (1 - k * 0.08), Paint()..color = Color.fromRGBO(255, 236, 170, 0.35 * a * (1 - k / 11)));
      }
      final sp = w2s(KhandaqSim.messenger.at(t));
      canvas.drawCircle(sp, math.max(5.0, s * 9), Paint()..color = Color.fromRGBO(255, 236, 170, 0.22 * a));
      canvas.drawCircle(sp, math.max(2.4, s * 3.4), Paint()..color = Color.fromRGBO(255, 250, 225, a));
      _pill(canvas, ar ? 'خبر من خزاعة' : 'News from Khuza‘a', sp + const Offset(0, -18), BadrColors.gold, a);
    }

    // dimensions of the trench
    final dim = _step(76, 79, t) * (1 - _step(88, 92, t));
    if (dim > 0) {
      _pill(canvas, ar ? 'الطول ≈ ٥٫٥ كم' : 'Length ≈ 5.5 km', w2s(const Offset(520, 214)), BadrColors.gold, dim);
      _pill(canvas, ar ? 'العرض ٤٫٥–٥ م' : 'Width 4.5–5 m', w2s(const Offset(330, 292)), BadrColors.gold, dim);
      _pill(canvas, ar ? 'العمق ≈ ٣٫٥ م' : 'Depth ≈ 3.5 m', w2s(const Offset(720, 292)), BadrColors.gold, dim);
    }
    final gp = _step(54, 57, t) * (1 - _step(66, 70, t));
    if (gp > 0) _pill(canvas, ar ? 'الثغرة الوحيدة المكشوفة' : 'The one open gap', w2s(const Offset(520, 214)), const Color(0xFFFFD66E), gp);

    // the Prophet tears the document
    final tear = t - 247;
    if (tear > 0 && tear < 2.2) _paperTear(canvas, w2s(sim.prophetAt(t) + const Offset(0, -22)), tear / 2.2, s);
    final tear2 = t - 205;
    if (tear2 > 0 && tear2 < 2.2) _paperTear(canvas, w2s(KhandaqGeo.qurayza + const Offset(0, -22)), tear2 / 2.2, s);

    // takbir rings from the city
    for (final tk in const [(231.0, Offset(-120, -92)), (238.0, Offset(110, -96)), (245.0, Offset(0, -110))]) {
      final dt = t - tk.$1;
      if (dt < 0 || dt > 2.4) continue;
      final k = dt / 2.4;
      for (var i = 0; i < 2; i++) {
        final kk = (k - i * 0.16).clamp(0.0, 1.0);
        canvas.drawCircle(
          w2s(KhandaqGeo.city + tk.$2),
          s * 150 * kk,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.6
            ..color = Color.fromRGBO(180, 225, 255, 0.55 * (1 - kk)),
        );
      }
    }

    // wind-borne sand and cold
    final wind = _step(282, 289, t) * (1 - _step(316, 324, t));
    if (wind > 0) {
      final p = Paint()
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < 240; i++) {
        final sp = 700 * (0.7 + _h(i + 9) * 0.8);
        final y0 = _h(i + 5) * size.height;
        final x = size.width + 60 - ((t * sp + _h(i) * 1800) % (size.width + 220));
        final y = (y0 + (size.width + 60 - x) * 0.32) % size.height;
        final len = 14 + _h(i + 70) * 34;
        p.color = Color.fromRGBO(220, 205, 180, 0.30 * wind);
        canvas.drawLine(Offset(x, y), Offset(x + len, y - len * 0.32), p);
      }
    }

    // arrows and sparks at the duel and the trench
    for (final fx in sim.flashes) {
      final dt = t - fx.t;
      if (dt < 0 || dt > 0.8) continue;
      final k = dt / 0.8;
      final p = w2s(fx.at);
      canvas.drawCircle(p, (10 + 36 * k) * cl * fx.size, Paint()..color = Color.fromRGBO(255, 235, 190, 0.28 * (1 - k)));
      _spark(canvas, p, 28 * cl * fx.size * (0.5 + k), 1 - k);
      canvas.drawCircle(p, 6.5 * cl * fx.size * (1 - k), Paint()..color = Color.fromRGBO(255, 255, 255, 0.95 * (1 - k)));
    }
  }

  void _paperTear(Canvas canvas, Offset c, double k, double s) {
    final w = 11.0, h = 15.0;
    final a = (1 - _step(0.7, 1.0, k));
    final split = _sm(k) * 18;
    for (final side in const [-1.0, 1.0]) {
      canvas.save();
      canvas.translate(c.dx + side * split, c.dy + k * 14);
      canvas.rotate(side * k * 0.9);
      final path = Path()
        ..moveTo(0, -h / 2)
        ..lineTo(side * w / 2, -h / 2)
        ..lineTo(side * w / 2, h / 2)
        ..lineTo(side * 2, h / 2)
        ..lineTo(0, 1)
        ..lineTo(side * 2, -3)
        ..close();
      canvas.drawPath(path, Paint()..color = Color.fromRGBO(244, 238, 220, a));
      canvas.drawPath(path, Paint()..style = PaintingStyle.stroke..strokeWidth = 1..color = Color.fromRGBO(60, 44, 30, 0.8 * a));
      canvas.restore();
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

  void _drawShouts(Canvas canvas, double t, double s, Offset Function(Offset) w2s, KhandaqSim sim) {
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
        s * 36 * k,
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

  static const List<(String, String, Offset, int, double)> _labels = [
    ('جبل أحد', 'Jabal Uhud', Offset(500, 58), 3, 1.6),
    ('معسكر قريش\nوالأحابيش', 'Camp of Quraysh\nand the Ahabish', Offset(172, 72), 2, 1.2),
    ('معسكر غطفان\nوقبائل نجد', 'Camp of Ghatafan\nand the tribes of Najd', Offset(830, 56), 2, 1.2),
    ('الخندق', 'The Trench', Offset(345, 296), 3, 1.4),
    ('جيش المسلمين', 'The Muslim army', Offset(610, 322), 1, 1.0),
    ('معسكر المسلمين', 'Muslim camp', Offset(520, 366), 1, 1.0),
    ('حرة واقم\n(الشرقية)', 'Harrat Waqim\n(east)', Offset(930, 360), 0, 1.15),
    ('حرة الوبرة\n(الغربية)', 'Harrat al-Wabra\n(west)', Offset(112, 395), 0, 1.15),
    ('جبل سلع', 'Jabal Sal‘', Offset(520, 484), 3, 1.5),
    ('المدينة المنورة', 'Madinah', Offset(510, 628), 3, 1.3),
    ('حصون بني قريظة', 'Forts of Banu Qurayza', Offset(880, 700), 2, 1.0),
    ('الشمال', 'North', Offset(80, 596), 0, 0.95),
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
    // the sketch's note on the arrows, during the introduction
    final note = _step(8, 10, t) * (1 - _step(13, 16, t));
    if (note > 0) {
      final tp = _text(ar ? 'محاولات اقتحام الخندق' : 'Attempts to storm the trench', base * 0.95, const Color(0xFFEFE8D8).withAlpha((255 * note).round()));
      final p = w2s(const Offset(520, 190));
      tp.paint(canvas, p - Offset(tp.width / 2, tp.height / 2));
    }
  }

  void _drawTags(Canvas canvas, Size size, double t, double s, Offset Function(Offset) w2s, KhandaqSim sim) {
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
        pos = f.aPos[tag.index];
        stt = f.aSt[tag.index];
      } else {
        pos = f.zPos[tag.index];
        stt = f.zSt[tag.index];
      }
      if (stt == kStHidden) continue;
      final p = w2s(pos);
      final col = tag.army == 0 ? BadrColors.muslim : (tag.army == 1 ? BadrColors.quraysh : _qur);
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
    final night = KhT.night(t);
    if (night > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(5, 10, 34, 0.62 * night));
      for (var i = 0; i < 80; i++) {
        final tw = 0.4 + 0.6 * math.sin(t * (1 + _h(i) * 2) + i);
        canvas.drawCircle(
          Offset(_h(i + 1) * size.width, _h(i + 2) * size.height * 0.55),
          0.5 + _h(i + 3) * 0.9,
          Paint()..color = Color.fromRGBO(220, 230, 255, 0.55 * night * tw.abs()),
        );
      }
      final mc = Offset(size.width * 0.84, insetTop + 26);
      canvas.drawCircle(mc, 26, Paint()..color = Color.fromRGBO(200, 215, 255, 0.10 * night));
      canvas.drawCircle(mc, 9, Paint()..color = Color.fromRGBO(235, 240, 255, 0.85 * night));
      canvas.drawCircle(mc + const Offset(3.5, -2), 8, Paint()..color = Color.fromRGBO(6, 10, 30, 0.95 * night));
    }
    final dawn = _step(322, 334, t) * (1 - _step(344, 350, t));
    if (dawn > 0) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = ui.Gradient.linear(Offset(0, size.height), Offset.zero, [
            Color.fromRGBO(255, 170, 90, 0.26 * dawn),
            const Color(0x00FFAA5A),
          ]),
      );
    }
    final slow = 1 - KhT.paceAt(t);
    if (slow > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Color.fromRGBO(20, 30, 70, 0.30 * (slow / 0.5)));
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.radial(size.center(Offset.zero), size.longestSide * 0.72, [
          const Color(0x00000000),
          Color.fromRGBO(0, 0, 0, 0.60 + 0.25 * (slow / 0.5)),
        ], const [0.55, 1.0]),
    );
  }

  @override
  bool shouldRepaint(covariant KhandaqPainter old) =>
      old.ar != ar || old.insetTop != insetTop || old.insetBottom != insetBottom;
}
