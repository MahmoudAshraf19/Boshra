import 'dart:math' as math;
import 'dart:typed_data';

import 'h3_math.dart';
import 'h3_mesh.dart';

/// Everything the renderer draws: the outdoor night valley + the cave mound.
class WorldData {
  final List<Mesh3D> exterior;
  final List<Mesh3D> interior;
  WorldData(this.exterior, this.interior);
}

/// A stylised, *imaginary* valley and cave. It is NOT a survey of the real place.
/// Axes: x = right, y = up, z = forward (the direction of the walk).
class HijraWorld {
  HijraWorld._();

  static const double zc = 200.0; // z of the cave-mound spine origin (s = 0)
  static const double slope = 0.17;
  static const double floorY = slope * (zc - 30);
  static const double s0 = -3.0; // spine starts here (mouth)
  static const double sEnd = 17.0; // inner end of the tunnel
  static const double walkEnd = zc + 14.8; // the walk stops here (end of the chamber)

  // ------------------------------------------------------------ terrain function

  static double pathX(double z) {
    final a = 1.0 - smooth(zc - 90, zc - 40, z);
    return a * (9 * math.sin(z * 0.035) + 5 * math.sin(z * 0.081 + 1.3));
  }

  static double baseH(double z) {
    final zz = z < zc - 30 ? z : zc - 30;
    return slope * zz + 46 * smooth(zc + 6, zc + 46, z);
  }

  static double height(double x, double z) {
    final dx = x - pathX(z);
    final adx = dx.abs();
    final bh = baseH(z);
    final side = math.max(0.0, adx - 7.0);
    final sideH = 0.42 * math.pow(side, 1.2).toDouble();
    final wSide = smooth(3.0, 26.0, adx);
    final big = (fbm(x * 0.03 + 10, z * 0.03, 3, 4) - 0.5) * 2;
    final micro = noise2(x * 0.5, z * 0.5, 9) - 0.5;
    final hf = bh + sideH + big * 12.0 * wSide + micro * 0.7 * (0.4 + wSide);
    final w = smooth(2.4, 7.0, adx);
    final hp = bh + (noise2(x * 0.7, z * 0.7, 5) - 0.5) * 0.22;
    final h = lerpD(hp, hf, w);
    final pw = smooth(zc - 34, zc - 26, z) * (1 - smooth(zc + 22, zc + 34, z));
    final flatw = pw * (1 - smooth(11, 20, adx));
    final plat = floorY + (noise2(x * 0.3, z * 0.3, 4) - 0.5) * 0.15;
    return lerpD(h, plat, flatw);
  }

  // ------------------------------------------------------------ cave spine / profile

  static const List<List<double>> _keys = <List<double>>[
    <double>[-3, 0.95, 1.55],
    <double>[2.5, 0.95, 1.55],
    <double>[5.5, 0.75, 1.25],
    <double>[7.5, 0.80, 1.30],
    <double>[9.5, 1.5, 2.1],
    <double>[11.5, 1.9, 2.6],
    <double>[14.0, 1.9, 2.5],
    <double>[15.5, 1.3, 1.8],
    <double>[17.0, 0.55, 0.8],
  ];

  /// out[0] = half width, out[1] = height of the tunnel at spine position s.
  static void prof(double s, List<double> out) {
    if (s <= _keys.first[0]) {
      out[0] = _keys.first[1];
      out[1] = _keys.first[2];
      return;
    }
    for (var i = 0; i < _keys.length - 1; i++) {
      final a = _keys[i], b = _keys[i + 1];
      if (s <= b[0]) {
        final t = smooth(a[0], b[0], s);
        out[0] = lerpD(a[1], b[1], t);
        out[1] = lerpD(a[2], b[2], t);
        return;
      }
    }
    out[0] = _keys.last[1];
    out[1] = _keys.last[2];
  }

  static double spineX(double s) => 1.3 * math.sin(s * 0.28) * smooth(2, 8, s);

  static double spineHeading(double s) => math.atan2(spineX(s + 0.05) - spineX(s - 0.05), 0.1);

  /// Eye height above the floor (the walker crouches through the passage).
  static double eyeHeight(double s) {
    if (s < -6) return 1.62;
    if (s < -1) return lerpD(1.62, 1.12, smooth(-6, -1, s));
    var h = 1.12;
    if (s > 2.5) h = lerpD(1.12, 0.98, smooth(2.5, 4.5, s));
    if (s > 6.5) h = lerpD(0.98, 1.45, smooth(6.5, 9.5, s));
    return h;
  }

