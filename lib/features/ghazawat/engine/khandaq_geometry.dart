import 'dart:math' as math;
import 'dart:ui';

import 'uhud_geometry.dart';

/// Map of the Battle of the Trench, in the pixel space (1024 x 765) of the
/// reference map. Madinah lies between two lava fields (harrat) with a single
/// open gap to the north — the line of the trench.
class KhandaqGeo {
  KhandaqGeo._();

  static const double w = 1024, h = 765;

  // ── mountains & lava fields (traced from the reference map) ──
  static const List<Offset> uhud = [
    Offset(270, -16), Offset(272, 30), Offset(290, 65), Offset(330, 92), Offset(380, 108), Offset(440, 113),
    Offset(500, 111), Offset(560, 101), Offset(610, 86), Offset(650, 60), Offset(690, 28), Offset(704, -16),
  ];
  static const List<Offset> waqim = [
    Offset(840, 205), Offset(900, 180), Offset(960, 175), Offset(1004, 190), Offset(990, 218), Offset(930, 236),
    Offset(895, 262), Offset(862, 292), Offset(872, 332), Offset(912, 382), Offset(942, 442), Offset(932, 512),
    Offset(886, 522), Offset(860, 482), Offset(850, 432), Offset(815, 386), Offset(790, 346), Offset(785, 310),
    Offset(805, 266), Offset(822, 232),
  ];
  static const List<Offset> wabra = [
    Offset(20, 205), Offset(70, 200), Offset(130, 205), Offset(190, 225), Offset(235, 262), Offset(255, 320),
    Offset(270, 385), Offset(286, 432), Offset(276, 482), Offset(240, 537), Offset(195, 562), Offset(150, 547),
    Offset(130, 530), Offset(170, 500), Offset(205, 460), Offset(215, 410), Offset(220, 350), Offset(210, 300),
    Offset(185, 262), Offset(130, 240), Offset(70, 236), Offset(24, 240),
  ];
  static const List<Offset> sal = [
    Offset(330, 490), Offset(345, 440), Offset(400, 415), Offset(480, 400), Offset(560, 400), Offset(640, 420),
    Offset(690, 450), Offset(712, 490), Offset(692, 530), Offset(642, 562), Offset(562, 577), Offset(470, 582),
    Offset(400, 562), Offset(346, 532),
  ];
  static const Offset salPlateau = Offset(520, 482);

  // ── the trench ──
  static const List<Offset> trenchCtrl = [
    Offset(238, 268), Offset(300, 250), Offset(350, 232), Offset(400, 248), Offset(450, 262), Offset(500, 255),
    Offset(560, 240), Offset(620, 255), Offset(680, 238), Offset(730, 240), Offset(770, 262), Offset(800, 277),
  ];
  static UhudRoute? _trench;
  static UhudRoute get trench => _trench ??= UhudRoute.from(trenchCtrl);

  /// Point at fraction [p] (0 west … 1 east) of the trench, pushed [lateral]
  /// units to the north (negative = south, i.e. toward Madinah).
  static Offset along(double p, double lateral) {
    final d = p.clamp(0.0, 1.0) * trench.length;
    final a = trench.at(math.max(0.0, d - 2)), b = trench.at(math.min(trench.length, d + 2));
    var t = b - a;
    final l = t.distance;
    t = l == 0 ? const Offset(1, 0) : t / l;
    var n = Offset(t.dy, -t.dx);
    if (n.dy > 0) n = -n;
    return trench.at(d) + n * lateral;
  }

  // ── places ──
  static const Offset armyCamp = Offset(515, 322); // the Muslims' rectangle
  static const Offset city = Offset(510, 648);
  static const Offset qurayshCamp = Offset(165, 122);
  static const Offset ghatafanCamp = Offset(832, 104);
  static const Offset qurayza = Offset(790, 632);
  static const Offset narrowPoint = Offset(336, 236);
  static const Offset hudhayfaCross = Offset(486, 258);

  // Qurayza's forts and the dashed route of the sketch (Banu al-Nadir → Qurayza)
  static const List<Offset> qurayzaHouses = [
    Offset(742, 616), Offset(772, 648), Offset(804, 626), Offset(832, 606), Offset(792, 664), Offset(748, 656),
    Offset(822, 650), Offset(776, 604),
  ];
  static const List<Offset> qurayzaRoute = [
    Offset(846, 590), Offset(822, 520), Offset(794, 440), Offset(768, 362), Offset(752, 292),
  ];
  static const List<Offset> qurayzaPalms = [
    Offset(884, 578), Offset(906, 566), Offset(898, 602), Offset(922, 588), Offset(872, 612), Offset(930, 614),
    Offset(716, 702), Offset(738, 722), Offset(762, 716), Offset(748, 738), Offset(700, 724), Offset(780, 738),
  ];

  // Madinah: houses and the forts (aṭām) where the women and children took shelter
  static const List<Offset> atams = [
    Offset(392, 640), Offset(452, 612), Offset(566, 616), Offset(630, 650), Offset(506, 694),
  ];

  // dry wadis
  static const List<Offset> wadiWest = [Offset(196, 566), Offset(218, 624), Offset(212, 690), Offset(236, 764)];
  static const List<Offset> ridgeSE = [
    Offset(590, 748), Offset(660, 724), Offset(740, 690), Offset(830, 640), Offset(930, 592), Offset(1010, 548),
  ];
}
