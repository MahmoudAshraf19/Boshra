import 'dart:math' as math;
import 'dart:ui';

import 'fath_geometry.dart';
import 'uhud_geometry.dart';
import 'uhud_terrain.dart';

/// Static layer of the conquest of Makkah, drawn once into a Picture:
/// the sketch's mountains lit like relief, the city of houses around the
/// Haram, plus an extended world to the north (Madinah, Marr al-Zahran).
class FathStatic {
  FathStatic._();
  static final FathStatic instance = FathStatic._();

  bool _built = false;
  late final Picture picture;
  late final List<PathMetric> outlines;
  late final Path hujunWPath, hujunEPath, leftPath, rightPath, hatimPath, umarPath;
  late final UhudRoute routeMadinah, routeValley, colKhalid, colSaad, colAbuUbayda, colZubayr, prophetEntry;

  static const List<Color> granite = [Color(0xFF1C1424), Color(0xFF6A4B42), Color(0xFFC49B6C)];
  static const List<Color> sandstone = [Color(0xFF2A2018), Color(0xFF7C5E47), Color(0xFFD3AC7C)];
  static const List<Color> basalt = [Color(0xFF0C0A10), Color(0xFF2E2528), Color(0xFF65524A)];

  void ensureBuilt() {
    if (_built) return;
    _built = true;
    hujunWPath = UhudGeo.smooth(FathGeo.hujunW);
    hujunEPath = UhudGeo.smooth(FathGeo.hujunE);
    leftPath = UhudGeo.smooth(FathGeo.left);
    rightPath = UhudGeo.smooth(FathGeo.right);
    hatimPath = UhudGeo.smooth(FathGeo.hatim);
    umarPath = UhudGeo.smooth(FathGeo.umar);
    routeMadinah = FathGeo.route(FathGeo.routeMadinah);
    routeValley = FathGeo.route(FathGeo.routeValleyToTuwa);
    colKhalid = FathGeo.route(FathGeo.colKhalid);
    colSaad = FathGeo.route(FathGeo.colSaad);
    colAbuUbayda = FathGeo.route(FathGeo.colAbuUbayda);
    colZubayr = FathGeo.route(FathGeo.colZubayr);
    prophetEntry = FathGeo.route(FathGeo.prophetEntry);
    outlines = [
      ...hujunWPath.computeMetrics(),
      ...hujunEPath.computeMetrics(),
      ...leftPath.computeMetrics(),
      ...rightPath.computeMetrics(),
      ...hatimPath.computeMetrics(),
      ...umarPath.computeMetrics(),
    ];
    final rec = PictureRecorder();
    final c = Canvas(rec);
    _paint(c);
    picture = rec.endRecording();
  }