  /// Walking speed (m/s) at distance d along the path.
  static double walkSpeed(double d) {
    final s = d - zc;
    if (s < -8) return 2.1;
    if (s < 0) return lerpD(2.1, 1.0, smooth(-8, 0, s));
    return 0.85;
  }

  /// Camera base pose for distance [d] along the path.
  /// out: [0]=x, [1]=eye y, [2]=z, [3]=heading (yaw), [4]=s (spine coordinate)
  static void pose(double d, List<double> out) {
    final s = d - zc;
    if (s < s0) {
      final x = pathX(d);
      final gy = height(x, d);
      out[0] = x;
      out[1] = gy + eyeHeight(s);
      out[2] = d;
      out[3] = math.atan(pathX(d + 0.5) - pathX(d - 0.5));
    } else {
      out[0] = spineX(s);
      out[1] = floorY + eyeHeight(s);
      out[2] = d;
      out[3] = spineHeading(s);
    }
    out[4] = s;
  }

  // light points used by the cave light model
  static double get entrX => 0.0;
  static double get entrY => floorY + 0.9;
  static double get entrZ => zc + s0 + 0.5;
  static double get holeX => spineX(11.5);
  static double get holeY => floorY + 2.5;
  static double get holeZ => zc + 11.5;

  // ------------------------------------------------------------ building

  static bool _underMound(double x, double z) {
    final s = z - zc;
    if (s < s0 + 1.0 || s > sEnd + 0.6) return false;
    final p = <double>[0, 0];
    prof(s > sEnd ? sEnd : s, p);
    final thick = 0.45 + 3.6 * smooth(-3, 1.5, s);
    final wo = p[0] + thick * 0.3;
    return (x - spineX(s)).abs() < wo * 0.9;
  }

  static Future<WorldData> build({void Function(double)? onProgress}) async {
    final ext = <Mesh3D>[];
    onProgress?.call(0.02);
    await Future<void>.delayed(Duration.zero);
    _buildTerrain(ext);
    onProgress?.call(0.55);
    await Future<void>.delayed(Duration.zero);
    _buildProps(ext);
    onProgress?.call(0.8);
    await Future<void>.delayed(Duration.zero);
    _buildPebbles(ext);
    final cave = _buildCave();
    ext.add(cave[0]);
    onProgress?.call(1.0);
    return WorldData(ext, <Mesh3D>[cave[1]]);
  }

  // ---- terrain

  static void _terrainColor(double x, double z, double h, double nx, double ny, double nz, double ao, List<double> out) {
    final adx = (x - pathX(z)).abs();
    final slopeV = 1 - ny;
    final nzN = noise2(x * 0.35, z * 0.35, 31);
    final nz2 = noise2(x * 1.3, z * 1.3, 32);
    final rockiness = smooth(0.10, 0.42, slopeV + (nzN - 0.5) * 0.35);
    var r = 0.62 * (1 - rockiness) + 0.30 * rockiness;
    var g = 0.49 * (1 - rockiness) + 0.20 * rockiness;
    var b = 0.35 * (1 - rockiness) + 0.15 * rockiness;
    final strata = 0.5 + 0.5 * math.sin(h * 1.9 + nzN * 7.0);
    final k = (0.86 + 0.14 * strata) * (0.62 + 0.80 * nz2) * (0.85 + 0.3 * noise2(x * 3.1, z * 3.1, 33));
    r *= k;
    g *= k;
    b *= k;
    final hi = smooth(18, 60, h - floorY) * 0.25;
    r = r * (1 - hi) + 0.22 * hi;
    g = g * (1 - hi) + 0.16 * hi;
    b = b * (1 - hi) + 0.13 * hi;
    final t = (1 - smooth(1.4, 5.2, adx)) * 0.55;
    r = r * (1 - t) + 0.66 * t;
    g = g * (1 - t) + 0.55 * t;
    b = b * (1 - t) + 0.42 * t;
    shade(r, g, b, nx, ny, nz, ao, out);
  }

