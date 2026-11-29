import 'dart:math' as math;
import 'dart:ui';

import 'uhud_geometry.dart';

double hash01u(int n) {
  final x = math.sin(n * 127.1 + 311.7) * 43758.5453;
  return x - x.floor();
}

/// Static map layer of Uhud, drawn once into a Picture. Mountains are built
/// from lit rock facets (light from the north-west), pencil hatching,
/// crevices and a cast shadow so they read as real relief.
class UhudStatic {
  UhudStatic._();
  static final UhudStatic instance = UhudStatic._();

  bool _built = false;
  late final Picture picture;
  late final List<PathMetric> outlines;
  late final Path mainPath, glenPath, rumatPath;
  late final UhudRoute meccaRoute, flankRoute, madinahArrow;

  void ensureBuilt() {
    if (_built) return;
    _built = true;
    mainPath = UhudGeo.smooth(UhudGeo.mainMountain);
    glenPath = UhudGeo.smooth(UhudGeo.glen);
    rumatPath = UhudGeo.smooth(UhudGeo.rumatOutline());
    meccaRoute = UhudRoute.from(UhudGeo.routeMecca);
    flankRoute = UhudRoute.from(UhudGeo.routeFlank);
    madinahArrow = UhudRoute.from(UhudGeo.routeMadinahArrow);
    outlines = [
      ...mainPath.computeMetrics(),
      ...glenPath.computeMetrics(),
      ...rumatPath.computeMetrics(),
    ];
    final rec = PictureRecorder();
    final cv = Canvas(rec);
    _paint(cv);
    picture = rec.endRecording();
  }

  // ───────────────────────── helpers ─────────────────────────
  static double _noise(double x, double y) =>
      math.sin(x * 0.043 + 1.3) * math.cos(y * 0.057 - 0.4) * 0.55 +
      math.sin((x + y) * 0.09 + 2.0) * 0.30 +
      math.sin(x * 0.17 - y * 0.13 + 0.7) * 0.18 +
      math.sin(x * 0.31 + y * 0.27) * 0.08;

  static double _distToPoly(Offset p, List<Offset> poly) {
    var best = double.infinity;
    for (var i = 0; i < poly.length; i++) {
      final a = poly[i], b = poly[(i + 1) % poly.length];
      final ab = b - a;
      final len2 = ab.dx * ab.dx + ab.dy * ab.dy;
      var t = len2 == 0 ? 0.0 : (((p.dx - a.dx) * ab.dx + (p.dy - a.dy) * ab.dy) / len2);
      t = t.clamp(0.0, 1.0);
      final q = Offset(a.dx + ab.dx * t, a.dy + ab.dy * t);
      final d = (p - q).distance;
      if (d < best) best = d;
    }
    return best;
  }

  static Color _ramp(List<Color> r, double v) {
    v = v.clamp(0.0, 1.0);
    if (v < 0.5) return Color.lerp(r[0], r[1], v * 2)!;
    return Color.lerp(r[1], r[2], (v - 0.5) * 2)!;
  }

