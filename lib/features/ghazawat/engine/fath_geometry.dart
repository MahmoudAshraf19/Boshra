import 'dart:math' as math;
import 'dart:ui';

import 'uhud_geometry.dart';

/// The conquest of Makkah: the map of the reference sketch (1024 x 765) plus
/// an extended world to its north (Madinah, Marr al-Zahran) and beyond.
class FathGeo {
  FathGeo._();

  static const double w = 1024, h = 765;
  static const Rect world = Rect.fromLTRB(-440, -680, 1480, 1060);

  // ── Makkah ──
  static const Offset center = Offset(520, 386);
  static const Offset kaaba = Offset(527, 376);
  static const Offset kaabaDoor = Offset(540, 376);
  static const Offset abuSufyanHouse = Offset(470, 436);
  static const Offset safa = Offset(524, 506);
  static const double haramRadius = 50;

  // ── Places around ──
  static const Offset dhiTuwa = Offset(190, 175);
  static const Offset prophetCamp = Offset(750, 192);
  static const Offset hujunFlag = Offset(556, 118);
  static const Offset khandama = Offset(775, 603);
  static const Offset madinah = Offset(520, -420);
  static const Offset mosque = Offset(520, -438);
  static const Offset ummHabiba = Offset(468, -410);
  static const Offset rawdatKhakh = Offset(405, -272);
  static const Offset marr = Offset(110, -150);
  static const Offset narrows = Offset(262, -88);
  static const Offset watir = Offset(-150, 545);
  static const Offset bakr = Offset(-330, 515);

  // ── Mountains of the sketch ──
  static const List<Offset> hujunW = [
    Offset(300, -150), Offset(302, 70), Offset(310, 140), Offset(330, 205), Offset(370, 255), Offset(430, 278),
    Offset(480, 268), Offset(520, 235), Offset(545, 190), Offset(550, 140), Offset(545, 90), Offset(530, 40),
    Offset(515, -150),
  ];
  static const List<Offset> hujunE = [
    Offset(585, -150), Offset(600, 50), Offset(640, 82), Offset(690, 72), Offset(730, 30), Offset(748, -150),
  ];
  static const List<Offset> left = [
    Offset(40, 262), Offset(110, 250), Offset(200, 262), Offset(300, 262), Offset(350, 290), Offset(385, 335),
    Offset(388, 385), Offset(350, 430), Offset(300, 470), Offset(255, 505), Offset(200, 512), Offset(120, 515),
    Offset(80, 470), Offset(130, 430), Offset(170, 395), Offset(150, 350), Offset(100, 320), Offset(45, 300),
  ];
  static const List<Offset> right = [
    Offset(722, 262), Offset(790, 236), Offset(860, 246), Offset(930, 300), Offset(985, 345), Offset(1010, 400),
    Offset(992, 470), Offset(950, 520), Offset(900, 545), Offset(830, 540), Offset(790, 520), Offset(770, 480),
    Offset(738, 430), Offset(720, 370), Offset(714, 310),
  ];
  static const List<Offset> hatim = [
    Offset(330, 540), Offset(345, 500), Offset(380, 490), Offset(430, 500), Offset(460, 535), Offset(465, 590),
    Offset(440, 640), Offset(410, 680), Offset(360, 690), Offset(335, 640), Offset(325, 590),
  ];
  static const List<Offset> umar = [
    Offset(425, 610), Offset(470, 585), Offset(520, 570), Offset(560, 580), Offset(575, 620), Offset(560, 670),
    Offset(520, 700), Offset(470, 705), Offset(435, 670),
  ];