  static void _buildTerrain(List<Mesh3D> outMeshes) {
    const cs = 1.8;
    const chunk = 14;
    const xmin = -80.0, xmax = 80.0, zmin = -30.0, zmax = zc + 60.0;
    final nx = ((xmax - xmin) / cs).floor() + 1;
    final nz = ((zmax - zmin) / cs).floor() + 1;
    final hgt = Float32List(nx * nz);
    for (var j = 0; j < nz; j++) {
      for (var i = 0; i < nx; i++) {
        hgt[j * nx + i] = height(xmin + i * cs, zmin + j * cs);
      }
    }
    final col = List<double>.filled(3, 0.0);
    for (var cj = 0; cj < nz - 1; cj += chunk) {
      for (var ci = 0; ci < nx - 1; ci += chunk) {
        final mb = MeshBuilder();
        final j1 = math.min(cj + chunk, nz - 1);
        final i1 = math.min(ci + chunk, nx - 1);
        final w = i1 - ci + 1;
        final idx = List<int>.filled((j1 - cj + 1) * w, 0);
        for (var j = cj; j <= j1; j++) {
          for (var i = ci; i <= i1; i++) {
            final x = xmin + i * cs, z = zmin + j * cs;
            final h = hgt[j * nx + i];
            final jm = j > 0 ? j - 1 : 0, jp = j < nz - 1 ? j + 1 : nz - 1;
            final im = i > 0 ? i - 1 : 0, ip = i < nx - 1 ? i + 1 : nx - 1;
            final dhx = (hgt[j * nx + ip] - hgt[j * nx + im]) / ((ip - im) * cs);
            final dhz = (hgt[jp * nx + i] - hgt[jm * nx + i]) / ((jp - jm) * cs);
            final inv = 1.0 / math.sqrt(dhx * dhx + 1.0 + dhz * dhz);
            final avg = (hgt[j * nx + ip] + hgt[j * nx + im] + hgt[jp * nx + i] + hgt[jm * nx + i]) / 4;
            final ao = clampD(1 + (h - avg) * 0.10, 0.72, 1.08);
            _terrainColor(x, z, h, -dhx * inv, inv, -dhz * inv, ao, col);
            idx[(j - cj) * w + (i - ci)] = mb.v(x, h, z, col[0], col[1], col[2]);
          }
        }
        for (var j = cj; j < j1; j++) {
          for (var i = ci; i < i1; i++) {
            if (_underMound(xmin + (i + 0.5) * cs, zmin + (j + 0.5) * cs)) continue;
            final a = idx[(j - cj) * w + (i - ci)];
            final b = idx[(j - cj) * w + (i + 1 - ci)];
            final c = idx[(j + 1 - cj) * w + (i - ci)];
            final d = idx[(j + 1 - cj) * w + (i + 1 - ci)];
            if ((i + j) % 2 == 0) {
              mb.t(a, c, b);
              mb.t(b, c, d);
            } else {
              mb.t(a, c, d);
              mb.t(a, d, b);
            }
          }
        }
        outMeshes.add(mb.build());
      }
    }
  }

  // ---- rocks, trees, pebbles

  static void _addRock(MeshBuilder m, math.Random rng, double x, double z, double size, double sy) {
    final y0 = height(x, z);
    const rings = 4, seg = 7;
    final yaw = rng.nextDouble() * kTwoPi;
    final bm = 0.8 + 0.4 * rng.nextDouble();
    final rows = <List<int>>[];
    final out = List<double>.filled(3, 0.0);
    for (var r = 0; r <= rings; r++) {
      final phi = kPi * (r / rings);
      final row = <int>[];
      for (var k = 0; k < seg; k++) {
        final th = kTwoPi * k / seg + yaw;
        final rad = size * (0.78 + 0.45 * rng.nextDouble());
        final ex = math.sin(phi) * math.cos(th);
        final ey = math.cos(phi);
        final ez = math.sin(phi) * math.sin(th);
        final px = x + ex * rad;
        var py = y0 + ey * rad * sy + size * sy * 0.15;
        final pz = z + ez * rad * 1.15;
        if (ey < -0.2 && py < y0 - 0.25) py = y0 - 0.25;
        var nx = ex, ny = ey * 0.8 + 0.2, nz = ez;
        final inv = 1.0 / math.sqrt(nx * nx + ny * ny + nz * nz);
        nx *= inv;
        ny *= inv;
        nz *= inv;
        final f = bm * (0.9 + 0.2 * ey);
        shade(0.31 * f, 0.23 * f, 0.18 * f, nx, ny, nz, 1.0, out);
        row.add(m.v(px, py, pz, out[0], out[1], out[2]));
      }
      rows.add(row);
    }
    for (var r = 0; r < rings; r++) {
      for (var k = 0; k < seg; k++) {
        final a = rows[r][k], b = rows[r][(k + 1) % seg];
        final c = rows[r + 1][k], d = rows[r + 1][(k + 1) % seg];
        m.t(a, c, b);
        m.t(b, c, d);
      }
    }
  }

