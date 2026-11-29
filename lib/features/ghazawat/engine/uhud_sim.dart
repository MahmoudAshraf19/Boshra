import 'dart:math' as math;
import 'dart:ui';

import 'sim_core.dart';
import 'uhud_geometry.dart';

/// Key times (seconds) of the Uhud film.
class UhudT {
  UhudT._();
  static const double intro = 0, c1 = 9, c2 = 34, c3 = 80, c4 = 112, c5 = 142, c6 = 172, c7 = 204, c8 = 240, c9 = 270;
  static const double endCard = 318, total = 326;

  static const double hamzaFall = 188, musabFall = 198, handhalaFall = 177.5;

  /// Playback pace: the film slows down while Hamza falls.
  static double paceAt(double t) {
    final k = simEase((t - 182.5) / 1.5) * (1 - simEase((t - 191) / 2));
    return 1 - 0.62 * k;
  }

  static double night(double t) => 0; // (reserved)
}

const int kUMuslims = 1000;
const int kUQuraysh = 3000;
const int kUMartyrs = 70;
const int kUSlain = 22;

const int uStHidden = 0, uStAlive = 1, uStDead = 2, uStWounded = 4;

// Muslim roles
const int mHamza = 1, mAli = 2, mAbuDujana = 3, mMusab = 4, mZubayr = 5, mMundhir = 6, mTalha = 7, mSad = 8;
const int mNusayba = 9, mAnas = 10, mUmar = 11, mKab = 12, mAsim = 13, mHandhala = 14, mYaman = 15;
const int mIbnJubayr = 690;
// Quraysh roles
const int qSufyan = 0, qTalha = 1, qUthman = 6, qAbuSad = 7, qB8 = 8, qB9 = 9, qIbnQamia = 10, qUtba = 11;
const int qWahshi = 4, qKhalid = 2780, qIkrima = 2880, qHind = 2985, qAmra = 2986;

class UhudTag {
  final String ar, en;
  final bool muslim;
  final int index;
  final double t0, t1;
  const UhudTag(this.muslim, this.index, this.ar, this.en, this.t0, this.t1);
}

class UhudFlash {
  final double t;
  final Offset at;
  final double size;
  const UhudFlash(this.t, this.at, [this.size = 1]);
}

class UhudShout {
  final double t0, t1;
  final Offset Function(double) at;
  final String ar, en;
  final int kind; // 0 muslim, 1 quraysh, 2 gold, 3 alarm
  const UhudShout(this.t0, this.t1, this.at, this.ar, this.en, this.kind);
}

class UhudFrame {
  final List<Offset> mPos = List.filled(kUMuslims, Offset.zero);
  final List<int> mSt = List.filled(kUMuslims, 0);
  final List<double> mAl = List.filled(kUMuslims, 1);
  final List<Offset> qPos = List.filled(kUQuraysh, Offset.zero);
  final List<int> qSt = List.filled(kUQuraysh, 0);
  final List<double> qAl = List.filled(kUQuraysh, 1);
}

class UhudSim {
  static UhudSim? _inst;
  static UhudSim get instance => _inst ??= UhudSim._();

  late final SimArmy m;
  late final SimArmy q;
  final List<UhudTag> tags = [];
  final List<UhudFlash> flashes = [];
  final List<UhudShout> shouts = [];
  late final List<int> mKind; // 0 line, 1 archer, 2 hypocrite
  late final List<int> qKind; // 0 infantry, 1 cavalry, 2 woman
  late final List<double> mDeadSorted, qDeadSorted;
  final List<int> climbers = [for (var i = 100; i < 180; i++) i];
  final List<int> khalidCav = [for (var i = qKhalid; i < qKhalid + 100; i++) i];
  final List<int> guards = [for (var i = 20; i < 28; i++) i];
  final List<int> stoners = [for (var i = 30; i < 42; i++) i];
  final UhudFrame _tmp = UhudFrame();

  static const KeyPath prophet = KeyPath([
    (22.0, Offset(945, 690)),
    (46.0, Offset(942, 688)),
    (63.0, Offset(852, 524)),
    (77.0, Offset(846, 404)),
    (91.0, Offset(604, 326)),
    (103.0, Offset(531, 285)),
    (166.0, Offset(531, 285)),
    (176.0, Offset(548, 300)),
    (204.0, Offset(556, 312)),
    (212.0, Offset(592, 312)),
    (224.0, Offset(690, 302)),
    (234.0, Offset(772, 320)),
    (242.0, Offset(800, 336)),
    (246.0, Offset(806, 318)),
    (276.0, Offset(806, 318)),
    (284.0, Offset(720, 380)),
    (290.0, Offset(658, 418)),
    (306.0, Offset(658, 418)),
    (312.0, Offset(560, 360)),
    (326.0, Offset(1010, 760)),
  ]);

