import 'dart:math' as math;
import 'dart:ui';

import 'khandaq_geometry.dart';
import 'sim_core.dart';

/// Key times (seconds) of the Khandaq film.
class KhT {
  KhT._();
  static const double intro = 0, c1 = 9, c2 = 42, c3 = 92, c4 = 116, c5 = 152, c6 = 196, c7 = 236, c8 = 282, c9 = 318;
  static const double endCard = 342, total = 350;

  static const double digStart = 52, digEnd = 86;
  static const double amrFall = 180;

  /// Dug fraction of the trench (0 → 1) at time [t].
  static double dig(double t) => ((t - digStart) / (digEnd - digStart)).clamp(0.0, 1.0);

  /// Slow motion as 'Amr falls.
  static double paceAt(double t) {
    final k = simEase((t - 177) / 1.2) * (1 - simEase((t - 182) / 1.5));
    return 1 - 0.5 * k;
  }

  static double night(double t) =>
      simEase((t - 262) / 10) * (1 - simEase((t - 322) / 12)) * 0.82;
}

// One dot stands for two fighters.
const int kKMuslims = 1900; // 1500 men + 400 women & children (dots)
const int kKAhzab = 5000;
const int kKQurayza = 350;

const int kStHidden = 0, kStAlive = 1, kStDead = 2;

// Muslim roles
const int mkAli = 360, mkSaadMuadh = 500, mkSaadUbada = 501, mkHudhayfa = 620, mkSalman = 800;
const int mkZayd = 1200, mkSalama = 1201, mkIbnUmm = 1500;
// Ahzab roles
const int akAmr = 1, akIkrima = 2, akDirar = 3, akKhalid = 4, akSufyan = 150;
const int akUyayna = 2000, akHarith = 2001, akMisar = 2002, akNuaym = 2003;
const int akHuyayy = 4990, akSallam = 4991, akKinana = 4992;

class KhTag {
  final String ar, en;
  final int army; // 0 muslims, 1 ahzab, 2 qurayza
  final int index;
  final double t0, t1;
  const KhTag(this.army, this.index, this.ar, this.en, this.t0, this.t1);
}

class KhFlash {
  final double t;
  final Offset at;
  final double size;
  const KhFlash(this.t, this.at, [this.size = 1]);
}

class KhShout {
  final double t0, t1;
  final Offset Function(double) at;
  final String ar, en;
  final int kind; // 0 muslim, 1 ahzab, 2 gold, 3 alarm
  const KhShout(this.t0, this.t1, this.at, this.ar, this.en, this.kind);
}

class KhFrame {
  final List<Offset> mPos = List.filled(kKMuslims, Offset.zero);
  final List<int> mSt = List.filled(kKMuslims, 0);
  final List<double> mAl = List.filled(kKMuslims, 1);
  final List<Offset> aPos = List.filled(kKAhzab, Offset.zero);
  final List<int> aSt = List.filled(kKAhzab, 0);
  final List<double> aAl = List.filled(kKAhzab, 1);
  final List<Offset> zPos = List.filled(kKQurayza, Offset.zero);
  final List<int> zSt = List.filled(kKQurayza, 0);
  final List<double> zAl = List.filled(kKQurayza, 1);
}

class KhandaqSim {
  static KhandaqSim? _inst;
  static KhandaqSim get instance => _inst ??= KhandaqSim._();

  late final SimArmy m, a, z;
  late final List<int> mKind; // 0 line, 2 hypocrite, 3 civilian
  late final List<int> aKind; // 0 infantry, 1 cavalry
  late final List<int> aTribe; // 0 quraysh, 1 ghatafan & co.
  late final KeyPath prophet;
  late final List<double> mDeadSorted, aDeadSorted;
  final List<KhTag> tags = [];
  final List<KhFlash> flashes = [];
  final List<KhShout> shouts = [];
  final KhFrame _tmp = KhFrame();