  static void _addAcacia(MeshBuilder m, math.Random rng, double x, double z) {
    final y0 = height(x, z);
    final hgt = 3.2 + rng.nextDouble() * 2.2;
    final lean = (rng.nextDouble() - 0.5) * 0.7;
    const segs = 5;
    final out = List<double>.filled(3, 0.0);
    shade(0.30, 0.24, 0.20, 0, 1, 0, 1.0, out);
    final tr = out[0], tg = out[1], tb = out[2];
    final rows = <List<int>>[];
    for (var r = 0; r < 3; r++) {
      final t = r / 2.0;
      final cx = x + lean * hgt * t * t;
      final cy = y0 + hgt * t * 0.9;
      final rad = 0.16 * (1 - 0.5 * t);
      final row = <int>[];
      for (var k = 0; k < segs; k++) {
        final a = kTwoPi * k / segs;
        row.add(m.v(cx + math.cos(a) * rad, cy, z + math.sin(a) * rad, tr, tg, tb));
      }
      rows.add(row);
    }
    for (var r = 0; r < 2; r++) {
      for (var k = 0; k < segs; k++) {
        final a = rows[r][k], b = rows[r][(k + 1) % segs];
        final c = rows[r + 1][k], d = rows[r + 1][(k + 1) % segs];
        m.t(a, c, b);
        m.t(b, c, d);
      }
    }
    final cx = x + lean * hgt;
    final cy = y0 + hgt * 0.9;
    final rr0 = 1.9 + rng.nextDouble() * 1.2;
    shade(0.20, 0.30, 0.20, 0, 1, 0, 1.0, out);
    final topV = m.v(cx, cy + 0.9, z, out[0], out[1], out[2]);
    const seg = 10;
    final ring1 = <int>[], ring2 = <int>[];
    for (var k = 0; k < seg; k++) {
      final a = kTwoPi * k / seg;
      final rr = rr0 * (0.85 + 0.3 * rng.nextDouble());
      shade(0.20, 0.30, 0.20, 0, 1, 0, 1.0, out);
      ring1.add(m.v(cx + math.cos(a) * rr * 0.6, cy + 0.6, z + math.sin(a) * rr * 0.6, out[0], out[1], out[2]));
      shade(0.16, 0.24, 0.16, 0, 0.5, 0, 0.8, out);
      ring2.add(m.v(cx + math.cos(a) * rr, cy + 0.15 + 0.2 * rng.nextDouble(), z + math.sin(a) * rr, out[0], out[1], out[2]));
    }
    shade(0.10, 0.14, 0.10, 0, 1, 0, 0.6, out);
    final under = m.v(cx, cy - 0.1, z, out[0], out[1], out[2]);
    for (var k = 0; k < seg; k++) {
      final k2 = (k + 1) % seg;
      m.t(topV, ring1[k], ring1[k2]);
      m.t(ring1[k], ring2[k], ring1[k2]);
      m.t(ring1[k2], ring2[k], ring2[k2]);
      m.t(under, ring2[k2], ring2[k]);
    }
  }

