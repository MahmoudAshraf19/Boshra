import 'dart:math' as math;
import 'dart:ui';

import 'badr_geometry.dart';

/// Key times (seconds) of the Badr film. Shared by the simulation, the
/// effects and the captions so everything stays in sync.
class BadrT {
  BadrT._();
  static const double intro = 0;
  static const double c1 = 8; // positioning & water
  static const double c2 = 56; // Quraysh arrive
  static const double c3 = 88; // ranks & du'a
  static const double c4 = 114; // duels
  static const double c5 = 144; // clash
  static const double c6 = 176; // decisive moments
  static const double c7 = 201; // flight & end
  static const double endCard = 256;
  static const double total = 264;

  // Night / rain
  static const double nightIn = 40, nightFull = 44, dawnStart = 52, dawnEnd = 57;

  // Water
  static const double poolStart = 30, poolEnd = 34;
  static const List<double> wellCover = [34.0, 35.2, 36.4];

  // 'Arish
  static const double arishStart = 37.5, arishEnd = 41;

  // Du'a glow
  static const double duaStart = 100, duaEnd = 112;

  // Arrows / dust / charge
  static const double arrowsStart = 144, arrowsEnd = 152.5;
  static const double dustStart = 155.5, dustEnd = 158;
  static const double surge = 157;
  static const double angelsStart = 158, angelsEnd = 198;

  // Abu Jahl
  static const double abuFall = 185.6, abuDead = 198.5;
}

const int kMuslims = 313;
const int kQuraysh = 950;
const int kQurayshDead = 70;
const int kQurayshCaptive = 70;

// Soldier states
const int stHidden = 0, stAlive = 1, stDead = 2, stCaptive = 3, stWounded = 4;

class _Rng {
  int _s;
  _Rng(int seed) : _s = (seed & 0x7fffffff) == 0 ? 1 : (seed & 0x7fffffff);
  double next() {
    _s = (_s * 1103515245 + 12345) & 0x7fffffff;
    return _s / 2147483648.0;
  }

  double range(double a, double b) => a + (b - a) * next();
  int intTo(int n) => (next() * n).floor().clamp(0, n - 1);
  void shuffle<T>(List<T> l) {
    for (var i = l.length - 1; i > 0; i--) {
      final j = intTo(i + 1);
      final t = l[i];
      l[i] = l[j];
      l[j] = t;
    }
  }
}

double _ease(double x) {
  x = x.clamp(0.0, 1.0);
  return x * x * (3 - 2 * x);
}

double _lerp(double a, double b, double t) => a + (b - a) * t;

class _Seg {
  final double t0, dur, stagger, wobble;
  final bool byIndex;
  final List<Offset> to;
  const _Seg(this.t0, this.dur, this.stagger, this.to, {this.wobble = 0.2, this.byIndex = false});
}

class _Role {
  final double t0, t1;
  final Offset Function(double t) f;
  const _Role(this.t0, this.t1, this.f);
}

class NameTag {
  final String ar, en;
  final bool muslim;
  final int index;
  final double t0, t1;
  const NameTag(this.muslim, this.index, this.ar, this.en, this.t0, this.t1);
}

class FlashFx {
  final double t;
  final Offset at;
  final double size;
  const FlashFx(this.t, this.at, [this.size = 1]);
}

class _Army {
  final int n;
  final bool muslim;
  final double activeFrom;
  final List<Offset> init;
  final List<_Seg> segs = [];
  final List<double> h, ph1, ph2, f1, f2;
  final List<double> fallT, deadT, capT, buryT, woundT0, woundT1;
  final Map<int, List<_Role>> roles = {};
  late final List<Offset> captiveSlot;
  late final List<Offset> graveSlot;

  _Army(this.n, this.muslim, this.activeFrom, this.init, _Rng r)
      : h = List.generate(n, (_) => r.next()),
        ph1 = List.generate(n, (_) => r.range(0, 6.28)),
        ph2 = List.generate(n, (_) => r.range(0, 6.28)),
        f1 = List.generate(n, (_) => r.range(1.2, 2.6)),
        f2 = List.generate(n, (_) => r.range(1.0, 2.4)),
        fallT = List.filled(n, -1.0),
        deadT = List.filled(n, -1.0),
        capT = List.filled(n, -1.0),
        buryT = List.filled(n, -1.0),
        woundT0 = List.filled(n, -1.0),
        woundT1 = List.filled(n, -1.0);