  static const KeyPath messenger = KeyPath([
    (34.0, Offset(-30, 500)),
    (37.0, Offset(180, 590)),
    (40.0, Offset(380, 640)),
    (43.0, Offset(470, 652)),
  ]);

  /// Sectors of the trench where the cavalry tried to force a crossing.
  static const List<(double, double)> attempts = [(0.10, 124.0), (0.47, 132.0), (0.78, 140.0), (0.92, 147.0)];

  KhandaqSim._() {
    _build();
  }

  List<Offset> _disc(int n, Offset c, double rx, double ry, SimRng r) => List.generate(n, (_) {
        final rad = math.sqrt(r.next());
        final ang = r.range(0, 6.2832);
        return c + Offset(math.cos(ang) * rad * rx, math.sin(ang) * rad * ry);
      });

  void _build() {
    final r = SimRng(20261121);
    final along = KhandaqGeo.along;

    mKind = List.generate(kKMuslims, (i) => i >= 1500 ? 3 : (i >= 1460 ? 2 : 0));
    aKind = List.generate(kKAhzab, (i) => (i < 150 || (i >= 2000 && i < 2200)) ? 1 : 0);
    aTribe = List.generate(kKAhzab, (i) => i < 2000 ? 0 : 1);

    // ───────── Muslims (and the women & children in the forts) ─────────
    final cityCivil = _disc(400, KhandaqGeo.city, 190, 56, r);
    final mInit = List.generate(kKMuslims, (i) {
      if (i >= 1500) return cityCivil[i - 1500];
      return const Offset(500, 566) + Offset(r.range(-70, 70), r.range(-34, 34));
    });
    m = SimArmy(kKMuslims, 30, mInit, r);

    final digPos = List.generate(kKMuslims, (i) {
      if (i >= 1500) return cityCivil[i - 1500];
      return along(i / 1500.0, -(5 + r.range(0, 17)));
    });
    final armyRect = KhandaqGeo.armyCamp;
    final sitePos = List.generate(kKMuslims, (i) {
      if (i < 1000) return along(i / 1000.0, -(14 + r.range(0, 22)));
      if (i < 1460) return armyRect + Offset(r.range(-40, 40), r.range(-26, 26));
      if (i < 1500) return along(0.50 + (i - 1460) / 40.0 * 0.3, -(10 + r.range(0, 8)));
      final k = (i - 1500) % 5;
      return KhandaqGeo.atams[k] + Offset(r.range(-11, 11), r.range(-11, 11));
    });
    final hypPos = List.generate(kKMuslims, (i) {
      if (i >= 1460 && i < 1500) return const Offset(600, 572) + Offset(r.range(-40, 40), r.range(-20, 20));
      return sitePos[i];
    });
    final guardPos = List.generate(kKMuslims, (i) {
      if (i >= 1200 && i < 1450) {
        final k = i - 1200;
        final ang = 6.2832 * k / 250.0;
        return KhandaqGeo.city + Offset(math.cos(ang) * (205 + r.range(-8, 8)), math.sin(ang) * (82 + r.range(-6, 6)));
      }
      return hypPos[i];
    });
    m.segs.addAll([
      SimSeg(46, 6, 30, digPos, wobble: 0.9, byIndex: true),
      SimSeg(88, 6, 4, sitePos, wobble: 0.2),
      SimSeg(220, 8, 3, hypPos, wobble: 0.25),
      SimSeg(232, 8, 4, guardPos, wobble: 0.35),
    ]);

    // ───────── The coalition ─────────
    final aInit = List.generate(kKAhzab, (i) {
      if (i >= akHuyayy && i <= akKinana) return Offset(470 + (i - akHuyayy) * 14.0, -40);
      if (i < 2000) return Offset(-60 - r.range(0, 170), 150 + r.range(0, 90));
      return Offset(1070 + r.range(0, 200), 30 + r.range(0, 130));
    });
    a = SimArmy(kKAhzab, 9, aInit, r);
    final campQ = _disc(kKAhzab, KhandaqGeo.qurayshCamp, 128, 64, r);
    final campG = _disc(kKAhzab, KhandaqGeo.ghatafanCamp, 152, 60, r);
    final toCamp = List.generate(kKAhzab, (i) => i < 2000 ? campQ[i] : campG[i]);
    List<Offset> lines(double latMin, double latSpan) => List.generate(kKAhzab, (i) {
          final q = i < 2000;
          final p = q ? 0.02 + r.next() * 0.53 : 0.58 + r.next() * 0.41;
          final cav = aKind[i] == 1;
          return along(p, latMin + (cav ? 22 : 0) + r.range(0, latSpan));
        });
    final siege = lines(26, 36);
    final tight = lines(14, 30);
    final huddle = List.generate(kKAhzab, (i) {
      final c = i < 2000 ? KhandaqGeo.qurayshCamp : KhandaqGeo.ghatafanCamp;
      final w = i < 2000 ? 112.0 : 138.0;
      return c + Offset(r.range(-w, w), r.range(-52, 52));
    });
    final leave = List.generate(kKAhzab, (i) {
      if (i < 2000) return Offset(-260 - r.range(0, 120), 130 + r.range(0, 120));
      return Offset(1290 + r.range(0, 120), 30 + r.range(0, 130));
    });
    a.segs.addAll([
      SimSeg(24, 16, 8, toCamp, wobble: 0.5),
      SimSeg(94, 12, 5, siege, wobble: 0.3),
      SimSeg(116, 6, 3, tight, wobble: 0.7),
      SimSeg(282, 12, 6, huddle, wobble: 1.8),
      SimSeg(316, 16, 8, leave, wobble: 0.4),
    ]);

    // ───────── Banu Qurayza ─────────
    final zInit = _disc(kKQurayza, KhandaqGeo.qurayza, 62, 30, r);
    z = SimArmy(kKQurayza, 196, zInit, r);
    final zWall = List.generate(kKQurayza, (i) {
      final ang = 6.2832 * i / kKQurayza;
      return KhandaqGeo.qurayza + Offset(math.cos(ang) * (58 + r.range(-6, 6)), math.sin(ang) * (34 + r.range(-4, 4)));
    });
    final zCalm = _disc(kKQurayza, KhandaqGeo.qurayza, 52, 26, r);
    z.segs.addAll([
      SimSeg(196, 10, 4, zWall, wobble: 0.9),
      SimSeg(262, 10, 3, zCalm, wobble: 0.3),
    ]);

    // ───────── Casualties: 6 martyrs, 4 of the Ahzab ─────────
    void kill(SimArmy army, int i, double t) {
      army.fallT[i] = t;
      army.deadT[i] = t;
    }

    kill(a, akAmr, KhT.amrFall);
    final cavPool = [for (var i = 20; i < 110; i++) i];
    r.shuffle(cavPool);
    for (var k = 0; k < 3; k++) {
      kill(a, cavPool[k], [138.0, 144.0, 202.0][k]);
    }
    final mPool = [for (var i = 100; i < 1000; i++) if (i != mkAli && i != mkHudhayfa && i != mkSalman && i != mkSaadMuadh && i != mkSaadUbada) i];
    r.shuffle(mPool);
    for (var k = 0; k < 6; k++) {
      kill(m, mPool[k], [130.0, 141.0, 147.0, 205.0, 258.0, 266.0][k]);
    }
    m.graveSlot = List.generate(kKMuslims, (_) => Offset.zero);
    a.graveSlot = List.generate(kKAhzab, (_) => Offset.zero);
    z.graveSlot = List.generate(kKQurayza, (_) => Offset.zero);
    mDeadSorted = (m.deadT.where((t) => t >= 0).toList()..sort());
    aDeadSorted = (a.deadT.where((t) => t >= 0).toList()..sort());

    // ───────── The Prophet's light marker ─────────
    final pk = <(double, Offset)>[
      (30.0, const Offset(505, 572)),
      (46.0, const Offset(505, 566)),
      (51.0, along(0, -14)),
    ];
    for (var k = 1; k <= 20; k++) {
      pk.add((52.0 + 34.0 * k / 20, along(k / 20.0, -(14.0 + (k.isEven ? -3.0 : 3.0)))));
    }
    pk.addAll([
      (93.0, KhandaqGeo.armyCamp + const Offset(0, 8)),
      (332.0, KhandaqGeo.armyCamp + const Offset(0, 8)),
      (338.0, const Offset(500, 276)),
      (350.0, const Offset(500, 268)),
    ]);
    prophet = KeyPath(pk);

    _roles();
  }