  static const KeyPath messenger = KeyPath([
    (23.0, Offset(76, 676)),
    (27.0, Offset(250, 702)),
    (30.0, Offset(520, 738)),
    (32.0, Offset(780, 722)),
    (34.0, Offset(944, 696)),
  ]);

  static const KeyPath _khalidPath = KeyPath([
    (126.0, Offset(496, 440)),
    (128.0, Offset(468, 453)),
    (129.6, Offset(468, 453)),
    (131.6, Offset(496, 440)),
    (133.0, Offset(496, 440)),
    (135.0, Offset(466, 455)),
    (136.4, Offset(466, 455)),
    (138.4, Offset(496, 440)),
    (139.6, Offset(496, 440)),
    (141.6, Offset(464, 457)),
    (142.8, Offset(464, 457)),
    (144.8, Offset(496, 440)),
    (150.0, Offset(496, 440)),
    (154.0, Offset(430, 470)),
    (158.0, Offset(335, 480)),
    (160.0, Offset(316, 432)),
    (162.5, Offset(328, 382)),
    (165.0, Offset(376, 340)),
    (167.5, Offset(446, 311)),
    (170.0, Offset(545, 325)),
    (176.0, Offset(552, 330)),
  ]);

  UhudSim._() {
    _build();
  }

  // ─────────────────────── helpers ───────────────────────
  List<Offset> _disc(int n, Offset c, double rx, double ry, SimRng r) => List.generate(n, (_) {
        final rad = math.sqrt(r.next());
        final ang = r.range(0, 6.2832);
        return c + Offset(math.cos(ang) * rad * rx, math.sin(ang) * rad * ry);
      });

  List<Offset> _ell(int n, Offset c, double ru, double ra, SimRng r) => List.generate(n, (_) {
        final rad = math.sqrt(r.next());
        final ang = r.range(0, 6.2832);
        return c + UhudGeo.u * (math.cos(ang) * rad * ru) + UhudGeo.a * (math.sin(ang) * rad * ra);
      });

  /// Slot (rank) for each id in [ids], with a few ids pinned to chosen (row, col).
  Map<int, int> _slots(List<int> ids, int cols, Map<int, (int, int)> special, SimRng r) {
    final order = List<int>.generate(ids.length, (i) => i);
    r.shuffle(order);
    final slotOf = <int, int>{};
    final holder = <int, int>{};
    for (var k = 0; k < ids.length; k++) {
      slotOf[ids[k]] = order[k];
      holder[order[k]] = ids[k];
    }
    special.forEach((who, rc) {
      final want = rc.$1 * cols + rc.$2;
      if (want >= ids.length || !slotOf.containsKey(who)) return;
      final other = holder[want]!;
      final mine = slotOf[who]!;
      slotOf[other] = mine;
      holder[mine] = other;
      slotOf[who] = want;
      holder[want] = who;
    });
    return slotOf;
  }

  Offset _slotPos(int slot, int cols, double sp, double frontS, double latCenter, bool muslim, Offset jit) {
    final row = slot ~/ cols, col = slot % cols;
    final l = latCenter + (col - (cols - 1) / 2) * sp;
    final d = row * sp;
    final s = muslim ? frontS - d : frontS + d;
    return UhudGeo.p(s, l) + jit;
  }