  // ───────────────────────── helpers ─────────────────────────
  void _speckle(Canvas c, Path clip, int seed, Color dark, Color light, int count) {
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

  void _house(Canvas c, Offset p, double w, double h, double ang, math.Random rnd) {
    final tone = 0.85 + rnd.nextDouble() * 0.3;
    Color mud(double k) => Color.fromRGBO(
        (200 * k * tone).clamp(0, 255).round(), (164 * k * tone).clamp(0, 255).round(), (118 * k * tone).clamp(0, 255).round(), 1);
    c.save();
    c.translate(p.dx, p.dy);
    c.rotate(ang);
    c.drawRect(Rect.fromLTWH(-w / 2 + 2.2, -h / 2 + 2.2, w, h), Paint()..color = const Color(0x66000000));
    c.drawRect(Rect.fromLTWH(-w / 2, -h / 2, w, h), Paint()..color = mud(0.8));
    c.drawRect(Rect.fromLTWH(-w / 2, -h / 2, w, h * 0.55), Paint()..color = mud(1.0));
    c.drawRect(
      Rect.fromLTWH(-w / 2, -h / 2, w, h),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7
        ..color = const Color(0xFF1B120C),
    );
    c.restore();
  }

  void _tent(Canvas c, Offset p, double s, Color col) {
    c.drawOval(Rect.fromCenter(center: p + Offset(s * 0.5, s * 0.5), width: s * 2.8, height: s * 0.9), Paint()..color = const Color(0x66000000));
    final path = Path()
      ..moveTo(p.dx - s, p.dy + s * 0.6)
      ..lineTo(p.dx, p.dy - s * 0.9)
      ..lineTo(p.dx + s, p.dy + s * 0.6)
      ..close();
    c.drawPath(path, Paint()..color = col);
    c.drawPath(
      Path()
        ..moveTo(p.dx, p.dy - s * 0.9)
        ..lineTo(p.dx + s, p.dy + s * 0.6)
        ..lineTo(p.dx, p.dy + s * 0.6)
        ..close(),
      Paint()..color = const Color(0x40000000),
    );
    c.drawPath(path, Paint()..style = PaintingStyle.stroke..strokeWidth = 0.9..color = const Color(0xFF1B120C));
  }

  // ───────────────────────── main ─────────────────────────
  void _paint(Canvas c) {
    final rnd = math.Random(19);
    final U = UhudStatic.instance;
    const full = FathGeo.world;

    // --- ground (the map and the wider world) ---
    c.drawRect(
      full,
      Paint()
        ..shader = Gradient.radial(const Offset(520, 330), 1150, const [
          Color(0xFF6E5B40),
          Color(0xFF4A3D2D),
          Color(0xFF211C22),
        ], const [0.0, 0.58, 1.0]),
    );
    for (var i = 0; i < 26; i++) {
      c.drawOval(
        Rect.fromCenter(
          center: Offset(full.left + rnd.nextDouble() * full.width, full.top + rnd.nextDouble() * full.height),
          width: 300,
          height: 140,
        ),
        Paint()
          ..color = i.isEven ? const Color(0x18E6C98F) : const Color(0x24150F12)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40),
      );
    }
    final sand = Path(), pebbles = Path();
    for (var i = 0; i < 14000; i++) {
      final p = Offset(full.left + rnd.nextDouble() * full.width, full.top + rnd.nextDouble() * full.height);
      final r = 0.5 + rnd.nextDouble() * 0.8;
      (i % 4 == 0 ? pebbles : sand).addOval(Rect.fromCircle(center: p, radius: r));
    }
    c.drawPath(sand, Paint()..color = const Color(0x26F0D9A5));
    c.drawPath(pebbles, Paint()..color = const Color(0x40201813));

    // --- the valley of Marr al-Zahran: wadi floor between two ranges ---
    final valley = Rect.fromCenter(center: FathGeo.marrFloor, width: FathGeo.marrRx * 2.3, height: FathGeo.marrRy * 2.5);
    c.drawOval(
      valley,
      Paint()
        ..shader = Gradient.radial(FathGeo.marrFloor, FathGeo.marrRx * 1.25, const [Color(0xFF8C7650), Color(0xFF5A4A34), Color(0x005A4A34)], const [0.0, 0.65, 1.0]),
    );
    final marrN = UhudGeo.smooth(FathGeo.marrNorth), marrS = UhudGeo.smooth(FathGeo.marrSouth);
    U.mountain(c, marrN, FathGeo.marrNorth, 301, elev: 0.95, ramp: sandstone, depthScale: 70, cell: 22);
    U.mountain(c, marrS, FathGeo.marrSouth, 302, elev: 0.8, ramp: granite, depthScale: 50, cell: 20);

    // --- the road from Madinah, Rawdat Khakh ---
    final road = UhudGeo.smooth([...FathGeo.routeMadinah], closed: false);
    c.drawPath(
      road,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round
        ..color = const Color(0x2EE9D3A2)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    final road2 = UhudGeo.smooth([...FathGeo.routeValleyToTuwa], closed: false);
    c.drawPath(
      road2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round
        ..color = const Color(0x2EE9D3A2)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    for (var i = 0; i < 18; i++) {
      U.palm(c, FathGeo.rawdatKhakh + Offset((rnd.nextDouble() - 0.5) * 70, (rnd.nextDouble() - 0.5) * 36), 400 + i);
    }

    // --- Madinah: the Prophet's Mosque and houses ---
    final mr = math.Random(31);
    for (var i = 0; i < 46; i++) {
      final a = mr.nextDouble() * 6.2832, rr = math.sqrt(mr.nextDouble());
      final p = FathGeo.madinah + Offset(math.cos(a) * rr * 118, math.sin(a) * rr * 52 + 8);
      if ((p - FathGeo.mosque).distance < 38) continue;
      _house(c, p, 9 + mr.nextDouble() * 4, 7 + mr.nextDouble() * 3, 0, mr);
    }
    for (var i = 0; i < 20; i++) {
      U.palm(c, FathGeo.madinah + Offset(-150 + i * 16.0 + mr.nextDouble() * 6, 64 + mr.nextDouble() * 18), 500 + i);
    }
    final m = FathGeo.mosque;
    c.drawRect(Rect.fromCenter(center: m + const Offset(3, 3), width: 62, height: 44), Paint()..color = const Color(0x77000000));
    c.drawRect(Rect.fromCenter(center: m, width: 62, height: 44), Paint()..color = const Color(0xFFC9B48A));
    c.drawRect(Rect.fromCenter(center: m, width: 62, height: 44), Paint()..style = PaintingStyle.stroke..strokeWidth = 1.4..color = const Color(0xFF2A1D14));
    c.drawRect(Rect.fromCenter(center: m + const Offset(0, -8), width: 52, height: 18), Paint()..color = const Color(0xFFA48A5E));
    c.drawCircle(m + const Offset(-8, -8), 7.5, Paint()..color = const Color(0xFF3F8F5A));
    c.drawCircle(m + const Offset(-8, -8), 7.5, Paint()..style = PaintingStyle.stroke..strokeWidth = 1..color = const Color(0xFF16301F));
    for (final dx in const [-30.0, 30.0]) {
      c.drawRect(Rect.fromLTWH(m.dx + dx - 2, m.dy - 32, 4, 20), Paint()..color = const Color(0xFFE6D3A8));
      c.drawCircle(m + Offset(dx, -33), 2.4, Paint()..color = const Color(0xFFE6C877));
    }
    _house(c, FathGeo.ummHabiba, 13, 10, 0, mr);

    // --- Dhi Tuwa: palms & a well ---
    for (var i = 0; i < 12; i++) {
      U.palm(c, FathGeo.dhiTuwa + Offset(-70 + rnd.nextDouble() * 140, 50 + rnd.nextDouble() * 40), 600 + i);
    }

    // --- the mountains of the sketch ---
    U.mountain(c, hujunWPath, FathGeo.hujunW, 11, elev: 1.0, ramp: granite, depthScale: 80, cell: 17);
    U.mountain(c, hujunEPath, FathGeo.hujunE, 12, elev: 0.9, ramp: granite, depthScale: 50, cell: 15);
    U.mountain(c, leftPath, FathGeo.left, 13, elev: 1.0, ramp: sandstone, depthScale: 70, cell: 17);
    U.mountain(c, rightPath, FathGeo.right, 14, elev: 1.0, ramp: granite, depthScale: 80, cell: 17);
    U.mountain(c, hatimPath, FathGeo.hatim, 15, elev: 0.85, ramp: sandstone, depthScale: 40, cell: 13);
    U.mountain(c, umarPath, FathGeo.umar, 16, elev: 0.8, ramp: granite, depthScale: 40, cell: 13);
    for (final e in [(hujunWPath, 21), (leftPath, 22), (rightPath, 23)]) {
      _speckle(c, e.$1, e.$2, const Color(0x44050308), const Color(0x2EC9A07A), 1600);
    }

    // paths on the sketch: the Abtah, the thaniyyat, the road of the Prophet's camp
    final dash = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..color = const Color(0x88F1E3B0);
    for (final pts in [
      [const Offset(700, 168), const Offset(740, 110), const Offset(718, 20)],
      [const Offset(870, 470), const Offset(790, 432), const Offset(690, 410), const Offset(612, 424)],
      [const Offset(520, 700), const Offset(500, 640), const Offset(520, 470)],
    ]) {
      c.drawPath(UhudRoute.from(pts).dashes(dash: 6, gap: 7), dash);
    }

    // --- Makkah: houses ring, the Haram, the Ka'ba ---
    final hr = math.Random(88);
    c.drawCircle(FathGeo.center, 108, Paint()..color = const Color(0x30160E0A)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14));
    for (final p in FathGeo.houses) {
      final ang = math.atan2(p.dy - FathGeo.center.dy, p.dx - FathGeo.center.dx) + math.pi / 2;
      _house(c, p, 9 + hr.nextDouble() * 4, 6 + hr.nextDouble() * 3, ang, hr);
    }
    // Abu Sufyan's house
    c.save();
    c.translate(FathGeo.abuSufyanHouse.dx, FathGeo.abuSufyanHouse.dy);
    c.drawRect(const Rect.fromLTWH(-8, -6, 16, 12), Paint()..color = const Color(0xFFD0B484));
    c.drawRect(const Rect.fromLTWH(-8, -6, 16, 12), Paint()..style = PaintingStyle.stroke..strokeWidth = 1.2..color = const Color(0xFFE6C877));
    c.restore();
    // the Haram
    c.drawCircle(FathGeo.center, 56, Paint()..color = const Color(0xFF3B3226));
    c.drawCircle(FathGeo.center, 52, Paint()..shader = Gradient.radial(FathGeo.kaaba, 52, const [Color(0xFFE2D2AC), Color(0xFFBFA878)], const [0.2, 1.0]));
    c.drawCircle(FathGeo.center, 52, Paint()..style = PaintingStyle.stroke..strokeWidth = 2.4..color = const Color(0xFF2A1D14));
    for (var i = 0; i < 64; i++) {
      final a = i / 64 * math.pi * 2;
      final p = FathGeo.center + Offset(math.cos(a), math.sin(a)) * 49;
      c.drawCircle(p, 1.25, Paint()..color = const Color(0xFFF1E3B0));
    }
    c.drawCircle(FathGeo.center, 45, Paint()..style = PaintingStyle.stroke..strokeWidth = 0.7..color = const Color(0x664A3622));
    // the Ka'ba
    final k = FathGeo.kaaba;
    c.drawRect(Rect.fromCenter(center: k + const Offset(3.5, 4), width: 21, height: 21), Paint()..color = const Color(0x77000000));
    c.drawRect(Rect.fromCenter(center: k, width: 20, height: 20), Paint()..color = const Color(0xFF0B0A0E));
    c.drawRect(Rect.fromLTWH(k.dx - 10, k.dy - 4.5, 20, 3.2), Paint()..color = const Color(0xFFD9B35A));
    c.drawRect(Rect.fromLTWH(k.dx + 5, k.dy - 3.5, 4.5, 8), Paint()..color = const Color(0xFFE6C877));
    c.drawRect(Rect.fromCenter(center: k, width: 20, height: 20), Paint()..style = PaintingStyle.stroke..strokeWidth = 1.1..color = const Color(0xFF3A3040));
    // Safa
    c.drawOval(Rect.fromCenter(center: FathGeo.safa, width: 26, height: 10), Paint()..color = const Color(0xFF8E7A58));
    c.drawOval(Rect.fromCenter(center: FathGeo.safa, width: 26, height: 10), Paint()..style = PaintingStyle.stroke..strokeWidth = 0.9..color = const Color(0xFF2A1D14));

    // --- Khandama: the rocks where the only skirmish took place ---
    for (final p in const [Offset(775, 604), Offset(802, 598), Offset(790, 620), Offset(758, 614), Offset(815, 616)]) {
      U.boulder(c, p, 7 + (p.dx % 5), rnd);
    }
    for (var i = 0; i < 14; i++) {
      U.boulder(c, Offset(700 + rnd.nextDouble() * 200, 560 + rnd.nextDouble() * 110), 3 + rnd.nextDouble() * 4, rnd);
    }

    // --- the Prophet's camp (a white tent with a banner) ---
    _tent(c, FathGeo.prophetCamp, 12, const Color(0xFFEFE5CC));
    c.drawLine(FathGeo.prophetCamp + const Offset(0, -11), FathGeo.prophetCamp + const Offset(0, -26), Paint()..strokeWidth = 1.3..color = const Color(0xFFF1E3B0));
    c.drawPath(
      Path()
        ..moveTo(FathGeo.prophetCamp.dx, FathGeo.prophetCamp.dy - 26)
        ..lineTo(FathGeo.prophetCamp.dx + 11, FathGeo.prophetCamp.dy - 22)
        ..lineTo(FathGeo.prophetCamp.dx, FathGeo.prophetCamp.dy - 18)
        ..close(),
      Paint()..color = const Color(0xFFF4FFF8),
    );

    // --- compass ---
    final shaft = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFF1E3B0);
    c.drawLine(const Offset(80, 706), const Offset(80, 642), shaft);
    c.drawPath(
      Path()
        ..moveTo(80, 626)
        ..lineTo(70, 648)
        ..lineTo(90, 648)
        ..close(),
      Paint()..color = const Color(0xFFF1E3B0),
    );
  }
}