  Offset base(int i, double t) {
    if (segs.isEmpty || t < segs.first.t0) {
      return init[i] + _wob(i, t, segs.isEmpty ? 0.1 : 0.1);
    }
    var k = 0;
    for (var j = 0; j < segs.length; j++) {
      if (t >= segs[j].t0) {
        k = j;
      } else {
        break;
      }
    }
    final s = segs[k];
    final prev = k == 0 ? init[i] : segs[k - 1].to[i];
    final hh = s.byIndex ? i / n : h[i];
    final x = ((t - s.t0 - s.stagger * hh) / s.dur).clamp(0.0, 1.0);
    final p = Offset.lerp(prev, s.to[i], _ease(x))!;
    final prevAmp = k == 0 ? 0.1 : segs[k - 1].wobble;
    final amp = _lerp(prevAmp, s.wobble, _ease((t - s.t0) / 1.5));
    return p + _wob(i, t, amp);
  }

  Offset _wob(int i, double t, double amp) =>
      Offset(math.sin(t * f1[i] + ph1[i]), math.cos(t * f2[i] + ph2[i])) * amp;

  Offset roleOrBase(int i, double t) {
    final rs = roles[i];
    if (rs != null) {
      for (final r in rs) {
        if (t >= r.t0 && t <= r.t1) return r.f(t);
      }
    }
    return base(i, t);
  }

  /// Role helper: keyframes that start from the soldier's own position and
  /// (optionally) glide back to where the formation has taken him by [tRet].
  void addKeyed(int i, List<(double, Offset?)> keys, {double? tRet}) {
    final t0 = keys.first.$1;
    final pts = <(double, Offset)>[(t0, base(i, t0))];
    for (var k = 1; k < keys.length; k++) {
      pts.add((keys[k].$1, keys[k].$2!));
    }
    final end = tRet ?? double.infinity;
    if (tRet != null && tRet > pts.last.$1) pts.add((tRet, base(i, tRet)));
    final f = _keyedFn(pts);
    (roles[i] ??= []).add(_Role(t0, end, f));
  }

  Offset Function(double) _keyedFn(List<(double, Offset)> pts) {
    return (double t) {
      if (t <= pts.first.$1) return pts.first.$2;
      for (var k = 1; k < pts.length; k++) {
        if (t <= pts[k].$1) {
          final a = pts[k - 1], b = pts[k];
          final x = (t - a.$1) / (b.$1 - a.$1);
          return Offset.lerp(a.$2, b.$2, _ease(x))!;
        }
      }
      return pts.last.$2;
    };
  }
}

/// Reused per-frame buffers so painting never allocates per soldier.
class BadrFrame {
  final List<Offset> mPos = List.filled(kMuslims, Offset.zero);
  final List<int> mSt = List.filled(kMuslims, 0);
  final List<double> mAl = List.filled(kMuslims, 1);
  final List<Offset> qPos = List.filled(kQuraysh, Offset.zero);
  final List<int> qSt = List.filled(kQuraysh, 0);
  final List<double> qAl = List.filled(kQuraysh, 1);
  int mAlive = 0, mDead = 0, qAlive = 0, qDead = 0, qCaptive = 0;
}

class BadrSim {
  static BadrSim? _inst;
  static BadrSim get instance => _inst ??= BadrSim._();

  late final _Army m;
  late final _Army q;
  final List<NameTag> tags = [];
  final List<FlashFx> flashes = [];
  final List<int> qGuards = [for (var i = 10; i < 40; i++) i];
  final List<int> mGuards = [for (var i = 40; i < 52; i++) i];
  final List<int> mEncircle = [for (var i = 24; i < 36; i++) i];
  late final List<int> qRow; // formation row of each Quraysh soldier
  late final List<double> qDeadSorted;
  late final List<double> mDeadSorted;
  late final List<double> qCapSorted;