  Offset _mb(int i, double t) => m.base(i, t);
  Offset _ab(int i, double t) => a.base(i, t);

  void _roles() {
    final along = KhandaqGeo.along;

    // ── The Banu al-Nadir delegation: Khaybar → Makkah → the tribes of Najd ──
    for (var k = 0; k < 3; k++) {
      final id = akHuyayy + k;
      final off = Offset(k * 9.0 - 9, k.isEven ? 4.0 : -4.0);
      a.addKeyed(id, [
        (9.0, null),
        (14.0, const Offset(330, 60) + off),
        (19.0, const Offset(90, 120) + off),
        (22.0, const Offset(-20, 165) + off),
        (27.0, const Offset(120, 135) + off),
        (33.0, const Offset(470, 26) + off),
        (38.0, const Offset(900, 70) + off),
        (42.0, const Offset(832, 104) + off),
      ], tRet: 52);
    }

    // ── Cavalry rushes at the trench: four attempts ──
    final cavQ = [for (var i = 10; i < 110; i++) i];
    final cavG = [for (var i = 2010; i < 2110; i++) i];
    for (var g = 0; g < attempts.length; g++) {
      final p = attempts[g].$1, t0 = attempts[g].$2;
      final ids = g < 2 ? cavQ : cavG;
      final base = (g % 2) * 50;
      for (var k = 0; k < 25; k++) {
        final id = ids[base + k * 2];
        if (a.deadT[id] >= 0) continue;
        final lat = 3 + (k % 5) * 2.0;
        final on = along((p + (k - 12) * 1.6 / 600.0).clamp(0.0, 1.0), lat);
        a.addKeyed(id, [(t0, null), (t0 + 2.2, on), (t0 + 3.2, on + Offset((k % 3) - 1.0, 1.5))], tRet: t0 + 7.2);
      }
    }

    // ── 'Amr, Ikrima and Dirar jump the trench at its narrowest point ──
    const land = Offset(342, 292);
    const duel = Offset(374, 297);
    a.addKeyed(akAmr, [
      (152.0, null), (156.0, const Offset(330, 198)), (158.4, const Offset(334, 230)),
      (159.6, const Offset(338, 262)), (160.6, land), (164.0, duel + const Offset(8, 0)),
      (178.0, duel + const Offset(8, 0)), (180.0, duel + const Offset(9, 0.5)),
    ]);
    a.addKeyed(akIkrima, [
      (152.5, null), (156.5, const Offset(326, 202)), (158.8, const Offset(330, 232)),
      (160.0, const Offset(334, 262)), (161.0, land + const Offset(-6, 3)), (178.0, land + const Offset(-6, 3)),
      (180.5, const Offset(336, 262)), (181.6, const Offset(332, 232)), (183.5, const Offset(326, 202)),
    ], tRet: 192);
    a.addKeyed(akDirar, [
      (153.0, null), (157.0, const Offset(344, 200)), (159.2, const Offset(340, 232)),
      (160.4, const Offset(342, 262)), (161.4, land + const Offset(4, 5)), (178.5, land + const Offset(4, 5)),
      (181.0, const Offset(344, 262)), (182.2, const Offset(340, 232)), (184.0, const Offset(344, 204)),
    ], tRet: 193);

    // ── 'Ali answers the challenge ──
    m.addKeyed(mkAli, [
      (164.0, null), (169.0, duel + const Offset(-8, 0)), (176.0, duel + const Offset(-8, 0)),
      (180.0, duel + const Offset(-8.5, 0)), (186.0, duel + const Offset(-8, 0.5)),
    ], tRet: 194);

    // ── Huyayy ibn Akhtab slips into the forts of Banu Qurayza ──
    a.addKeyed(akHuyayy, [
      (196.0, null), (200.0, const Offset(700, 206)), (204.0, const Offset(905, 300)), (208.0, const Offset(932, 520)),
      (211.0, const Offset(860, 606)), (214.0, KhandaqGeo.qurayza + const Offset(-14, -8)),
      (224.0, KhandaqGeo.qurayza + const Offset(-14, -8)),
    ], tRet: 238);

    // ── The two Sa‘ds consult with the Prophet ──
    for (final e in [(mkSaadMuadh, -9.0), (mkSaadUbada, 9.0)]) {
      m.addKeyed(e.$1, [(240.0, null), (245.0, KhandaqGeo.armyCamp + Offset(e.$2, 22)), (253.0, KhandaqGeo.armyCamp + Offset(e.$2, 22))], tRet: 259);
    }

    // ── Nu‘aym ibn Mas‘ud: the Muslim spy within the coalition ──
    a.addKeyed(akNuaym, [
      (250.0, null), (253.0, const Offset(700, 258)), (256.0, const Offset(560, 296)), (258.0, KhandaqGeo.armyCamp + const Offset(-2, 18)),
      (262.0, KhandaqGeo.armyCamp + const Offset(-2, 18)), (266.0, const Offset(610, 420)), (270.0, const Offset(745, 478)),
      (273.0, KhandaqGeo.qurayza + const Offset(-24, -22)), (276.0, KhandaqGeo.qurayza + const Offset(-24, -22)),
      (280.0, const Offset(756, 430)), (283.0, const Offset(780, 266)),
    ], tRet: 296);

    // ── Hudhayfa ibn al-Yaman creeps into the enemy camp ──
    m.addKeyed(mkHudhayfa, [
      (294.0, null), (297.0, KhandaqGeo.hudhayfaCross + const Offset(0, 8)), (299.0, KhandaqGeo.hudhayfaCross + const Offset(-2, -8)),
      (302.0, const Offset(420, 204)), (305.0, const Offset(300, 172)), (308.0, const Offset(222, 150)),
      (312.0, const Offset(222, 150)), (315.0, const Offset(300, 174)), (318.0, const Offset(420, 208)),
      (321.0, KhandaqGeo.hudhayfaCross + const Offset(0, -8)), (323.0, KhandaqGeo.hudhayfaCross + const Offset(0, 14)),
    ], tRet: 330);

    // ── Abu Sufyan: 'Depart — I am departing!' ──
    a.addKeyed(akSufyan, [
      (298.0, null), (302.0, const Offset(206, 144)), (311.0, const Offset(206, 144)),
      (316.0, const Offset(150, 158)), (326.0, const Offset(-130, 172)),
    ]);

    // ── Names (names only, never figures) ──
    tags.addAll(const [
      KhTag(1, akHuyayy, 'حيي بن أخطب', 'Huyayy ibn Akhtab', 12, 30),
      KhTag(1, akSallam, 'سلام بن أبي الحقيق', 'Sallam ibn Abi al-Huqayq', 12, 30),
      KhTag(1, akKinana, 'كنانة بن الربيع', 'Kinana ibn al-Rabi‘', 12, 30),
      KhTag(1, akSufyan, 'أبو سفيان', 'Abu Sufyan', 36, 50),
      KhTag(1, akUyayna, 'عيينة بن حصن', 'Uyayna ibn Hisn', 36, 50),
      KhTag(1, akHarith, 'الحارث بن عوف', 'al-Harith ibn ‘Awf', 36, 50),
      KhTag(1, akMisar, 'مسعر بن رخيلة', 'Mis‘ar ibn Rukhayla', 36, 50),
      KhTag(0, mkSalman, 'سلمان الفارسي', 'Salman al-Farisi', 56, 72),
      KhTag(0, mkIbnUmm, 'ابن أم مكتوم', 'Ibn Umm Maktum', 95, 110),
      KhTag(1, akKhalid, 'خالد بن الوليد', 'Khalid ibn al-Walid', 138, 150),
      KhTag(1, akIkrima, 'عكرمة بن أبي جهل', 'Ikrima ibn Abi Jahl', 152, 168),
      KhTag(1, akDirar, 'ضرار بن الخطاب', 'Dirar ibn al-Khattab', 152, 168),
      KhTag(1, akAmr, 'عمرو بن عبد ودّ', '‘Amr ibn ‘Abd Wudd', 156, 186),
      KhTag(0, mkAli, 'عليّ بن أبي طالب', '‘Ali ibn Abi Talib', 165, 190),
      KhTag(1, akHuyayy, 'حيي بن أخطب', 'Huyayy ibn Akhtab', 199, 216),
      KhTag(0, mkZayd, 'زيد بن حارثة', 'Zayd ibn Haritha', 232, 248),
      KhTag(0, mkSalama, 'سلمة بن أسلم', 'Salama ibn Aslam', 232, 248),
      KhTag(0, mkSaadMuadh, 'سعد بن معاذ', 'Sa‘d ibn Mu‘adh', 242, 256),
      KhTag(0, mkSaadUbada, 'سعد بن عبادة', 'Sa‘d ibn ‘Ubada', 242, 256),
      KhTag(1, akNuaym, 'نعيم بن مسعود', 'Nu‘aym ibn Mas‘ud', 250, 284),
      KhTag(0, mkHudhayfa, 'حذيفة بن اليمان', 'Hudhayfa ibn al-Yaman', 294, 326),
      KhTag(1, akSufyan, 'أبو سفيان', 'Abu Sufyan', 300, 318),
    ]);

    // ── Impacts ──
    for (final at in attempts) {
      flashes.add(KhFlash(at.$2 + 2.3, along(at.$1, 2), 1.3));
      flashes.add(KhFlash(at.$2 + 2.9, along(at.$1 + 0.012, 3), 1.0));
    }
    flashes.addAll([
      const KhFlash(172.5, Offset(366, 297), 1.2),
      const KhFlash(174.2, Offset(368, 296), 1.2),
      const KhFlash(175.9, Offset(369, 298), 1.3),
      const KhFlash(177.6, Offset(370, 297), 1.4),
      const KhFlash(180.0, Offset(373, 297), 2.4),
      KhFlash(205.0, KhandaqGeo.qurayza + const Offset(0, -20), 1.8),
    ]);

    // ── Cries across the trench ──
    shouts.addAll([
      KhShout(108.0, 116.0, (t) => along(0.50, 22), 'إنها لمكيدة ما كانت العرب تكيدها!', 'A stratagem the Arabs have never used!', 1),
      KhShout(148.0, 156.0, (t) => KhandaqGeo.narrowPoint + const Offset(0, -14), 'هنا أضيق نقطة!', 'The narrowest point!', 1),
      KhShout(164.0, 172.0, (t) => duel + const Offset(8, -14), 'من يبارز؟!', 'Who will duel?', 1),
      KhShout(204.5, 212.0, (t) => KhandaqGeo.qurayza + const Offset(0, -34), 'نقضتُ العهد!', 'I tear up the pact!', 3),
      KhShout(221.0, 229.0, (t) => const Offset(600, 556), 'بيوتنا عورة!', 'Our houses are exposed!', 3),
      KhShout(231.0, 238.0, (t) => KhandaqGeo.city + const Offset(-120, -92), 'الله أكبر!', 'Allahu akbar!', 0),
      KhShout(238.0, 245.0, (t) => KhandaqGeo.city + const Offset(110, -96), 'الله أكبر!', 'Allahu akbar!', 0),
      KhShout(250.0, 257.0, (t) => prophet.at(t) + const Offset(-6, 26), 'مرني بما شئت', 'Command me as you wish', 0),
      KhShout(255.0, 262.0, (t) => prophet.at(t) + const Offset(0, -18), 'الحرب خدعة', 'War is deception', 2),
      KhShout(300.0, 308.0, (t) => ahzabPos(akSufyan, t) + const Offset(0, -14), 'ما أصبحتم بدار مقام!', 'This is no place to stay!', 1),
      KhShout(309.0, 316.0, (t) => const Offset(206, 128), 'ارتحلوا فإني مرتحل!', 'Depart — I am departing!', 1),
    ]);
  }

