import 'dart:math' as math;
import 'dart:ui';

import 'fath_geometry.dart';
import 'sim_core.dart';
import 'uhud_geometry.dart';

/// Key times (seconds) of the Fath film.
class FathT {
  FathT._();
  static const double intro = 0, c1 = 9, c2 = 40, c3 = 100, c4 = 112, c5 = 176, c6 = 200, c7 = 220, c8 = 240, c9 = 272, c10 = 298, c11 = 326;
  static const double endCard = 350, total = 358;

  static const double lapStart = 240.4, lapDur = 22 / 7;

  static double _s(double a, double b, double t) => simEase((t - a) / (b - a));

  /// 0 = daylight, 1 = deep night (the raid on al-Watir, the 10,000 fires, the torch-lit march).
  static double night(double t) {
    final n0 = _s(11, 15, t) * (1 - _s(26, 32, t));
    final n1 = _s(110, 120, t) * (1 - _s(142, 150, t));
    final n2 = _s(170, 182, t) * (1 - _s(204, 216, t));
    return math.max(n0, math.max(n1, n2)) * 0.88;
  }

  /// Time slows as the idols fall and as the pardon is spoken.
  static double paceAt(double t) {
    final a = _s(250, 253, t) * (1 - _s(262, 265, t));
    final b = _s(308, 310, t) * (1 - _s(314, 317, t));
    return 1 - 0.45 * a - 0.42 * b;
  }
}

const int kFMuslims = 5000;
const int kFQuraysh = 1500;
const int kFRefugees = 210;

const int fHidden = 0, fAlive = 1, fDead = 2;

// Muslim groups, in parade order
int fGroup(int i) {
  if (i < 200) return 0; // Ghifar
  if (i < 600) return 1; // Juhayna
  if (i < 900) return 2; // Aslam
  if (i < 1300) return 3; // Muzayna
  if (i < 1700) return 4; // Sulaym
  if (i < 2000) return 5; // Ashja'
  if (i < 2800) return 6; // Ansar
  if (i < 3700) return 7; // Zubayr's horsemen
  if (i < 4100) return 8; // Ahl al-Suffa
  return 9; // the Green Battalion
}

// Named Muslims
const int fKurz = 100, fKhunays = 101, fKhalid = 700, fSaad = 2000, fQays = 2001, fSaadAshhali = 2002, fZubayr = 2800;
const int fAbuUbayda = 3700, fAbuQatada = 3701, fAbuRuhm = 3722, fHatib = 3723, fAli = 4100, fBilal = 4101, fAbbas = 4102, fAmrAs = 4103;
// Named Meccans
const int fSufyan = 0, fHakim = 1, fBudayl = 2, fSafwan = 3, fIkrima = 4, fSuhayl = 5, fUthman = 6, fHind = 7;

class FTag {
  final String ar, en;
  final int army; // 0 muslims, 1 meccans, 2 refugees/others
  final int index;
  final double t0, t1;
  const FTag(this.army, this.index, this.ar, this.en, this.t0, this.t1);
}

class FFlash {
  final double t;
  final Offset at;
  final double size;
  const FFlash(this.t, this.at, [this.size = 1]);
}

class FShout {
  final double t0, t1;
  final Offset Function(double) at;
  final String ar, en;
  final int kind; // 0 muslim, 1 quraysh, 2 gold, 3 alarm
  const FShout(this.t0, this.t1, this.at, this.ar, this.en, this.kind);
}

class FFrame {
  final List<Offset> mPos = List.filled(kFMuslims, Offset.zero);
  final List<int> mSt = List.filled(kFMuslims, 0);
  final List<double> mAl = List.filled(kFMuslims, 1);
  final List<Offset> qPos = List.filled(kFQuraysh, Offset.zero);
  final List<int> qSt = List.filled(kFQuraysh, 0);
  final List<double> qAl = List.filled(kFQuraysh, 1);
  final List<Offset> wPos = List.filled(kFRefugees, Offset.zero);
  final List<int> wSt = List.filled(kFRefugees, 0);
  final List<double> wAl = List.filled(kFRefugees, 1);
}

class FathSim {
  static FathSim? _inst;
  static FathSim get instance => _inst ??= FathSim._();

