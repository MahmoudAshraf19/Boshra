import 'dart:math' as math;
import 'dart:ui';

/// Uhud map geometry, in the pixel space (1024 x 765) of the reference map.
class UhudGeo {
  UhudGeo._();

  static const double w = 1024, h = 765;

  // Battle frame: s runs from the Muslims toward Quraysh, l runs along the lines.
  static const Offset c = Offset(560, 360);
  static const Offset u = Offset(0.40, 0.92);
  static const Offset a = Offset(0.92, -0.40);
  static Offset p(double s, double l) =>
      Offset(c.dx + u.dx * s + a.dx * l, c.dy + u.dy * s + a.dy * l);

  // Places
  static const Offset madinah = Offset(948, 692);
  static const Offset rumat = Offset(400, 525);
  static const Offset muslimCamp = Offset(555, 326);
  static const Offset qurayshCamp = Offset(690, 478);
  static const Offset wahshiRock = Offset(628, 440);
  static const Offset glenRock = Offset(796, 338);
  static const Offset glenGate = Offset(800, 340);
  static const Offset graves = Offset(520, 352);

  // Jabal Uhud (traced from the reference map)
  static const List<Offset> mainMountain = [
    Offset(45, 358), Offset(110, 325), Offset(170, 288), Offset(215, 250), Offset(260, 228), Offset(300, 208),
    Offset(380, 180), Offset(440, 160), Offset(500, 126), Offset(560, 102), Offset(620, 92), Offset(700, 68),
    Offset(780, 52), Offset(840, 32), Offset(910, 18), Offset(938, 34), Offset(902, 56), Offset(862, 86),
    Offset(822, 112), Offset(792, 146), Offset(752, 186), Offset(702, 220), Offset(652, 236), Offset(602, 250),
    Offset(560, 262), Offset(515, 276), Offset(470, 302), Offset(440, 314), Offset(400, 327), Offset(350, 346),
    Offset(330, 366), Offset(300, 374), Offset(250, 372), Offset(200, 356), Offset(140, 363), Offset(80, 369),
  ];

  // The glen of Uhud (Shi'b)
  static const List<Offset> glen = [
    Offset(760, 302), Offset(790, 250), Offset(840, 215), Offset(880, 180), Offset(930, 120), Offset(970, 80),
    Offset(996, 84), Offset(992, 132), Offset(986, 200), Offset(960, 260), Offset(930, 302), Offset(880, 322),
    Offset(840, 328), Offset(800, 322),
  ];

  /// Organic outline of the archers' hill (Jabal al-Rumat / 'Aynayn).
  static List<Offset> rumatOutline({double scale = 1.0, double wobble = 0.0, int seed = 3}) {
    final r = math.Random(seed);
    const n = 30;
    final out = <Offset>[];
    for (var i = 0; i < n; i++) {
      final th = i / n * math.pi * 2;
      final k = 1 + 0.07 * math.sin(3 * th + 1.1) + 0.045 * math.sin(5 * th + 0.3) + wobble * (r.nextDouble() - 0.5);
      out.add(Offset(rumat.dx + math.cos(th) * 128 * k * scale, rumat.dy + math.sin(th) * 74 * k * scale));
    }
    return out;
  }

  // Routes and wadis
  static const List<Offset> routeMecca = [
    Offset(332, 490), Offset(258, 520), Offset(216, 574), Offset(186, 620), Offset(122, 652), Offset(76, 673),
  ];
  static const List<Offset> routeFlank = [
    Offset(336, 480), Offset(316, 432), Offset(328, 382), Offset(376, 340), Offset(446, 311),
  ];
  static const List<Offset> routeMadinahArrow = [Offset(668, 716), Offset(618, 681)];
  static const List<Offset> wadiBed = [
    Offset(150, 655), Offset(240, 668), Offset(330, 688), Offset(430, 701), Offset(520, 713), Offset(598, 727),
  ];
  static const List<Offset> wadiBank = [
    Offset(574, 508), Offset(548, 560), Offset(495, 612), Offset(405, 642), Offset(312, 650), Offset(220, 656),
  ];

  static const List<Offset> palms = [
    Offset(842, 430), Offset(868, 446), Offset(890, 424), Offset(858, 470), Offset(884, 492), Offset(906, 468),
    Offset(836, 500), Offset(870, 520), Offset(912, 512), Offset(850, 394), Offset(892, 388), Offset(924, 430),
    Offset(940, 540), Offset(902, 560), Offset(870, 578), Offset(826, 560),
  ];

  static Path smooth(List<Offset> pts, {bool closed = true, double tension = 0.5}) {
    final path = Path();
    final n = pts.length;
    if (n < 3) return path;
    Offset at(int i) => pts[closed ? (i % n + n) % n : i.clamp(0, n - 1)];
    path.moveTo(pts[0].dx, pts[0].dy);
    final segs = closed ? n : n - 1;
    for (var i = 0; i < segs; i++) {
      final p0 = at(i - 1), p1 = at(i), p2 = at(i + 1), p3 = at(i + 2);
      final c1 = p1 + (p2 - p0) * (tension / 3);
      final c2 = p2 - (p3 - p1) * (tension / 3);
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }
    if (closed) path.close();
    return path;
  }
}

class UhudRoute {
  final List<Offset> pts;
  final List<double> cum;
  UhudRoute._(this.pts, this.cum);

  factory UhudRoute.from(List<Offset> ctrl) {
    final path = ctrl.length >= 3
        ? UhudGeo.smooth(ctrl, closed: false)
        : (Path()
          ..moveTo(ctrl.first.dx, ctrl.first.dy)
          ..lineTo(ctrl.last.dx, ctrl.last.dy));
    final pts = <Offset>[];
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 3) {
        pts.add(m.getTangentForOffset(d)!.position);
      }
      pts.add(m.getTangentForOffset(m.length)!.position);
    }
    final cum = <double>[0];
    for (var i = 1; i < pts.length; i++) {
      cum.add(cum[i - 1] + (pts[i] - pts[i - 1]).distance);
    }
    return UhudRoute._(pts, cum);
  }

  double get length => cum.last;

  Offset at(double d) {
    d = d.clamp(0.0, length);
    var lo = 0, hi = cum.length - 1;
    while (hi - lo > 1) {
      final mid = (lo + hi) >> 1;
      if (cum[mid] <= d) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    final span = cum[hi] - cum[lo];
    final f = span <= 0 ? 0.0 : (d - cum[lo]) / span;
    return Offset.lerp(pts[lo], pts[hi], f)!;
  }

  Path dashes({double dash = 11, double gap = 8, double phase = 0, double upTo = 1}) {
    final path = Path();
    final end = length * upTo;
    double d = -(phase % (dash + gap));
    while (d < end) {
      final s = math.max(d, 0.0), e = math.min(d + dash, end);
      if (e > s) {
        final p0 = at(s);
        path.moveTo(p0.dx, p0.dy);
        for (double k = s + 3; k < e; k += 3) {
          final q = at(k);
          path.lineTo(q.dx, q.dy);
        }
        final p1 = at(e);
        path.lineTo(p1.dx, p1.dy);
      }
      d += dash + gap;
    }
    return path;
  }
}