  // ─────────────────────── build ───────────────────────
  void _build() {
    final r = SimRng(20261120);
    final P = UhudGeo.p;

    mKind = List.generate(kUMuslims, (i) => i >= 700 ? 2 : (i >= 650 ? 1 : 0));
    qKind = List.generate(kUQuraysh, (i) => i >= 2985 ? 2 : (i >= 2780 && i < 2980 ? 1 : 0));

    // ───────── Muslims ─────────
    final mInit = List.generate(kUMuslims, (_) => UhudGeo.madinah + Offset(r.range(-34, 34), r.range(-30, 30)));
    m = SimArmy(kUMuslims, 22, mInit, r);
    final mainIds = [for (var i = 0; i < 650; i++) i];
    final mSlot = _slots(mainIds, 60, {
      mHamza: (0, 24), mAli: (0, 30), mAbuDujana: (0, 40), mMusab: (1, 30), mZubayr: (0, 1), mMundhir: (0, 58),
      mAsim: (0, 34), mHandhala: (1, 44), mYaman: (3, 10),
    }, r);
    final mJit = List.generate(kUMuslims, (_) => Offset(r.range(-0.6, 0.6), r.range(-0.6, 0.6)));
    List<Offset> mLine(double frontS) => List.generate(kUMuslims, (i) {
          if (i >= 700) return UhudGeo.madinah + Offset(r.range(-30, 30), r.range(-26, 26));
          if (i >= 650) {
            final k = (i - 650) / 49.0;
            return Offset(352 + k * 150, 482 - 14 * math.sin(k * math.pi) + r.range(-1.5, 1.5));
          }
          return _slotPos(mSlot[i]!, 60, 3.6, frontS, 4, true, mJit[i]);
        });
    final shawt = _disc(kUMuslims, const Offset(852, 520), 34, 30, r);
    final orchards = List.generate(kUMuslims, (i) =>
        i >= 700 ? UhudGeo.madinah + Offset(r.range(-30, 30), r.range(-26, 26)) : const Offset(845, 402) + Offset(r.range(-40, 40), r.range(-34, 34)));
    final arrive = List.generate(kUMuslims, (i) =>
        i >= 700 ? UhudGeo.madinah + Offset(r.range(-30, 30), r.range(-26, 26)) : const Offset(600, 322) + Offset(r.range(-45, 45), r.range(-26, 26)));
    final line0 = mLine(-62);
    final line1 = mLine(5);
    final loot = List.generate(kUMuslims, (i) {
      if (i >= 700) return line0[i];
      if (i >= 650 && i < 690) return const Offset(700, 505) + Offset(r.range(-60, 60), r.range(-34, 34));
      if (i >= 690) return line0[i];
      return P(36, 10) + Offset(r.range(-72, 72), r.range(-100, 100));
    });
    final mass = List.generate(kUMuslims, (i) {
      if (i >= 700 || i >= 690) return loot[i];
      return const Offset(592, 346) + Offset(r.range(-72, 72), r.range(-58, 58));
    });
    final scatter = List.generate(kUMuslims, (i) {
      if (i >= 690) return mass[i];
      return const Offset(575, 322) + Offset(r.range(-120, 120), r.range(-40, 40));
    });
    final rally = List.generate(kUMuslims, (i) {
      if (i >= 690) return mass[i];
      return UhudGeo.glenGate + Offset(r.range(-55, 45), r.range(-30, 40));
    });
    final fieldGather = List.generate(kUMuslims, (i) {
      if (i >= 690) return mass[i];
      return UhudGeo.graves + Offset(r.range(-80, 80), r.range(-55, 55));
    });
    final march = List.generate(kUMuslims, (i) {
      if (i >= 690) return mass[i];
      return Offset(1090 + r.range(-30, 30), 800 + r.range(-30, 30));
    });
    m.segs.addAll([
      SimSeg(46, 12, 5, shawt, wobble: 0.35, byIndex: true),
      SimSeg(64, 10, 3, orchards, wobble: 0.3),
      SimSeg(78, 9, 4, arrive, wobble: 0.3),
      SimSeg(92, 8, 3, line0, wobble: 0.12),
      SimSeg(134, 6, 1, line1, wobble: 0.9),
      SimSeg(146, 8, 3, loot, wobble: 0.9),
      SimSeg(162, 8, 3, mass, wobble: 1.4),
      SimSeg(204, 8, 3, scatter, wobble: 1.6),
      SimSeg(242, 10, 5, rally, wobble: 0.5),
      SimSeg(272, 10, 4, fieldGather, wobble: 0.25),
      SimSeg(306, 12, 5, march, wobble: 0.2),
    ]);

    // ───────── Quraysh ─────────
    final qInit = List.generate(kUQuraysh, (i) => Offset(-30 - (i / 3000) * 190, 690 + r.range(-6, 50)));
    q = SimArmy(kUQuraysh, 9, qInit, r);
    final qInf = [for (var i = 0; i < 2780; i++) i, for (var i = 2980; i < 2985; i++) i];
    final qSlot = _slots(qInf, 80, {
      qTalha: (0, 40), qUthman: (0, 41), qAbuSad: (1, 40), qB8: (1, 41), qB9: (2, 40), qSufyan: (14, 40),
      qWahshi: (20, 50), qIbnQamia: (6, 30), qUtba: (3, 44),
    }, r);
    final qJit = List.generate(kUQuraysh, (_) => Offset(r.range(-0.6, 0.6), r.range(-0.6, 0.6)));
    List<Offset> qForm() => List.generate(kUQuraysh, (i) {
          if (i >= 2985) return P(190, 80) + Offset(r.range(-26, 26), r.range(-16, 16));
          if (i >= 2780 && i < 2980) {
            final khalid = i < 2880;
            final c = khalid ? P(48, -92) : P(48, 252);
            return c + Offset(r.range(-30, 30), r.range(-24, 24));
          }
          return _slotPos(qSlot[i]!, 80, 3.6, 40, 80, false, qJit[i]);
        });
    final wadi = List.generate(kUQuraysh, (_) => const Offset(520, 668) + Offset(r.range(-70, 70), r.range(-26, 26)));
    final camp = _ell(kUQuraysh, UhudGeo.qurayshCamp, 62, 190, r);
    final formQ = qForm();
    final flee = List.generate(kUQuraysh, (i) {
      if (qKind[i] == 1 && i < 2880) return formQ[i];
      return const Offset(650, 590) + Offset(r.range(-110, 110), r.range(-70, 70));
    });
    final crowd = List.generate(kUQuraysh, (i) {
      if (qKind[i] == 1 && i < 2880) return const Offset(560, 330) + Offset(r.range(-70, 70), r.range(-30, 30));
      return const Offset(612, 386) + Offset(r.range(-110, 110), r.range(-80, 80));
    });
    final swarm = List.generate(kUQuraysh, (_) => const Offset(626, 332) + Offset(r.range(-115, 115), r.range(-55, 55)));
    final follow = List.generate(kUQuraysh, (_) => const Offset(730, 352) + Offset(r.range(-120, 120), r.range(-65, 65)));
    final gather = List.generate(kUQuraysh, (_) => const Offset(720, 430) + Offset(r.range(-90, 90), r.range(-60, 60)));
    final leave1 = List.generate(kUQuraysh, (_) => const Offset(520, 662) + Offset(r.range(-80, 80), r.range(-30, 30)));
    final leave2 = List.generate(kUQuraysh, (_) => Offset(-170 + r.range(-40, 40), 735 + r.range(-25, 25)));
    q.segs.addAll([
      SimSeg(9, 7, 5, wadi, wobble: 0.5),
      SimSeg(22, 8, 4, camp, wobble: 0.4),
      SimSeg(92, 10, 4, formQ, wobble: 0.15),
      SimSeg(136, 10, 3, flee, wobble: 0.9),
      SimSeg(158, 8, 3, crowd, wobble: 1.4),
      SimSeg(196, 8, 3, swarm, wobble: 1.3),
      SimSeg(212, 14, 6, follow, wobble: 0.8),
      SimSeg(240, 10, 4, gather, wobble: 0.5),
      SimSeg(262, 10, 4, leave1, wobble: 0.4),
      SimSeg(277, 16, 6, leave2, wobble: 0.3),
    ]);

    // ───────── Casualties ─────────
    void killQ(int i, double t) {
      q.fallT[i] = t;
      q.deadT[i] = t;
    }

    void killM(int i, double t) {
      m.fallT[i] = t;
      m.deadT[i] = t;
    }

    killQ(qTalha, 118.3);
    killQ(qUthman, 122.0);
    killQ(qAbuSad, 126.0);
    killQ(qB8, 129.0);
    killQ(qB9, 132.0);
    final usedQ = <int>{0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11};
    final poolQ = qInf.where((i) => i >= 200 && qSlot[i]! ~/ 80 <= 5).toList();
    r.shuffle(poolQ);
    var gq = 0;
    for (final i in poolQ) {
      if (gq >= kUSlain - 5) break;
      if (usedQ.contains(i)) continue;
      killQ(i, r.range(134.5, 146));
      gq++;
    }

    killM(mHandhala, UhudT.handhalaFall);
    killM(mHamza, UhudT.hamzaFall);
    killM(mMusab, UhudT.musabFall);
    killM(mAnas, 214.5);
    killM(mYaman, 166.0);
    for (var i = 690; i < 700; i++) {
      killM(i, 154.5 + (i - 690) * 0.45);
    }
    final poolM = [for (var i = 50; i < 650; i++) i];
    r.shuffle(poolM);
    var gm = 0;
    for (final i in poolM) {
      if (gm >= kUMartyrs - 15) break;
      final t = gm < 20 ? r.range(150, 172) : (gm < 35 ? r.range(176, 204) : r.range(206, 232));
      killM(i, t);
      gm++;
    }
    m.graveSlot = List.generate(kUMuslims, (_) => UhudGeo.graves + Offset(r.range(-24, 24), r.range(-16, 16)));
    q.graveSlot = List.generate(kUQuraysh, (_) => Offset.zero);
    for (var i = 0; i < kUMuslims; i++) {
      if (m.deadT[i] >= 0) m.buryT[i] = 296 + 5 * m.h[i];
    }
    m.woundT0[mAbuDujana] = 214;
    m.woundT1[mAbuDujana] = 1e9;
    m.woundT0[mTalha] = 226;
    m.woundT1[mTalha] = 1e9;

    mDeadSorted = (m.deadT.where((t) => t >= 0).toList()..sort());
    qDeadSorted = (q.deadT.where((t) => t >= 0).toList()..sort());

    _roles();
  }

