import 'dart:math' as math;
import 'dart:ui';

import 'khandaq_geometry.dart';
import 'uhud_geometry.dart';
import 'uhud_terrain.dart';

/// Static layer of the Battle of the Trench (drawn once into a Picture).
/// The trench itself, the tents and everything that moves are dynamic.
class KhandaqStatic {
  KhandaqStatic._();
  static final KhandaqStatic instance = KhandaqStatic._();

  bool _built = false;
  late final Picture picture;
  late final List<PathMetric> outlines;
  late final Path uhudPath, waqimPath, wabraPath, salPath, trenchPath;
  late final PathMetric trenchMetric;
  late final UhudRoute qurayzaRoute;
  late final List<Offset> tentsQuraysh, tentsGhatafan;

  static const List<Color> basalt = [Color(0xFF0C0A10), Color(0xFF2E2528), Color(0xFF65524A)];
  static const List<Color> sandstone = [Color(0xFF2A2018), Color(0xFF7C5E47), Color(0xFFD3AC7C)];
  static const List<Color> granite = [Color(0xFF1C1424), Color(0xFF6A4B42), Color(0xFFC49B6C)];

  void ensureBuilt() {
    if (_built) return;
    _built = true;
    uhudPath = UhudGeo.smooth(KhandaqGeo.uhud);
    waqimPath = UhudGeo.smooth(KhandaqGeo.waqim);
    wabraPath = UhudGeo.smooth(KhandaqGeo.wabra);
    salPath = UhudGeo.smooth(KhandaqGeo.sal);
    trenchPath = UhudGeo.smooth(KhandaqGeo.trenchCtrl, closed: false);
    trenchMetric = trenchPath.computeMetrics().first;
    qurayzaRoute = UhudRoute.from(KhandaqGeo.qurayzaRoute);
    outlines = [
      ...uhudPath.computeMetrics(),
      ...waqimPath.computeMetrics(),
      ...wabraPath.computeMetrics(),
      ...salPath.computeMetrics(),
    ];

    final r = math.Random(5);
    tentsQuraysh = List.generate(130, (i) {
      final row = i ~/ 13, col = i % 13;
      return KhandaqGeo.qurayshCamp + Offset((col - 6) * 15.5 + (r.nextDouble() - 0.5) * 5, (row - 4.5) * 12 + (r.nextDouble() - 0.5) * 4);
    });
    tentsGhatafan = List.generate(200, (i) {
      final row = i ~/ 20, col = i % 20;
      return KhandaqGeo.ghatafanCamp + Offset((col - 9.5) * 15 + (r.nextDouble() - 0.5) * 5, (row - 4.5) * 11 + (r.nextDouble() - 0.5) * 4);
    });

    final rec = PictureRecorder();
    final c = Canvas(rec);
    _paint(c);
    picture = rec.endRecording();
  }

  // ───────────────────────── helpers ─────────────────────────
  void _speckle(Canvas c, Path clip, int seed, {required Color dark, required Color light, int count = 1400}) {
    final b = clip.getBounds();
    final rnd = math.Random(seed);
    final d = Path(), l = Path();
    c.save();
    c.clipPath(clip);
    for (var i = 0; i < count; i++) {
      final p = Offset(b.left + rnd.nextDouble() * b.width, b.top + rnd.nextDouble() * b.height);
      (i % 3 == 0 ? l : d).addOval(Rect.fromCircle(center: p, radius: 0.5 + rnd.nextDouble() * 1.1));
    }
    c.drawPath(d, Paint()..color = dark);
    c.drawPath(l, Paint()..color = light);
    c.restore();
  }

  void _boulders(Canvas c, Path clip, int seed, int count, double rmin, double rmax) {
    final b = clip.getBounds();
    final rnd = math.Random(seed);
    var placed = 0, tries = 0;
    while (placed < count && tries < count * 20) {
      tries++;
      final p = Offset(b.left + rnd.nextDouble() * b.width, b.top + rnd.nextDouble() * b.height);
      if (!clip.contains(p) || p.dy < 0) continue;
      UhudStatic.instance.boulder(c, p, rmin + rnd.nextDouble() * (rmax - rmin), rnd);
      placed++;
    }
  }