  late final SimArmy m, q, w;
  late final List<double> idolFall; // when each of the 360 idols topples
  late final List<double> mDeadSorted, qDeadSorted;
  final List<FTag> tags = [];
  final List<FFlash> flashes = [];
  final List<FShout> shouts = [];
  final FFrame _tmp = FFrame();
  late final KeyPath _prophetKeys;

  // Riders (effects, not dots)
  static const KeyPath amrIbnSalim = KeyPath([
    (28.0, Offset(-140, 540)),
    (31.0, Offset(-60, 330)),
    (34.0, Offset(60, 100)),
    (37.0, Offset(200, -120)),
    (40.0, Offset(340, -300)),
    (44.0, Offset(500, -410)),
  ]);
  static const KeyPath letterRider = KeyPath([
    (76.0, Offset(500, -392)),
    (84.0, Offset(448, -330)),
    (91.0, Offset(406, -274)),
    (95.0, Offset(406, -274)),
  ]);

  FathSim._() {
    _build();
  }

  List<Offset> _disc(int n, Offset c, double rx, double ry, SimRng r) => List.generate(n, (_) {
        final rad = math.sqrt(r.next());
        final ang = r.range(0, 6.2832);
        return c + Offset(math.cos(ang) * rad * rx, math.sin(ang) * rad * ry);
      });

  Offset _annulus(SimRng r, Offset c, double r0, double r1, {double? ang0, double? ang1}) {
    final rad = math.sqrt(r.range(r0 * r0, r1 * r1));
    final a = ang0 == null ? r.range(0, 6.2832) : r.range(ang0, ang1!);
    return c + Offset(math.cos(a), math.sin(a)) * rad;
  }

