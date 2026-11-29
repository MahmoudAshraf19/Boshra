import 'dart:math' as math;
import 'dart:ui';

import 'badr_geometry.dart';

double hash01(int n) {
  final x = math.sin(n * 127.1 + 311.7) * 43758.5453;
  return x - x.floor();
}

/// Everything about the map that never changes, drawn once into a Picture.
class BadrStatic {
  BadrStatic._();
  static final BadrStatic instance = BadrStatic._();

  bool _built = false;
  late final Picture picture;
  late final List<PathMetric> outlines;
  late final RouteLine mainRoute;
  late final RouteLine madinahRoute;
  late final Path floorPath;
  late final Path wellsPath;
  late final List<Path> hills;
  late final List<Offset> mudBlobs; // centre (dx,dy) – radius derived from index
  late final List<Offset> sparkles;

  static const Color ink = Color(0xFF9AA8CC);

  void ensureBuilt() {
    if (_built) return;
    _built = true;

    mainRoute = RouteLine.from(BadrGeo.routeMain);
    madinahRoute = RouteLine.from(BadrGeo.routeMadinah);
    floorPath = BadrGeo.smooth(BadrGeo.floorPoly);
    wellsPath = BadrGeo.smooth(BadrGeo.wellsPoly, tension: 0.8);
    hills = [
      BadrGeo.smooth(BadrGeo.hillTopLeft),
      BadrGeo.smooth(BadrGeo.hillLeft),
      BadrGeo.smooth(BadrGeo.hillBottom),
      BadrGeo.smooth(BadrGeo.hillRight),
      BadrGeo.smooth(BadrGeo.hillSmall),
    ];
    outlines = [for (final p in hills) ...p.computeMetrics()];

    // Mud patches on Quraysh's side, sparkles on the firm Muslim sand.
    final rnd = math.Random(7);
    mudBlobs = List.generate(18, (i) {
      final c = BadrGeo.qurayshCamp +
          BadrGeo.u * (rnd.nextDouble() * 50 - 20) +
          BadrGeo.a * (rnd.nextDouble() * 80 - 40);
      return c;
    });
    sparkles = List.generate(46, (i) {
      return BadrGeo.muslimCamp + Offset(rnd.nextDouble() * 70 - 25, rnd.nextDouble() * 60 - 25);
    });

    final rec = PictureRecorder();
    final c = Canvas(rec);
    _paintStatic(c);
    picture = rec.endRecording();
  }

  void _paintStatic(Canvas c) {
    final rnd = math.Random(42);

    // --- Valley floor ---
    c.drawPath(
      floorPath,
      Paint()
        ..shader = Gradient.radial(const Offset(175, 165), 170, const [
          Color(0xFF4A3F2B),
          Color(0xFF2E2A24),
          Color(0xFF191A24),
        ], const [0.0, 0.62, 1.0]),
    );
    // stipple on the sand
    c.save();
    c.clipPath(floorPath);
    final stipple = Path();
    for (var i = 0; i < 900; i++) {
      final x = rnd.nextDouble() * BadrGeo.w, y = rnd.nextDouble() * BadrGeo.h;
      stipple.addOval(Rect.fromCircle(center: Offset(x, y), radius: 0.35 + rnd.nextDouble() * 0.3));
    }
    c.drawPath(stipple, Paint()..color = const Color(0x33E6C877));
    c.restore();

    // --- Ridges ---
    for (var k = 0; k < hills.length; k++) {
      final hp = hills[k];
      final bounds = hp.getBounds();
      c.drawPath(
        hp,
        Paint()
          ..shader = Gradient.linear(bounds.topLeft, bounds.bottomRight, const [
            Color(0xFF353F61),
            Color(0xFF1A2038),
          ]),
      );
      c.save();
      c.clipPath(hp);
      // pencil hatching (one path = one draw call)
      final hatch = Path();
      final n = (bounds.width * bounds.height / 5.5).round();
      for (var i = 0; i < n; i++) {
        final x = bounds.left + rnd.nextDouble() * bounds.width;
        final y = bounds.top + rnd.nextDouble() * bounds.height;
        final len = 2.5 + rnd.nextDouble() * 5.5;
        hatch.moveTo(x, y);
        hatch.lineTo(x + len * 0.55, y - len);
      }
      c.drawPath(
        hatch,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.45
          ..color = const Color(0x887D8BB5),
      );
      final cross = Path();
      for (var i = 0; i < n ~/ 3; i++) {
        final x = bounds.left + rnd.nextDouble() * bounds.width;
        final y = bounds.top + rnd.nextDouble() * bounds.height;
        final len = 2 + rnd.nextDouble() * 4;
        cross.moveTo(x, y);
        cross.lineTo(x + len, y + len * 0.35);
      }
      c.drawPath(
        cross,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.4
          ..color = const Color(0x55070A18),
      );
      c.restore();
      // outline
      c.drawPath(
        hp,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1
          ..strokeJoin = StrokeJoin.round
          ..color = ink,
      );
    }

    // --- Wells polygon ---
    c.drawPath(wellsPath, Paint()..color = const Color(0x22E6C877));
    c.drawPath(
      wellsPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..color = const Color(0xFFE6C877),
    );

    // --- Battlefield rectangle (as in the sketch) ---
    final field = BadrGeo.fieldPath();
    c.drawPath(field, Paint()..color = const Color(0x12FFFFFF));
    c.drawPath(
      field,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9
        ..color = const Color(0xCCEDEFF7),
    );

    // --- Graves ---
    final sq = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..color = const Color(0xFFEDEFF7);
    c.drawPath(BadrGeo.squarePath(const Offset(138, 186), 7, 0.2), sq);
    c.drawPath(BadrGeo.squarePath(const Offset(146, 182), 7, 0.2), sq);
    c.drawPath(BadrGeo.squarePath(BadrGeo.muslimGraves, 8, 0.45), sq);

    // --- Leaf marker of the Muslim camp ---
    c.drawPath(BadrGeo.leafPath(), Paint()..color = const Color(0xFF0B0E1A));
    c.drawPath(
      BadrGeo.leafPath(),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9
        ..color = const Color(0xFFE6C877),
    );

    // --- Compass (north arrow) ---
    final arrow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFEDEFF7);
    c.drawLine(const Offset(22, 286), const Offset(22, 240), arrow);
    c.drawPath(
      Path()
        ..moveTo(22, 236)
        ..lineTo(18, 245)
        ..lineTo(26, 245)
        ..close(),
      Paint()..color = const Color(0xFFEDEFF7),
    );
  }
}