  void _house(Canvas c, Offset p, double w, double h, math.Random rnd) {
    final tone = 0.85 + rnd.nextDouble() * 0.3;
    Color mud(double k) => Color.fromRGBO((196 * k * tone).clamp(0, 255).round(), (160 * k * tone).clamp(0, 255).round(), (116 * k * tone).clamp(0, 255).round(), 1);
    c.drawRect(Rect.fromLTWH(p.dx + 2.5, p.dy + 2.5, w, h), Paint()..color = const Color(0x66000000));
    c.drawRect(Rect.fromLTWH(p.dx, p.dy, w, h), Paint()..color = mud(0.8));
    c.drawRect(Rect.fromLTWH(p.dx, p.dy, w, h * 0.55), Paint()..color = mud(1.0));
    c.drawRect(Rect.fromLTWH(p.dx + w * 0.38, p.dy + h * 0.55, w * 0.24, h * 0.45), Paint()..color = const Color(0xFF2A1D14));
    c.drawRect(
      Rect.fromLTWH(p.dx, p.dy, w, h),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7
        ..color = const Color(0xFF1B120C),
    );
  }

  void _atam(Canvas c, Offset p) {
    // a fortified tower-house where the women and children took shelter
    c.drawOval(Rect.fromCenter(center: p + const Offset(8, 9), width: 34, height: 12), Paint()..color = const Color(0x77000000));
    c.drawRect(Rect.fromCenter(center: p, width: 20, height: 20), Paint()..color = const Color(0xFF8A6A50));
    c.drawRect(Rect.fromLTWH(p.dx - 10, p.dy - 10, 20, 8), Paint()..color = const Color(0xFFC9A57A));
    for (var i = 0; i < 4; i++) {
      c.drawRect(Rect.fromLTWH(p.dx - 10 + i * 5.4, p.dy - 13, 3.4, 3.4), Paint()..color = const Color(0xFFD7B58A));
    }
    c.drawRect(Rect.fromCenter(center: p + const Offset(0, 6), width: 4, height: 7), Paint()..color = const Color(0xFF241810));
    c.drawRect(
      Rect.fromCenter(center: p, width: 20, height: 20),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = const Color(0xFF1B120C),
    );
  }

  // ───────────────────────── main ─────────────────────────
  void _paint(Canvas c) {
    final rnd = math.Random(17);
    const full = Rect.fromLTWH(0, 0, KhandaqGeo.w, KhandaqGeo.h);
    final U = UhudStatic.instance;

    // --- ground ---
    c.drawRect(
      full,
      Paint()
        ..shader = Gradient.radial(const Offset(520, 420), 720, const [
          Color(0xFF6E5B40),
          Color(0xFF4A3D2D),
          Color(0xFF241F23),
        ], const [0.0, 0.62, 1.0]),
    );
    for (var i = 0; i < 10; i++) {
      c.drawOval(
        Rect.fromCenter(center: Offset(rnd.nextDouble() * 1000 + 12, 200 + rnd.nextDouble() * 540), width: 260, height: 120),
        Paint()
          ..color = i.isEven ? const Color(0x1AE6C98F) : const Color(0x24150F12)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 36),
      );
    }
    final sand = Path(), pebbles = Path();
    for (var i = 0; i < 7500; i++) {
      final p = Offset(rnd.nextDouble() * KhandaqGeo.w, rnd.nextDouble() * KhandaqGeo.h);
      final r = 0.5 + rnd.nextDouble() * 0.8;
      (i % 4 == 0 ? pebbles : sand).addOval(Rect.fromCircle(center: p, radius: r));
    }
    c.drawPath(sand, Paint()..color = const Color(0x26F0D9A5));
    c.drawPath(pebbles, Paint()..color = const Color(0x40201813));