  void _build() {
    final r = SimRng(20261122);

    // ───────── The Muslim army (one dot = two fighters) ─────────
    final tribeEdge = [
      const Offset(-425, -420), const Offset(-425, -250), const Offset(-425, -90),
      const Offset(-300, -660), const Offset(-425, 40), const Offset(200, -668),
    ];
    final mInit = List.generate(kFMuslims, (i) {
      final g = fGroup(i);
      if (g <= 5) return tribeEdge[g] + Offset(r.range(-20, 20), r.range(-20, 20));
      return FathGeo.madinah + Offset(r.range(-72, 72), r.range(-30, 40));
    });
    m = SimArmy(kFMuslims, 56, mInit, r);

    final rawdat = List.generate(kFMuslims, (i) {
      if (fGroup(i) <= 5) return const Offset(300, -228) + Offset(r.range(-36, 36), r.range(-24, 24));
      return FathGeo.rawdatKhakh + Offset(r.range(-40, 40), r.range(-24, 24));
    });
    final valley = _disc(kFMuslims, FathGeo.marrFloor, 168, 64, r);
    final routeV = UhudRoute.from(FathGeo.routeValleyToTuwa);
    final parade = List.generate(kFMuslims, (i) {
      final d = (i / kFMuslims) * routeV.length;
      final a = routeV.at(math.max(0.0, d - 2)), b = routeV.at(math.min(routeV.length, d + 2));
      var t = b - a;
      final l = t.distance;
      t = l == 0 ? const Offset(0, 1) : t / l;
      return routeV.at(d) + Offset(-t.dy, t.dx) * r.range(-9, 9);
    });
    final gather = _disc(kFMuslims, FathGeo.dhiTuwa, 108, 62, r);

    // legs of the four columns
    const wp = {
      'k': [Offset(-60, 470), Offset(150, 762), Offset(640, 692)],
      's': [Offset(25, 340), Offset(80, 560), Offset(330, 524)],
      'a': [Offset(300, 226), Offset(385, 297), Offset(450, 326)],
      'z': [Offset(300, -205), Offset(545, -196), Offset(556, 110)],
    };
    String col(int i) {
      final g = fGroup(i);
      if (g <= 4) return 'k';
      if (g == 6) return 's';
      if (g == 5 || g == 7) return 'z';
      return 'a';
    }

    Offset leg(int i, int k) {
      final c = col(i);
      final p = wp[c]![k];
      final rx = c == 'k' ? 60.0 : (c == 'z' ? 34.0 : 28.0);
      return p + Offset(r.range(-rx, rx), r.range(-rx * 0.5, rx * 0.5));
    }

    Offset street(int i) {
      switch (col(i)) {
        case 'k':
          return _annulus(r, FathGeo.center, 54, 98, ang0: 1.05, ang1: 2.05);
        case 's':
          return _annulus(r, FathGeo.center, 54, 98, ang0: 2.2, ang1: 3.0);
        case 'a':
          return _annulus(r, FathGeo.center, 54, 98, ang0: 3.35, ang1: 4.25);
        default:
          return _annulus(r, FathGeo.center, 54, 98, ang0: 4.4, ang1: 5.1);
      }
    }

    final l1 = List.generate(kFMuslims, (i) => leg(i, 0));
    final l2 = List.generate(kFMuslims, (i) => leg(i, 1));
    final l3 = List.generate(kFMuslims, (i) => leg(i, 2));
    final l4 = List.generate(kFMuslims, street);
    m.segs.addAll([
      SimSeg(100, 7, 5, rawdat, wobble: 0.3, byIndex: true),
      SimSeg(113, 8, 8, valley, wobble: 0.3),
      SimSeg(152, 10, 12, parade, wobble: 0.15, byIndex: true),
      SimSeg(176, 6, 3, gather, wobble: 0.3),
      SimSeg(186, 8, 4, l1, wobble: 0.2),
      SimSeg(199, 7, 3, l2, wobble: 0.2),
      SimSeg(210, 7, 3, l3, wobble: 0.2),
      SimSeg(222, 8, 3, l4, wobble: 0.3),
    ]);

    // ───────── The people of Makkah ─────────
    final qInit = List.generate(kFQuraysh, (_) => _annulus(r, FathGeo.center, 56, 98));
    q = SimArmy(kFQuraysh, 9, qInit, r);
    final qHaram = List.generate(kFQuraysh, (i) {
      final k = i % 5;
      if (k < 2) return _annulus(r, FathGeo.kaaba, 14, 44);
      if (k < 4) return FathGeo.abuSufyanHouse + Offset(r.range(-22, 22), r.range(-16, 16));
      return qInit[i];
    });
    final qWatch = List.generate(kFQuraysh, (i) => i % 5 < 2 ? qHaram[i] : _annulus(r, FathGeo.center, 56, 98));
    final qCrowd = List.generate(kFQuraysh, (_) => _annulus(r, FathGeo.kaaba, 24, 58));
    final qCalm = List.generate(kFQuraysh, (_) => _annulus(r, FathGeo.center, 30, 94));
    q.segs.addAll([
      SimSeg(178, 10, 6, qHaram, wobble: 0.4),
      SimSeg(222, 10, 6, qWatch, wobble: 0.5),
      SimSeg(280, 10, 6, qCrowd, wobble: 0.9),
      SimSeg(314, 12, 8, qCalm, wobble: 0.3),
    ]);

    // ───────── Khuza‘a and Banu Bakr at al-Watir ─────────
    final wInit = List.generate(kFRefugees, (i) =>
        i < 90 ? FathGeo.watir + Offset(r.range(-26, 26), r.range(-20, 20)) : FathGeo.bakr + Offset(r.range(-30, 30), r.range(-20, 20)));
    w = SimArmy(kFRefugees, 9, wInit, r);
    final raid = List.generate(kFRefugees, (i) => i < 90 ? wInit[i] : FathGeo.watir + Offset(r.range(-36, 36), r.range(-26, 26)));
    final flee = List.generate(kFRefugees, (i) =>
        i < 90 ? FathGeo.kaaba + Offset(r.range(-40, 40), r.range(-34, 34)) : const Offset(250, 620) + Offset(r.range(-40, 40), r.range(-30, 30)));
    w.segs.addAll([
      SimSeg(14, 6, 3, raid, wobble: 1.2),
      SimSeg(22, 12, 6, flee, wobble: 0.6),
    ]);

    // ───────── Casualties ─────────
    void kill(SimArmy a, int i, double t) {
      a.fallT[i] = t;
      a.deadT[i] = t;
    }

    for (var k = 0; k < 6; k++) {
      kill(w, 3 + k * 7, 34.0 + k * 0.8); // Khuza‘a killed even inside the Haram
    }
    kill(m, fKurz, 208.5);
    kill(m, fKhunays, 209.0);
    for (var k = 0; k < 12; k++) {
      kill(q, 100 + k, 207.2 + k * 0.25);
    }
    m.graveSlot = List.generate(kFMuslims, (_) => Offset.zero);
    q.graveSlot = List.generate(kFQuraysh, (_) => Offset.zero);
    w.graveSlot = List.generate(kFRefugees, (_) => Offset.zero);
    mDeadSorted = (m.deadT.where((t) => t >= 0).toList()..sort());
    qDeadSorted = (q.deadT.where((t) => t >= 0).toList()..sort());

    idolFall = List.generate(360, (i) => FathGeo.idolFallTime(i, FathT.lapStart, FathT.lapDur));

    // ───────── The Prophet's light ─────────
    final k = FathGeo.kaaba;
    _prophetKeys = KeyPath([
      (9.0, FathGeo.mosque + const Offset(0, 14)),
      (96.0, FathGeo.mosque + const Offset(0, 14)),
      (101.0, const Offset(520, -392)),
      (106.0, const Offset(470, -320)),
      (112.0, FathGeo.rawdatKhakh),
      (124.0, const Offset(120, -150)),
      (148.0, const Offset(110, -154)),
      (156.0, const Offset(150, -70)),
      (164.0, const Offset(178, 20)),
      (172.0, const Offset(188, 120)),
      (178.0, const Offset(190, 170)),
      (186.0, const Offset(250, 40)),
      (194.0, const Offset(300, -205)),
      (202.0, const Offset(545, -196)),
      (209.0, const Offset(700, 60)),
      (214.0, FathGeo.prophetCamp),
      (222.0, FathGeo.prophetCamp),
      (231.0, const Offset(626, 300)),
      (237.0, const Offset(566, 346)),
      (240.4, k + const Offset(46, 0)),
      (262.0, k + const Offset(46, 0)),
      (264.5, FathGeo.kaabaDoor + const Offset(5, 0)),
      (267.0, k),
      (273.0, k),
      (275.0, FathGeo.kaabaDoor + const Offset(12, 0)),
      (312.0, FathGeo.kaabaDoor + const Offset(12, 0)),
      (318.0, FathGeo.safa + const Offset(0, -12)),
      (338.0, FathGeo.safa + const Offset(0, -12)),
      (348.0, const Offset(520, 440)),
    ]);

    _roles();
  }