  static const int _mCols = 38, _qCols = 46;
  static const double _mSp = 2.5, _qSp = 2.3;

  BadrSim._() {
    _build();
  }

  Offset _jit(_Rng r, double a) => Offset(r.range(-a, a), r.range(-a, a));

  List<Offset> _form({
    required int n,
    required int cols,
    required double sp,
    required double frontS,
    required bool muslim,
    required List<int> slot,
    required List<Offset> jit,
  }) {
    return List.generate(n, (i) {
      final k = slot[i];
      final r = k ~/ cols, c = k % cols;
      final l = (c - (cols - 1) / 2) * sp;
      final d = r * sp;
      final s = muslim ? frontS - d : frontS + d;
      return BadrGeo.p(s, l) + jit[i];
    });
  }

  List<Offset> _ellipse(int n, Offset c, double ru, double ra, _Rng r) {
    return List.generate(n, (_) {
      final rad = math.sqrt(r.next());
      final ang = r.range(0, 6.2832);
      final x = math.cos(ang) * rad * ru, y = math.sin(ang) * rad * ra;
      return c + BadrGeo.u * x + BadrGeo.a * y;
    });
  }

  List<int> _slots(int n, int cols, Map<int, (int, int)> special, _Rng r) {
    final order = List<int>.generate(n, (i) => i);
    r.shuffle(order); // order[i] = slot of soldier i
    final holder = List<int>.filled(n, 0); // slot -> soldier
    for (var i = 0; i < n; i++) {
      holder[order[i]] = i;
    }
    special.forEach((who, rc) {
      final want = rc.$1 * cols + rc.$2;
      if (want >= n) return;
      final other = holder[want];
      final mine = order[who];
      order[other] = mine;
      holder[mine] = other;
      order[who] = want;
      holder[want] = who;
    });
    return order;
  }