  Offset _mb(int i, double t) => m.base(i, t);
  Offset _qb(int i, double t) => q.base(i, t);

  Offset Function(double) _follow(SimArmy a, int i, double t0, double t1, Offset off, {double blend = 2.2}) {
    final start = a.base(i, t0), end = a.base(i, t1);
    return (double t) {
      final tgt = prophet.at(t) + off;
      if (t < t0 + blend) return Offset.lerp(start, tgt, simEase((t - t0) / blend))!;
      if (t > t1 - blend) return Offset.lerp(tgt, end, simEase((t - (t1 - blend)) / blend))!;
      return tgt;
    };
  }

  void _roles() {
    final P = UhudGeo.p;
    final down = P(1, 43); // where Talha falls

    // ── Ali vs Talha, the standard-bearers ──
    q.addKeyed(qTalha, [(112.0, null), (115.0, P(5, 70)), (117.6, P(1.5, 44))]);
    m.addKeyed(mAli, [(113.0, null), (116.0, P(-8, 40)), (118.0, P(-0.5, 42.5)), (120.0, P(0, 43)), (124.0, P(1, 45)), (125.8, P(2, 44))], tRet: 130);
    q.addKeyed(qUthman, [(117.5, null), (120.0, down), (121.7, down + const Offset(2, 1))]);
    m.addKeyed(mHamza, [(119.0, null), (121.0, P(-3, 36)), (122.2, P(0.5, 40)), (124.0, P(0, 38))], tRet: 128);
    q.addKeyed(qAbuSad, [(121.5, null), (124.0, down + const Offset(1, 3)), (125.7, down + const Offset(1, 3.5))]);
    q.addKeyed(qB8, [(125.0, null), (127.5, down + const Offset(-1, 5)), (128.8, down + const Offset(-1, 5.5))]);
    m.addKeyed(mAsim, [(127.0, null), (129.0, P(2, 46)), (131.5, P(3, 45)), (133.0, P(3, 45))], tRet: 136);
    q.addKeyed(qB9, [(128.5, null), (130.5, down + const Offset(0, 6)), (131.8, down + const Offset(0, 6.5))]);

    // ── Abu Dujana leads the charge ──
    m.addKeyed(mAbuDujana, [(134.0, null), (138.0, P(32, 60)), (141.0, P(48, 52))], tRet: 150);

    // ── Khalid's cavalry: three feints, then the flank around the hill ──
    for (final i in khalidCav) {
      final d = q.h[i] * 1.2;
      final off = Offset(q.ph1[i].remainder(3.0) * 4 - 6, q.ph2[i].remainder(3.0) * 4 - 6);
      q.addFn(i, 126, 190, (t) {
        final target = _khalidPath.at(t - d) + off;
        final b = q.base(i, t);
        final win = simEase((t - 126) / 2);
        final wout = simEase((t - 176) / 12);
        final inner = Offset.lerp(b, target, win)!;
        return Offset.lerp(inner, b, wout)!;
      });
    }

    // ── Amra lifts the fallen standard ──
    final flagSpot = down + const Offset(0, 6.5);
    q.addKeyed(qAmra, [(150.0, null), (160.0, flagSpot), (166.0, const Offset(640, 396))], tRet: 272);

    // ── Handhala charges Abu Sufyan ──
    m.addKeyed(mHandhala, [(172.0, null), (175.0, P(40, 60)), (177.4, _qb(qSufyan, 177) + const Offset(-3, 0))]);

    // ── Hamza and Wahshi ──
    q.addKeyed(qWahshi, [(152.0, null), (170.0, UhudGeo.wahshiRock + const Offset(4, 3)), (200.0, UhudGeo.wahshiRock + const Offset(4, 3))], tRet: 206);
    m.addKeyed(mHamza, [
      (172.0, null),
      (176.0, const Offset(612, 392)),
      (181.0, const Offset(640, 414)),
      (186.0, const Offset(650, 424)),
      (188.0, const Offset(651, 426)),
    ]);

    // ── Mus'ab and his killer ──
    final musab = _mb(mMusab, 197.5);
    q.addKeyed(qIbnQamia, [(192.0, null), (196.8, musab + const Offset(5, -1)), (198.0, musab + const Offset(5, -1))], tRet: 206);

    // ── Anas ibn al-Nadr ──
    m.addKeyed(mAnas, [(208.0, null), (211.0, const Offset(615, 350)), (214.4, const Offset(628, 362))]);

    // ── The Prophet's human shield ──
    m.addFn(mAbuDujana, 206, 254, _follow(m, mAbuDujana, 206, 254, const Offset(0.4, -2.6)));
    m.addFn(mTalha, 210, 254, _follow(m, mTalha, 210, 254, const Offset(-0.4, 2.8)));
    m.addFn(mSad, 208, 254, _follow(m, mSad, 208, 254, const Offset(7, -3.5)));
    m.addFn(mNusayba, 208, 254, _follow(m, mNusayba, 208, 254, const Offset(-7.5, 3)));
    for (var k = 0; k < guards.length; k++) {
      final ang = 6.2832 * k / guards.length;
      m.addFn(guards[k], 208, 254, _follow(m, guards[k], 208, 254, Offset(math.cos(ang), math.sin(ang)) * 11));
    }
    q.addKeyed(qUtba, [(210.0, null), (213.0, prophet.at(213) + const Offset(14, 6)), (214.0, prophet.at(214) + const Offset(14, 6))], tRet: 222);

    // ── Umar and a few men on the rock, stones for the climbers ──
    m.addKeyed(mUmar, [(240.0, null), (246.0, UhudGeo.glenRock + const Offset(-3, 4))], tRet: 268);
    for (var k = 0; k < stoners.length; k++) {
      final ang = 6.2832 * k / stoners.length;
      m.addKeyed(stoners[k], [(240.0, null), (247.0, UhudGeo.glenRock + Offset(math.cos(ang), math.sin(ang)) * 13)], tRet: 268);
    }
    for (final i in climbers) {
      final off = Offset(q.ph1[i].remainder(3.0) * 5, q.ph2[i].remainder(3.0) * 5);
      q.addKeyed(i, [(246.0, null), (252.0, const Offset(748, 346) + off), (255.0, const Offset(756, 340) + off)], tRet: 262);
    }

    // ── Name tags (names only, never figures) ──
    tags.addAll(const [
      UhudTag(false, qHind, 'هند بنت عتبة', 'Hind bint ‘Utba', 18, 28),
      UhudTag(false, qSufyan, 'أبو سفيان', 'Abu Sufyan', 96, 108),
      UhudTag(false, qKhalid, 'خالد بن الوليد', 'Khalid ibn al-Walid', 96, 108),
      UhudTag(false, qIkrima, 'عكرمة بن أبي جهل', 'Ikrima ibn Abi Jahl', 96, 108),
      UhudTag(true, mZubayr, 'الزبير بن العوام', 'al-Zubayr ibn al-‘Awwam', 96, 108),
      UhudTag(true, mMundhir, 'المنذر بن عمرو', 'al-Mundhir ibn ‘Amr', 96, 108),
      UhudTag(true, mMusab, 'مصعب بن عمير', 'Mus‘ab ibn ‘Umayr', 96, 108),
      UhudTag(true, mIbnJubayr, 'عبد الله بن جبير', 'Abd Allah ibn Jubayr', 100, 112),
      UhudTag(false, qTalha, 'طلحة العبدري', 'Talha al-‘Abdari', 113, 119),
      UhudTag(true, mAli, 'عليّ', '‘Ali', 113, 127),
      UhudTag(true, mHamza, 'حمزة', 'Hamza', 119, 125),
      UhudTag(true, mAsim, 'عاصم بن ثابت', 'Asim ibn Thabit', 127, 134),
      UhudTag(true, mAbuDujana, 'أبو دجانة', 'Abu Dujana', 134, 146),
      UhudTag(false, qKhalid, 'خالد', 'Khalid', 150, 172),
      UhudTag(true, mIbnJubayr, 'ابن جبير', 'Ibn Jubayr', 146, 160),
      UhudTag(false, qAmra, 'عمرة بنت علقمة', '‘Amra bint ‘Alqama', 160, 168),
      UhudTag(true, mYaman, 'اليمان والد حذيفة', 'al-Yaman, father of Hudhayfa', 164, 170),
      UhudTag(true, mHandhala, 'حنظلة', 'Handhala', 172, 180),
      UhudTag(true, mHamza, 'حمزة — أسد الله', 'Hamza — Lion of God', 176, 196),
      UhudTag(false, qWahshi, 'وحشي', 'Wahshi', 172, 192),
      UhudTag(true, mMusab, 'مصعب بن عمير', 'Mus‘ab ibn ‘Umayr', 192, 200),
      UhudTag(true, mAnas, 'أنس بن النضر', 'Anas ibn al-Nadr', 208, 216),
      UhudTag(true, mAbuDujana, 'أبو دجانة', 'Abu Dujana', 208, 240),
      UhudTag(true, mTalha, 'طلحة بن عبيد الله', 'Talha ibn ‘Ubayd Allah', 214, 240),
      UhudTag(true, mNusayba, 'نسيبة بنت كعب', 'Nusayba bint Ka‘b', 214, 240),
      UhudTag(true, mSad, 'سعد بن أبي وقاص', 'Sa‘d ibn Abi Waqqas', 214, 240),
      UhudTag(false, qUtba, 'عتبة بن أبي وقاص', '‘Utba ibn Abi Waqqas', 211, 218),
      UhudTag(true, mKab, 'كعب بن مالك', 'Ka‘b ibn Malik', 239, 247),
      UhudTag(true, mUmar, 'عمر بن الخطاب', '‘Umar ibn al-Khattab', 246, 270),
      UhudTag(false, qSufyan, 'أبو سفيان', 'Abu Sufyan', 262, 274),
    ]);

    // ── Impact flashes ──
    final hillTop = const Offset(430, 470);
    flashes.addAll([
      UhudFlash(118.0, P(-0.5, 42.5), 1.6),
      UhudFlash(121.8, down, 1.3),
      UhudFlash(125.8, down + const Offset(1, 3), 1.3),
      UhudFlash(128.9, down + const Offset(-1, 5), 1.3),
      UhudFlash(131.9, down + const Offset(0, 6), 1.3),
      UhudFlash(155.0, hillTop + const Offset(-30, 4), 1.2),
      UhudFlash(156.5, hillTop + const Offset(10, 0), 1.2),
      UhudFlash(158.0, hillTop + const Offset(50, 2), 1.4),
      UhudFlash(166.0, _mb(mYaman, 166), 1.0),
      UhudFlash(177.4, _qb(qSufyan, 177.4) + const Offset(-2, 0), 1.6),
      UhudFlash(186.6, const Offset(649, 425), 2.2),
      UhudFlash(198.0, musab + const Offset(2, 0), 1.8),
      UhudFlash(214.0, prophet.at(214) + const Offset(10, 4), 1.8),
      UhudFlash(214.4, const Offset(628, 362), 1.5),
    ]);

    // ── Cries that echo across the field ──
    shouts.addAll([
      UhudShout(144.0, 150.0, (t) => hillTop, 'الغنيمة! الغنيمة!', 'The spoils! The spoils!', 3),
      UhudShout(150.0, 155.0, (t) => _mb(mIbnJubayr, 150) + const Offset(0, -10), 'اثبتوا مكانكم!', 'Hold your ground!', 0),
      UhudShout(199.0, 207.0, (t) => musab + const Offset(0, -14), 'قُتل محمد!', 'Muhammad has been killed!', 3),
      UhudShout(241.0, 249.0, (t) => _mb(mKab, 241) + const Offset(0, -10), 'يا معشر المسلمين، أبشروا!', 'O Muslims, rejoice!', 2),
      UhudShout(262.0, 267.0, (t) => _qb(qSufyan, 262) + const Offset(0, -12), 'اعْلُ هُبَل!', 'Exalted be Hubal!', 1),
      UhudShout(267.0, 273.0, (t) => UhudGeo.glenRock + const Offset(0, -16), 'الله أعلى وأجلّ!', 'God is higher and more majestic!', 0),
    ]);
  }