  Offset prophetAt(double t) {
    if (t >= FathT.lapStart && t <= 262.0) {
      final th = 2 * math.pi * (t - FathT.lapStart) / FathT.lapDur;
      return FathGeo.kaaba + Offset(math.cos(th), math.sin(th)) * 46;
    }
    return _prophetKeys.at(t);
  }

  void _roles() {
    final k = FathGeo.kaaba;

    // ── The disguised nobles ride with Banu Bakr ──
    for (final id in [fSafwan, fIkrima]) {
      q.addKeyed(id, [
        (24.0, null), (29.0, FathGeo.watir + const Offset(26, 8)), (34.0, FathGeo.watir + const Offset(26, 8)), (44.0, const Offset(470, 440)),
      ], tRet: 48);
    }

    // ── Abu Sufyan's failed mission to Madinah ──
    q.addKeyed(fSufyan, [
      (40.0, null), (44.0, const Offset(540, 160)), (47.0, const Offset(555, -40)), (50.0, const Offset(540, -250)),
      (53.0, const Offset(500, -392)), (60.0, const Offset(500, -392)), (63.0, const Offset(540, -250)),
      (66.0, const Offset(555, -40)), (69.0, const Offset(540, 160)),
    ], tRet: 74);

    // ── Abu Sufyan, Hakim and Budayl scout the army ──
    q.addKeyed(fSufyan, [
      (108.0, null), (114.0, const Offset(540, 150)), (118.0, const Offset(545, -60)), (122.0, const Offset(420, -112)),
      (128.0, const Offset(292, -92)), (134.0, const Offset(284, -96)), (142.0, const Offset(116, -146)), (150.0, const Offset(116, -146)),
      (156.0, const Offset(250, -96)), (168.0, const Offset(258, -92)), (170.0, const Offset(300, -85)),
      (174.0, const Offset(540, -60)), (177.0, const Offset(540, 150)), (180.0, const Offset(500, 330)),
      (186.0, FathGeo.abuSufyanHouse + const Offset(6, 0)), (190.0, FathGeo.abuSufyanHouse + const Offset(6, 0)),
    ], tRet: 198);
    for (final id in [fHakim, fBudayl]) {
      final dx = id == fHakim ? 6.0 : -6.0;
      q.addKeyed(id, [
        (108.0, null), (114.0, const Offset(540, 150) + Offset(dx, 6)), (118.0, const Offset(545, -60) + Offset(dx, 6)),
        (122.0, const Offset(420, -112) + Offset(dx, 6)), (128.0, const Offset(296, -94) + Offset(dx, 6)),
        (150.0, const Offset(296, -94) + Offset(dx, 6)),
      ], tRet: 164);
    }
    m.addKeyed(fAbbas, [
      (122.0, null), (128.0, const Offset(288, -97)), (134.0, const Offset(282, -100)), (142.0, const Offset(120, -142)),
      (150.0, const Offset(120, -142)), (156.0, const Offset(244, -97)), (168.0, const Offset(252, -94)), (174.0, const Offset(246, -94)),
    ], tRet: 192);

    // ── The decoy squad to Batn Idam ──
    for (var i = fAbuQatada; i < fAbuQatada + 21; i++) {
      final off = Offset((i - fAbuQatada) * 2.2 - 22, (i % 3) * 3.0);
      m.addKeyed(i, [(70.0, null), (80.0, const Offset(700, -640) + off)], tRet: 126);
    }

    // ── 'Ali and al-Zubayr intercept Hatib's letter at Rawdat Khakh ──
    for (final e in [(fAli, 6.0), (fZubayr, -6.0)]) {
      m.addKeyed(e.$1, [
        (80.0, null), (86.0, const Offset(440, -304) + Offset(e.$2, 0)), (91.5, const Offset(412, -278) + Offset(e.$2, 0)),
        (96.0, const Offset(412, -278) + Offset(e.$2, 0)),
      ], tRet: 108);
    }

    // ── The squad at Khandama ──
    for (var i = 400; i < 600; i++) {
      final off = Offset(r2(i, 0) * 16 - 8, r2(i, 1) * 14 - 7);
      m.addKeyed(i, [(198.0, null), (205.0, const Offset(690, 640) + off), (208.0, const Offset(740, 612) + off), (211.0, const Offset(764, 602) + off)], tRet: 224);
    }
    m.addKeyed(fKurz, [(198.0, null), (204.0, const Offset(722, 692)), (207.0, const Offset(704, 652))]);
    m.addKeyed(fKhunays, [(198.0, null), (204.0, const Offset(730, 688)), (208.0, const Offset(710, 656))]);
    for (var i = 100; i < 160; i++) {
      final off = Offset(r2(i, 2) * 30 - 15, r2(i, 3) * 22 - 11);
      q.addKeyed(i, [
        (190.0, null), (199.0, const Offset(660, 540) + off), (204.0, FathGeo.khandama + off), (209.0, FathGeo.khandama + off),
        (213.0, const Offset(690, 640) + off),
      ], tRet: 232);
    }
    q.addKeyed(fIkrima, [
      (190.0, null), (204.0, FathGeo.khandama + const Offset(4, 6)), (209.0, FathGeo.khandama + const Offset(4, 6)),
      (213.0, const Offset(700, 700)), (222.0, const Offset(640, 940)),
    ]);
    q.addKeyed(fSafwan, [
      (190.0, null), (204.0, FathGeo.khandama + const Offset(-6, 2)), (209.0, FathGeo.khandama + const Offset(-6, 2)),
      (214.0, const Offset(690, 706)), (222.0, const Offset(400, 800)), (232.0, const Offset(-160, 780)),
    ]);
    q.addKeyed(fSuhayl, [
      (190.0, null), (206.0, FathGeo.khandama + const Offset(-2, -8)), (210.0, FathGeo.khandama + const Offset(-2, -8)),
      (216.0, const Offset(640, 560)),
    ], tRet: 232);

    // ── Bilal climbs the Ka'ba; the key goes back to 'Uthman ibn Talha ──
    m.addKeyed(fBilal, [
      (272.0, null), (276.0, k + const Offset(16, 4)), (278.0, k + const Offset(0, -2)), (289.0, k + const Offset(0, -2)),
      (293.0, k + const Offset(30, 10)),
    ], tRet: 304);
    q.addKeyed(fUthman, [(280.0, null), (285.0, FathGeo.kaabaDoor + const Offset(22, 4)), (292.0, FathGeo.kaabaDoor + const Offset(22, 4))], tRet: 300);
    q.addKeyed(fHind, [(312.0, null), (318.0, FathGeo.kaabaDoor + const Offset(26, 8))], tRet: 328);

    // ── Sorties to break the idols around Makkah ──
    final east = UhudRoute.from(const [Offset(600, 320), Offset(700, 172), Offset(900, 100), Offset(1260, 150)]);
    final west = UhudRoute.from(const [Offset(440, 300), Offset(300, 226), Offset(100, 175), Offset(-300, -100)]);
    final north = UhudRoute.from(const [Offset(540, 200), Offset(540, -60), Offset(300, -250), Offset(-250, -380)]);
    void sortie(int lead, int count, UhudRoute path, double t0, double dur) {
      for (var i = 0; i <= count; i++) {
        final id = lead + i;
        final delay = i * 0.12;
        final off = Offset(r2(id, 4) * 14 - 7, r2(id, 5) * 14 - 7);
        m.addFn(id, t0, 1e9, (t) {
          final x = ((t - t0 - delay) / dur).clamp(0.0, 1.0);
          final b = m.base(id, t);
          if (x <= 0) return b;
          final target = path.at(simEase(x) * path.length) + off;
          return Offset.lerp(b, target, simEase(x * 6))!;
        });
      }
    }

    sortie(fKhalid, 60, east, 326, 14);
    sortie(fAmrAs, 60, west, 326, 16);
    sortie(fSaadAshhali, 40, north, 326, 18);

    // ── Names ──
    tags.addAll(const [
      FTag(1, fSafwan, 'صفوان بن أمية (متنكرًا)', 'Safwan ibn Umayya (disguised)', 26, 36),
      FTag(1, fIkrima, 'عكرمة بن أبي جهل (متنكرًا)', '‘Ikrima ibn Abi Jahl (disguised)', 26, 36),
      FTag(1, fSufyan, 'أبو سفيان', 'Abu Sufyan', 46, 62),
      FTag(0, fAli, 'عليّ', '‘Ali', 82, 98),
      FTag(0, fZubayr, 'الزبير', 'al-Zubayr', 82, 98),
      FTag(0, fAbuQatada, 'أبو قتادة (التمويه)', 'Abu Qatada (the decoy)', 72, 84),
      FTag(0, fAbuRuhm, 'أبو رُهم الغفاري', 'Abu Ruhm al-Ghifari', 90, 102),
      FTag(1, fSufyan, 'أبو سفيان', 'Abu Sufyan', 118, 128),
      FTag(1, fHakim, 'حكيم بن حزام', 'Hakim ibn Hizam', 118, 128),
      FTag(1, fBudayl, 'بديل بن ورقاء', 'Budayl ibn Warqa’', 118, 128),
      FTag(0, fAbbas, 'العباس بن عبد المطلب', 'al-‘Abbas ibn ‘Abd al-Muttalib', 126, 146),
      FTag(1, fSufyan, 'أبو سفيان', 'Abu Sufyan', 158, 172),
      FTag(0, fSaad, 'سعد بن عبادة', 'Sa‘d ibn ‘Ubada', 194, 204),
      FTag(0, fQays, 'قيس بن سعد', 'Qays ibn Sa‘d', 200, 214),
      FTag(0, fAbuUbayda, 'أبو عبيدة بن الجراح', 'Abu ‘Ubayda ibn al-Jarrah', 208, 220),
      FTag(0, fZubayr, 'الزبير بن العوام', 'al-Zubayr ibn al-‘Awwam', 208, 222),
      FTag(0, fKhalid, 'خالد بن الوليد', 'Khalid ibn al-Walid', 202, 218),
      FTag(1, fIkrima, 'عكرمة', '‘Ikrima', 203, 214),
      FTag(1, fSafwan, 'صفوان', 'Safwan', 203, 214),
      FTag(1, fSuhayl, 'سهيل بن عمرو', 'Suhayl ibn ‘Amr', 203, 214),
      FTag(0, fKurz, 'كرز بن جابر', 'Kurz ibn Jabir', 203, 212),
      FTag(0, fKhunays, 'خنيس بن خالد', 'Khunays ibn Khalid', 203, 212),
      FTag(0, fBilal, 'بلال بن رباح', 'Bilal ibn Rabah', 274, 292),
      FTag(1, fUthman, 'عثمان بن طلحة', '‘Uthman ibn Talha', 283, 296),
      FTag(1, fHind, 'هند بنت عتبة', 'Hind bint ‘Utba', 316, 326),
      FTag(0, fAmrAs, 'عمرو بن العاص', '‘Amr ibn al-‘As', 328, 342),
      FTag(0, fKhalid, 'خالد بن الوليد', 'Khalid ibn al-Walid', 328, 342),
      FTag(0, fSaadAshhali, 'سعد بن زيد الأشهلي', 'Sa‘d ibn Zayd al-Ashhali', 328, 344),
    ]);

    // ── Impacts ──
    flashes.addAll([
      FFlash(16.0, FathGeo.watir + const Offset(-8, 2), 1.0),
      FFlash(17.6, FathGeo.watir + const Offset(10, -6), 1.0),
      FFlash(19.2, FathGeo.watir + const Offset(2, 10), 1.0),
      FFlash(34.2, FathGeo.kaaba + const Offset(-30, 14), 1.0),
      FFlash(35.8, FathGeo.kaaba + const Offset(26, -20), 1.0),
      FFlash(91.5, const Offset(412, -278), 1.4),
      FFlash(207.6, const Offset(764, 602), 1.2),
      FFlash(208.2, const Offset(740, 616), 1.1),
      FFlash(208.8, const Offset(706, 654), 1.2),
      FFlash(209.6, const Offset(770, 606), 1.2),
    ]);

    // ── Voices ──
    final mosque = FathGeo.mosque;
    shouts.addAll([
      FShout(45.0, 53.0, (t) => mosque + const Offset(0, -34), 'نُصرتَ يا عمرو بن سالم', 'You are aided, ‘Amr ibn Salim', 2),
      FShout(54.0, 62.0, (t) => FathGeo.ummHabiba + const Offset(0, -22), 'هو فراش رسول الله وأنت رجل مشرك نجس', 'This is the Messenger’s bed — and you are an unclean polytheist', 3),
      FShout(62.0, 69.0, (t) => mosque + const Offset(0, -34), 'صمتٌ… لم يجبه أحد', 'Silence — no one answers him', 2),
      FShout(66.0, 76.0, (t) => mosque + const Offset(0, -56), 'اللهم خذ العيون والأخبار عن قريش', 'O God, take the eyes and the news from Quraysh', 2),
      FShout(92.0, 99.0, (t) => const Offset(406, -296), 'اعتُرضت الرسالة!', 'The letter is intercepted!', 0),
      FShout(150.0, 156.0, (t) => const Offset(112, -178), 'أسلم أبو سفيان', 'Abu Sufyan accepts Islam', 2),
      FShout(156.0, 165.0, (t) => const Offset(112, -200), 'من دخل دار أبي سفيان فهو آمن', 'Whoever enters Abu Sufyan’s house is safe', 2),
      FShout(166.0, 174.0, (t) => const Offset(258, -116), 'ما لأحد بهؤلاء قِبل ولا طاقة!', 'No one can stand against these!', 1),
      FShout(177.0, 185.0, (t) => FathGeo.abuSufyanHouse + const Offset(0, -26), 'من أغلق بابه فهو آمن!', 'Whoever shuts his door is safe!', 1),
      FShout(195.0, 201.0, (t) => muslimPos(fSaad, t) + const Offset(0, -12), 'اليوم يوم الملحمة!', 'Today is the day of slaughter!', 3),
      FShout(201.0, 209.0, (t) => muslimPos(fQays, t) + const Offset(0, -12), 'بل اليوم يوم المرحمة!', 'No — today is the day of mercy!', 2),
      FShout(258.0, 268.0, (t) => k + const Offset(0, -50), 'جاء الحق وزهق الباطل', 'Truth has come, and falsehood has vanished', 2),
      FShout(277.0, 290.0, (t) => k + const Offset(0, -26), 'الله أكبر، الله أكبر', 'Allahu akbar, Allahu akbar', 2),
      FShout(284.0, 291.0, (t) => FathGeo.kaabaDoor + const Offset(18, -20), 'خذوها يا بني طلحة خالدةً تالدة', 'Take it, O sons of Talha — forever', 2),
      FShout(300.0, 307.0, (t) => FathGeo.kaabaDoor + const Offset(14, -18), 'ما تظنون أني فاعل بكم؟', 'What do you think I will do with you?', 2),
      FShout(305.0, 311.0, (t) => FathGeo.kaaba + const Offset(-6, 52), 'خيرًا، أخ كريم وابن أخ كريم', 'Good — a noble brother, a noble nephew', 1),
      FShout(310.0, 320.0, (t) => FathGeo.kaabaDoor + const Offset(14, -22), 'اذهبوا فأنتم الطلقاء', 'Go — you are free', 2),
    ]);
  }