  void _build() {
    final r = _Rng(20261119);

    // ---------- Muslims ----------
    final mInit = List.generate(kMuslims, (i) => Offset(151 + r.range(-5, 5), -10 - i * 0.22));
    m = _Army(kMuslims, true, BadrT.c1, mInit, r);
    final mSlot = _slots(kMuslims, _mCols, {
      12: (0, 5), 13: (0, 26), 14: (0, 14), 20: (0, 16), 21: (0, 21), 22: (0, 25),
      15: (3, 20), 16: (3, 21), 18: (2, 19), 17: (4, 22), 19: (5, 18), 23: (1, 30),
    }, r);
    final mJit = List.generate(kMuslims, (_) => _jit(r, 0.35));
    final gate = List.generate(kMuslims, (i) => Offset(158 + r.range(-4, 4), 95 - i * 0.04 + r.range(-6, 6)));
    final mCamp = _ellipse(kMuslims, BadrGeo.muslimCamp, 18, 18, r);
    final mWells = _ellipse(kMuslims, const Offset(176, 142), 26, 26, r);
    m.segs.addAll([
      _Seg(8, 5, 2.5, gate, wobble: 0.15, byIndex: true),
      _Seg(16, 5, 2, mCamp, wobble: 0.25),
      _Seg(26, 6, 2.5, mWells, wobble: 0.2),
      _Seg(90, 8, 3, _form(n: kMuslims, cols: _mCols, sp: _mSp, frontS: -20, muslim: true, slot: mSlot, jit: mJit),
          wobble: 0.12),
      _Seg(157, 3.5, 0.8, _form(n: kMuslims, cols: _mCols, sp: _mSp, frontS: 0, muslim: true, slot: mSlot, jit: mJit),
          wobble: 1.0),
      _Seg(178, 9, 3, _form(n: kMuslims, cols: _mCols, sp: _mSp, frontS: 22, muslim: true, slot: mSlot, jit: mJit),
          wobble: 0.8),
      _Seg(201, 8, 4, _ellipse(kMuslims, const Offset(200, 190), 30, 30, r), wobble: 0.5),
      _Seg(214, 7, 3, _ellipse(kMuslims, const Offset(150, 150), 30, 30, r), wobble: 0.25),
      _Seg(236, 5, 2.5, List.generate(kMuslims, (i) => Offset(156 + r.range(-4, 4), 92 + r.range(-8, 8))),
          wobble: 0.2),
      _Seg(244, 8, 3, List.generate(kMuslims, (i) => Offset(144 + r.range(-4, 4), -30 - i * 0.2)), wobble: 0.15),
    ]);

    // ---------- Quraysh ----------
    final qInit = List.generate(kQuraysh, (i) {
      final c = const Offset(292, 230) + BadrGeo.u * (18 + i * 0.13) + BadrGeo.a * r.range(-6, 6);
      return c;
    });
    q = _Army(kQuraysh, false, BadrT.c2, qInit, r);
    final qSlot = _slots(kQuraysh, _qCols, {
      0: (8, 22), 1: (0, 18), 2: (0, 22), 3: (0, 27), 4: (0, 10), 5: (3, 5), 6: (6, 30), 7: (6, 31),
    }, r);
    qRow = List.generate(kQuraysh, (i) => qSlot[i] ~/ _qCols);
    final qJit = List.generate(kQuraysh, (_) => _jit(r, 0.35));
    List<Offset> qf(double s) =>
        _form(n: kQuraysh, cols: _qCols, sp: _qSp, frontS: s, muslim: false, slot: qSlot, jit: qJit);
    final qMeleeStart = qf(-4);
    final qPush = qf(16);
    q.segs.addAll([
      _Seg(56, 10, 5, _ellipse(kQuraysh, BadrGeo.qurayshCamp, 30, 42, r), wobble: 0.3, byIndex: true),
      _Seg(92, 7, 3, qf(20), wobble: 0.15),
      _Seg(144, 6, 1.5, qf(-12), wobble: 0.3),
      _Seg(157.5, 4, 1, qMeleeStart, wobble: 1.0),
      _Seg(178, 9, 3, qPush, wobble: 0.9),
      _Seg(
        200,
        14,
        8,
        List.generate(kQuraysh, (i) => qPush[i] + BadrGeo.u * r.range(270, 320) + BadrGeo.a * r.range(-25, 25)),
        wobble: 0.6,
      ),
    ]);

    // ---------- Deaths (Quraysh) ----------
    void killQ(int i, double t, {double? dead}) {
      q.fallT[i] = t;
      q.deadT[i] = dead ?? t;
    }

    killQ(4, 122.4);
    killQ(2, 135.2);
    killQ(3, 136.0);
    killQ(1, 138.4);
    killQ(0, BadrT.abuFall, dead: BadrT.abuDead);
    killQ(6, 194);
    killQ(7, 194.2);
    final used = <int>{0, 1, 2, 3, 4, 5, 6, 7};
    final pool = List<int>.generate(kQuraysh, (i) => i).where((i) => i >= 40).toList();
    r.shuffle(pool);
    List<int> take(bool Function(int) ok, int count) {
      final out = <int>[];
      for (final i in pool) {
        if (out.length >= count) break;
        if (used.contains(i) || !ok(i)) continue;
        out.add(i);
        used.add(i);
      }
      return out;
    }

    for (final i in take((i) => qRow[i] <= 6, 15)) {
      killQ(i, r.range(146, 152.4));
    }
    for (final i in take((i) => qRow[i] <= 7, 40)) {
      killQ(i, r.range(158.5, 176));
    }
    for (final i in take((i) => qRow[i] <= 15, 8)) {
      killQ(i, r.range(178.5, 189));
    }
    // Captives
    final capPool = pool
        .where((i) => !used.contains(i) && qRow[i] >= 3 && qRow[i] <= 16 && q.h[i] > 0.5)
        .take(kQurayshCaptive)
        .toList();
    for (final i in capPool) {
      used.add(i);
      q.capT[i] = math.max(203.5, 200 + 8 * q.h[i] + r.range(0.2, 1.2));
    }
    q.captiveSlot = List.generate(kQuraysh, (_) => Offset.zero);
    for (var k = 0; k < capPool.length; k++) {
      final rad = math.sqrt((k + 0.5) / capPool.length) * 12;
      final ang = k * 2.39996;
      q.captiveSlot[capPool[k]] = const Offset(126, 138) + Offset(math.cos(ang), math.sin(ang)) * rad;
    }
    q.graveSlot = List.generate(kQuraysh, (_) => BadrGeo.qalib + Offset(r.range(-4, 4), r.range(-3, 3)));
    for (var i = 0; i < kQuraysh; i++) {
      if (q.deadT[i] >= 0) q.buryT[i] = 226 + 4 * q.h[i];
    }

    // ---------- Deaths (Muslims) ----------
    void killM(int i, double t) {
      m.fallT[i] = t;
      m.deadT[i] = t;
    }

    killM(23, 164.5); // Umayr ibn al-Humam
    final mPool = List<int>.generate(kMuslims, (i) => i).where((i) => i >= 52).toList();
    r.shuffle(mPool);
    var mk = 0;
    for (final i in mPool) {
      if (mk >= 12) break;
      final row = mSlot[i] ~/ _mCols;
      if (row > 3) continue;
      killM(i, mk < 10 ? r.range(159, 176) : r.range(179, 186));
      mk++;
    }
    m.graveSlot = List.generate(kMuslims, (_) => BadrGeo.muslimGraves + Offset(r.range(-3, 3), r.range(-3, 3)));
    m.captiveSlot = const [];
    for (var i = 0; i < kMuslims; i++) {
      if (m.deadT[i] >= 0) m.buryT[i] = 228 + 4 * m.h[i];
    }
    m.woundT0[14] = 135.2; // Ubayda
    m.woundT1[14] = 1e9;
    q.woundT0[0] = BadrT.abuFall; // Abu Jahl, until he is finished
    q.woundT1[0] = BadrT.abuDead;

    qDeadSorted = (q.deadT.where((t) => t >= 0).toList()..sort());
    mDeadSorted = (m.deadT.where((t) => t >= 0).toList()..sort());
    qCapSorted = (q.capT.where((t) => t >= 0).toList()..sort());

    _roles();
  }

