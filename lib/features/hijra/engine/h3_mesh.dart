import 'dart:math' as math;
import 'dart:typed_data';

/// A static triangle mesh: world-space vertices + baked vertex colours (0..1).
class Mesh3D {
  final Float32List pos; // x,y,z per vertex
  final Float32List col; // r,g,b per vertex
  final Int32List tri; // 3 vertex indices per triangle
  final bool interior; // lit by the "cave" light model, drawn in the 2nd pass
  final double cx, cy, cz, radius; // bounding sphere

  /// Optional per-vertex wind weight in "sway units" (null = a fully static mesh).
  /// Grass tips / palm fronds carry weights > 0; the renderer displaces them with a gust function.
  final Float32List? sway;

  Mesh3D(this.pos, this.col, this.tri, this.interior, this.cx, this.cy, this.cz, this.radius, {this.sway});

  int get vertexCount => pos.length ~/ 3;
  int get triCount => tri.length ~/ 3;
}

/// Collects vertices / triangles, then bakes them into a [Mesh3D].
class MeshBuilder {
  final List<double> _p = <double>[];
  final List<double> _c = <double>[];
  final List<int> _t = <int>[];
  final List<double> _s = <double>[];
  bool _anySway = false;

  /// Wind weight given to every vertex added from now on (0 = rigid). Set it back to 0 afterwards.
  double sway = 0.0;

  int get count => _p.length ~/ 3;
  int get triCount => _t.length ~/ 3;

  int v(double x, double y, double z, double r, double g, double b) {
    _p..add(x)..add(y)..add(z);
    _c
      ..add(r < 0 ? 0 : (r > 1 ? 1 : r))
      ..add(g < 0 ? 0 : (g > 1 ? 1 : g))
      ..add(b < 0 ? 0 : (b > 1 ? 1 : b));
    _s.add(sway);
    if (sway != 0.0) _anySway = true;
    return _p.length ~/ 3 - 1;
  }

  void t(int a, int b, int c) {
    _t..add(a)..add(b)..add(c);
  }

  Mesh3D build({bool interior = false}) {
    final n = _p.length ~/ 3;
    if (n == 0) {
      return Mesh3D(Float32List(0), Float32List(0), Int32List(0), interior, 0, 0, 0, 0);
    }
    var minX = double.infinity, minY = double.infinity, minZ = double.infinity;
    var maxX = -double.infinity, maxY = -double.infinity, maxZ = -double.infinity;
    for (var i = 0; i < n; i++) {
      final x = _p[i * 3], y = _p[i * 3 + 1], z = _p[i * 3 + 2];
      if (x < minX) minX = x;
      if (y < minY) minY = y;
      if (z < minZ) minZ = z;
      if (x > maxX) maxX = x;
      if (y > maxY) maxY = y;
      if (z > maxZ) maxZ = z;
    }
    final cx = (minX + maxX) / 2, cy = (minY + maxY) / 2, cz = (minZ + maxZ) / 2;
    var r2 = 0.0;
    for (var i = 0; i < n; i++) {
      final dx = _p[i * 3] - cx, dy = _p[i * 3 + 1] - cy, dz = _p[i * 3 + 2] - cz;
      final d2 = dx * dx + dy * dy + dz * dz;
      if (d2 > r2) r2 = d2;
    }
    return Mesh3D(
      Float32List.fromList(_p),
      Float32List.fromList(_c),
      Int32List.fromList(_t),
      interior,
      cx,
      cy,
      cz,
      math.sqrt(r2),
      sway: _anySway ? Float32List.fromList(_s) : null,
    );
  }
}

// ---------------------------------------------------------------- shading

/// Global look used while BAKING a world (set it before building a station).
class ShadeStyle {
  ShadeStyle._();

  static double lx = -0.35, ly = 0.78, lz = -0.52; // direction TO the light (normalised)
  static double tintR = 0.70, tintG = 0.84, tintB = 1.18;
  static double exposure = 0.46;
  static double ambient = 0.50;
  static double diffuse = 0.62;

  static void _setDir(double x, double y, double z) {
    final inv = 1.0 / math.sqrt(x * x + y * y + z * z);
    lx = x * inv;
    ly = y * inv;
    lz = z * inv;
  }

  /// Faint starlight, bluish.
  static void night() {
    _setDir(-0.35, 0.78, -0.52);
    tintR = 0.84;
    tintG = 0.88;
    tintB = 1.10;
    exposure = 0.46;
    ambient = 0.50;
    diffuse = 0.62;
  }

  /// High midday sun, warm and hard (the sun disc is at [sunAz],[sunEl]).
  static void noon(double sunAz, double sunEl) {
    _setDir(math.cos(sunEl) * math.sin(sunAz), math.sin(sunEl), math.cos(sunEl) * math.cos(sunAz));
    tintR = 1.0;
    tintG = 0.95;
    tintB = 0.86;
    exposure = 0.92;
    ambient = 0.34;
    diffuse = 0.95;
  }

  /// Early morning: low sun ahead, cool-gold light.
  static void morning(double sunAz, double sunEl) {
    _setDir(math.cos(sunEl) * math.sin(sunAz), math.sin(sunEl), math.cos(sunEl) * math.cos(sunAz));
    tintR = 1.02;
    tintG = 0.97;
    tintB = 0.88;
    exposure = 0.92;
    ambient = 0.42;
    diffuse = 0.92;
  }

  /// Sunset: very low orange sun.
  static void sunset(double sunAz, double sunEl) {
    _setDir(math.cos(sunEl) * math.sin(sunAz), math.sin(sunEl), math.cos(sunEl) * math.cos(sunAz));
    tintR = 1.16;
    tintG = 0.88;
    tintB = 0.62;
    exposure = 0.90;
    ambient = 0.44;
    diffuse = 0.95;
  }

  /// Late afternoon: low, golden, long shadows.
  static void golden(double sunAz, double sunEl) {
    _setDir(math.cos(sunEl) * math.sin(sunAz), math.sin(sunEl), math.cos(sunEl) * math.cos(sunAz));
    tintR = 1.08;
    tintG = 0.93;
    tintB = 0.74;
    exposure = 0.90;
    ambient = 0.40;
    diffuse = 0.95;
  }
}

/// Bakes a Gouraud colour for a vertex: base colour, normal, ambient occlusion and a
/// direct-light visibility term [lit] (1 = in the light, 0 = in cast shadow).
/// Writes r,g,b (0..1) into [out].
void shade(double br, double bg, double bb, double nx, double ny, double nz, double ao, List<double> out, [double lit = 1.0]) {
  final d = nx * ShadeStyle.lx + ny * ShadeStyle.ly + nz * ShadeStyle.lz;
  final dd = d > 0 ? d : 0.0;
  // hemispheric ambient: surfaces facing the sky catch more sky light than those facing the ground
  final nyc = ny < -1.0 ? -1.0 : (ny > 1.0 ? 1.0 : ny);
  final hemi = 0.88 + 0.24 * (nyc * 0.5 + 0.5);
  final s = (ShadeStyle.ambient * hemi + ShadeStyle.diffuse * dd * lit) * ao * ShadeStyle.exposure;
  out[0] = (br * s * ShadeStyle.tintR).clamp(0.0, 1.0).toDouble();
  out[1] = (bg * s * ShadeStyle.tintG).clamp(0.0, 1.0).toDouble();
  out[2] = (bb * s * ShadeStyle.tintB).clamp(0.0, 1.0).toDouble();
}