    // --- dry wadi & the south-eastern escarpment (lines of the sketch) ---
    final wadi = UhudGeo.smooth(KhandaqGeo.wadiWest, closed: false);
    c.drawPath(
      wadi,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 16
        ..color = const Color(0x40130D10)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    c.drawPath(
      wadi,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..color = const Color(0x99E9D3A2),
    );
    final ridge = UhudGeo.smooth(KhandaqGeo.ridgeSE, closed: false);
    c.drawPath(
      ridge.shift(const Offset(3, 5)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..color = const Color(0x55000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    c.drawPath(
      ridge,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = const Color(0xCCE9D3A2),
    );

    // --- Madinah: houses ---
    final hr = math.Random(29);
    for (var i = 0; i < 90; i++) {
      final a = hr.nextDouble() * 6.2832, rr = math.sqrt(hr.nextDouble());
      final p = KhandaqGeo.city + Offset(math.cos(a) * rr * 215, math.sin(a) * rr * 66);
      if (p.dy < 586 || p.dy > 728) continue;
      var clear = true;
      for (final t in KhandaqGeo.atams) {
        if ((t - p).distance < 24) clear = false;
      }
      if (clear) _house(c, p, 8 + hr.nextDouble() * 5, 6 + hr.nextDouble() * 4, hr);
    }
    for (final t in KhandaqGeo.atams) {
      _atam(c, t);
    }

    // --- orchards of Madinah ---
    final pr = math.Random(41);
    for (var i = 0; i < 46; i++) {
      final left = i.isEven;
      final p = left
          ? Offset(300 + pr.nextDouble() * 120, 586 + pr.nextDouble() * 120)
          : Offset(640 + pr.nextDouble() * 110, 566 + pr.nextDouble() * 100);
      U.palm(c, p, 200 + i);
    }

    // --- Banu Qurayza's village ---
    final qr = math.Random(53);
    final wall = Path()
      ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTRB(722, 588, 856, 688), const Radius.circular(14)));
    c.drawPath(wall, Paint()..color = const Color(0x22201008));
    c.drawPath(
      wall,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..color = const Color(0xFF3A2A1E),
    );
    c.drawPath(
      wall,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = const Color(0x88E9D3A2),
    );
    for (final h in KhandaqGeo.qurayzaHouses) {
      _house(c, h, 15, 11, qr);
    }
    for (var i = 0; i < KhandaqGeo.qurayzaPalms.length; i++) {
      U.palm(c, KhandaqGeo.qurayzaPalms[i], 300 + i);
    }
    // palm-grove rows (farmland)
    final rows = Path();
    for (var k = 0; k < 6; k++) {
      rows.moveTo(690 + k * 11, 740);
      rows.lineTo(700 + k * 11, 684);
    }
    c.drawPath(rows, Paint()..style = PaintingStyle.stroke..strokeWidth = 0.8..color = const Color(0x6648703A));

    // --- lava fields (harrat) ---
    for (final e in [
      (waqimPath, KhandaqGeo.waqim, 61),
      (wabraPath, KhandaqGeo.wabra, 62),
    ]) {
      U.mountain(c, e.$1, e.$2, e.$3, elev: 0.55, ramp: basalt, depthScale: 40, cell: 13);
      _speckle(c, e.$1, e.$3 + 5, dark: const Color(0x55050308), light: const Color(0x33C9A07A));
      _boulders(c, e.$1, e.$3 + 9, 46, 3.5, 8);
    }

    // --- Jabal Sal' ---
    U.mountain(c, salPath, KhandaqGeo.sal, 71, elev: 1.0, ramp: sandstone, depthScale: 52, cell: 14);
    final plateau = Rect.fromCenter(center: KhandaqGeo.salPlateau, width: 214, height: 54);
    c.drawOval(
      plateau,
      Paint()
        ..shader = Gradient.radial(KhandaqGeo.salPlateau, 110, const [Color(0xFFE6D3A8), Color(0xFFC4A877)], const [0.2, 1.0]),
    );
    c.drawOval(
      plateau,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0xFF2A1D14),
    );
    c.drawOval(
      plateau.deflate(4),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = const Color(0x664A3622),
    );

    // --- Jabal Uhud (top) ---
    U.mountain(c, uhudPath, KhandaqGeo.uhud, 81, elev: 1.0, ramp: granite, depthScale: 70, cell: 18);

    // --- the Muslim army's rectangle ---
    const army = Rect.fromLTRB(485, 300, 545, 340);
    c.drawRect(army, Paint()..color = const Color(0x1A8BF0C0));
    c.drawRect(
      army,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = const Color(0x998BF0C0),
    );

    // --- compass ---
    final shaft = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFF1E3B0);
    c.drawLine(const Offset(80, 692), const Offset(80, 628), shaft);
    c.drawPath(
      Path()
        ..moveTo(80, 612)
        ..lineTo(70, 634)
        ..lineTo(90, 634)
        ..close(),
      Paint()..color = const Color(0xFFF1E3B0),
    );
  }
}