  // ─────────────────────── public API ───────────────────────
  Offset prophetAt(double t) => prophet.at(t);

  /// Muslim fighters (the dots are doubled; women & children are not counted).
  int muslimsNow(double t) => t < 30 ? 0 : 3000 - _count(mDeadSorted, t);
  int ahzabNow(double t) => t < 24 ? 0 : 10000 - _count(aDeadSorted, t);
  int martyrs(double t) => _count(mDeadSorted, t);
  int slain(double t) => _count(aDeadSorted, t);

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

  void fill(double t, KhFrame f) {
    for (var i = 0; i < kKMuslims; i++) {
      _one(m, i, t, f.mPos, f.mSt, f.mAl, 0);
    }
    for (var i = 0; i < kKAhzab; i++) {
      _one(a, i, t, f.aPos, f.aSt, f.aAl, 1);
    }
    for (var i = 0; i < kKQurayza; i++) {
      _one(z, i, t, f.zPos, f.zSt, f.zAl, 2);
    }
  }

  Offset muslimPos(int i, double t) {
    _one(m, i, t, _tmp.mPos, _tmp.mSt, _tmp.mAl, 0);
    return _tmp.mPos[i];
  }

  Offset ahzabPos(int i, double t) {
    _one(a, i, t, _tmp.aPos, _tmp.aSt, _tmp.aAl, 1);
    return _tmp.aPos[i];
  }