  /// Lit low-poly relief inside [clip]. [poly] is the control polygon used to
  /// derive elevation (higher toward the interior).
  void facets(
    Canvas c,
    Path clip,
    List<Offset> poly, {
    required double maxElev,
    required List<Color> ramp,
    required int seed,
    double cell = 17,
    double depthScale = 60,
  }) {
    final b = clip.getBounds();
    final rnd = math.Random(seed);
    final cols = (b.width / cell).ceil() + 2, rows = (b.height / cell).ceil() + 2;
    final vx = List.generate(rows + 1, (_) => List<Offset>.filled(cols + 1, Offset.zero));
    final ve = List.generate(rows + 1, (_) => List<double>.filled(cols + 1, 0));
    for (var j = 0; j <= rows; j++) {
      for (var i = 0; i <= cols; i++) {
        final p = Offset(
          b.left - cell + i * cell + (rnd.nextDouble() - 0.5) * cell * 0.8,
          b.top - cell + j * cell + (rnd.nextDouble() - 0.5) * cell * 0.8,
        );
        vx[j][i] = p;
        if (clip.contains(p)) {
          final depth = (_distToPoly(p, poly) / depthScale).clamp(0.0, 1.0);
          final n1 = _noise(p.dx, p.dy), n2 = _noise(p.dx * 2.1 + 9, p.dy * 2.1 - 4);
          ve[j][i] = maxElev * (math.pow(depth, 0.7) * (0.8 + 0.35 * n1) + 0.16 * n2);
        } else {
          ve[j][i] = 0;
        }
      }
    }
    const lx = -0.50, ly = -0.55, lz = 0.67;
    final ll = math.sqrt(lx * lx + ly * ly + lz * lz);
    const k = 70.0;
    final hatch = Path();
    final hatchDark = Path();
    c.save();
    c.clipPath(clip);
    for (var j = 0; j < rows; j++) {
      for (var i = 0; i < cols; i++) {
        final a = vx[j][i], bb = vx[j][i + 1], cc = vx[j + 1][i + 1], dd = vx[j + 1][i];
        final ea = ve[j][i], eb = ve[j][i + 1], ec = ve[j + 1][i + 1], ed = ve[j + 1][i];
        final flip = (i + j) % 2 == 0;
        final tris = flip
            ? [(a, bb, cc, ea, eb, ec), (a, cc, dd, ea, ec, ed)]
            : [(a, bb, dd, ea, eb, ed), (bb, cc, dd, eb, ec, ed)];
        for (final t in tris) {
          final A = t.$1, B = t.$2, C = t.$3;
          final cen = Offset((A.dx + B.dx + C.dx) / 3, (A.dy + B.dy + C.dy) / 3);
          if (!clip.contains(cen) && !clip.contains(A) && !clip.contains(B) && !clip.contains(C)) continue;
          final det = (B.dx - A.dx) * (C.dy - A.dy) - (C.dx - A.dx) * (B.dy - A.dy);
          if (det.abs() < 1e-6) continue;
          final gx = ((t.$5 - t.$4) * (C.dy - A.dy) - (t.$6 - t.$4) * (B.dy - A.dy)) / det;
          final gy = ((t.$6 - t.$4) * (B.dx - A.dx) - (t.$5 - t.$4) * (C.dx - A.dx)) / det;
          final nx = -gx * k, ny = -gy * k, nz = 1.0;
          final nl = math.sqrt(nx * nx + ny * ny + nz * nz);
          var v = ((nx * lx + ny * ly + nz * lz) / (nl * ll)).clamp(0.0, 1.0);
          v = ((v - 0.25) * 1.5 + (rnd.nextDouble() - 0.5) * 0.08).clamp(0.0, 1.0);
          final col = _ramp(ramp, v);
          final path = Path()
            ..moveTo(A.dx, A.dy)
            ..lineTo(B.dx, B.dy)
            ..lineTo(C.dx, C.dy)
            ..close();
          c.drawPath(path, Paint()..color = col);
          c.drawPath(
            path,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 0.7
              ..color = col,
          );
          if (v < 0.5) {
            final gl = math.sqrt(gx * gx + gy * gy);
            final dx = gl < 1e-6 ? 0.4 : gx / gl, dy = gl < 1e-6 ? 0.9 : gy / gl;
            final n = 1 + ((0.5 - v) * 7).floor();
            for (var q = 0; q < n; q++) {
              final r1 = rnd.nextDouble(), r2 = rnd.nextDouble() * (1 - r1);
              final px = A.dx + (B.dx - A.dx) * r1 + (C.dx - A.dx) * r2;
              final py = A.dy + (B.dy - A.dy) * r1 + (C.dy - A.dy) * r2;
              final len = 4 + rnd.nextDouble() * 7;
              final target = v < 0.28 ? hatchDark : hatch;
              target.moveTo(px, py);
              target.lineTo(px - dx * len * 0.9 + dy * 1.0, py - dy * len * 0.9 - dx * 1.0);
            }
          }
        }
      }
    }
    c.drawPath(
      hatch,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.55
        ..color = const Color(0x66120C16),
    );
    c.drawPath(
      hatchDark,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7
        ..color = const Color(0x99090510),
    );

    // crevices & gullies running down the slope
    final crev = Path();
    final lite = Path();
    final count = (b.width * b.height / 1500).round();
    for (var q = 0; q < count; q++) {
      var p = Offset(b.left + rnd.nextDouble() * b.width, b.top + rnd.nextDouble() * b.height);
      if (!clip.contains(p)) continue;
      crev.moveTo(p.dx, p.dy);
      lite.moveTo(p.dx + 1.2, p.dy - 0.8);
      final steps = 4 + rnd.nextInt(6);
      var ang = 1.0 + (rnd.nextDouble() - 0.5) * 0.6;
      for (var s = 0; s < steps; s++) {
        ang += (rnd.nextDouble() - 0.5) * 0.9;
        p = p + Offset(math.cos(ang), math.sin(ang)) * (5 + rnd.nextDouble() * 5);
        crev.lineTo(p.dx, p.dy);
        lite.lineTo(p.dx + 1.2, p.dy - 0.8);
      }
    }
    c.drawPath(
      crev,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xAA0C0710),
    );
    c.drawPath(
      lite,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6
        ..color = const Color(0x40FFD9A0),
    );
    c.restore();
  }

  void mountain(Canvas c, Path path, List<Offset> poly, int seed,
      {double elev = 1.0, List<Color>? ramp, double depthScale = 60, double cell = 17}) {
    // cast shadow toward the south-east, onto the plain
    c.drawPath(
      path.shift(const Offset(12, 18)),
      Paint()
        ..color = const Color(0x77000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16),
    );
    facets(
      c,
      path,
      poly,
      maxElev: elev,
      ramp: ramp ?? const [Color(0xFF1C1424), Color(0xFF6A4B42), Color(0xFFC49B6C)],
      seed: seed,
      cell: cell,
      depthScale: depthScale,
    );
    // scree skirt at the foot
    c.save();
    c.clipPath(path);
    c.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18
        ..color = const Color(0x2EE6C98F)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    c.restore();
    // crest / outline
    c.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFF120B16),
    );
    c.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = const Color(0x66FFE2B0),
    );
  }

  // ───────────────────────── main paint ─────────────────────────
  void _paint(Canvas c) {
    final rnd = math.Random(11);
    const full = Rect.fromLTWH(0, 0, UhudGeo.w, UhudGeo.h);

    // --- ground ---
    c.drawRect(
      full,
      Paint()
        ..shader = Gradient.radial(const Offset(560, 440), 720, const [
          Color(0xFF65533A),
          Color(0xFF45392B),
          Color(0xFF241F23),
        ], const [0.0, 0.62, 1.0]),
    );
    for (var i = 0; i < 9; i++) {
      c.drawOval(
        Rect.fromCenter(center: Offset(rnd.nextDouble() * 1000 + 12, 330 + rnd.nextDouble() * 400), width: 240, height: 110),
        Paint()
          ..color = i.isEven ? const Color(0x1AE6C98F) : const Color(0x22150F12)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 34),
      );
    }
    final sand = Path(), pebbles = Path();
    for (var i = 0; i < 6500; i++) {
      final p = Offset(rnd.nextDouble() * UhudGeo.w, 220 + rnd.nextDouble() * 545);
      final r = 0.5 + rnd.nextDouble() * 0.8;
      (i % 4 == 0 ? pebbles : sand).addOval(Rect.fromCircle(center: p, radius: r));
    }
    c.drawPath(sand, Paint()..color = const Color(0x26F0D9A5));
    c.drawPath(pebbles, Paint()..color = const Color(0x40201813));

    // --- wadi Qanat (dry riverbed) ---
    final bed = UhudGeo.smooth(UhudGeo.wadiBed, closed: false);
    c.drawPath(
      bed,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 40
        ..strokeCap = StrokeCap.round
        ..color = const Color(0x55130D10)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    final bankPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = const Color(0xAAE9D3A2);
    c.drawPath(bed.shift(const Offset(0, -17)), bankPaint);
    c.drawPath(bed.shift(const Offset(0, 17)), bankPaint);
    for (final m in bed.computeMetrics()) {
      final gravel = Path();
      for (var i = 0; i < 360; i++) {
        final d = rnd.nextDouble() * m.length;
        final pos = m.getTangentForOffset(d)!.position;
        gravel.addOval(Rect.fromCircle(center: pos + Offset(0, (rnd.nextDouble() - 0.5) * 30), radius: 0.7 + rnd.nextDouble() * 0.9));
      }
      c.drawPath(gravel, Paint()..color = const Color(0x66D9C08C));
    }
    final bank = UhudGeo.smooth(UhudGeo.wadiBank, closed: false);
    c.drawPath(
      bank,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = const Color(0x99E9D3A2),
    );

    // --- paths drawn on the original map ---
    final meccaDash = meccaRoute.dashes(dash: 7, gap: 7);
    c.drawPath(
      meccaDash,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..color = const Color(0x88F1E3B0),
    );

    // --- camps drawn on the original map ---
    final qBar = Path()
      ..moveTo(572, 515)
      ..lineTo(782, 405)
      ..lineTo(797, 431)
      ..lineTo(592, 541)
      ..close();
    c.save();
    c.clipPath(qBar);
    final qh = Path();
    for (double x = 560; x < 820; x += 6) {
      qh.moveTo(x, 560);
      qh.lineTo(x + 50, 390);
    }
    c.drawPath(qh, Paint()..style = PaintingStyle.stroke..strokeWidth = 0.8..color = const Color(0x40FF9C9C));
    c.restore();
    c.drawPath(qBar, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.1..color = const Color(0x99FFB8B8));
    final mc = Rect.fromLTRB(527, 305, 583, 347);
    c.drawRect(mc, Paint()..color = const Color(0x1A8BF0C0));
    c.drawRect(mc, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.1..color = const Color(0x998BF0C0));

    // --- Jabal Uhud & the glen ---
    mountain(c, mainPath, UhudGeo.mainMountain, 101, elev: 1.0);
    mountain(c, glenPath, UhudGeo.glen, 202, elev: 0.9);

    // --- Jabal al-Rumat: contour rings + lit mound ---
    final hill = UhudGeo.rumatOutline();
    c.drawPath(
      rumatPath.shift(const Offset(8, 12)),
      Paint()
        ..color = const Color(0x66000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );
    // outer apron (as drawn on the sketch)
    final apron = UhudGeo.smooth(UhudGeo.rumatOutline(scale: 1.16, wobble: 0.1, seed: 5));
    c.drawPath(apron, Paint()..color = const Color(0x26C9A86A));
    c.drawPath(
      apron,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..color = const Color(0x77E9D3A2),
    );
    facets(
      c,
      rumatPath,
      hill,
      maxElev: 0.55,
      cell: 13,
      depthScale: 46,
      ramp: const [Color(0xFF2A2318), Color(0xFF6F6040), Color(0xFFB09B6C)],
      seed: 303,
    );
    for (var k = 0; k < 6; k++) {
      final ring = UhudGeo.smooth(UhudGeo.rumatOutline(scale: 1.0 - k * 0.15, wobble: 0.06, seed: 10 + k));
      c.drawPath(
        ring,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = k == 0 ? 1.8 : 0.9
          ..color = Color.fromRGBO(30, 20, 12, k == 0 ? 0.9 : 0.5),
      );
    }
    // spiky ticks around the rim, like the sketch
    final ticks = Path();
    for (var i = 0; i < 120; i++) {
      final th = i / 120 * math.pi * 2;
      final k = 1 + 0.07 * math.sin(3 * th + 1.1) + 0.045 * math.sin(5 * th + 0.3);
      final base = Offset(UhudGeo.rumat.dx + math.cos(th) * 128 * k, UhudGeo.rumat.dy + math.sin(th) * 74 * k);
      final dir = Offset(math.cos(th), math.sin(th));
      ticks.moveTo(base.dx - dir.dx * 4, base.dy - dir.dy * 4);
      ticks.lineTo(base.dx + dir.dx * (4 + rnd.nextDouble() * 6), base.dy + dir.dy * (4 + rnd.nextDouble() * 6));
    }
    c.drawPath(ticks, Paint()..style = PaintingStyle.stroke..strokeWidth = 0.8..color = const Color(0x99E9D3A2));
    c.drawPath(
      rumatPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..color = const Color(0xFF120B16),
    );
    // the plateau where the archers stand
    c.drawOval(
      Rect.fromCenter(center: const Offset(428, 478), width: 160, height: 22),
      Paint()
        ..color = const Color(0x44F5E6B8)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );

    // --- boulders ---
    const rocks = <(Offset, double)>[
      (Offset(628, 440), 11), (Offset(796, 338), 12), (Offset(700, 560), 8), (Offset(250, 450), 9),
      (Offset(640, 640), 9), (Offset(480, 400), 6), (Offset(710, 330), 7), (Offset(180, 520), 7),
      (Offset(860, 640), 8), (Offset(330, 610), 6), (Offset(760, 600), 6), (Offset(120, 470), 8),
    ];
    for (final r in rocks) {
      boulder(c, r.$1, r.$2, rnd);
    }

    // --- orchards of Harithah (palms) ---
    for (var i = 0; i < UhudGeo.palms.length; i++) {
      palm(c, UhudGeo.palms[i], i);
    }

    // --- Madinah silhouette ---
    _madinah(c, UhudGeo.madinah);

    // --- direction arrows from the map ---
    final head = Paint()..color = const Color(0xFFF1E3B0);
    final shaft = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFF1E3B0);
    c.drawLine(const Offset(668, 716), const Offset(628, 688), shaft);
    arrowHead(c, const Offset(618, 681), const Offset(668, 716), head, 14);
    c.drawLine(const Offset(70, 667), const Offset(100, 652), shaft);
    arrowHead(c, const Offset(66, 673), const Offset(110, 650), head, 14);
    // compass
    c.drawLine(const Offset(100, 185), const Offset(100, 108), shaft);
    c.drawPath(
      Path()
        ..moveTo(100, 92)
        ..lineTo(90, 114)
        ..lineTo(110, 114)
        ..close(),
      head,
    );
  }

  void arrowHead(Canvas c, Offset tip, Offset from, Paint p, double size) {
    final d = tip - from;
    final len = d.distance;
    if (len == 0) return;
    final n = d / len;
    final nrm = Offset(-n.dy, n.dx);
    final a = tip - n * size + nrm * size * 0.5;
    final b = tip - n * size - nrm * size * 0.5;
    c.drawPath(
      Path()
        ..moveTo(tip.dx, tip.dy)
        ..lineTo(a.dx, a.dy)
        ..lineTo(b.dx, b.dy)
        ..close(),
      p,
    );
  }

  void boulder(Canvas c, Offset p, double r, math.Random rnd) {
    final pts = <Offset>[];
    for (var i = 0; i < 8; i++) {
      final th = i / 8 * math.pi * 2;
      final k = 0.75 + rnd.nextDouble() * 0.4;
      pts.add(Offset(p.dx + math.cos(th) * r * k * 1.15, p.dy + math.sin(th) * r * k * 0.8));
    }
    final path = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (final q in pts.skip(1)) {
      path.lineTo(q.dx, q.dy);
    }
    path.close();
    c.drawOval(
      Rect.fromCenter(center: p + Offset(r * 0.5, r * 0.55), width: r * 2.6, height: r * 1.1),
      Paint()
        ..color = const Color(0x66000000)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.4),
    );
    c.drawPath(path, Paint()..color = const Color(0xFF4A3B38));
    final lit = Path()
      ..moveTo(pts[5].dx, pts[5].dy)
      ..lineTo(pts[6].dx, pts[6].dy)
      ..lineTo(pts[7].dx, pts[7].dy)
      ..lineTo(pts[0].dx, pts[0].dy)
      ..lineTo(p.dx, p.dy)
      ..close();
    c.drawPath(lit, Paint()..color = const Color(0xFF8B7261));
    final dark = Path()
      ..moveTo(pts[1].dx, pts[1].dy)
      ..lineTo(pts[2].dx, pts[2].dy)
      ..lineTo(pts[3].dx, pts[3].dy)
      ..lineTo(p.dx, p.dy)
      ..close();
    c.drawPath(dark, Paint()..color = const Color(0xFF2A2124));
    c.drawPath(path, Paint()..style = PaintingStyle.stroke..strokeWidth = 0.9..color = const Color(0xFF120B16));
  }

  void palm(Canvas c, Offset p, int seed) {
    final lean = (hash01u(seed) - 0.5) * 5;
    c.drawOval(
      Rect.fromCenter(center: p + const Offset(5, 2), width: 20, height: 6),
      Paint()..color = const Color(0x55000000),
    );
    final top = p + Offset(lean, -15);
    c.drawLine(p, top, Paint()..strokeWidth = 1.8..strokeCap = StrokeCap.round..color = const Color(0xFF4B3524));
    final frond = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFF3E7A48);
    for (var i = 0; i < 7; i++) {
      final ang = -math.pi + i * math.pi / 6 + (hash01u(seed * 7 + i) - 0.5) * 0.3;
      final tip = top + Offset(math.cos(ang) * 11, math.sin(ang) * 6 + 5);
      final mid = top + Offset(math.cos(ang) * 6, math.sin(ang) * 9 - 2);
      c.drawPath(
        Path()
          ..moveTo(top.dx, top.dy)
          ..quadraticBezierTo(mid.dx, mid.dy, tip.dx, tip.dy),
        frond,
      );
    }
    c.drawCircle(top, 1.4, Paint()..color = const Color(0xFF7A5A2E));
  }

  void _madinah(Canvas c, Offset p) {
    final ink = Paint()..color = const Color(0xFFE6C877);
    final soft = Paint()..color = const Color(0x33E6C877)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    c.drawCircle(p, 34, soft);
    c.drawRect(Rect.fromLTWH(p.dx - 16, p.dy - 6, 32, 12), ink);
    c.drawPath(
      Path()
        ..addArc(Rect.fromCenter(center: Offset(p.dx - 4, p.dy - 6), width: 16, height: 16), math.pi, math.pi),
      ink,
    );
    c.drawRect(Rect.fromLTWH(p.dx + 8, p.dy - 20, 3.5, 16), ink);
    c.drawPath(
      Path()
        ..moveTo(p.dx + 7.2, p.dy - 20)
        ..lineTo(p.dx + 9.7, p.dy - 26)
        ..lineTo(p.dx + 12.2, p.dy - 20)
        ..close(),
      ink,
    );
    c.drawRect(Rect.fromLTWH(p.dx - 14, p.dy - 12, 3, 8), ink);
  }
}
