import 'dart:math' as math;
import 'dart:ui';

/// Shared building blocks for the deterministic battle simulations.

class SimRng {
  int _s;
  SimRng(int seed) : _s = (seed & 0x7fffffff) == 0 ? 1 : (seed & 0x7fffffff);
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

double simEase(double x) {
  x = x.clamp(0.0, 1.0);
  return x * x * (3 - 2 * x);
}

double simLerp(double a, double b, double t) => a + (b - a) * t;

class SimSeg {
  final double t0, dur, stagger, wobble;
  final bool byIndex;
  final List<Offset> to;
  const SimSeg(this.t0, this.dur, this.stagger, this.to, {this.wobble = 0.2, this.byIndex = false});
}

class SimRole {
  final double t0, t1;
  final Offset Function(double t) f;
  const SimRole(this.t0, this.t1, this.f);
}

class SimArmy {
  final int n;
  final double activeFrom;
  final List<Offset> init;
  final List<SimSeg> segs = [];
  final List<double> h, ph1, ph2, f1, f2;
  final List<double> fallT, deadT, buryT, woundT0, woundT1;
  final Map<int, List<SimRole>> roles = {};
  late List<Offset> graveSlot;

  SimArmy(this.n, this.activeFrom, this.init, SimRng r)
      : h = List.generate(n, (_) => r.next()),
        ph1 = List.generate(n, (_) => r.range(0, 6.28)),
        ph2 = List.generate(n, (_) => r.range(0, 6.28)),
        f1 = List.generate(n, (_) => r.range(1.2, 2.6)),
        f2 = List.generate(n, (_) => r.range(1.0, 2.4)),
        fallT = List.filled(n, -1.0),
        deadT = List.filled(n, -1.0),
        buryT = List.filled(n, -1.0),
        woundT0 = List.filled(n, -1.0),
        woundT1 = List.filled(n, -1.0);

  Offset wob(int i, double t, double amp) =>
      Offset(math.sin(t * f1[i] + ph1[i]), math.cos(t * f2[i] + ph2[i])) * amp;

  Offset base(int i, double t) {
    if (segs.isEmpty || t < segs.first.t0) return init[i] + wob(i, t, 0.1);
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
    final p = Offset.lerp(prev, s.to[i], simEase(x))!;
    final prevAmp = k == 0 ? 0.1 : segs[k - 1].wobble;
    final amp = simLerp(prevAmp, s.wobble, simEase((t - s.t0) / 1.5));
    return p + wob(i, t, amp);
  }

  Offset roleOrBase(int i, double t) {
    final rs = roles[i];
    if (rs != null) {
      for (final r in rs) {
        if (t >= r.t0 && t <= r.t1) return r.f(t);
      }
    }
    return base(i, t);
  }

  /// Keyframes that start from the soldier's own position and (optionally)
  /// glide back to the formation by [tRet].
  void addKeyed(int i, List<(double, Offset?)> keys, {double? tRet}) {
    final t0 = keys.first.$1;
    final pts = <(double, Offset)>[(t0, base(i, t0))];
    for (var k = 1; k < keys.length; k++) {
      pts.add((keys[k].$1, keys[k].$2!));
    }
    final end = tRet ?? double.infinity;
    if (tRet != null && tRet > pts.last.$1) pts.add((tRet, base(i, tRet)));
    (roles[i] ??= []).add(SimRole(t0, end, _keyedFn(pts)));
  }

  void addFn(int i, double t0, double t1, Offset Function(double) f) {
    (roles[i] ??= []).add(SimRole(t0, t1, f));
  }

  static Offset Function(double) _keyedFn(List<(double, Offset)> pts) {
    return (double t) {
      if (t <= pts.first.$1) return pts.first.$2;
      for (var k = 1; k < pts.length; k++) {
        if (t <= pts[k].$1) {
          final a = pts[k - 1], b = pts[k];
          final x = (t - a.$1) / (b.$1 - a.$1);
          return Offset.lerp(a.$2, b.$2, simEase(x))!;
        }
      }
      return pts.last.$2;
    };
  }
}

/// Piecewise-eased polyline in time: used for the Prophet's light marker,
/// the messenger, flags, etc.
class KeyPath {
  final List<(double, Offset)> k;
  const KeyPath(this.k);
  Offset at(double t) {
    if (t <= k.first.$1) return k.first.$2;
    for (var i = 1; i < k.length; i++) {
      if (t <= k[i].$1) {
        final a = k[i - 1], b = k[i];
        return Offset.lerp(a.$2, b.$2, simEase((t - a.$1) / (b.$1 - a.$1)))!;
      }
    }
    return k.last.$2;
  }
}
