import 'dart:math' as math;
import 'dart:ui';

/// Geometry of the Badr sketch-map, in the 337 x 290 coordinate space of the
/// reference picture. Everything here is static (built once).
class BadrGeo {
  BadrGeo._();

  static const double w = 337;
  static const double h = 290;

  // Axis of the valley: from the wells towards Makkah, and its perpendicular.
  static const Offset u = Offset(0.78, 0.62); // toward Makkah (south-east)
  static const Offset a = Offset(-0.62, 0.78); // lateral (south-west)
  static const Offset center = Offset(160, 160); // battle centre

  /// Point in battle coordinates: [s] along the valley, [l] across it.
  static Offset p(double s, double l) =>
      Offset(center.dx + u.dx * s + a.dx * l, center.dy + u.dy * s + a.dy * l);

  // Named places
  static const Offset arish = Offset(115, 161); // the leaf marker (command hill)
  static const Offset pool = Offset(169, 129);
  static const List<Offset> coveredWells = [Offset(154, 126), Offset(160, 121), Offset(160, 134)];
  static const Offset qalib = Offset(142, 184); // graves of the polytheists
  static const Offset muslimGraves = Offset(181, 228);
  static const Offset muslimCamp = Offset(138, 142);
  static const Offset qurayshCamp = Offset(232, 170);

  static const List<Offset> wellsPoly = [
    Offset(150, 119), Offset(165, 113), Offset(177, 121), Offset(174, 135), Offset(158, 141), Offset(147, 131),
  ];

  // Ridges (clockwise point lists, smoothed when drawn).
  static const List<Offset> hillTopLeft = [
    Offset(14, 32), Offset(40, 20), Offset(75, 27), Offset(110, 41), Offset(140, 55), Offset(143, 70),
    Offset(125, 66), Offset(100, 56), Offset(72, 47), Offset(50, 51), Offset(34, 59), Offset(22, 50),
  ];
  static const List<Offset> hillLeft = [
    Offset(10, 100), Offset(28, 92), Offset(44, 102), Offset(46, 140), Offset(42, 180), Offset(48, 214),
    Offset(38, 223), Offset(18, 210), Offset(12, 170), Offset(8, 130),
  ];
  static const List<Offset> hillBottom = [
    Offset(28, 236), Offset(70, 232), Offset(120, 242), Offset(170, 255), Offset(215, 262), Offset(232, 281),
    Offset(190, 285), Offset(130, 275), Offset(70, 262), Offset(30, 252),
  ];
  static const List<Offset> hillRight = [
    Offset(150, 58), Offset(190, 42), Offset(240, 52), Offset(285, 72), Offset(322, 100), Offset(332, 140),
    Offset(326, 185), Offset(310, 206), Offset(290, 180), Offset(255, 148), Offset(215, 118), Offset(180, 92),
    Offset(158, 86),
  ];
  static const List<Offset> hillSmall = [
    Offset(232, 190), Offset(255, 184), Offset(272, 205), Offset(268, 235), Offset(250, 256), Offset(232, 248),
    Offset(222, 225), Offset(222, 205),
  ];
  static const List<Offset> floorPoly = [
    Offset(40, 62), Offset(120, 70), Offset(160, 92), Offset(220, 125), Offset(280, 170), Offset(300, 215),
    Offset(290, 240), Offset(250, 258), Offset(215, 252), Offset(150, 240), Offset(90, 234), Offset(50, 225),
    Offset(44, 190), Offset(48, 130), Offset(44, 100),
  ];

  // Routes
  static const List<Offset> routeMain = [
    Offset(46, 56), Offset(80, 76), Offset(120, 100), Offset(165, 126), Offset(215, 160), Offset(260, 196), Offset(292, 230),
  ];
  static const List<Offset> routeMadinah = [
    Offset(165, 126), Offset(161, 96), Offset(149, 66), Offset(142, 40),
  ];

  // Battlefield rectangle (as drawn in the sketch)
  static const Offset fieldCenter = Offset(137, 194);
  static const double fieldW = 100, fieldH = 18;
  static final double fieldAngle = 15 * math.pi / 180;

  /// Catmull-Rom smoothing through [pts].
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

  static Path fieldPath() {
    final hw = fieldW / 2, hh = fieldH / 2;
    final c = math.cos(fieldAngle), s = math.sin(fieldAngle);
    Offset r(double x, double y) => Offset(fieldCenter.dx + x * c - y * s, fieldCenter.dy + x * s + y * c);
    final a0 = r(-hw, -hh), a1 = r(hw, -hh), a2 = r(hw, hh), a3 = r(-hw, hh);
    return Path()
      ..moveTo(a0.dx, a0.dy)
      ..lineTo(a1.dx, a1.dy)
      ..lineTo(a2.dx, a2.dy)
      ..lineTo(a3.dx, a3.dy)
      ..close();
  }

  /// Leaf-shaped marker of the Muslim camp (the black shape in the sketch).
  static Path leafPath() {
    const c = arish;
    return Path()
      ..moveTo(c.dx - 9, c.dy + 2)
      ..quadraticBezierTo(c.dx - 4, c.dy - 7, c.dx + 8, c.dy - 3)
      ..quadraticBezierTo(c.dx + 4, c.dy + 6, c.dx - 9, c.dy + 2)
      ..close();
  }

  static Path squarePath(Offset c, double size, double angle) {
    final c0 = math.cos(angle), s0 = math.sin(angle);
    final hs = size / 2;
    Offset r(double x, double y) => Offset(c.dx + x * c0 - y * s0, c.dy + x * s0 + y * c0);
    final q0 = r(-hs, -hs), q1 = r(hs, -hs), q2 = r(hs, hs), q3 = r(-hs, hs);
    return Path()
      ..moveTo(q0.dx, q0.dy)
      ..lineTo(q1.dx, q1.dy)
      ..lineTo(q2.dx, q2.dy)
      ..lineTo(q3.dx, q3.dy)
      ..close();
  }
}

/// A sampled polyline used for flowing dashed routes.
class RouteLine {
  final List<Offset> pts;
  final List<double> cum;
  RouteLine._(this.pts, this.cum);

  factory RouteLine.from(List<Offset> ctrl) {
    final path = BadrGeo.smooth(ctrl, closed: false);
    final pts = <Offset>[];
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 1.5) {
        pts.add(m.getTangentForOffset(d)!.position);
      }
      pts.add(m.getTangentForOffset(m.length)!.position);
    }
    final cum = <double>[0];
    for (var i = 1; i < pts.length; i++) {
      cum.add(cum[i - 1] + (pts[i] - pts[i - 1]).distance);
    }
    return RouteLine._(pts, cum);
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

  /// Dashes as a Path. [phase] animates the flow; [upTo] (0..1) reveals progressively.
  Path dashes({double dash = 5, double gap = 4, double phase = 0, double upTo = 1}) {
    final path = Path();
    final end = length * upTo;
    double d = -(phase % (dash + gap));
    while (d < end) {
      final s = math.max(d, 0.0), e = math.min(d + dash, end);
      if (e > s) {
        final p0 = at(s);
        path.moveTo(p0.dx, p0.dy);
        for (double k = s + 1.5; k < e; k += 1.5) {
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