  /// Tiny deterministic hash for per-soldier offsets.
  static double r2(int i, int k) {
    final x = math.sin(i * 12.9898 + k * 78.233) * 43758.5453;
    return x - x.floor();
  }

  // ─────────────────────── banners ───────────────────────
  /// The Ansar's banner: Sa‘d ibn ‘Ubada, then his son Qays.
  Offset? ansarBanner(double t) {
    if (t < 186 || t > 233) return null;
    if (t < 198) return muslimPos(fSaad, t);
    if (t < 202) {
      final x = simEase((t - 198) / 4);
      return Offset.lerp(muslimPos(fSaad, t), muslimPos(fQays, t), x)! + Offset(0, -math.sin(x * math.pi) * 8);
    }
    return muslimPos(fQays, t);
  }

  /// The Prophet's banner: carried by al-Zubayr, planted on al-Hujun.
  Offset? prophetBanner(double t) {
    if (t < 186) return null;
    if (t < 222) return muslimPos(fZubayr, t);
    return FathGeo.hujunFlag;
  }

  // ─────────────────────── counters ───────────────────────
  int martyrs(double t) => _count(mDeadSorted, t);
  int slain(double t) => _count(qDeadSorted, t);
  int idolsLeft(double t) {
    var n = 0;
    for (final f in idolFall) {
      if (f <= t) n++;
    }
    return 360 - n;
  }