  // ─────────────────────── flags & marker ───────────────────────
  Offset prophetAt(double t) => prophet.at(t);

  /// Quraysh banner: carried by the Banu 'Abd al-Dar, falls, is lifted by 'Amra.
  Offset? qFlag(double t) {
    if (t < 34) return null;
    final down = UhudGeo.p(1, 43);
    if (t < 118.3) return qurayshPos(qTalha, t);
    if (t < 119.8) return down;
    if (t < 122.0) return qurayshPos(qUthman, t);
    if (t < 123.5) return down + const Offset(2, 1);
    if (t < 126.0) return qurayshPos(qAbuSad, t);
    if (t < 127.5) return down + const Offset(1, 3.5);
    if (t < 129.0) return qurayshPos(qB8, t);
    if (t < 130.5) return down + const Offset(-1, 5.5);
    if (t < 132.0) return qurayshPos(qB9, t);
    if (t < 160.0) return down + const Offset(0, 6.5);
    if (t < 276.0) return qurayshPos(qAmra, t);
    return null;
  }

  /// Muslim banner: Mus'ab, then 'Ali.
  Offset? mFlag(double t) {
    if (t < 96) return null;
    if (t < UhudT.musabFall) return muslimPos(mMusab, t);
    if (t < UhudT.musabFall + 1.6) return muslimPos(mMusab, UhudT.musabFall);
    if (t < 322) return muslimPos(mAli, t);
    return null;
  }