  Offset _mb(int i, double t) => m.base(i, t);
  Offset _qb(int i, double t) => q.base(i, t);

  void _roles() {
    final P = BadrGeo.p;
    // --- Umayr ibn Wahb (scout on horseback) ---
    q.addKeyed(5, [
      (66.0, null),
      (69.0, const Offset(194, 152)),
      (71.0, const Offset(184, 164)),
      (73.0, const Offset(196, 174)),
    ], tRet: 77);

    // --- Utba / Abu Jahl dispute ---
    final abuNear = (double t) => _qb(0, t) + const Offset(-4, 2);
    q.addKeyed(1, [(76.5, null), (78.5, abuNear(78.5)), (84.0, abuNear(84.0))], tRet: 88);

    // --- Aswad & Hamza at the pool ---
    q.addKeyed(4, [
      (114.0, null),
      (116.4, P(-4, -30)),
      (117.2, P(-5, -30)),
      (121.0, P(-11, -30)),
      (122.4, P(-12, -30)),
    ]);
    m.addKeyed(12, [
      (114.0, null),
      (116.4, P(-6, -31)),
      (117.2, P(-6, -31)),
      (121.0, P(-12, -31)),
      (122.4, P(-13, -30)),
      (123.6, P(-13, -30)),
      (127.0, P(-17, -14)),
      (131.0, P(-8, -3)),
      (133.5, P(1.5, 0)),
      (135.2, P(2, 0)),
      (136.5, P(2, -2)),
      (138.0, P(1, -8)),
      (139.0, P(1.5, -9)),
      (141.5, P(-6, -9)),
    ], tRet: 145);

    // --- The three champions of Quraysh ---
    q.addKeyed(1, [
      (124.0, null),
      (126.3, P(6, -10.3)),
      (135.0, P(4.5, -10.3)),
      (138.4, P(3, -10.3)),
    ]);
    q.addKeyed(2, [(124.0, null), (126.3, P(6, 0)), (133.0, P(6, 0)), (134.0, P(3.5, 0)), (135.2, P(3, 0))]);
    q.addKeyed(3, [(124.0, null), (126.3, P(6, 10.3)), (133.4, P(6, 10.3)), (134.4, P(3.5, 10.3)), (136.0, P(3, 10.3))]);

    // --- The three Ansar step out and are refused ---
    const ansarL = {20: -10.0, 21: 0.0, 22: 10.0};
    ansarL.forEach((id, l) {
      m.addKeyed(id, [(125.5, null), (127.7, P(-6, l)), (129.2, P(-6, l))], tRet: 132);
    });

    // --- Ali, Ubayda step out ---
    m.addKeyed(13, [
      (129.5, null),
      (132.0, P(-3, 10)),
      (134.4, P(3, 10)),
      (136.0, P(3, 10)),
      (137.6, P(2, -4)),
      (138.6, P(1.5, -8)),
      (141.0, P(-7, -8)),
    ], tRet: 145);
    m.addKeyed(14, [
      (129.5, null),
      (132.0, P(-3, -10)),
      (134.6, P(4, -10)),
      (138.4, P(4, -10)),
      (139.6, P(0, -9)),
      (142.0, P(-10, -9)),
      (145.0, P(-18, -11)),
    ], tRet: 148);

    // --- Umayr ibn al-Humam charges ---
    m.addKeyed(23, [(160.0, null), (161.5, P(-4, 28.7)), (163.6, P(4, 28.7))]);

    // --- Abu Jahl's guards (a forest of spears) ---
    for (var k = 0; k < qGuards.length; k++) {
      final id = qGuards[k];
      final ang = 6.2832 * k / qGuards.length;
      final start = _qb(id, 177);
      final end = _qb(id, 191);
      q.roles[id] = [
        _Role(177, 191, (t) {
          final abu = _qb(0, math.min(t, BadrT.abuFall));
          final ring = abu + Offset(math.cos(ang + t * 0.2), math.sin(ang + t * 0.2)) * 7.0;
          if (t < 181) return Offset.lerp(start, ring, _ease((t - 177) / 4))!;
          if (t > 187) return Offset.lerp(ring, end, _ease((t - 187) / 4))!;
          return ring;
        }),
      ];
    }
    // --- Mu'adh & Mu'awwidh strike ---
    for (final e in [(15, 0.7), (16, -0.7)]) {
      final id = e.$1, off = e.$2;
      m.addKeyed(id, [
        (180.0, null),
        (182.4, _qb(0, 182.4) + const Offset(-8, 1.5)),
        (184.8, _qb(0, 184.8) + Offset(-1.3, off)),
        (186.5, _qb(0, BadrT.abuFall) + Offset(-2.5, off)),
      ], tRet: 190);
    }

    // --- Umayya and his son seek protection from 'Abd al-Rahman ---
    Offset umC(double t) => _mb(18, t) + const Offset(3, -1);
    q.addKeyed(6, [(187.0, null), (189.0, umC(189)), (194.0, umC(194))]);
    q.addKeyed(7, [(187.0, null), (189.2, umC(189.2) + const Offset(0.6, 2)), (194.2, umC(194.2) + const Offset(0.6, 2))]);
    for (var k = 0; k < mEncircle.length; k++) {
      final id = mEncircle[k];
      final ang = 6.2832 * k / mEncircle.length;
      m.addKeyed(id, [
        (190.5, null),
        (192.5, umC(192.5) + Offset(math.cos(ang), math.sin(ang)) * 9),
        (193.8, umC(193.8) + Offset(math.cos(ang), math.sin(ang)) * 4.2),
      ], tRet: 198);
    }

    // --- Ibn Mas'ud finishes Abu Jahl ---
    final abuBody = _qb(0, BadrT.abuFall);
    m.addKeyed(19, [
      (195.0, null),
      (197.4, abuBody + const Offset(-2.4, 0.8)),
      (198.8, abuBody + const Offset(-2.0, 0.6)),
    ], tRet: 202);

    // --- Sa'd and the Ansar guard the 'arish ---
    for (var k = 0; k < mGuards.length; k++) {
      final id = mGuards[k];
      final ang = 6.2832 * k / mGuards.length;
      final start = _mb(id, BadrT.arishStart);
      final end = _mb(id, 242);
      m.roles[id] = [
        _Role(BadrT.arishStart, 242, (t) {
          final bob = Offset(math.sin(t * 1.3 + k), math.cos(t * 1.1 + k)) * 0.25;
          final ring = BadrGeo.arish + Offset(math.cos(ang), math.sin(ang)) * 8.5 + bob;
          if (t < BadrT.arishStart + 3) return Offset.lerp(start, ring, _ease((t - BadrT.arishStart) / 3))!;
          if (t > 236) return Offset.lerp(ring, end, _ease((t - 236) / 6))!;
          return ring;
        }),
      ];
    }

    // --- Name tags (names only, never figures) ---
    tags.addAll(const [
      NameTag(false, 5, 'عُمير بن وهب', 'Umayr ibn Wahb', 66, 76),
      NameTag(false, 0, 'أبو جهل', 'Abu Jahl', 76, 87),
      NameTag(false, 1, 'عتبة', 'Utba', 77, 87),
      NameTag(false, 4, 'الأسود المخزومي', 'al-Aswad', 113, 123),
      NameTag(true, 12, 'حمزة', 'Hamza', 113, 124),
      NameTag(false, 1, 'عتبة', 'Utba', 124, 139),
      NameTag(false, 2, 'شيبة', 'Shayba', 124, 136),
      NameTag(false, 3, 'الوليد', 'al-Walid', 124, 137),
      NameTag(true, 12, 'حمزة', 'Hamza', 130, 142),
      NameTag(true, 13, 'عليّ', 'Ali', 129, 142),
      NameTag(true, 14, 'عبيدة', 'Ubayda', 129, 146),
      NameTag(true, 23, 'عُمير بن الحُمام', 'Umayr ibn al-Humam', 160, 165),
      NameTag(false, 0, 'أبو جهل', 'Abu Jahl', 177, 199),
      NameTag(true, 15, 'معاذ', 'Mu\'adh', 181, 188),
      NameTag(true, 16, 'مُعوّذ', 'Mu\'awwidh', 181, 188),
      NameTag(true, 18, 'عبدالرحمن بن عوف', 'Abd al-Rahman ibn Awf', 187, 195),
      NameTag(false, 6, 'أمية بن خلف', 'Umayya ibn Khalaf', 187, 195),
      NameTag(true, 17, 'بلال', 'Bilal', 189.5, 195),
      NameTag(true, 19, 'ابن مسعود', 'Ibn Mas\'ud', 195, 200),
    ]);

    // --- Flashes (clash sparks) ---
    flashes.addAll([
      FlashFx(117.0, P(-4.5, -30), 1.2),
      FlashFx(122.3, P(-12, -30), 1.4),
      FlashFx(134.1, P(3.5, 0), 1.2),
      FlashFx(134.5, P(3.5, 10.3), 1.2),
      FlashFx(135.0, P(4.5, -10.3), 1.2),
      FlashFx(135.2, P(3, 0), 1.6),
      FlashFx(136.0, P(3, 10.3), 1.6),
      FlashFx(137.9, P(2, -9), 1.2),
      FlashFx(138.4, P(3, -10.3), 1.8),
      FlashFx(164.0, P(4, 28.7), 1.4),
      FlashFx(185.0, _qb(0, 185.0) + const Offset(-1, 0), 1.6),
      FlashFx(185.4, _qb(0, 185.4) + const Offset(-1, 0.6), 1.6),
      FlashFx(193.8, umC(193.8), 1.8),
      FlashFx(198.6, _qb(0, BadrT.abuFall), 1.6),
    ]);
  }

