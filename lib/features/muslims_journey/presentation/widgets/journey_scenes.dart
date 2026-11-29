import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../../data/journey_map.dart';

/// Paints one scene of "The Journey of the Muslims" entirely in code (no image assets), so it stays
/// crisp on every screen. ⚠️ The Prophet ﷺ and the Companions are NEVER drawn: scenes are landscapes,
/// symbols and glowing "lights" — each light stands for a group of Muslims.
///
/// Scene keys (see JourneyEvent.scene): kaaba:{dawn|light|gold|peace}, hira, house, safa, steadfast, sea,
/// gorge, sorrow, taif, isra, aqaba, oasis, road:{night|day}, cave, quba, nabawi, badr, uhud, trench,
/// hudaybiyyah, khaybar, muta, hunayn, tabuk, arafat, sunset, mushaf, dome, crescents, ships, kufa, spread:N.
class JourneyScenePainter extends CustomPainter {
  final String scene;

  /// Looping ambient time 0..1 (twinkle, waves, flames…).
  final double t;

  /// 0..1 — how much of the scene / lights has "grown in" (animates when a station opens).
  final double appear;

  /// Number of Muslims → number of lights at the bottom.
  final double count;

  const JourneyScenePainter({
    required this.scene,
    required this.t,
    required this.appear,
    required this.count,
  });

  static const _maxLights = 240;

  /// How many lights represent [count] Muslims: exact for small numbers, logarithmic after that.
  static double lightsFor(double count) {
    if (count <= 0) return 0;
    if (count <= 12) return count;
    const lo = 1.0791812460476249; // log10(12)
    const hi = 9.301029995663981; // log10(2e9)
    final k = ((math.log(count) / math.ln10) - lo) / (hi - lo);
    return 12 + k.clamp(0.0, 1.0).toDouble() * (_maxLights - 12);
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    final i = scene.indexOf(':');
    final name = i < 0 ? scene : scene.substring(0, i);
    final v = i < 0 ? '' : scene.substring(i + 1);
    switch (name) {
      case 'kaaba':
        _kaaba(canvas, size, v);
      case 'hira':
        _hira(canvas, size);
      case 'house':
        _house(canvas, size);
      case 'safa':
        _safa(canvas, size);
      case 'steadfast':
        _steadfast(canvas, size);
      case 'sea':
        _sea(canvas, size, false);
      case 'ships':
        _sea(canvas, size, true);
      case 'gorge':
        _gorge(canvas, size, false);
      case 'aqaba':
        _gorge(canvas, size, true);
      case 'sorrow':
        _sorrow(canvas, size);
      case 'taif':
        _taif(canvas, size);
      case 'isra':
        _isra(canvas, size);
      case 'oasis':
        _oasis(canvas, size);
      case 'road':
        _road(canvas, size, v == 'day');
      case 'cave':
        _cave(canvas, size);
      case 'quba':
        _quba(canvas, size);
      case 'nabawi':
        _nabawi(canvas, size);
      case 'badr':
        _badr(canvas, size);
      case 'uhud':
        _uhud(canvas, size);
      case 'trench':
        _trench(canvas, size);
      case 'hudaybiyyah':
        _hudaybiyyah(canvas, size);
      case 'khaybar':
        _khaybar(canvas, size);
      case 'muta':
        _muta(canvas, size);
      case 'hunayn':
        _hunayn(canvas, size);
      case 'tabuk':
        _tabuk(canvas, size);
      case 'arafat':
        _arafat(canvas, size);
      case 'sunset':
        _sunset(canvas, size);
      case 'mushaf':
        _mushaf(canvas, size);
      case 'dome':
        _dome(canvas, size);
      case 'crescents':
        _crescents(canvas, size);
      case 'kufa':
        _kufa(canvas, size);
      case 'spread':
        _spread(canvas, size, int.tryParse(v) ?? 1);
      default:
        _hira(canvas, size);
    }
    _lights(canvas, size);
    canvas.restore();
  }

  @override
  bool shouldRepaint(JourneyScenePainter old) =>
      old.t != t || old.scene != scene || old.appear != appear || old.count != count;

  double get _w => t * 2 * math.pi; // integer multiples of this loop seamlessly

  // ───────────────────────── primitives ─────────────────────────

  static Paint _fill(Color c, [double a = 1]) => Paint()..color = c.withValues(alpha: a);

  static Paint _stroke(Color c, double w, [double a = 1]) => Paint()
    ..color = c.withValues(alpha: a)
    ..style = PaintingStyle.stroke
    ..strokeWidth = w
    ..strokeCap = StrokeCap.round;