  /// Number of Muslims in the army (hypocrites withdraw between 64 s and 74 s).
  int muslimsInArmy(double t) {
    if (t < 22) return 0;
    final k = simEase((t - 66) / 8);
    return (1000 - 300 * k).round();
  }

  // ─────────────────────── per-frame fill ───────────────────────
  void fill(double t, UhudFrame f) {
    for (var i = 0; i < kUMuslims; i++) {
      _one(m, i, t, f.mPos, f.mSt, f.mAl, true);
    }
    for (var i = 0; i < kUQuraysh; i++) {
      _one(q, i, t, f.qPos, f.qSt, f.qAl, false);
    }
  }

  Offset muslimPos(int i, double t) {
    _one(m, i, t, _tmp.mPos, _tmp.mSt, _tmp.mAl, true);
    return _tmp.mPos[i];
  }

  Offset qurayshPos(int i, double t) {
    _one(q, i, t, _tmp.qPos, _tmp.qSt, _tmp.qAl, false);
    return _tmp.qPos[i];
  }

  Offset muslimBase(int i, double t) => m.base(i, t);
  Offset qurayshBase(int i, double t) => q.base(i, t);

  double _agit(double t) {
    // Quraysh stir when the archers' hill falls silent, and at the cry on the rock.
    return simEase((t - 258) / 2) * (1 - simEase((t - 266) / 3)) * 0.5;
  }