  /// Position, state and alpha for every soldier at time [t].
  void fill(double t, BadrFrame f) {
    int mA = 0, mD = 0;
    for (var i = 0; i < kMuslims; i++) {
      _one(m, i, t, f.mPos, f.mSt, f.mAl);
      final s = f.mSt[i];
      if (s == stAlive || s == stWounded) mA++;
      if (m.deadT[i] >= 0 && t >= m.deadT[i]) mD++;
    }
    int qA = 0, qD = 0, qC = 0;
    for (var i = 0; i < kQuraysh; i++) {
      _one(q, i, t, f.qPos, f.qSt, f.qAl);
      final s = f.qSt[i];
      if (s == stAlive || s == stWounded) qA++;
      if (q.deadT[i] >= 0 && t >= q.deadT[i]) qD++;
      if (q.capT[i] >= 0 && t >= q.capT[i]) qC++;
    }
    f.mAlive = mA;
    f.mDead = mD;
    f.qAlive = qA;
    f.qDead = qD;
    f.qCaptive = qC;
  }

  double _agit(double t) {
    // Extra nervous motion on the Quraysh side.
    double g = 0;
    g += _ease((t - 76) / 3) * (1 - _ease((t - 88) / 4)) * 0.8; // dispute
    g += _ease((t - 135) / 1.5) * (1 - _ease((t - 144) / 2)) * 0.9; // shock of the duels
    return g;
  }