  Offset muslimBase(int i, double t) => m.base(i, t);
  Offset ahzabBase(int i, double t) => a.base(i, t);

  void _one(SimArmy A, int i, double t, List<Offset> pos, List<int> st, List<double> al, int which) {
    if (t < A.activeFrom) {
      st[i] = kStHidden;
      al[i] = 0;
      return;
    }
    var tt = t;
    final ft = A.fallT[i];
    if (ft >= 0 && t > ft) tt = ft;
    var p = A.roleOrBase(i, tt);
    var alpha = simEase((t - A.activeFrom) / 1.6);
    var state = kStAlive;

    if (which == 0 && i >= 1500) alpha *= simEase((t - 60) / 3); // women and children come to the forts
    if (which == 1) {
      // the camps shiver in the wind
      final g = simEase((t - 282) / 4) * (1 - simEase((t - 316) / 3)) * 0.6;
      if (g > 0) p += Offset(math.sin(t * A.f1[i] * 2 + A.ph1[i]), math.cos(t * A.f2[i] * 2 + A.ph2[i])) * g;
    }
    if (A.deadT[i] >= 0 && t >= A.deadT[i]) state = kStDead;

    final edge = math.min(math.min(p.dx + 6, 1030 - p.dx), math.min(p.dy + 6, 771 - p.dy));
    alpha *= (edge / 44).clamp(0.0, 1.0);
    pos[i] = p;
    st[i] = alpha <= 0.01 ? kStHidden : state;
    al[i] = alpha;
  }
}