  static int _count(List<double> sorted, double t) {
    var n = 0;
    for (final v in sorted) {
      if (v <= t) {
        n++;
      } else {
        break;
      }
    }
    return n;
  }

  // ─────────────────────── per frame ───────────────────────
  void fill(double t, FFrame f) {
    for (var i = 0; i < kFMuslims; i++) {
      _one(m, i, t, f.mPos, f.mSt, f.mAl);
    }
    for (var i = 0; i < kFQuraysh; i++) {
      _one(q, i, t, f.qPos, f.qSt, f.qAl);
    }
    for (var i = 0; i < kFRefugees; i++) {
      _one(w, i, t, f.wPos, f.wSt, f.wAl);
    }
  }

  Offset muslimPos(int i, double t) {
    _one(m, i, t, _tmp.mPos, _tmp.mSt, _tmp.mAl);
    return _tmp.mPos[i];
  }

  Offset meccanPos(int i, double t) {
    _one(q, i, t, _tmp.qPos, _tmp.qSt, _tmp.qAl);
    return _tmp.qPos[i];
  }

  void _one(SimArmy A, int i, double t, List<Offset> pos, List<int> st, List<double> al) {
    if (t < A.activeFrom) {
      st[i] = fHidden;
      al[i] = 0;
      return;
    }
    var tt = t;
    final ft = A.fallT[i];
    if (ft >= 0 && t > ft) tt = ft;
    final p = A.roleOrBase(i, tt);
    var alpha = simEase((t - A.activeFrom) / 1.6);
    var state = fAlive;
    if (A.deadT[i] >= 0 && t >= A.deadT[i]) state = fDead;
    const b = FathGeo.world;
    final edge = math.min(math.min(p.dx - b.left, b.right - p.dx), math.min(p.dy - b.top, b.bottom - p.dy));
    alpha *= (edge / 70).clamp(0.0, 1.0);
    pos[i] = p;
    st[i] = alpha <= 0.01 ? fHidden : state;
    al[i] = alpha;
  }
}