  static void _buildProps(List<Mesh3D> outMeshes) {
    final rng = math.Random(7);
    var count = 0, tries = 0;
    // rocks are grouped by 24 m slabs so that culling stays cheap
    final slabs = <int, MeshBuilder>{};
    while (count < 150 && tries < 2000) {
      tries++;
      final z = -20 + rng.nextDouble() * (zc - 4 + 20);
      final x = pathX(z) + (rng.nextDouble() * 80 - 40);
      final adx = (x - pathX(z)).abs();
      if (adx < 2.6 && rng.nextDouble() < 0.8) continue;
      if (z > zc - 46 && adx < 5.5) continue;
      const sizes = <double>[0.5, 0.7, 1.0, 1.4, 2.0, 2.8];
      final size = sizes[rng.nextInt(sizes.length)] * (0.8 + 0.5 * rng.nextDouble());
      final mb = slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());
      _addRock(mb, rng, x, z, size, 0.55 + 0.4 * rng.nextDouble());
      count++;
    }
    for (var i = 0; i < 14; i++) {
      final z = 10 + rng.nextDouble() * (zc - 40 - 10);
      final side = rng.nextBool() ? 1.0 : -1.0;
      final x = pathX(z) + side * (7 + rng.nextDouble() * 19);
      final mb = slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());
      _addAcacia(mb, rng, x, z);
    }
    for (final mb in slabs.values) {
      outMeshes.add(mb.build());
    }
  }

  static void _buildPebbles(List<Mesh3D> outMeshes) {
    final rng = math.Random(11);
    final groups = <int, MeshBuilder>{};
    final out = List<double>.filled(3, 0.0);
    for (var n = 0; n < 900; n++) {
      final z = -25 + rng.nextDouble() * (zc - 36 + 25);
      // roughly gaussian spread around the trail
      final g = (rng.nextDouble() + rng.nextDouble() + rng.nextDouble() - 1.5) * 2.4 * 6.0 / 1.5;
      final x = pathX(z) + g;
      if ((x - pathX(z)).abs() > 30) continue;
      final y = height(x, z);
      final sz = 0.12 + rng.nextDouble() * 0.38;
      final m = groups.putIfAbsent((z / 24).floor(), () => MeshBuilder());
      final bm = 0.7 + 0.6 * rng.nextDouble();
      shade(0.40 * bm, 0.31 * bm, 0.24 * bm, 0, 1, 0, 1.0, out);
      final topV = m.v(x, y + sz * (0.3 + 0.25 * rng.nextDouble()), z, out[0], out[1], out[2]);
      final ids = <int>[];
      for (var k = 0; k < 5; k++) {
        final a = kTwoPi * k / 5 + rng.nextDouble();
        final r = sz * (0.8 + 0.5 * rng.nextDouble());
        shade(0.40 * bm, 0.31 * bm, 0.24 * bm, math.cos(a), 0.4, math.sin(a), 0.85, out);
        ids.add(m.v(x + math.cos(a) * r, y - 0.02, z + math.sin(a) * r, out[0], out[1], out[2]));
      }
      for (var k = 0; k < 5; k++) {
        m.t(topV, ids[k], ids[(k + 1) % 5]);
      }
    }
    for (final mb in groups.values) {
      outMeshes.add(mb.build());
    }
  }

  // ---- cave mound (outer shell + front lip) and the tunnel (interior)

  static List<Mesh3D> _buildCave() {
    const n = 18;
    const step = 0.75;
    final inner = MeshBuilder();
    final outer = MeshBuilder();
    final sVals = <double>[];
    for (var s = s0; s <= sEnd + 0.001; s += step) {
      sVals.add(s);
    }
    sVals.add(sEnd + 0.45);
    final p = <double>[0, 0];
    final col = List<double>.filled(3, 0.0);
    final rowsIn = <List<int>>[];
    for (final s in sVals) {
      prof(s, p);
      var hw = p[0], hh = p[1];
      if (s > sEnd) {
        hw = 0.06;
        hh = 0.1;
      }
      final phi = spineHeading(s);
      final cx = spineX(s), cz = zc + s;
      final rx = math.cos(phi), rz = -math.sin(phi);
      final row = <int>[];
      for (var j = 0; j < n; j++) {
        final th = kTwoPi * j / n;
        final u = math.cos(th), v = math.sin(th);
        final nz = noise2(s * 0.7 + u * 1.8, v * 1.8 + s * 0.25, 21);
        final f = 1 + 0.44 * (nz - 0.5);
        final yc = hh * 0.52;
        var y = v >= 0 ? yc + (hh - yc) * v : math.max(0.0, yc + yc * 1.35 * v);
        var xl = hw * u * f;
        if (v < -0.3) xl *= 0.88;
        if (v >= 0) y *= f;
        final px = cx + rx * xl, pz = cz + rz * xl, py = floorY + y;
        final floor = v < -0.3;
        var br = floor ? 0.50 : 0.36, bg = floor ? 0.41 : 0.27, bb = floor ? 0.31 : 0.21;
        if (v > 0.5) {
          br *= 0.82;
          bg *= 0.82;
          bb *= 0.82;
        }
        final k = 0.78 + 0.45 * noise2(s * 2.1 + j, j * 1.7, 22);
        br *= k;
        bg *= k;
        bb *= k;
        row.add(inner.v(px, py, pz, br * ShadeStyle.tintR * 1.2, bg * ShadeStyle.tintG * 1.2, bb * ShadeStyle.tintB * 1.2));
      }
      rowsIn.add(row);
    }
    for (var r = 0; r < sVals.length - 1; r++) {
      for (var j = 0; j < n; j++) {
        final j2 = (j + 1) % n;
        final a = rowsIn[r][j], b = rowsIn[r][j2];
        final c = rowsIn[r + 1][j], d = rowsIn[r + 1][j2];
        inner.t(a, c, b);
        inner.t(b, c, d);
      }
    }

    final rowsOut = <List<int>>[];
    for (final s in sVals) {
      prof(s, p);
      var hw = p[0], hh = p[1];
      if (s > sEnd) {
        hw = 0.06;
        hh = 0.1;
      }
      final thick = 0.45 + 3.6 * smooth(-3, 1.5, s);
      final thickTop = 0.5 + 2.6 * smooth(-3, 2.5, s);
      final taper = 1 - smooth(sEnd - 2.5, sEnd + 3.0, s);
      double wo, ho;
      if (s <= sEnd) {
        wo = hw + thick * (0.3 + 0.7 * taper);
        ho = hh + thickTop * taper;
      } else {
        wo = hw + thick * 0.3;
        ho = hh + 0.3;
      }
      final phi = spineHeading(s);
      final cx = spineX(s), cz = zc + s;
      final rx = math.cos(phi), rz = -math.sin(phi);
      final row = <int>[];
      for (var j = 0; j < n; j++) {
        final th = kTwoPi * j / n;
        final u = math.cos(th), v = math.sin(th);
        final nz = noise2(s * 0.45 + u * 2.2 + 40, v * 2.2 + s * 0.3, 23);
        final f = 1 + 0.35 * (nz - 0.5);
        final y = v >= 0 ? ho * math.pow(v, 0.8).toDouble() * f : -1.2;
        final xl = wo * u * f;
        final px = cx + rx * xl, pz = cz + rz * xl, py = floorY + y;
        var nx = rx * u, ny = math.max(v, 0.15), nzz = rz * u;
        final inv = 1.0 / math.sqrt(nx * nx + ny * ny + nzz * nzz);
        nx *= inv;
        ny *= inv;
        nzz *= inv;
        final nn = noise2(px * 0.4, pz * 0.4 + py * 0.3, 24);
        final bm = 0.8 + 0.4 * nn;
        final ao = clampD(0.8 + 0.3 * (py - floorY) / 4.0, 0.75, 1.05);
        shade(0.33 * bm, 0.24 * bm, 0.18 * bm, nx, ny, nzz, ao, col);
        row.add(outer.v(px, py, pz, col[0], col[1], col[2]));
      }
      rowsOut.add(row);
    }
    for (var r = 0; r < sVals.length - 1; r++) {
      for (var j = 0; j < n; j++) {
        final j2 = (j + 1) % n;
        final a = rowsOut[r][j], b = rowsOut[r][j2];
        final c = rowsOut[r + 1][j], d = rowsOut[r + 1][j2];
        outer.t(a, c, b);
        outer.t(b, c, d);
      }
    }
    // front lip: tunnel ring 0 -> outer ring 0 (exterior-lit copies of the inner ring)
    final innerMesh = inner.build(interior: true);
    final ann = <int>[];
    for (var j = 0; j < n; j++) {
      final vi = rowsIn[0][j];
      shade(0.26, 0.19, 0.14, 0, 0.25, -1, 0.75, col);
      ann.add(outer.v(innerMesh.pos[vi * 3], innerMesh.pos[vi * 3 + 1], innerMesh.pos[vi * 3 + 2], col[0], col[1], col[2]));
    }
    for (var j = 0; j < n; j++) {
      final j2 = (j + 1) % n;
      final a = ann[j], b = ann[j2];
      final c = rowsOut[0][j], d = rowsOut[0][j2];
      outer.t(a, c, b);
      outer.t(b, c, d);
    }
    return <Mesh3D>[outer.build(), innerMesh];
  }
}