  static void _grad(Canvas c, Rect r, List<Color> cols) {
    c.drawRect(
      r,
      Paint()
        ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: cols).createShader(r),
    );
  }

  static void _glow(Canvas c, Offset o, double r, Color col, double a) {
    final rect = Rect.fromCircle(center: o, radius: r);
    c.drawCircle(
      o,
      r,
      Paint()
        ..shader = RadialGradient(colors: [col.withValues(alpha: a), col.withValues(alpha: 0)]).createShader(rect),
    );
  }

  void _stars(Canvas c, Size s, {int n = 50, int seed = 1, double maxY = 0.6, double a = 1}) {
    final r = math.Random(seed);
    for (var i = 0; i < n; i++) {
      final x = r.nextDouble() * s.width;
      final y = r.nextDouble() * s.height * maxY;
      final ph = r.nextDouble();
      final rad = 0.6 + r.nextDouble() * 1.3;
      final tw = 0.4 + 0.6 * math.sin((t + ph) * 2 * math.pi).abs();
      c.drawCircle(Offset(x, y), rad, _fill(Colors.white, tw * a));
    }
  }

  static void _crescent(Canvas c, Offset o, double r, Color col) {
    final a = Path()..addOval(Rect.fromCircle(center: o, radius: r));
    final b = Path()..addOval(Rect.fromCircle(center: o.translate(r * 0.5, -r * 0.18), radius: r * 0.86));
    c.drawPath(ui.Path.combine(ui.PathOperation.difference, a, b), _fill(col));
  }

  static Path _poly(Size s, List<double> xy) {
    final p = Path();
    for (var i = 0; i < xy.length; i += 2) {
      final o = Offset(xy[i] * s.width, xy[i + 1] * s.height);
      if (i == 0) {
        p.moveTo(o.dx, o.dy);
      } else {
        p.lineTo(o.dx, o.dy);
      }
    }
    p.close();
    return p;
  }

  static void _ridge(Canvas c, Size s, double base, double amp, double freq, double ph, Color col) {
    final p = Path()..moveTo(0, s.height);
    for (double x = 0; x <= s.width + 6; x += 6) {
      final u = x / s.width;
      final y = s.height * base -
          s.height * amp * (0.6 * math.sin(u * freq * 2 * math.pi + ph) + 0.4 * math.sin(u * freq * 5.3 * math.pi + ph * 2));
      p.lineTo(x, y);
    }
    p.lineTo(s.width + 6, s.height);
    p.close();
    c.drawPath(p, _fill(col));
  }

  static void _ground(Canvas c, Size s, double y, Color a, Color b) {
    _grad(c, Rect.fromLTWH(0, s.height * y, s.width, s.height * (1 - y)), [a, b]);
  }

  static void _palm(Canvas c, Offset b, double h, double sway, Color trunk, Color leaf) {
    final top = Offset(b.dx + h * 0.08 + sway * h * 0.03, b.dy - h);
    final tp = Path()
      ..moveTo(b.dx, b.dy)
      ..quadraticBezierTo(b.dx + h * 0.12, b.dy - h * 0.5, top.dx, top.dy);
    c.drawPath(tp, _stroke(trunk, math.max(2, h * 0.07)));
    final lp = _stroke(leaf, math.max(1.5, h * 0.05));
    for (var i = 0; i < 7; i++) {
      final a = -math.pi + i * math.pi / 6;
      final len = h * 0.45;
      final end = Offset(top.dx + math.cos(a) * len, top.dy + math.sin(a) * len * 0.55 + len * 0.35 + sway * 1.5);
      final mid = Offset(top.dx + math.cos(a) * len * 0.5, top.dy + math.sin(a) * len * 0.9 - len * 0.1);
      final fp = Path()
        ..moveTo(top.dx, top.dy)
        ..quadraticBezierTo(mid.dx, mid.dy, end.dx, end.dy);
      c.drawPath(fp, lp);
    }
  }

  static void _camel(Canvas c, Offset b, double sc, Color col, double bob) {
    c.save();
    c.translate(b.dx, b.dy);
    c.scale(sc, sc);
    final f = _fill(col);
    c.drawOval(Rect.fromCenter(center: const Offset(0, -30), width: 46, height: 18), f);
    c.drawOval(Rect.fromCenter(center: const Offset(-5, -40), width: 16, height: 16), f);
    c.drawLine(const Offset(17, -34), const Offset(27, -52), _stroke(col, 6));
    c.drawOval(Rect.fromCenter(center: const Offset(31, -54), width: 13, height: 7), f);
    final leg = _stroke(col, 3.2);
    final l = bob * 3;
    c.drawLine(const Offset(-16, -26), Offset(-17 + l, 0), leg);
    c.drawLine(const Offset(-9, -26), Offset(-8 - l, 0), leg);
    c.drawLine(const Offset(9, -26), Offset(10 + l, 0), leg);
    c.drawLine(const Offset(16, -26), Offset(16 - l, 0), leg);
    c.drawLine(const Offset(-22, -33), const Offset(-27, -22), _stroke(col, 1.6));
    c.restore();
  }

  static void _tent(Canvas c, Offset b, double w, double h, Color col) {
    final p = Path()
      ..moveTo(b.dx - w / 2, b.dy)
      ..lineTo(b.dx, b.dy - h)
      ..lineTo(b.dx + w / 2, b.dy)
      ..close();
    c.drawPath(p, _fill(col));
    final d = Path()
      ..moveTo(b.dx - w * 0.1, b.dy)
      ..lineTo(b.dx, b.dy - h * 0.55)
      ..lineTo(b.dx + w * 0.1, b.dy)
      ..close();
    c.drawPath(d, _fill(Colors.black, 0.35));
  }

  void _banner(Canvas c, Offset b, double h, Color col) {
    c.drawLine(b, b.translate(0, -h), _stroke(const Color(0xFF3B2A1A), math.max(1.5, h * 0.04)));
    final fw = h * 0.55;
    final fh = h * 0.3;
    final p = Path()..moveTo(b.dx, b.dy - h);
    for (var i = 0; i <= 10; i++) {
      final u = i / 10;
      p.lineTo(b.dx + u * fw, b.dy - h + math.sin(_w * 3 - u * 4) * fh * 0.14 * u);
    }
    for (var i = 10; i >= 0; i--) {
      final u = i / 10;
      p.lineTo(b.dx + u * fw, b.dy - h + fh + math.sin(_w * 3 - u * 4) * fh * 0.14 * u);
    }
    p.close();
    c.drawPath(p, _fill(col));
  }

  static void _ship(Canvas c, Offset o, double sc, double bob, Color hull, Color sail) {
    c.save();
    c.translate(o.dx, o.dy + bob);
    c.scale(sc, sc);
    final h = Path()
      ..moveTo(-30, 0)
      ..lineTo(30, 0)
      ..lineTo(22, 10)
      ..lineTo(-22, 10)
      ..close();
    c.drawPath(h, _fill(hull));
    c.drawLine(const Offset(0, 0), const Offset(0, -46), _stroke(hull, 2));
    final s1 = Path()
      ..moveTo(2, -44)
      ..quadraticBezierTo(24, -26, 2, -6)
      ..close();
    c.drawPath(s1, _fill(sail));
    final s2 = Path()
      ..moveTo(-2, -40)
      ..quadraticBezierTo(-18, -24, -2, -8)
      ..close();
    c.drawPath(s2, _fill(sail, 0.85));
    c.restore();
  }

  void _waves(Canvas c, Size s, double y0, Color col, {int rows = 5}) {
    for (var r = 0; r < rows; r++) {
      final y = s.height * y0 + r * (s.height * (0.8 - y0) / rows);
      final p = Path()..moveTo(0, y);
      for (double x = 0; x <= s.width; x += 8) {
        p.lineTo(x, y + math.sin(x / s.width * 8 * math.pi + _w * 2 + r) * 2.2);
      }
      c.drawPath(p, _stroke(col, 1.6, 0.28));
    }
  }

  static void _acacia(Canvas c, Offset b, double h, Color trunk, Color leaf) {
    final tp = Path()
      ..moveTo(b.dx, b.dy)
      ..quadraticBezierTo(b.dx - h * 0.04, b.dy - h * 0.4, b.dx + h * 0.03, b.dy - h * 0.78);
    c.drawPath(tp, _stroke(trunk, math.max(2, h * 0.07)));
    c.drawLine(Offset(b.dx + h * 0.02, b.dy - h * 0.6), Offset(b.dx - h * 0.3, b.dy - h * 0.8), _stroke(trunk, math.max(1.5, h * 0.035)));
    c.drawLine(Offset(b.dx + h * 0.02, b.dy - h * 0.6), Offset(b.dx + h * 0.34, b.dy - h * 0.8), _stroke(trunk, math.max(1.5, h * 0.035)));
    final f = _fill(leaf);
    c.drawOval(Rect.fromCenter(center: Offset(b.dx, b.dy - h * 0.86), width: h * 1.1, height: h * 0.2), f);
    c.drawOval(Rect.fromCenter(center: Offset(b.dx - h * 0.3, b.dy - h * 0.82), width: h * 0.55, height: h * 0.15), f);
    c.drawOval(Rect.fromCenter(center: Offset(b.dx + h * 0.32, b.dy - h * 0.83), width: h * 0.55, height: h * 0.15), f);
  }

  static void _kaabaShape(Canvas c, Offset b, double w) {
    const gold = Color(0xFFD9B34A);
    final h = w * 0.95;
    final fw = w * 0.74;
    final front = Rect.fromLTWH(b.dx - w / 2, b.dy - h, fw, h);
    c.drawRect(front, _fill(const Color(0xFF161616)));
    final side = Path()
      ..moveTo(front.right, front.top)
      ..lineTo(b.dx + w / 2, front.top + w * 0.06)
      ..lineTo(b.dx + w / 2, b.dy + w * 0.02)
      ..lineTo(front.right, b.dy)
      ..close();
    c.drawPath(side, _fill(const Color(0xFF0B0B0B)));
    c.drawRect(Rect.fromLTWH(front.left, front.top + h * 0.14, fw, h * 0.07), _fill(gold));
    final band = Path()
      ..moveTo(front.right, front.top + h * 0.14)
      ..lineTo(b.dx + w / 2, front.top + h * 0.14 + w * 0.06)
      ..lineTo(b.dx + w / 2, front.top + h * 0.21 + w * 0.06)
      ..lineTo(front.right, front.top + h * 0.21)
      ..close();
    c.drawPath(band, _fill(gold, 0.9));
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(front.left + fw * 0.58, front.top + h * 0.42, fw * 0.2, h * 0.36),
        const Radius.circular(2),
      ),
      _fill(gold),
    );
    for (var i = 1; i < 6; i++) {
      final x = front.left + fw * i / 6;
      c.drawLine(Offset(x, front.top), Offset(x, b.dy), _stroke(Colors.white, 1, 0.05));
    }
  }

  static void _domeShape(Canvas c, Offset b, double w, Color col) {
    final p = Path()
      ..moveTo(b.dx - w / 2, b.dy)
      ..arcTo(Rect.fromCenter(center: Offset(b.dx, b.dy), width: w, height: w * 1.05), math.pi, math.pi, false)
      ..close();
    c.drawPath(p, _fill(col));
    c.drawLine(Offset(b.dx, b.dy - w * 0.52), Offset(b.dx, b.dy - w * 0.72), _stroke(col, math.max(1, w * 0.03)));
  }

  static void _mosqueShape(Canvas c, Offset b, double w, Color wall, Color dome, {bool lit = false, bool minaret = true}) {
    final h = w * 0.42;
    c.drawRect(Rect.fromLTWH(b.dx - w / 2, b.dy - h, w, h), _fill(wall));
    _domeShape(c, Offset(b.dx, b.dy - h), w * 0.42, dome);
    if (minaret) {
      final mx = b.dx + w * 0.42;
      c.drawRect(Rect.fromLTWH(mx - w * 0.03, b.dy - h * 2.1, w * 0.06, h * 2.1), _fill(wall));
      _domeShape(c, Offset(mx, b.dy - h * 2.1), w * 0.09, dome);
    }
    if (lit) {
      for (var i = 0; i < 4; i++) {
        final r = RRect.fromRectAndRadius(
          Rect.fromLTWH(b.dx - w * 0.36 + i * w * 0.2, b.dy - h * 0.72, w * 0.07, h * 0.4),
          Radius.circular(w * 0.035),
        );
        c.drawRRect(r, _fill(const Color(0xFFFFD27A), 0.9));
      }
    }
  }

  void _dove(Canvas c, Offset o, double sc, double ph) {
    final flap = math.sin(_w * 3 + ph);
    c.save();
    c.translate(o.dx, o.dy);
    c.scale(sc, sc);
    final f = _fill(Colors.white, 0.95);
    c.drawOval(Rect.fromCenter(center: Offset.zero, width: 16, height: 7), f);
    c.drawCircle(const Offset(8, -2), 3, f);
    c.drawPath(
      Path()
        ..moveTo(-1, -1)
        ..quadraticBezierTo(-6, -14 - flap * 5, -15, -8 - flap * 6)
        ..quadraticBezierTo(-6, -6, -1, -1)
        ..close(),
      f,
    );
    c.drawPath(
      Path()
        ..moveTo(-8, 1)
        ..lineTo(-15, 4)
        ..lineTo(-8, 3)
        ..close(),
      f,
    );
    c.restore();
  }

  // ───────────────────────── scenes ─────────────────────────

  void _kaaba(Canvas c, Size s, String v) {
    final W = s.width, H = s.height;
    final full = Rect.fromLTWH(0, 0, W, H);
    switch (v) {
      case 'light':
        _grad(c, full, const [Color(0xFF0E1538), Color(0xFF283A78), Color(0xFF5E78B8)]);
        _stars(c, s, n: 40);
      case 'gold':
        _grad(c, full, const [Color(0xFF1A1230), Color(0xFF5A3A5A), Color(0xFFE9A25A)]);
        _stars(c, s, n: 25, maxY: 0.4, a: 0.6);
      case 'peace':
        _grad(c, full, const [Color(0xFF6FB6E8), Color(0xFFBFE4F4), Color(0xFFFFF1C9)]);
        _glow(c, Offset(W * 0.82, H * 0.2), W * 0.3, const Color(0xFFFFF3B0), 0.7);
        c.drawCircle(Offset(W * 0.82, H * 0.2), 16, _fill(const Color(0xFFFFE07A)));
      default:
        _grad(c, full, const [Color(0xFF1B2552), Color(0xFF7A5B9A), Color(0xFFF4A97B)]);
        _stars(c, s, n: 30, maxY: 0.35, a: 0.7);
    }
    final kx = W * 0.5;
    final ky = H * 0.74;
    if (v == 'gold') {
      for (var i = 0; i < 12; i++) {
        final a = _w / 2 + i * math.pi / 6;
        final p = Path()
          ..moveTo(kx, ky - H * 0.2)
          ..lineTo(kx + math.cos(a) * W, ky - H * 0.2 + math.sin(a) * W)
          ..lineTo(kx + math.cos(a + 0.12) * W, ky - H * 0.2 + math.sin(a + 0.12) * W)
          ..close();
        c.drawPath(p, _fill(const Color(0xFFFFE08A), 0.13));
      }
      _glow(c, Offset(kx, ky - H * 0.2), W * 0.45, const Color(0xFFFFD27A), 0.55);
    }
    if (v == 'light') {
      final beam = Path()
        ..moveTo(kx - W * 0.05, 0)
        ..lineTo(kx + W * 0.05, 0)
        ..lineTo(kx + W * 0.16, ky - H * 0.1)
        ..lineTo(kx - W * 0.16, ky - H * 0.1)
        ..close();
      final br = Rect.fromLTWH(kx - W * 0.16, 0, W * 0.32, ky);
      c.drawPath(
        beam,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white.withValues(alpha: 0.05), Colors.white.withValues(alpha: 0.4)],
          ).createShader(br),
      );
    }
    _ridge(c, s, 0.66, 0.07, 1.3, 0.4, const Color(0xFF3B2B3F));
    _ridge(c, s, 0.72, 0.04, 2.1, 1.7, const Color(0xFF4A3A44));
    // low mud houses around the valley
    final houses = [0.08, 0.17, 0.26, 0.74, 0.83, 0.92];
    for (var i = 0; i < houses.length; i++) {
      final hw = W * 0.07;
      final hh = H * (0.05 + (i % 3) * 0.015);
      c.drawRect(Rect.fromLTWH(W * houses[i] - hw / 2, H * 0.745 - hh, hw, hh), _fill(const Color(0xFF8A6A4A), 0.9));
    }
    _ground(c, s, 0.74, const Color(0xFFCDB48A), const Color(0xFF9C8460));
    c.drawOval(Rect.fromCenter(center: Offset(kx, H * 0.8), width: W * 0.62, height: H * 0.1), _fill(Colors.white, 0.28));
    _kaabaShape(c, Offset(kx, ky), W * 0.24);
    if (v == 'peace') {
      _dove(c, Offset(W * (0.2 + 0.05 * math.sin(_w)), H * 0.3), 1.5, 0);
      _dove(c, Offset(W * (0.34 + 0.04 * math.sin(_w + 1)), H * 0.2), 1.1, 1.5);
      _dove(c, Offset(W * (0.66 + 0.04 * math.sin(_w + 2)), H * 0.26), 1.3, 3);
    }
  }

  void _hira(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF070B26), Color(0xFF182A5A), Color(0xFF2A3E78)]);
    _stars(c, s, n: 80, seed: 3);
    _glow(c, Offset(W * 0.82, H * 0.17), 46, const Color(0xFFFFF1B0), 0.35);
    _crescent(c, Offset(W * 0.82, H * 0.17), 15, const Color(0xFFFFF1C0));
    final m = _poly(s, const [0, 0.95, 0, 0.62, 0.12, 0.5, 0.25, 0.42, 0.36, 0.3, 0.47, 0.2, 0.58, 0.34, 0.7, 0.46, 0.85, 0.58, 1, 0.7, 1, 0.95]);
    c.drawPath(m, _fill(const Color(0xFF10142B)));
    c.drawPath(m, _stroke(const Color(0xFF2B3566), 1.5));
    final cx = W * 0.47, cy = H * 0.5;
    final pulse = 0.75 + 0.25 * math.sin(_w * 2);
    // beam of light rising from the cave
    final beam = Path()
      ..moveTo(cx - 12, cy)
      ..lineTo(cx - W * 0.16, -10)
      ..lineTo(cx + W * 0.16, -10)
      ..lineTo(cx + 12, cy)
      ..close();
    final br = Rect.fromLTWH(cx - W * 0.16, -10, W * 0.32, cy + 10);
    c.drawPath(
      beam,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [const Color(0xFFFFF2B0).withValues(alpha: 0.5 * pulse * appear), const Color(0xFFFFF2B0).withValues(alpha: 0)],
        ).createShader(br),
    );
    _glow(c, Offset(cx, cy + 4), 80 * pulse, const Color(0xFFFFF0A8), 0.8);
    final cave = Path()
      ..moveTo(cx - 14, cy + 22)
      ..quadraticBezierTo(cx - 14, cy - 14, cx, cy - 14)
      ..quadraticBezierTo(cx + 14, cy - 14, cx + 14, cy + 22)
      ..close();
    c.drawPath(cave, _fill(const Color(0xFFFFEBA0)));
    c.drawPath(cave, _stroke(const Color(0xFF05060F), 3));
    _ridge(c, s, 0.9, 0.03, 1.5, 0.3, const Color(0xFF080B1C));
  }

  void _house(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF0B1030), Color(0xFF1B2A5A), Color(0xFF3A3F72)]);
    _stars(c, s, n: 60, seed: 5);
    _crescent(c, Offset(W * 0.14, H * 0.16), 13, const Color(0xFFFFF1C0));
    _ridge(c, s, 0.66, 0.08, 1.2, 0.8, const Color(0xFF181C3C));
    _ground(c, s, 0.76, const Color(0xFF2A2B3F), const Color(0xFF1A1B2B));
    final hx = W * 0.5, hy = H * 0.77, hw = W * 0.42, hh = H * 0.28;
    c.drawRect(Rect.fromLTWH(hx - hw / 2, hy - hh, hw, hh), _fill(const Color(0xFF8B6B4A)));
    c.drawRect(Rect.fromLTWH(hx - hw / 2 - 4, hy - hh - 5, hw + 8, 7), _fill(const Color(0xFF6E5238)));
    final flick = 0.85 + 0.15 * math.sin(_w * 4);
    for (final dx in [-0.28, 0.28]) {
      final wc = Offset(hx + hw * dx, hy - hh * 0.55);
      _glow(c, wc, 34 * flick, const Color(0xFFFFC95A), 0.7);
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: wc, width: 14, height: 20), const Radius.circular(7)), _fill(const Color(0xFFFFE08A)));
    }
    final door = Rect.fromLTWH(hx - 13, hy - hh * 0.5, 26, hh * 0.5);
    _glow(c, door.center, 40 * flick, const Color(0xFFFFC95A), 0.55);
    c.drawRRect(RRect.fromRectAndRadius(door, const Radius.circular(10)), _fill(const Color(0xFFFFD27A)));
    _palm(c, Offset(W * 0.14, H * 0.82), H * 0.42, math.sin(_w), const Color(0xFF3A2A1E), const Color(0xFF1F3A2A));
    _palm(c, Offset(W * 0.88, H * 0.82), H * 0.36, math.sin(_w + 1), const Color(0xFF3A2A1E), const Color(0xFF1F3A2A));
  }

  void _safa(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF2A2F6B), Color(0xFFE07A6B), Color(0xFFFFD18A)]);
    final sun = Offset(W * 0.5, H * 0.52);
    _glow(c, sun, W * 0.4, const Color(0xFFFFE9A0), 0.8);
    c.drawCircle(sun, 26, _fill(const Color(0xFFFFF0B8)));
    c.drawPath(_poly(s, const [0, 0.82, 0, 0.5, 0.12, 0.36, 0.3, 0.5, 0.44, 0.82]), _fill(const Color(0xFF7A4B3A)));
    c.drawPath(_poly(s, const [0.56, 0.82, 0.7, 0.5, 0.88, 0.4, 1, 0.55, 1, 0.82]), _fill(const Color(0xFF6B3F36)));
    _ground(c, s, 0.8, const Color(0xFF5A3434), const Color(0xFF3A2224));
    final o = Offset(W * 0.12, H * 0.38);
    for (var k = 0; k < 3; k++) {
      final ph = (t + k / 3) % 1;
      c.drawCircle(o, 8 + ph * W * 0.55, _stroke(Colors.white, 2, (1 - ph) * 0.55));
    }
    _glow(c, o, 22, Colors.white, 0.5);
  }

  void _steadfast(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFFFFE2A0), Color(0xFFFFB45E), Color(0xFFE88A4A)]);
    final sun = Offset(W * 0.78, H * 0.2);
    _glow(c, sun, W * 0.45, const Color(0xFFFFFFFF), 0.5);
    c.drawCircle(sun, 28, _fill(const Color(0xFFFFFBE0)));
    _ridge(c, s, 0.66, 0.05, 1.4, 0.2, const Color(0xFFD59A58));
    _ridge(c, s, 0.74, 0.04, 2, 1.5, const Color(0xFFB87A40));
    _ground(c, s, 0.78, const Color(0xFF9E6A38), const Color(0xFF6E4A28));
    c.drawPath(_poly(s, const [0.18, 0.8, 0.22, 0.7, 0.3, 0.68, 0.36, 0.8]), _fill(const Color(0xFF5A3E26)));
    c.drawPath(_poly(s, const [0.62, 0.8, 0.68, 0.72, 0.78, 0.7, 0.84, 0.8]), _fill(const Color(0xFF5A3E26)));
    // a small green sprout between the rocks: patience grows
    final sx = W * 0.5, sy = H * 0.8;
    final grow = (0.85 + 0.15 * math.sin(_w * 2)) * (0.6 + 0.4 * appear);
    c.drawPath(
      Path()
        ..moveTo(sx, sy)
        ..quadraticBezierTo(sx + 4, sy - 22 * grow, sx, sy - 40 * grow),
      _stroke(const Color(0xFF3F8F4A), 3),
    );
    for (final d in [-1.0, 1.0]) {
      c.drawPath(
        Path()
          ..moveTo(sx, sy - 30 * grow)
          ..quadraticBezierTo(sx + d * 18, sy - 44 * grow, sx + d * 26, sy - 34 * grow)
          ..quadraticBezierTo(sx + d * 14, sy - 28 * grow, sx, sy - 30 * grow),
        _fill(const Color(0xFF58B25E)),
      );
    }
    for (var i = 0; i < 3; i++) {
      final y = H * (0.5 + i * 0.07);
      final p = Path()..moveTo(0, y);
      for (double x = 0; x <= W; x += 8) {
        p.lineTo(x, y + math.sin(x / W * 10 + _w * 2 + i) * 2);
      }
      c.drawPath(p, _stroke(Colors.white, 1.2, 0.18));
    }
  }

  void _sea(Canvas c, Size s, bool day) {
    final W = s.width, H = s.height;
    if (day) {
      _grad(c, Rect.fromLTWH(0, 0, W, H * 0.55), const [Color(0xFF4FA3E0), Color(0xFFCDEBF7)]);
      c.drawCircle(Offset(W * 0.2, H * 0.18), 18, _fill(const Color(0xFFFFF0B0)));
    } else {
      _grad(c, Rect.fromLTWH(0, 0, W, H * 0.55), const [Color(0xFF3A2A5C), Color(0xFFC96A6A), Color(0xFFFFB06A)]);
      final sun = Offset(W * 0.3, H * 0.55);
      _glow(c, sun, W * 0.4, const Color(0xFFFFD27A), 0.7);
      c.drawCircle(sun, 30, _fill(const Color(0xFFFFE9A0)));
    }
    _grad(c, Rect.fromLTWH(0, H * 0.55, W, H * 0.45), day ? const [Color(0xFF2B8BC4), Color(0xFF0F4F7A)] : const [Color(0xFF8A4A6A), Color(0xFF1C2A55)]);
    // far green coast
    final coast = Path()
      ..moveTo(W * 0.62, H * 0.55)
      ..quadraticBezierTo(W * 0.78, H * 0.44, W, H * 0.5)
      ..lineTo(W, H * 0.55)
      ..close();
    c.drawPath(coast, _fill(const Color(0xFF3E7A4A)));
    _waves(c, s, 0.58, Colors.white);
    final bob = math.sin(_w * 2) * 2;
    _ship(c, Offset(W * 0.46, H * 0.68), 1.25, bob, const Color(0xFF3B2A1A), const Color(0xFFF5EBD0));
    _ship(c, Offset(W * 0.72, H * 0.62), 0.8, -bob, const Color(0xFF3B2A1A), const Color(0xFFF5EBD0));
    if (day) {
      _ship(c, Offset(W * 0.2, H * 0.62), 0.9, bob * 0.5, const Color(0xFF3B2A1A), const Color(0xFFF5EBD0));
    }
    for (var i = 0; i < 3; i++) {
      final bx = W * (0.15 + i * 0.12) + 12 * math.sin(_w + i);
      final by = H * (0.18 + i * 0.05);
      c.drawPath(
        Path()
          ..moveTo(bx - 8, by)
          ..quadraticBezierTo(bx - 4, by - 5, bx, by)
          ..quadraticBezierTo(bx + 4, by - 5, bx + 8, by),
        _stroke(Colors.white, 1.6, 0.8),
      );
    }
  }

  void _gorge(Canvas c, Size s, bool torches) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF060A22), Color(0xFF14204A), Color(0xFF26335F)]);
    _stars(c, s, n: 70, seed: 9);
    _crescent(c, Offset(W * 0.5, H * 0.14), 14, const Color(0xFFFFF1C0));
    c.drawPath(_poly(s, const [0, 1, 0, 0.3, 0.12, 0.22, 0.26, 0.46, 0.36, 0.6, 0.4, 1]), _fill(const Color(0xFF0C1028)));
    c.drawPath(_poly(s, const [1, 1, 1, 0.26, 0.88, 0.2, 0.74, 0.44, 0.64, 0.6, 0.6, 1]), _fill(const Color(0xFF0A0E24)));
    _ground(c, s, 0.78, const Color(0xFF1B1E38), const Color(0xFF0E1024));
    final fl = 0.8 + 0.2 * math.sin(_w * 6) * math.cos(_w * 4);
    if (!torches) {
      _tent(c, Offset(W * 0.43, H * 0.8), W * 0.1, H * 0.12, const Color(0xFF5A4636));
      _tent(c, Offset(W * 0.57, H * 0.8), W * 0.09, H * 0.1, const Color(0xFF4A3A2E));
      final f = Offset(W * 0.5, H * 0.79);
      _glow(c, f, 50 * fl, const Color(0xFFFFA040), 0.8);
      c.drawCircle(f, 4 * fl, _fill(const Color(0xFFFFD27A)));
    } else {
      final pts = [Offset(W * 0.3, H * 0.62), Offset(W * 0.42, H * 0.72), Offset(W * 0.58, H * 0.72), Offset(W * 0.7, H * 0.62)];
      for (var i = 0; i < pts.length; i++) {
        final f = 0.8 + 0.2 * math.sin(_w * 5 + i * 2);
        _glow(c, pts[i], 34 * f, const Color(0xFFFFA040), 0.8);
        c.drawLine(pts[i], pts[i].translate(0, 16), _stroke(const Color(0xFF3B2A1A), 2));
        c.drawCircle(pts[i], 3.6 * f, _fill(const Color(0xFFFFD27A)));
      }
    }
  }

  void _sorrow(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF2D3446), Color(0xFF55607A), Color(0xFF7C879E)]);
    _crescent(c, Offset(W * 0.7, H * 0.2), 14, const Color(0xFFE6E2D0));
    for (var i = 0; i < 5; i++) {
      final x = ((i * 0.27 + t) % 1.3 - 0.15) * W;
      final y = H * (0.14 + (i % 3) * 0.09);
      final cl = _fill(const Color(0xFF4A5268), 0.9);
      c.drawOval(Rect.fromCenter(center: Offset(x, y), width: W * 0.34, height: H * 0.11), cl);
      c.drawOval(Rect.fromCenter(center: Offset(x - W * 0.08, y - H * 0.03), width: W * 0.2, height: H * 0.1), cl);
      c.drawOval(Rect.fromCenter(center: Offset(x + W * 0.09, y - H * 0.025), width: W * 0.22, height: H * 0.09), cl);
    }
    _ridge(c, s, 0.7, 0.05, 1.3, 0.5, const Color(0xFF2A2F40));
    _ground(c, s, 0.76, const Color(0xFF232838), const Color(0xFF151824));
    final r = math.Random(4);
    for (var i = 0; i < 60; i++) {
      final x = r.nextDouble() * W;
      final y0 = (r.nextDouble() + t * 2) % 1 * H * 0.8;
      c.drawLine(Offset(x, y0), Offset(x - 3, y0 + 10), _stroke(Colors.white, 1, 0.3));
    }
  }

  void _taif(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF5B4B8A), Color(0xFFE0907A), Color(0xFFFFD6A0)]);
    _glow(c, Offset(W * 0.78, H * 0.45), W * 0.35, const Color(0xFFFFE0A0), 0.6);
    c.drawPath(_poly(s, const [0, 0.7, 0.08, 0.32, 0.2, 0.46, 0.34, 0.22, 0.5, 0.48, 0.66, 0.3, 0.82, 0.5, 1, 0.38, 1, 0.7]), _fill(const Color(0xFF6B5072)));
    _ridge(c, s, 0.66, 0.05, 1.6, 0.9, const Color(0xFF4F7A4A));
    _ridge(c, s, 0.74, 0.04, 2.4, 2.2, const Color(0xFF3F6A3E));
    _ground(c, s, 0.8, const Color(0xFF355E36), const Color(0xFF244428));
    final r = math.Random(11);
    for (var i = 0; i < 26; i++) {
      final x = r.nextDouble() * W;
      final y = H * (0.68 + r.nextDouble() * 0.2);
      c.drawCircle(Offset(x, y), 5 + r.nextDouble() * 3, _fill(const Color(0xFF2B5A32)));
      if (i % 3 == 0) c.drawCircle(Offset(x + 2, y - 2), 2, _fill(const Color(0xFFF08AA8)));
    }
  }

  void _isra(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF040618), Color(0xFF101A44), Color(0xFF2A2F6B)]);
    _stars(c, s, n: 110, seed: 21, maxY: 0.8);
    final a = Offset(W * 0.18, H * 0.74);
    final b = Offset(W * 0.82, H * 0.62);
    final ctrl = Offset(W * 0.5, -H * 0.1);
    final path = Path()
      ..moveTo(a.dx, a.dy - 10)
      ..quadraticBezierTo(ctrl.dx, ctrl.dy, b.dx, b.dy - 14);
    c.drawPath(path, _stroke(const Color(0xFFFFE9A0), 6, 0.12));
    c.drawPath(path, _stroke(const Color(0xFFFFE9A0), 2, 0.8));
    final m = path.computeMetrics().first;
    final pos = m.getTangentForOffset(m.length * ((t * 2) % 1))!.position;
    _glow(c, pos, 24, Colors.white, 0.9);
    c.drawCircle(pos, 3.5, _fill(Colors.white));
    _ground(c, s, 0.82, const Color(0xFF0C1030), const Color(0xFF05061A));
    _kaabaShape(c, a, W * 0.13);
    _domeShape(c, Offset(b.dx, b.dy), W * 0.14, const Color(0xFFE9B949));
    c.drawRect(Rect.fromLTWH(b.dx - W * 0.1, b.dy, W * 0.2, H * 0.06), _fill(const Color(0xFF3A5A9A)));
    _crescent(c, Offset(W * 0.9, H * 0.12), 12, const Color(0xFFFFF1C0));
  }

  void _oasis(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF2B3A72), Color(0xFFD9806A), Color(0xFFFFD6A0)]);
    _glow(c, Offset(W * 0.5, H * 0.58), W * 0.4, const Color(0xFFFFE0A0), 0.6);
    _ridge(c, s, 0.64, 0.05, 1.5, 0.3, const Color(0xFF2A2430));
    _ground(c, s, 0.74, const Color(0xFF5E4A36), const Color(0xFF3A2E22));
    for (var i = 0; i < 5; i++) {
      final x = W * (0.12 + i * 0.18);
      final hw = W * 0.12;
      c.drawRect(Rect.fromLTWH(x - hw / 2, H * 0.74 - H * 0.08, hw, H * 0.08), _fill(const Color(0xFF8A6A4A)));
      c.drawRect(Rect.fromLTWH(x - 4, H * 0.74 - H * 0.05, 8, H * 0.05), _fill(const Color(0xFFFFD27A), 0.9));
    }
    for (var i = 0; i < 7; i++) {
      _palm(c, Offset(W * (0.06 + i * 0.145), H * 0.76), H * (0.34 + (i % 3) * 0.06), math.sin(_w + i), const Color(0xFF3A2A1E), const Color(0xFF2B5A32));
    }
  }

  void _road(Canvas c, Size s, bool day) {
    final W = s.width, H = s.height;
    if (day) {
      _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF4FA3E0), Color(0xFFCDEBF7), Color(0xFFFFF1C9)]);
      c.drawCircle(Offset(W * 0.82, H * 0.2), 20, _fill(const Color(0xFFFFE07A)));
      _glow(c, Offset(W * 0.82, H * 0.2), W * 0.3, const Color(0xFFFFF3B0), 0.6);
    } else {
      _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF070B26), Color(0xFF1B2A5A), Color(0xFF3A4278)]);
      _stars(c, s, n: 80, seed: 6);
      _crescent(c, Offset(W * 0.8, H * 0.17), 15, const Color(0xFFFFF1C0));
    }
    _ridge(c, s, 0.66, 0.06, 1.3, 0.5, day ? const Color(0xFFD2A866) : const Color(0xFF1A1E3C));
    _ridge(c, s, 0.74, 0.04, 2, 1.8, day ? const Color(0xFFB98B4B) : const Color(0xFF12152E));
    _ground(c, s, 0.78, day ? const Color(0xFFA67C42) : const Color(0xFF0F1228), day ? const Color(0xFF7A5A2E) : const Color(0xFF070918));
    final col = day ? const Color(0xFF4A3420) : const Color(0xFF05060F);
    final shift = ((t * 1.0) % 1) * W * 1.4 - W * 0.2;
    for (var i = 0; i < 3; i++) {
      final x = shift - i * W * 0.22;
      _camel(c, Offset(x, H * 0.8 - i * 3), 0.9 - i * 0.05, col, math.sin(_w * 8 + i));
    }
  }

  void _cave(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF1E2A5C), Color(0xFFB66A7A), Color(0xFFFFC890)]);
    _glow(c, Offset(W * 0.82, H * 0.5), W * 0.35, const Color(0xFFFFE0A0), 0.6);
    final m = _poly(s, const [0, 0.9, 0, 0.6, 0.1, 0.4, 0.24, 0.28, 0.4, 0.18, 0.55, 0.12, 0.7, 0.26, 0.82, 0.44, 1, 0.58, 1, 0.9]);
    c.drawPath(m, _fill(const Color(0xFF4A3340)));
    c.drawPath(_poly(s, const [0.4, 0.18, 0.55, 0.12, 0.7, 0.26, 0.5, 0.4, 0.42, 0.32]), _fill(const Color(0xFF5E4452)));
    final cx = W * 0.5, cy = H * 0.64;
    final cave = Path()
      ..moveTo(cx - 24, cy + 30)
      ..quadraticBezierTo(cx - 24, cy - 24, cx, cy - 24)
      ..quadraticBezierTo(cx + 24, cy - 24, cx + 24, cy + 30)
      ..close();
    c.drawPath(cave, _fill(const Color(0xFF0A0710)));
    // a spider web across the mouth of the cave
    final web = _stroke(Colors.white, 1, 0.75);
    final wc = Offset(cx, cy - 6);
    for (var i = 0; i < 6; i++) {
      final a = -math.pi + i * math.pi / 5;
      c.drawLine(wc, Offset(cx + math.cos(a) * 22, cy - 6 + math.sin(a) * 20), web);
    }
    for (var k = 1; k <= 3; k++) {
      c.drawArc(Rect.fromCenter(center: wc, width: k * 14.0, height: k * 13.0), -math.pi, math.pi, false, web);
    }
    _ground(c, s, 0.84, const Color(0xFF6A4A3A), const Color(0xFF3A2A28));
    _acacia(c, Offset(W * 0.16, H * 0.86), H * 0.46, const Color(0xFF2A1E1A), const Color(0xFF3A5A32));
    _dove(c, Offset(W * 0.38 + 5 * math.sin(_w), H * 0.44), 1.4, 0);
  }

  void _quba(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF3A5A9A), Color(0xFFF0A87A), Color(0xFFFFE6A8)]);
    final sun = Offset(W * 0.5, H * 0.5);
    _glow(c, sun, W * 0.4, const Color(0xFFFFF0B0), 0.8);
    c.drawCircle(sun, 22, _fill(const Color(0xFFFFF6C8)));
    _ridge(c, s, 0.66, 0.04, 1.3, 0.1, const Color(0xFF6E8A5A));
    _ground(c, s, 0.76, const Color(0xFFB59A6A), const Color(0xFF7A6240));
    _mosqueShape(c, Offset(W * 0.5, H * 0.78), W * 0.34, const Color(0xFFE9D8B0), const Color(0xFFC9A860));
    for (var i = 0; i < 6; i++) {
      final left = i < 3;
      final x = left ? W * (0.08 + i * 0.09) : W * (0.72 + (i - 3) * 0.1);
      _palm(c, Offset(x, H * 0.8), H * (0.36 + (i % 2) * 0.08), math.sin(_w + i), const Color(0xFF4A3A28), const Color(0xFF2E6A3A));
    }
  }

  void _nabawi(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF5BA8E0), Color(0xFFCFE9F5), Color(0xFFFFF0C8)]);
    _ground(c, s, 0.74, const Color(0xFFD9C08E), const Color(0xFFAA8F60));
    final roofY = H * 0.46;
    c.drawRect(Rect.fromLTWH(W * 0.1, roofY, W * 0.8, H * 0.05), _fill(const Color(0xFF6B8F4A)));
    for (var i = 0; i < 6; i++) {
      final x = W * (0.14 + i * 0.145);
      c.drawRect(Rect.fromLTWH(x - 3, roofY + H * 0.05, 6, H * 0.23), _fill(const Color(0xFF6B4A2E)));
    }
    c.drawRect(Rect.fromLTWH(W * 0.1, roofY + H * 0.05, W * 0.8, H * 0.23), _fill(const Color(0xFF000000), 0.12));
    // two linked rings: the brotherhood of the Muhajirun and the Ansar
    final cc = Offset(W * 0.5, H * 0.24);
    final pulse = 1 + 0.04 * math.sin(_w * 2);
    _glow(c, cc, 70, const Color(0xFFFFE08A), 0.5);
    c.drawCircle(cc.translate(-14, 0), 22 * pulse, _stroke(const Color(0xFFD9A63A), 4));
    c.drawCircle(cc.translate(14, 0), 22 * pulse, _stroke(const Color(0xFF3E8F4A), 4));
    for (var i = 0; i < 4; i++) {
      _palm(c, Offset(W * (0.05 + i * 0.3), H * 0.78), H * 0.3, math.sin(_w + i), const Color(0xFF4A3A28), const Color(0xFF2E6A3A));
    }
  }

  void _badr(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF3A2A5C), Color(0xFFE07A5A), Color(0xFFFFD18A)]);
    _glow(c, Offset(W * 0.5, H * 0.5), W * 0.45, const Color(0xFFFFE0A0), 0.6);
    _ridge(c, s, 0.62, 0.04, 1.2, 0.3, const Color(0xFF6A4A44));
    _ground(c, s, 0.66, const Color(0xFFC9A06A), const Color(0xFF8A6A40));
    for (var i = 0; i < 3; i++) {
      c.drawOval(Rect.fromCenter(center: Offset(W * (0.4 + i * 0.1), H * 0.72 + (i % 2) * 6), width: 26, height: 9), _fill(const Color(0xFF2A1E18)));
      c.drawOval(Rect.fromCenter(center: Offset(W * (0.4 + i * 0.1), H * 0.72 + (i % 2) * 6 - 1), width: 22, height: 6), _fill(const Color(0xFF4A8FC0), 0.7));
    }
    for (var i = 0; i < 3; i++) {
      _banner(c, Offset(W * (0.08 + i * 0.07), H * (0.66 + i * 0.03)), H * 0.28, const Color(0xFF2E7A4A));
    }
    for (var i = 0; i < 5; i++) {
      _banner(c, Offset(W * (0.7 + i * 0.06), H * (0.66 + (i % 2) * 0.03)), H * 0.26, const Color(0xFF7A2A2A));
    }
  }

  void _uhud(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF4A3A6A), Color(0xFFD9806A), Color(0xFFFFC88A)]);
    _glow(c, Offset(W * 0.2, H * 0.4), W * 0.35, const Color(0xFFFFE0A0), 0.6);
    c.drawPath(_poly(s, const [0.2, 0.8, 0.3, 0.44, 0.46, 0.22, 0.62, 0.3, 0.8, 0.38, 1, 0.52, 1, 0.8]), _fill(const Color(0xFF7A4A3A)));
    c.drawPath(_poly(s, const [0.46, 0.22, 0.62, 0.3, 0.7, 0.8, 0.5, 0.8, 0.44, 0.5]), _fill(const Color(0xFF5E382E)));
    c.drawPath(_poly(s, const [0, 0.82, 0.06, 0.62, 0.14, 0.58, 0.22, 0.66, 0.28, 0.82]), _fill(const Color(0xFF6A4538)));
    _banner(c, Offset(W * 0.14, H * 0.6), H * 0.22, const Color(0xFF2E7A4A));
    _ground(c, s, 0.8, const Color(0xFF9A6E46), const Color(0xFF5E4430));
    for (var i = 0; i < 4; i++) {
      _banner(c, Offset(W * (0.55 + i * 0.1), H * 0.84), H * 0.2, const Color(0xFF7A2A2A));
    }
  }

  void _trench(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF8AA6C8), Color(0xFFD9D2C0), Color(0xFFF0DDB0)]);
    c.drawPath(_poly(s, const [0, 0.62, 0.1, 0.4, 0.22, 0.5, 0.38, 0.3, 0.55, 0.52, 0.7, 0.36, 0.86, 0.5, 1, 0.42, 1, 0.62]), _fill(const Color(0xFF7A6A66)));
    _ground(c, s, 0.6, const Color(0xFFC9A872), const Color(0xFF8A6E48));
    final tr = _poly(s, const [0, 0.78, 1, 0.72, 1, 0.8, 0, 0.88]);
    c.drawPath(tr, _fill(const Color(0xFF2A1E16)));
    c.drawPath(tr, _stroke(const Color(0xFF5E4430), 2));
    for (var i = 0; i < 8; i++) {
      final x = W * (0.04 + i * 0.13);
      c.drawOval(Rect.fromCenter(center: Offset(x, H * (0.76 - i * 0.004)), width: W * 0.09, height: H * 0.04), _fill(const Color(0xFF9A7A50)));
    }
    for (var i = 0; i < 3; i++) {
      _banner(c, Offset(W * (0.12 + i * 0.07), H * 0.7), H * 0.22, const Color(0xFF2E7A4A));
    }
    for (var i = 0; i < 5; i++) {
      final y = H * (0.2 + i * 0.07);
      final p = Path()..moveTo(0, y);
      for (double x = 0; x <= W; x += 8) {
        p.lineTo(x, y + math.sin(x / W * 12 - _w * 2 + i) * 3);
      }
      c.drawPath(p, _stroke(Colors.white, 1.4, 0.4));
    }
  }

  void _hudaybiyyah(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF6FB6E8), Color(0xFFBFE4F4), Color(0xFFFFF1C9)]);
    final sun = Offset(W * 0.5, H * 0.1);
    for (var i = 0; i < 9; i++) {
      final a = math.pi * 0.2 + i * math.pi * 0.075;
      final p = Path()
        ..moveTo(sun.dx, sun.dy)
        ..lineTo(sun.dx + math.cos(a) * W, sun.dy + math.sin(a) * W)
        ..lineTo(sun.dx + math.cos(a + 0.05) * W, sun.dy + math.sin(a + 0.05) * W)
        ..close();
      c.drawPath(p, _fill(Colors.white, 0.18));
    }
    c.drawCircle(sun, 18, _fill(const Color(0xFFFFE07A)));
    _ridge(c, s, 0.66, 0.04, 1.3, 0.7, const Color(0xFFC9AE78));
    _ground(c, s, 0.72, const Color(0xFFD2B982), const Color(0xFF9A8058));
    final tx = Offset(W * 0.5, H * 0.84);
    _glow(c, tx.translate(0, -H * 0.3), W * 0.3, const Color(0xFF58D080), 0.28 + 0.1 * math.sin(_w * 2));
    _acacia(c, tx, H * 0.6, const Color(0xFF4A3426), const Color(0xFF3E8A4A));
    // the treaty scroll
    final sc = Rect.fromCenter(center: Offset(W * 0.2, H * 0.84), width: 40, height: 22);
    c.drawRRect(RRect.fromRectAndRadius(sc, const Radius.circular(5)), _fill(const Color(0xFFF3E6C0)));
    for (var i = 0; i < 3; i++) {
      c.drawLine(Offset(sc.left + 7, sc.top + 6 + i * 5), Offset(sc.right - 7, sc.top + 6 + i * 5), _stroke(const Color(0xFF8A6E48), 1));
    }
  }

  void _khaybar(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF2A2F6B), Color(0xFFC96A6A), Color(0xFFFFB06A)]);
    _ground(c, s, 0.72, const Color(0xFF2E2A2A), const Color(0xFF161214));
    final fx = W * 0.52;
    final fy = H * 0.74;
    c.drawPath(_poly(s, const [0.28, 0.8, 0.34, 0.62, 0.7, 0.62, 0.78, 0.8]), _fill(const Color(0xFF1C1618)));
    c.drawRect(Rect.fromLTWH(fx - W * 0.2, fy - H * 0.22, W * 0.4, H * 0.22), _fill(const Color(0xFF6A5648)));
    for (var i = 0; i < 8; i++) {
      c.drawRect(Rect.fromLTWH(fx - W * 0.2 + i * W * 0.05, fy - H * 0.26, W * 0.03, H * 0.04), _fill(const Color(0xFF6A5648)));
    }
    for (final dx in [-0.22, 0.22]) {
      c.drawRect(Rect.fromLTWH(fx + W * dx - W * 0.04, fy - H * 0.34, W * 0.08, H * 0.34), _fill(const Color(0xFF5A4638)));
      c.drawRect(Rect.fromLTWH(fx + W * dx - W * 0.05, fy - H * 0.37, W * 0.1, H * 0.04), _fill(const Color(0xFF5A4638)));
    }
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(fx - 12, fy - H * 0.14, 24, H * 0.14), const Radius.circular(12)), _fill(const Color(0xFF1C1618)));
    _palm(c, Offset(W * 0.08, H * 0.8), H * 0.36, math.sin(_w), const Color(0xFF2A1E1A), const Color(0xFF2B5A32));
    _palm(c, Offset(W * 0.94, H * 0.8), H * 0.32, math.sin(_w + 2), const Color(0xFF2A1E1A), const Color(0xFF2B5A32));
    // letters floating up: the invitations sent to the kings
    for (var i = 0; i < 3; i++) {
      final ph = (t * 1 + i / 3) % 1;
      final x = W * (0.8 + i * 0.07) + 8 * math.sin(_w * 2 + i);
      final y = H * 0.72 - ph * H * 0.55;
      final e = Rect.fromCenter(center: Offset(x, y), width: 18, height: 12);
      c.drawRect(e, _fill(const Color(0xFFFFF3D0), 1 - ph * 0.6));
      c.drawPath(
        Path()
          ..moveTo(e.left, e.top)
          ..lineTo(e.center.dx, e.center.dy)
          ..lineTo(e.right, e.top),
        _stroke(const Color(0xFF9A7A48), 1, 1 - ph * 0.6),
      );
    }
  }

  void _muta(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF4A3A6A), Color(0xFFD9806A), Color(0xFFFFC88A)]);
    _glow(c, Offset(W * 0.7, H * 0.45), W * 0.4, const Color(0xFFFFE0A0), 0.6);
    _ridge(c, s, 0.6, 0.07, 1.4, 0.6, const Color(0xFF7A5040));
    _ridge(c, s, 0.7, 0.05, 2.2, 1.2, const Color(0xFF5E4030));
    _ground(c, s, 0.76, const Color(0xFF9A6E46), const Color(0xFF5E4430));
    final cols = [const Color(0xFF2E7A4A), const Color(0xFF2E7A4A), const Color(0xFF2E7A4A), const Color(0xFF3A3A8A)];
    for (var i = 0; i < 4; i++) {
      _banner(c, Offset(W * (0.28 + i * 0.12), H * 0.8), H * (i == 3 ? 0.36 : 0.3), cols[i]);
    }
    for (var i = 0; i < 18; i++) {
      final ph = (t + i / 18) % 1;
      c.drawCircle(Offset(W * (0.1 + 0.8 * ph), H * (0.78 - 0.04 * math.sin(i * 1.7))), 2 + (i % 3), _fill(const Color(0xFFE6C08A), 0.3 * (1 - ph)));
    }
  }

  void _hunayn(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF6FA0D8), Color(0xFFF0D8B0), Color(0xFFFFEBC0)]);
    c.drawPath(_poly(s, const [0, 0.9, 0, 0.1, 0.16, 0.18, 0.3, 0.46, 0.4, 0.9]), _fill(const Color(0xFF8A6A50)));
    c.drawPath(_poly(s, const [1, 0.9, 1, 0.14, 0.84, 0.22, 0.7, 0.46, 0.6, 0.9]), _fill(const Color(0xFF7A5A44)));
    c.drawPath(_poly(s, const [0, 0.1, 0.16, 0.18, 0.1, 0.3, 0, 0.3]), _fill(const Color(0xFFB08A68)));
    _glow(c, Offset(W * 0.5, H * 0.2), W * 0.3, Colors.white, 0.5);
    _ground(c, s, 0.78, const Color(0xFFC9AA78), const Color(0xFF8A6E48));
    for (var i = 0; i < 5; i++) {
      _banner(c, Offset(W * (0.38 + i * 0.06), H * (0.82 + (i % 2) * 0.02)), H * 0.26, const Color(0xFF2E7A4A));
    }
    for (var i = 0; i < 14; i++) {
      final ph = (t + i / 14) % 1;
      c.drawCircle(Offset(W * (0.35 + 0.3 * ph), H * (0.82 - ph * 0.15)), 3 + (i % 3), _fill(const Color(0xFFE6C08A), 0.35 * (1 - ph)));
    }
  }

  void _tabuk(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFFFFF1C0), Color(0xFFFFD48A), Color(0xFFF0A860)]);
    final sun = Offset(W * 0.5, H * 0.2);
    _glow(c, sun, W * 0.5, Colors.white, 0.6);
    c.drawCircle(sun, 30, _fill(const Color(0xFFFFFFF0)));
    _ridge(c, s, 0.66, 0.05, 1.3, 0.2, const Color(0xFFE0B070));
    _ground(c, s, 0.72, const Color(0xFFD29A58), const Color(0xFF9A6E3C));
    for (var i = 0; i < 7; i++) {
      _tent(c, Offset(W * (0.12 + i * 0.12), H * (0.8 + (i % 2) * 0.03)), W * 0.1, H * 0.1, const Color(0xFF6A4A30));
    }
    _palm(c, Offset(W * 0.5, H * 0.74), H * 0.3, math.sin(_w), const Color(0xFF4A3A28), const Color(0xFF2E6A3A));
    for (var i = 0; i < 4; i++) {
      final y = H * (0.6 + i * 0.03);
      final p = Path()..moveTo(0, y);
      for (double x = 0; x <= W; x += 8) {
        p.lineTo(x, y + math.sin(x / W * 14 + _w * 3 + i) * 1.8);
      }
      c.drawPath(p, _stroke(Colors.white, 1, 0.3));
    }
  }

  void _arafat(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF4A3A7A), Color(0xFFE0907A), Color(0xFFFFD890)]);
    final sun = Offset(W * 0.5, H * 0.46);
    _glow(c, sun, W * 0.5, const Color(0xFFFFE9A0), 0.85);
    c.drawCircle(sun, 24, _fill(const Color(0xFFFFF4C8)));
    _ridge(c, s, 0.62, 0.05, 1.3, 0.2, const Color(0xFF8A6A60));
    c.drawPath(_poly(s, const [0.34, 0.7, 0.42, 0.52, 0.5, 0.44, 0.58, 0.52, 0.66, 0.7]), _fill(const Color(0xFF9A7A6A)));
    c.drawRect(Rect.fromLTWH(W * 0.5 - 2, H * 0.4, 4, H * 0.1), _fill(Colors.white));
    _ground(c, s, 0.68, const Color(0xFFD8C4A0), const Color(0xFFA89270));
  }

  void _sunset(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF2A2060), Color(0xFF9A4A7A), Color(0xFFFFA060)]);
    final sun = Offset(W * 0.5, H * 0.6);
    _glow(c, sun, W * 0.5, const Color(0xFFFFC080), 0.8);
    c.drawCircle(sun, 28, _fill(const Color(0xFFFFE0A0)));
    _stars(c, s, n: 20, maxY: 0.3, a: 0.6);
    _crescent(c, Offset(W * 0.82, H * 0.2), 12, const Color(0xFFFFF1C0));
    _ground(c, s, 0.7, const Color(0xFF3A2A44), const Color(0xFF1C1424));
    _mosqueShape(c, Offset(W * 0.5, H * 0.74), W * 0.4, const Color(0xFF241A30), const Color(0xFF241A30), lit: true);
    for (var i = 0; i < 5; i++) {
      _palm(c, Offset(W * (0.06 + i * 0.22), H * 0.78), H * (0.3 + (i % 2) * 0.06), math.sin(_w + i), const Color(0xFF1C1424), const Color(0xFF1C1424));
    }
    for (var i = 0; i < 4; i++) {
      final x = W * (0.2 + i * 0.16) + 10 * math.sin(_w + i);
      final y = H * (0.3 + (i % 2) * 0.06);
      c.drawPath(
        Path()
          ..moveTo(x - 7, y)
          ..quadraticBezierTo(x - 3, y - 5, x, y)
          ..quadraticBezierTo(x + 3, y - 5, x + 7, y),
        _stroke(Colors.black, 1.5, 0.5),
      );
    }
  }

  void _mushaf(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF080B24), Color(0xFF1A2358), Color(0xFF2A3470)]);
    _stars(c, s, n: 60, seed: 12);
    final o = Offset(W * 0.5, H * 0.48);
    for (var i = 0; i < 14; i++) {
      final a = _w + i * math.pi / 7;
      final p = Path()
        ..moveTo(o.dx, o.dy)
        ..lineTo(o.dx + math.cos(a) * W, o.dy + math.sin(a) * W)
        ..lineTo(o.dx + math.cos(a + 0.1) * W, o.dy + math.sin(a + 0.1) * W)
        ..close();
      c.drawPath(p, _fill(const Color(0xFFFFE08A), 0.09));
    }
    _glow(c, o, W * 0.36, const Color(0xFFFFD27A), 0.7);
    final bw = W * 0.34, bh = H * 0.3;
    final left = Path()
      ..moveTo(o.dx, o.dy + bh * 0.45)
      ..quadraticBezierTo(o.dx - bw * 0.5, o.dy + bh * 0.3, o.dx - bw, o.dy + bh * 0.4)
      ..lineTo(o.dx - bw, o.dy - bh * 0.5)
      ..quadraticBezierTo(o.dx - bw * 0.5, o.dy - bh * 0.62, o.dx, o.dy - bh * 0.4)
      ..close();
    final right = Path()
      ..moveTo(o.dx, o.dy + bh * 0.45)
      ..quadraticBezierTo(o.dx + bw * 0.5, o.dy + bh * 0.3, o.dx + bw, o.dy + bh * 0.4)
      ..lineTo(o.dx + bw, o.dy - bh * 0.5)
      ..quadraticBezierTo(o.dx + bw * 0.5, o.dy - bh * 0.62, o.dx, o.dy - bh * 0.4)
      ..close();
    c.drawPath(left, _fill(const Color(0xFFF7EBC8)));
    c.drawPath(right, _fill(const Color(0xFFFFF4D6)));
    for (var i = 0; i < 6; i++) {
      final y = o.dy - bh * 0.3 + i * bh * 0.13;
      c.drawLine(Offset(o.dx - bw * 0.85, y), Offset(o.dx - bw * 0.12, y + 2), _stroke(const Color(0xFF8A6E48), 1.4, 0.7));
      c.drawLine(Offset(o.dx + bw * 0.12, y + 2), Offset(o.dx + bw * 0.85, y), _stroke(const Color(0xFF8A6E48), 1.4, 0.7));
    }
    c.drawLine(Offset(o.dx, o.dy - bh * 0.4), Offset(o.dx, o.dy + bh * 0.45), _stroke(const Color(0xFFB8903A), 2));
  }

  void _dome(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF3A5A9A), Color(0xFFF0B07A), Color(0xFFFFE6A8)]);
    _glow(c, Offset(W * 0.5, H * 0.45), W * 0.45, const Color(0xFFFFF0B0), 0.7);
    _ground(c, s, 0.76, const Color(0xFFD9C8A0), const Color(0xFFA89270));
    final cx = W * 0.5, by = H * 0.76;
    final bw = W * 0.34, bh = H * 0.2;
    c.drawRect(Rect.fromLTWH(cx - bw / 2, by - bh, bw, bh), _fill(const Color(0xFF2E6AA8)));
    for (var i = 0; i < 7; i++) {
      c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(cx - bw / 2 + 8 + i * (bw - 16) / 7, by - bh * 0.7, (bw - 16) / 7 - 4, bh * 0.5), const Radius.circular(4)),
        _fill(const Color(0xFFBFE0F5), 0.7),
      );
    }
    c.drawRect(Rect.fromLTWH(cx - bw * 0.3, by - bh - 8, bw * 0.6, 8), _fill(const Color(0xFF2E6AA8)));
    final dome = Path()
      ..moveTo(cx - bw * 0.3, by - bh - 8)
      ..arcTo(Rect.fromCenter(center: Offset(cx, by - bh - 8), width: bw * 0.6, height: bw * 0.62), math.pi, math.pi, false)
      ..close();
    c.drawPath(dome, _fill(const Color(0xFFE9B949)));
    c.drawLine(Offset(cx, by - bh - 8 - bw * 0.31), Offset(cx, by - bh - 8 - bw * 0.42), _stroke(const Color(0xFFE9B949), 2));
    _crescent(c, Offset(cx, by - bh - 8 - bw * 0.48), 6, const Color(0xFFE9B949));
    for (var i = 0; i < 4; i++) {
      final x = W * (0.06 + i * 0.1) + (i > 1 ? W * 0.5 : 0);
      c.drawRect(Rect.fromLTWH(x, by - H * 0.1, 4, H * 0.1), _fill(const Color(0xFF5A4A32)));
      c.drawOval(Rect.fromCenter(center: Offset(x + 2, by - H * 0.13), width: 26, height: 22), _fill(const Color(0xFF5C7A4A)));
    }
  }

  void _crescents(Canvas c, Size s) {
    final W = s.width, H = s.height;
    const bg = Color(0xFF111A3C);
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF0B1030), bg]);
    _stars(c, s, n: 50, seed: 17, maxY: 0.8, a: 0.7);
    final cx = W * 0.5, cy = H * 0.5;
    final rx = W * 0.36, ry = H * 0.26;
    for (var i = 0; i < 12; i++) {
      final a = -math.pi / 2 + i * math.pi / 6 + _w / 12;
      final p = Offset(cx + math.cos(a) * rx, cy + math.sin(a) * ry);
      const r = 15.0;
      final lit = i == 0;
      c.drawCircle(p, r, _fill(const Color(0xFFFFF1C0)));
      final dx = r * (i - 5.5) / 5.5 * 1.7;
      c.drawCircle(p.translate(dx, 0), r, _fill(bg));
      if (lit) _glow(c, p, 40, const Color(0xFFFFE08A), 0.5);
    }
    _crescent(c, Offset(cx, cy), 26, const Color(0xFFFFE9A0));
    _glow(c, Offset(cx, cy), 60, const Color(0xFFFFE08A), 0.35);
  }

  void _kufa(Canvas c, Size s) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF1B2552), Color(0xFF7A5B9A), Color(0xFFF0A07A)]);
    _stars(c, s, n: 30, maxY: 0.4, a: 0.6);
    _ground(c, s, 0.72, const Color(0xFF2A2A44), const Color(0xFF14142A));
    // river
    final rr = Rect.fromLTWH(0, H * 0.82, W, H * 0.12);
    _grad(c, rr, const [Color(0xFF3A4A7A), Color(0xFF1C2850)]);
    for (var i = 0; i < 4; i++) {
      final y = H * 0.84 + i * 8;
      final p = Path()..moveTo(0, y);
      for (double x = 0; x <= W; x += 8) {
        p.lineTo(x, y + math.sin(x / W * 9 * math.pi + _w * 2 + i) * 1.6);
      }
      c.drawPath(p, _stroke(Colors.white, 1, 0.2));
    }
    for (var i = 0; i < 7; i++) {
      final hw = W * 0.1;
      final hh = H * (0.08 + (i % 3) * 0.03);
      final x = W * (0.06 + i * 0.145);
      c.drawRect(Rect.fromLTWH(x - hw / 2, H * 0.76 - hh, hw, hh), _fill(const Color(0xFF3A3050)));
      c.drawRect(Rect.fromLTWH(x - 4, H * 0.76 - hh * 0.7, 8, hh * 0.35), _fill(const Color(0xFFFFD27A), 0.85));
    }
    _mosqueShape(c, Offset(W * 0.5, H * 0.76), W * 0.36, const Color(0xFF3E3458), const Color(0xFFE9B949), lit: true);
    final f = 0.85 + 0.15 * math.sin(_w * 4);
    _glow(c, Offset(W * 0.14, H * 0.62), 26 * f, const Color(0xFFFFC95A), 0.7);
    c.drawLine(Offset(W * 0.14, H * 0.62), Offset(W * 0.14, H * 0.76), _stroke(const Color(0xFF3B2A1A), 2));
  }

  // dot-matrix map with the lands of Islam lighting up
  static const List<List<double>> _discs = [
    // stage, lon, lat, radius (degrees)
    [1, 45, 24, 11], [1, 37, 33, 6], [1, 44, 33, 5],
    [3, 30, 28, 6], [3, 19, 30, 5],
    [4, 53, 32, 9],
    [5, 0, 32, 10], [5, 68, 26, 5], [5, 65, 40, 7], [5, -4, 40, 5],
    [6, 30, 40, 7], [6, 0, 14, 14], [6, 38, 0, 7], [6, 78, 22, 11], [6, 108, 0, 11], [6, 68, 44, 9],
    [7, 88, 40, 8], [7, 45, 45, 6], [7, 90, 23, 5], [7, 20, 14, 10],
    [8, 8, 10, 8], [8, 2, 48, 5], [8, -90, 40, 6], [8, -58, -20, 4], [8, 135, -27, 4],
    [9, 35, -8, 8], [9, 10, 50, 8], [9, -95, 40, 9], [9, 115, -3, 12],
  ];

  void _spread(Canvas c, Size s, int stage) {
    final W = s.width, H = s.height;
    _grad(c, Rect.fromLTWH(0, 0, W, H), const [Color(0xFF061A22), Color(0xFF0F3440), Color(0xFF123A44)]);
    final wide = stage >= 8;
    final mid = stage >= 6;
    final lon0 = wide ? -170.0 : -30.0;
    final lon1 = wide ? 180.0 : (mid ? 160.0 : 110.0);
    final lat0 = wide ? 78.0 : 62.0;
    final lat1 = wide ? -58.0 : (mid ? -40.0 : -12.0);
    final rect = Rect.fromLTRB(10, 14, W - 10, H * 0.74);
    const stepLon = 360.0 / journeyMapCols;
    const stepLat = 140.0 / journeyMapRows;
    final dx = rect.width / ((lon1 - lon0) / stepLon);
    final dy = rect.height / ((lat0 - lat1) / stepLat);
    final rad = math.min(dx, dy) * 0.38;
    final grow = 0.45 + 0.55 * Curves.easeOut.transform(appear);
    final pulse = 0.5 + 0.5 * math.sin(_w * 2);
    for (var r = 0; r < journeyMapRows; r++) {
      final lat = journeyMapLat0 + (journeyMapLat1 - journeyMapLat0) * (r + 0.5) / journeyMapRows;
      if (lat > lat0 || lat < lat1) continue;
      final row = journeyWorldMask[r];
      for (var col = 0; col < journeyMapCols; col++) {
        if (row.codeUnitAt(col) != 35) continue; // '#'
        final lon = journeyMapLon0 + (journeyMapLon1 - journeyMapLon0) * (col + 0.5) / journeyMapCols;
        if (lon < lon0 || lon > lon1) continue;
        final x = rect.left + (lon - lon0) / (lon1 - lon0) * rect.width;
        final y = rect.top + (lat0 - lat) / (lat0 - lat1) * rect.height;
        var cov = 0.0;
        var fresh = false;
        for (final d in _discs) {
          if (d[0] > stage) continue;
          final dist = math.sqrt((lon - d[1]) * (lon - d[1]) + (lat - d[2]) * (lat - d[2]));
          final rr = d[3] * grow;
          if (dist < rr) {
            final k = 1 - dist / rr;
            if (k > cov) {
              cov = k;
              fresh = d[0] == stage;
            }
          }
        }
        if (cov > 0) {
          final col2 = fresh ? const Color(0xFFFFF0B0) : const Color(0xFFE9B949);
          c.drawCircle(Offset(x, y), rad * (1.0 + 0.3 * cov * pulse), _fill(col2, 0.55 + 0.45 * cov));
        } else {
          c.drawCircle(Offset(x, y), rad * 0.8, _fill(const Color(0xFFBFE6F0), 0.2));
        }
      }
    }
    // Makkah: where it all started
    const mLon = 39.8, mLat = 21.4;
    if (mLon >= lon0 && mLon <= lon1 && mLat <= lat0 && mLat >= lat1) {
      final mx = rect.left + (mLon - lon0) / (lon1 - lon0) * rect.width;
      final my = rect.top + (lat0 - mLat) / (lat0 - lat1) * rect.height;
      for (var k = 0; k < 2; k++) {
        final ph = (t * 2 + k / 2) % 1;
        c.drawCircle(Offset(mx, my), 4 + ph * 22, _stroke(const Color(0xFFFFE08A), 1.6, (1 - ph) * 0.8));
      }
      c.drawCircle(Offset(mx, my), 3.4, _fill(Colors.white));
    }
  }

  // ───────────────────────── the lights (= the Muslims) ─────────────────────────

  static final List<Offset> _lightPos = _genLights();

  static List<Offset> _genLights() {
    final r = math.Random(7);
    final pts = <Offset>[];
    for (var i = 0; i < _maxLights; i++) {
      final cx = (i % 24 + 0.5 + (r.nextDouble() - 0.5) * 0.7) / 24;
      final cy = (i ~/ 24 + 0.5 + (r.nextDouble() - 0.5) * 0.7) / 10;
      pts.add(Offset(cx, cy));
    }
    double d(Offset o) => (o.dx - 0.5) * (o.dx - 0.5) * 0.5 + (o.dy - 0.5) * (o.dy - 0.5) * 2;
    pts.sort((a, b) => d(a).compareTo(d(b)));
    return pts;
  }

  void _lights(Canvas c, Size s) {
    final W = s.width, H = s.height;
    // soft scrim so the lights read on any scene
    final scrim = Rect.fromLTWH(0, H * 0.7, W, H * 0.3);
    c.drawRect(
      scrim,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withValues(alpha: 0), Colors.black.withValues(alpha: 0.5)],
        ).createShader(scrim),
    );
    final visible = lightsFor(count) * Curves.easeOut.transform(appear);
    if (visible <= 0) return;
    const warm = Color(0xFFFFD98A);
    if (count <= 12) {
      final n = count.round();
      for (var i = 0; i < n; i++) {
        final x = W * (0.5 + (i - (n - 1) / 2) * 0.075);
        final y = H * 0.89 + 4 * math.sin(_w * 2 + i);
        final frac = (visible - i).clamp(0.0, 1.0).toDouble();
        if (frac <= 0) continue;
        c.drawCircle(Offset(x, y), 17, _fill(warm, 0.12 * frac));
        c.drawCircle(Offset(x, y), 10, _fill(warm, 0.28 * frac));
        c.drawCircle(Offset(x, y), 5.2, _fill(const Color(0xFFFFF3C8), frac));
      }
      return;
    }
    final n = visible.ceil().clamp(0, _maxLights).toInt();
    final rad = 2.2 + 1.5 * (1 - visible / _maxLights);
    for (var i = 0; i < n; i++) {
      final frac = (visible - i).clamp(0.0, 1.0).toDouble();
      final p = _lightPos[i];
      final o = Offset(W * (0.05 + p.dx * 0.9), H * (0.8 + p.dy * 0.17));
      final tw = 0.75 + 0.25 * math.sin(_w * 2 + i);
      c.drawCircle(o, rad * 3, _fill(warm, 0.1 * frac * tw));
      c.drawCircle(o, rad * 1.7, _fill(warm, 0.22 * frac * tw));
      c.drawCircle(o, rad, _fill(const Color(0xFFFFF3C8), frac * (0.7 + 0.3 * tw)));
    }
  }
}