  // ── The valley of Marr al-Zahran, north-west of Makkah (extended world) ──
  static const List<Offset> marrNorth = [
    Offset(-330, -420), Offset(-160, -330), Offset(20, -300), Offset(180, -290), Offset(300, -330), Offset(390, -400),
    Offset(300, -560), Offset(-300, -560),
  ];
  static const List<Offset> marrSouth = [
    Offset(-360, -60), Offset(-200, -40), Offset(-40, -26), Offset(120, -30), Offset(250, -12), Offset(285, 40),
    Offset(120, 80), Offset(-340, 90),
  ];
  static const Offset marrFloor = Offset(110, -150);
  static const double marrRx = 190, marrRy = 78;

  // ── Routes ──
  static const List<Offset> routeMadinah = [
    Offset(520, -392), Offset(470, -320), Offset(405, -272), Offset(300, -220), Offset(190, -180), Offset(112, -150),
  ];
  static const List<Offset> routeValleyToTuwa = [
    Offset(112, -150), Offset(150, -70), Offset(178, 20), Offset(186, 110), Offset(190, 170),
  ];
  static const List<Offset> colKhalid = [
    Offset(190, 175), Offset(-60, 470), Offset(150, 762), Offset(640, 692), Offset(606, 520), Offset(566, 462),
  ];
  static const List<Offset> colSaad = [
    Offset(190, 175), Offset(25, 340), Offset(80, 560), Offset(330, 524), Offset(442, 432),
  ];
  static const List<Offset> colAbuUbayda = [
    Offset(190, 175), Offset(300, 226), Offset(385, 297), Offset(450, 326),
  ];
  static const List<Offset> colZubayr = [
    Offset(190, 175), Offset(250, 20), Offset(300, -205), Offset(545, -196), Offset(556, 100), Offset(540, 285),
  ];
  static const List<Offset> prophetEntry = [
    Offset(750, 192), Offset(690, 244), Offset(626, 300), Offset(566, 346),
  ];

  // ── Makkah's houses (shared by the terrain and the window lights) ──
  static List<Offset>? _houses;
  static List<Offset> get houses => _houses ??= _genHouses();
  static List<Offset> _genHouses() {
    final r = math.Random(77);
    final out = <Offset>[];
    const rings = [(64.0, 24), (78.0, 31), (92.0, 38)];
    for (final ring in rings) {
      for (var i = 0; i < ring.$2; i++) {
        final a = (i + r.nextDouble() * 0.5) / ring.$2 * math.pi * 2;
        final rad = ring.$1 + (r.nextDouble() - 0.5) * 5;
        final p = center + Offset(math.cos(a) * rad, math.sin(a) * rad);
        if ((p - abuSufyanHouse).distance < 11) continue;
        out.add(p);
      }
    }
    return out;
  }

  // ── The 360 idols around the Ka'ba ──
  static List<Offset>? _idols;
  static List<Offset> get idols => _idols ??= _genIdols();
  static List<Offset> _genIdols() {
    final out = <Offset>[];
    const radii = [24.0, 28.5, 33.0, 37.5, 42.0];
    var circ = 0.0;
    for (final r in radii) {
      circ += 2 * math.pi * r;
    }
    var left = 360;
    for (var k = 0; k < radii.length; k++) {
      final n = k == radii.length - 1 ? left : (360 * 2 * math.pi * radii[k] / circ).round();
      left -= n;
      for (var i = 0; i < n; i++) {
        final a = (i + (k.isEven ? 0.0 : 0.5)) / n * math.pi * 2;
        out.add(kaaba + Offset(math.cos(a) * radii[k], math.sin(a) * radii[k]));
      }
    }
    return out;
  }

  /// Idol [i] topples when the Prophet's light passes it: 7 laps, 22 seconds.
  static double idolFallTime(int i, double t0, double lap) {
    final a = math.atan2(idols[i].dy - kaaba.dy, idols[i].dx - kaaba.dx);
    final f = ((a % (2 * math.pi)) + 2 * math.pi) % (2 * math.pi) / (2 * math.pi);
    return t0 + ((i % 7) + f) * lap;
  }

  static UhudRoute route(List<Offset> pts) => UhudRoute.from(pts);
}