  void _one(_Army A, int i, double t, List<Offset> pos, List<int> st, List<double> al) {
    if (t < A.activeFrom) {
      st[i] = stHidden;
      al[i] = 0;
      return;
    }
    double tt = t;
    final ft = A.fallT[i];
    if (ft >= 0 && t > ft) tt = ft;

    Offset p;
    var alpha = 1.0;
    var state = stAlive;

    final ct = A.capT[i];
    if (ct >= 0 && t >= ct) {
      final from = A.roleOrBase(i, ct);
      final slot = A.captiveSlot[i];
      p = Offset.lerp(from, slot, _ease((t - ct) / 7))!;
      state = stCaptive;
      if (t > 238) {
        final x = _ease((t - 238 - 6 * A.h[i]) / 10);
        p = Offset.lerp(slot, Offset(144 + (A.h[i] - 0.5) * 10, -30), x)!;
      }
    } else {
      p = A.roleOrBase(i, tt);
      if (!A.muslim) {
        final g = _agit(t);
        if (g > 0) {
          p += Offset(math.sin(t * A.f1[i] * 2 + A.ph1[i]), math.cos(t * A.f2[i] * 2 + A.ph2[i])) * g;
        }
      }
      final dead = A.deadT[i] >= 0 && t >= A.deadT[i];
      if (dead) {
        state = stDead;
        final bt = A.buryT[i];
        if (bt >= 0 && t >= bt) {
          final x = _ease((t - bt) / 4);
          p = Offset.lerp(p, A.graveSlot[i], x)!;
          alpha = 1 - _ease((x - 0.7) / 0.3);
        }
      } else if (t >= A.woundT0[i] && A.woundT0[i] >= 0 && t < A.woundT1[i]) {
        state = stWounded;
      }
    }

    // Soldiers fade in/out near the map border (marching in from off-map).
    final edge = math.min(math.min(p.dx + 6, 343 - p.dx), math.min(p.dy + 4, 296 - p.dy));
    alpha *= (edge / 16).clamp(0.0, 1.0);
    if (state == stAlive || state == stWounded) {
      if (A.muslim && p.dy < -2 && t > 244) alpha = 0;
    }
    pos[i] = p;
    st[i] = alpha <= 0.01 ? stHidden : state;
    al[i] = alpha;
  }

  final BadrFrame _tmp = BadrFrame();

  Offset muslimPos(int i, double t) {
    _one(m, i, t, _tmp.mPos, _tmp.mSt, _tmp.mAl);
    return _tmp.mPos[i];
  }

  Offset qurayshPos(int i, double t) {
    _one(q, i, t, _tmp.qPos, _tmp.qSt, _tmp.qAl);
    return _tmp.qPos[i];
  }

  /// Quraysh front line (s coordinate) while charging, for arrow targets.
  double qFrontS(double t) {
    final x = _ease((t - 144) / 6);
    return _lerp(20, -12, x);
  }

  Offset muslimBase(int i, double t) => m.base(i, t);
  Offset qurayshBase(int i, double t) => q.base(i, t);
}