  void _one(SimArmy A, int i, double t, List<Offset> pos, List<int> st, List<double> al, bool muslim) {
    if (t < A.activeFrom) {
      st[i] = uStHidden;
      al[i] = 0;
      return;
    }
    var tt = t;
    final ft = A.fallT[i];
    if (ft >= 0 && t > ft) tt = ft;
    var p = A.roleOrBase(i, tt);
    var alpha = simEase((t - A.activeFrom) / 1.6);
    var state = uStAlive;

    if (!muslim) {
      final g = _agit(t);
      if (g > 0) p += Offset(math.sin(t * A.f1[i] * 2 + A.ph1[i]), math.cos(t * A.f2[i] * 2 + A.ph2[i])) * g;
    }
    // hypocrites walk home and fade out
    if (muslim && i >= 700) alpha *= 1 - simEase((t - 84) / 4);

    if (A.deadT[i] >= 0 && t >= A.deadT[i]) {
      state = uStDead;
      final bt = A.buryT[i];
      if (bt >= 0 && t >= bt) {
        final x = simEase((t - bt) / 5);
        p = Offset.lerp(p, A.graveSlot[i], x)!;
        alpha *= 1 - simEase((x - 0.75) / 0.25);
      }
    } else if (A.woundT0[i] >= 0 && t >= A.woundT0[i] && t < A.woundT1[i]) {
      state = uStWounded;
    }

    final edge = math.min(math.min(p.dx + 8, 1032 - p.dx), math.min(p.dy + 8, 773 - p.dy));
    alpha *= (edge / 44).clamp(0.0, 1.0);
    pos[i] = p;
    st[i] = alpha <= 0.01 ? uStHidden : state;
    al[i] = alpha;
  }
}
