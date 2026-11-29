import 'dart:math' as math;

/// Tiny math helpers for the Hijra mini 3D engine (no external packages).

double clampD(double x, double a, double b) => x < a ? a : (x > b ? b : x);

double lerpD(double a, double b, double t) => a + (b - a) * t;

double smooth(double a, double b, double x) {
  final t = clampD((x - a) / (b - a), 0.0, 1.0);
  return t * t * (3 - 2 * t);
}

/// Deterministic integer hash -> 0..1
double hash2(int x, int y, int seed) {
  var h = (x * 374761393 + y * 668265263 + seed * 1442695041) & 0xFFFFFFFF;
  h = ((h ^ (h >> 13)) * 1274126177) & 0xFFFFFFFF;
  h = h ^ (h >> 16);
  return (h & 0xFFFF) / 65535.0;
}

/// Value noise, 0..1
double noise2(double x, double y, int seed) {
  final xi = x.floor();
  final yi = y.floor();
  final xf = x - xi;
  final yf = y - yi;
  final u = xf * xf * (3 - 2 * xf);
  final v = yf * yf * (3 - 2 * yf);
  final a = hash2(xi, yi, seed);
  final b = hash2(xi + 1, yi, seed);
  final c = hash2(xi, yi + 1, seed);
  final d = hash2(xi + 1, yi + 1, seed);
  return lerpD(lerpD(a, b, u), lerpD(c, d, u), v);
}

/// Fractal noise, 0..1
double fbm(double x, double y, int seed, int octaves) {
  var s = 0.0;
  var a = 1.0;
  var tot = 0.0;
  var f = 1.0;
  for (var o = 0; o < octaves; o++) {
    s += a * noise2(x * f, y * f, seed + o * 17);
    tot += a;
    a *= 0.5;
    f *= 2.03;
  }
  return s / tot;
}

const double kPi = math.pi;
const double kTwoPi = math.pi * 2;
