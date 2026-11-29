import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'h3_env.dart';
import 'h3_math.dart';
import 'h3_mesh.dart';
import 'h3_shaders.dart';
import 'h3_texture.dart';

/// Camera of the first-person walker.
class H3Camera {
  double x = 0, y = 1.6, z = 0;
  double yaw = 0, pitch = 0, roll = 0;

  /// Field-of-view scale (1 = normal). A slight push while walking gives a sense of speed.
  double zoom = 1.0;
}

/// A very small software-transform / GPU-raster 3D renderer:
///  * vertices are transformed on the CPU (fog / cave light computed per vertex),
///  * triangles are near-plane clipped, depth-bucketed (painter's algorithm),
///  * everything is drawn with ONE `drawVertices` call per layer (Gouraud colours).
/// Layer 0 = outdoor meshes, layer 1 = the cave interior (drawn on top).
class Renderer3D {
  static const int _maxVerts = 8192;
  static const int _maxTris = 64000;
  static const int _nB = 720;
  static const double _near = 0.3;

  /// 0 = low, 1 = medium, 2 = high
  int quality = 1;

  double get viewRadius => quality == 0 ? 36.0 : (quality == 1 ? 58.0 : 82.0);
  int get dustCount => quality == 0 ? 20 : (quality == 1 ? 44 : 72);

  // per-vertex scratch (+8 spare slots for clipped vertices)
  final Float32List _vx = Float32List(_maxVerts + 8);
  final Float32List _vy = Float32List(_maxVerts + 8);
  final Float32List _vz = Float32List(_maxVerts + 8);
  final Float32List _cr = Float32List(_maxVerts + 8);
  final Float32List _cg = Float32List(_maxVerts + 8);
  final Float32List _cb = Float32List(_maxVerts + 8);
  final Float32List _vu = Float32List(_maxVerts + 8);
  final Float32List _vv = Float32List(_maxVerts + 8);

  // per-triangle store
  final Float32List _triPos = Float32List(_maxTris * 6);
  final Float32List _triUV = Float32List(_maxTris * 6);
  final Int32List _triCol = Int32List(_maxTris * 3);
  final Uint16List _triBk = Uint16List(_maxTris);
  int _triCount = 0;
  final Int32List _bCount = Int32List(_nB + 1);
  final Int32List _order = Int32List(_maxTris);
  final Float32List _outPos = Float32List(_maxTris * 6);
  final Float32List _outUV = Float32List(_maxTris * 6);
  final Int32List _outCol = Int32List(_maxTris * 3);

  int lastTriCount = 0;

  /// True when the last frame hit the triangle cap (some triangles were dropped): the screen
  /// uses it to step the quality down instead of showing holes.
  bool overflowed = false;

  /// Surface-detail texture over the vertex colours (turned off with the "effects" button
  /// and in the lowest quality).
  bool useTexture = true;
  bool _textured = false;
  double _gain = 1.0;
  final Paint _texPaint = Paint()..isAntiAlias = false;

  /// Horizon line (logical px from the top) of the last frame; the post pass bends the air there.
  double horizonY = 0;

  // fires (torches): flicker + sprites
  static const int _maxFires = 48;
  final Float32List _fx = Float32List(_maxFires);
  final Float32List _fy = Float32List(_maxFires);
  final Float32List _fz = Float32List(_maxFires);
  final Float32List _fireK = Float32List(_maxFires);
  final Int32List _nearIdx = Int32List(_maxFires);
  int _fireN = 0;
  int _nearN = 0;
  double _time = 0;
  double _windAmt = 1.0;
  double _sx = 0, _sy = 0, _sz = 0;

  // frame state
  double _camX = 0, _camY = 0, _camZ = 0;
  double _cyaw = 1, _syaw = 0, _cp = 1, _sp = 0;
  double _focal = 400, _scx = 0, _scy = 0;
  double _w = 0, _h = 0;
  double _kx = 1, _ky = 1;
  double _R = 52, _fogNear = 15, _fogFar = 50, _farZ = 60;
  double _fogR = 0.075, _fogG = 0.095, _fogB = 0.175;
  double _sunX = 0, _sunZ = 1, _glow = 0;
  InteriorLight? _light;

  final Paint _meshPaint = Paint()..isAntiAlias = false;
  final Paint _firePaint = Paint()..blendMode = BlendMode.plus;
  final Paint _grainPaint = Paint()..blendMode = BlendMode.overlay;
  final Paint _sparkPaint = Paint()..blendMode = BlendMode.plus;
  late final Shader _flameHalo = Gradient.radial(
    Offset.zero,
    1.0,
    const <Color>[Color(0x99FF9A33), Color(0x40FF6A14), Color(0x00FF6A14)],
    const <double>[0.0, 0.35, 1.0],
  );
  late final Shader _flameCore = Gradient.radial(
    Offset.zero,
    1.0,
    const <Color>[Color(0xDDFFF1C4), Color(0x66FFC060), Color(0x00FFC060)],
    const <double>[0.0, 0.4, 1.0],
  );
  final Sky _sky = Sky();
  final Dust _dust = Dust();

  /// [caveAmount] 0..1 (how deep inside the cave), [pulse] 0..1 heartbeat vignette,
  /// [dt] seconds since the last frame (for the dust).
  void paint(Canvas canvas, Size size, WorldData world, SceneEnv env, H3Camera cam, double time, double dt,
      {double caveAmount = 0.0, double pulse = 0.0}) {
    lastTriCount = 0;
    overflowed = false;
    _textured = useTexture && quality > 0 && H3Texture.shader != null;
    _gain = _textured ? 1.0 / H3Texture.kMean : 1.0;
    _time = time;
    _windAmt = env.night ? 0.55 : 1.0;
    _w = size.width;
    _h = size.height;
    _focal = math.max(_w * 1.0, _h * 0.64) * cam.zoom;
    _scx = _w / 2;
    _scy = _h / 2;
    _kx = (_w / 2) / _focal + 0.2;
    _ky = (_h / 2) / _focal + 0.2;
    _camX = cam.x;
    _camY = cam.y;
    _camZ = cam.z;
    _cyaw = math.cos(cam.yaw);
    _syaw = math.sin(cam.yaw);
    _cp = math.cos(cam.pitch);
    _sp = math.sin(cam.pitch);
    _R = viewRadius;
    _fogNear = _R * env.fogNearK;
    _fogFar = _R * env.fogFarK;
    _fogR = env.fogR;
    _fogG = env.fogG;
    _fogB = env.fogB;
    _sunX = math.sin(env.sunAz);
    _sunZ = math.cos(env.sunAz);
    _glow = env.night ? 0.0 : env.sunGlow;
    _light = world.light;
    _setupFires(world.fires);

    canvas.save();
    // head sway (roll) with a slight zoom to hide the corners
    if (cam.roll.abs() > 0.0001) {
      canvas.translate(_w / 2, _h / 2);
      canvas.rotate(cam.roll);
      canvas.scale(1.04, 1.04);
      canvas.translate(-_w / 2, -_h / 2);
    }

    _sky.quality = quality;
    _sky.paint(canvas, size, env, cam, _focal, time);

    _farZ = _R + 8;
    _drawLayer(canvas, world.exterior, false);
    _farZ = 45;
    _drawLayer(canvas, world.interior, true);
    _paintFires(canvas);

    _dust.paint(canvas, size, env, cam, _focal, time, dt, dustCount, caveAmount);
    canvas.restore();
    horizonY = _scy + math.tan(cam.pitch) * _focal;
  }

  /// Screen-space finishing drawn AFTER the (optional) post pass so it is not blurred by it:
  /// vignette (cave / heartbeat) and fine film grain.
  void paintOverlay(Canvas canvas, Size size, SceneEnv env, double time, {double caveAmount = 0.0, double pulse = 0.0}) {
    _paintVignette(canvas, size, env, caveAmount, pulse);

    // fine film grain / dither (BlendMode.overlay: mid-grey = no change)
    final g = HijraShaders.grain;
    if (g != null && quality > 0) {
      HijraShaders.setGrain(g, size.width, size.height, time, env.night ? 0.085 : 0.055);
      _grainPaint.shader = g;
      canvas.drawRect(Offset.zero & size, _grainPaint);
    }
  }

  // ---------------------------------------------------------------- fires

  void _setupFires(List<FireSource> fires) {
    var n = fires.length;
    if (n > _maxFires) n = _maxFires;
    _fireN = n;
    for (var i = 0; i < n; i++) {
      final f = fires[i];
      _fx[i] = f.x;
      _fy[i] = f.y;
      _fz[i] = f.z;
      final ph = i * 2.399;
      _fireK[i] = 1.0 + 0.16 * math.sin(_time * 9.0 + ph) + 0.10 * math.sin(_time * 23.0 + ph * 1.7) + 0.06 * math.sin(_time * 3.1 + ph * 0.6);
    }
  }

  /// Projects a world point to the screen into [_sx],[_sy],[_sz]; false when behind the camera.
  bool _project(double wx, double wy, double wz) {
    final dx = wx - _camX, dy = wy - _camY, dz = wz - _camZ;
    final x1 = dx * _cyaw - dz * _syaw;
    final z1 = dx * _syaw + dz * _cyaw;
    final y2 = dy * _cp - z1 * _sp;
    final z2 = dy * _sp + z1 * _cp;
    if (z2 < 0.6) return false;
    _sx = _scx + x1 / z2 * _focal;
    _sy = _scy - y2 / z2 * _focal;
    _sz = z2;
    return true;
  }

  /// Flame glow + hot core + a few rising sparks (additive). Drawn over the scene: a torch hidden
  /// behind a wall would still glow, which is fine for the open lane where they stand.
  void _paintFires(Canvas canvas) {
    for (var i = 0; i < _fireN; i++) {
      if (!_project(_fx[i], _fy[i], _fz[i])) continue;
      final z2 = _sz;
      if (z2 > _R) continue;
      final unit = _focal / z2; // pixels per metre at this depth
      final k = _fireK[i];
      final fade = 1.0 - smooth(_R * 0.55, _R, z2);
      final halo = unit * 1.7 * k * fade;
      if (_sx < -halo || _sx > _w + halo || _sy < -halo || _sy > _h + halo) continue;
      final sx = _sx, sy = _sy;
      if (halo > 1.0) {
        canvas.save();
        canvas.translate(sx, sy);
        canvas.scale(halo);
        _firePaint.shader = _flameHalo;
        canvas.drawCircle(Offset.zero, 1.0, _firePaint);
        canvas.restore();
      }
      final core = unit * 0.22 * (0.9 + 0.2 * k) * fade;
      if (core > 0.8) {
        canvas.save();
        canvas.translate(sx, sy);
        canvas.scale(core);
        _firePaint.shader = _flameCore;
        canvas.drawCircle(Offset.zero, 1.0, _firePaint);
        canvas.restore();
      }
      // sparks
      for (var s = 0; s < 3; s++) {
        final ph = (_time * 0.55 + s / 3.0 + hash2(i, s, 9)) % 1.0;
        final wx2 = _fx[i] + math.sin(_time * 1.7 + i * 3.0 + s * 2.0) * 0.25 * ph;
        final wy2 = _fy[i] + 0.1 + ph * 1.5;
        final wz2 = _fz[i] + math.cos(_time * 1.3 + s * 1.7) * 0.2 * ph;
        if (!_project(wx2, wy2, wz2)) continue;
        final a = (1.0 - ph) * fade;
        if (a <= 0.02) continue;
        _sparkPaint.shader = null;
        _sparkPaint.color = Color.fromRGBO(255, 176, 80, a.clamp(0.0, 1.0).toDouble());
        final r = math.max(0.7, _focal / _sz * 0.012);
        canvas.drawCircle(Offset(_sx, _sy), r, _sparkPaint);
      }
    }
  }

  // ---------------------------------------------------------------- vignette

  void _paintVignette(Canvas canvas, Size size, SceneEnv env, double cave, double pulse) {
    final r = math.sqrt(size.width * size.width + size.height * size.height) * 0.55;
    final a = env.vignette + 0.30 * cave + 0.18 * pulse;
    final inner = 0.50 - 0.10 * pulse - 0.08 * cave;
    final shader = Gradient.radial(
      Offset(size.width / 2, size.height / 2),
      r,
      <Color>[const Color(0x00000000), const Color(0x00000000), Color.fromRGBO(0, 0, 0, a.clamp(0.0, 0.95).toDouble())],
      <double>[0.0, inner.clamp(0.1, 0.9).toDouble(), 1.0],
    );
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  // ---------------------------------------------------------------- layers

  void _drawLayer(Canvas canvas, List<Mesh3D> meshes, bool interior) {
    _triCount = 0;
    for (final m in meshes) {
      final n = m.vertexCount;
      if (n == 0 || n > _maxVerts) continue;
      final dxw = m.cx - _camX, dyw = m.cy - _camY, dzw = m.cz - _camZ;
      if (!interior) {
        final dist = math.sqrt(dxw * dxw + dyw * dyw + dzw * dzw);
        if (dist - m.radius > _R) continue;
        final x1 = dxw * _cyaw - dzw * _syaw;
        final z1 = dxw * _syaw + dzw * _cyaw;
        final y2 = dyw * _cp - z1 * _sp;
        final z2 = dyw * _sp + z1 * _cp;
        final rr = m.radius;
        if (z2 + rr < _near) continue;
        if (x1.abs() - rr > (z2 + rr) * _kx) continue;
        if (y2.abs() - rr > (z2 + rr) * _ky) continue;
      }
      _nearN = 0;
      if (!interior && _fireN > 0) {
        for (var q = 0; q < _fireN; q++) {
          final ddx = _fx[q] - m.cx, ddy = _fy[q] - m.cy, ddz = _fz[q] - m.cz;
          final lim = m.radius + 8.5;
          if (ddx * ddx + ddy * ddy + ddz * ddz < lim * lim) _nearIdx[_nearN++] = q;
        }
      }
      _transform(m, interior);
      final tri = m.tri;
      final tn = tri.length;
      for (var t = 0; t < tn; t += 3) {
        _tri(tri[t], tri[t + 1], tri[t + 2]);
      }
    }
    _flush(canvas);
  }

  void _transform(Mesh3D m, bool interior) {
    final pos = m.pos;
    final col = m.col;
    final n = m.vertexCount;
    final lt = _light;
    final ex = lt?.ex ?? 0.0, ey = lt?.ey ?? 0.0, ez = lt?.ez ?? 0.0;
    final hx = lt?.hx ?? 0.0, hy = lt?.hy ?? 0.0, hz = lt?.hz ?? 0.0;
    final kEntr = lt?.entrance ?? 0.0;
    final kHole = lt?.hole ?? 0.0;
    final kGlow = lt?.glow ?? 0.4;
    final fogSpan = _fogFar - _fogNear;
    final sw = interior ? null : m.sway;
    for (var i = 0; i < n; i++) {
      final i3 = i * 3;
      var wx = pos[i3];
      final wy = pos[i3 + 1];
      var wz = pos[i3 + 2];
      if (sw != null) {
        final sv = sw[i];
        if (sv > 0) {
          // wind: a travelling gust (mean lean + two sine layers), stronger at the tips
          final ph = _time * 1.35 + wx * 0.31 + wz * 0.23;
          final g = 0.35 + math.sin(ph) + 0.5 * math.sin(ph * 2.7 + 1.3);
          final g2 = math.sin(ph * 0.8 + 2.1);
          wx += g * sv * 0.075 * _windAmt;
          wz += g2 * sv * 0.05 * _windAmt;
        }
      }
      if (_textured) {
        // surface-detail UVs straight from the world position (non-degenerate for every face
        // orientation); a slow sine warp hides the repeat of the tile
        _vu[i] = (wx + 0.55 * wy) * H3Texture.texelsPerMetre + 14.0 * math.sin(wz * 0.13 + wx * 0.05);
        _vv[i] = (wz + 0.55 * wy) * H3Texture.texelsPerMetre + 14.0 * math.sin(wx * 0.11 - wz * 0.04);
      }
      final dx = wx - _camX, dy = wy - _camY, dz = wz - _camZ;
      final x1 = dx * _cyaw - dz * _syaw;
      final z1 = dx * _syaw + dz * _cyaw;
      _vx[i] = x1;
      _vy[i] = dy * _cp - z1 * _sp;
      _vz[i] = dy * _sp + z1 * _cp;
      final br = col[i3], bg = col[i3 + 1], bb = col[i3 + 2];
      final d = math.sqrt(dx * dx + dy * dy + dz * dz);
      if (!interior) {
        var f = (d - _fogNear) / fogSpan;
        f = f < 0 ? 0.0 : (f > 1 ? 1.0 : f);
        f = f * f * (3 - 2 * f);
        var fr = _fogR, fg = _fogG, fb = _fogB;
        if (_glow > 0 && f > 0) {
          // warm aerial haze towards the sun
          final hd = math.sqrt(dx * dx + dz * dz) + 1e-4;
          final dd = (dx * _sunX + dz * _sunZ) / hd;
          if (dd > 0) {
            final d2 = dd * dd;
            final gl = _glow * d2 * d2 * dd * f;
            fr += gl * 0.36;
            fg += gl * 0.26;
            fb += gl * 0.12;
          }
        }
        var ar = 0.0, ag = 0.0, ab = 0.0;
        for (var q = 0; q < _nearN; q++) {
          // torch flicker: only the VARIATION around the baked fire light is added here
          final fi = _nearIdx[q];
          final ex2 = _fx[fi] - wx, ey2 = _fy[fi] - wy, ez2 = _fz[fi] - wz;
          final fd2 = ex2 * ex2 + ey2 * ey2 + ez2 * ez2;
          if (fd2 < 64.0) {
            final fw = 1 - math.sqrt(fd2) / 8.0;
            final ww = fw * fw * (_fireK[fi] - 1.0) * 0.55;
            ar += ww;
            ag += ww * 0.45;
            ab += ww * 0.10;
          }
        }
        _cr[i] = br * (1 - f) + fr * f + ar;
        _cg[i] = bg * (1 - f) + fg * f + ag;
        _cb[i] = bb * (1 - f) + fb * f + ab;
      } else {
        final ax = wx - ex, ay = wy - ey, az = wz - ez;
        final dE = math.sqrt(ax * ax + ay * ay + az * az);
        final bx = wx - hx, by = wy - hy, bz = wz - hz;
        final dH = math.sqrt(bx * bx + by * by + bz * bz);
        final qd = d / 2.2;
        final glow = kGlow / (1 + qd * qd);
        final qe = dE / 3.2;
        final entr = kEntr / (1 + qe * qe);
        final qh = dH / 2.4;
        final hole = kHole / (1 + qh * qh);
        final lr = 0.040 + glow + entr * 0.55 + hole * 0.62;
        final lg = 0.045 + glow * 0.93 + entr * 0.66 + hole * 0.74;
        final lb = 0.060 + glow * 0.82 + entr * 0.95 + hole * 1.0;
        _cr[i] = math.min(1.0, br * lr);
        _cg[i] = math.min(1.0, bg * lg);
        _cb[i] = math.min(1.0, bb * lb);
      }
    }
  }

  void _cut(int slot, int i, int o) {
    final t = (_near - _vz[i]) / (_vz[o] - _vz[i]);
    _vx[slot] = _vx[i] + (_vx[o] - _vx[i]) * t;
    _vy[slot] = _vy[i] + (_vy[o] - _vy[i]) * t;
    _vz[slot] = _near;
    _cr[slot] = _cr[i] + (_cr[o] - _cr[i]) * t;
    _cg[slot] = _cg[i] + (_cg[o] - _cg[i]) * t;
    _cb[slot] = _cb[i] + (_cb[o] - _cb[i]) * t;
    _vu[slot] = _vu[i] + (_vu[o] - _vu[i]) * t;
    _vv[slot] = _vv[i] + (_vv[o] - _vv[i]) * t;
  }

  void _tri(int a, int b, int c) {
    final ia = _vz[a] > _near, ib = _vz[b] > _near, ic = _vz[c] > _near;
    if (ia && ib && ic) {
      _emit(a, b, c);
      return;
    }
    if (!ia && !ib && !ic) return;
    var i1 = -1, i2 = -1, o1 = -1, o2 = -1;
    if (ia) {
      i1 = a;
    } else {
      o1 = a;
    }
    if (ib) {
      if (i1 < 0) {
        i1 = b;
      } else {
        i2 = b;
      }
    } else {
      if (o1 < 0) {
        o1 = b;
      } else {
        o2 = b;
      }
    }
    if (ic) {
      if (i1 < 0) {
        i1 = c;
      } else {
        i2 = c;
      }
    } else {
      if (o1 < 0) {
        o1 = c;
      } else {
        o2 = c;
      }
    }
    const s0 = _maxVerts, s1 = _maxVerts + 1;
    if (i2 < 0) {
      // one vertex in front
      _cut(s0, i1, o1);
      _cut(s1, i1, o2);
      _emit(i1, s0, s1);
    } else {
      // two vertices in front -> quad -> two triangles
      _cut(s0, i1, o1);
      _cut(s1, i2, o1);
      _emit(i1, i2, s1);
      _emit(i1, s1, s0);
    }
  }

  static double _cl(double v) => v < -20000 ? -20000.0 : (v > 20000 ? 20000.0 : v);

  void _emit(int a, int b, int c) {
    if (_triCount >= _maxTris) {
      overflowed = true;
      return;
    }
    final za = _vz[a], zb = _vz[b], zc = _vz[c];
    final fa = _focal / za, fb = _focal / zb, fc = _focal / zc;
    final x0 = _cl(_scx + _vx[a] * fa), y0 = _cl(_scy - _vy[a] * fa);
    final x1 = _cl(_scx + _vx[b] * fb), y1 = _cl(_scy - _vy[b] * fb);
    final x2 = _cl(_scx + _vx[c] * fc), y2 = _cl(_scy - _vy[c] * fc);
    const mg = 12.0;
    if (x0 < -mg && x1 < -mg && x2 < -mg) return;
    if (x0 > _w + mg && x1 > _w + mg && x2 > _w + mg) return;
    if (y0 < -mg && y1 < -mg && y2 < -mg) return;
    if (y0 > _h + mg && y1 > _h + mg && y2 > _h + mg) return;
    final cross = (x1 - x0) * (y2 - y0) - (x2 - x0) * (y1 - y0);
    if (cross < 0.25 && cross > -0.25) return;
    final zAvg = (za + zb + zc) / 3.0;
    var bk = ((_farZ - zAvg) / _farZ * (_nB - 1)).toInt();
    if (bk < 0) {
      bk = 0;
    } else if (bk >= _nB) {
      bk = _nB - 1;
    }
    final t = _triCount++;
    final p = t * 6;
    _triPos[p] = x0;
    _triPos[p + 1] = y0;
    _triPos[p + 2] = x1;
    _triPos[p + 3] = y1;
    _triPos[p + 4] = x2;
    _triPos[p + 5] = y2;
    if (_textured) {
      _triUV[p] = _vu[a];
      _triUV[p + 1] = _vv[a];
      _triUV[p + 2] = _vu[b];
      _triUV[p + 3] = _vv[b];
      _triUV[p + 4] = _vu[c];
      _triUV[p + 5] = _vv[c];
    }
    final q = t * 3;
    _triCol[q] = _pack(_cr[a], _cg[a], _cb[a]);
    _triCol[q + 1] = _pack(_cr[b], _cg[b], _cb[b]);
    _triCol[q + 2] = _pack(_cr[c], _cg[c], _cb[c]);
    _triBk[t] = bk;
  }

  int _pack(double r, double g, double b) {
    var ri = (r * _gain * 255 + 0.5).toInt();
    var gi = (g * _gain * 255 + 0.5).toInt();
    var bi = (b * _gain * 255 + 0.5).toInt();
    if (ri < 0) ri = 0;
    if (ri > 255) ri = 255;
    if (gi < 0) gi = 0;
    if (gi > 255) gi = 255;
    if (bi < 0) bi = 0;
    if (bi > 255) bi = 255;
    return 0xFF000000 | (ri << 16) | (gi << 8) | bi;
  }

  void _flush(Canvas canvas) {
    final n = _triCount;
    lastTriCount += n;
    if (n == 0) return;
    // counting sort: bucket 0 (far) first ... bucket _nB-1 (near) last
    for (var i = 0; i <= _nB; i++) {
      _bCount[i] = 0;
    }
    for (var t = 0; t < n; t++) {
      _bCount[_triBk[t] + 1]++;
    }
    for (var i = 0; i < _nB; i++) {
      _bCount[i + 1] += _bCount[i];
    }
    for (var t = 0; t < n; t++) {
      final b = _triBk[t];
      _order[_bCount[b]++] = t;
    }
    for (var k = 0; k < n; k++) {
      final t = _order[k];
      final p = t * 6, o = k * 6;
      _outPos[o] = _triPos[p];
      _outPos[o + 1] = _triPos[p + 1];
      _outPos[o + 2] = _triPos[p + 2];
      _outPos[o + 3] = _triPos[p + 3];
      _outPos[o + 4] = _triPos[p + 4];
      _outPos[o + 5] = _triPos[p + 5];
      if (_textured) {
        _outUV[o] = _triUV[p];
        _outUV[o + 1] = _triUV[p + 1];
        _outUV[o + 2] = _triUV[p + 2];
        _outUV[o + 3] = _triUV[p + 3];
        _outUV[o + 4] = _triUV[p + 4];
        _outUV[o + 5] = _triUV[p + 5];
      }
      final q = t * 3, r = k * 3;
      _outCol[r] = _triCol[q];
      _outCol[r + 1] = _triCol[q + 1];
      _outCol[r + 2] = _triCol[q + 2];
    }
    final v = Vertices.raw(
      VertexMode.triangles,
      Float32List.sublistView(_outPos, 0, n * 6),
      textureCoordinates: _textured ? Float32List.sublistView(_outUV, 0, n * 6) : null,
      colors: Int32List.sublistView(_outCol, 0, n * 3),
    );
    if (_textured) {
      // vertex colour x surface texture (the colours were lifted by 1 / mean in _pack)
      _texPaint.shader = H3Texture.shader;
      canvas.drawVertices(v, BlendMode.modulate, _texPaint);
    } else {
      canvas.drawVertices(v, BlendMode.dst, _meshPaint);
    }
    v.dispose();
  }
}

// =================================================================== sky

/// Sky: night (stars + faint Milky Way) or day (sun + haze), far ridge silhouettes.
class Sky {
  /// Renderer quality (0..2), used to scale the sky shader's cost.
  int quality = 1;

  static const int _starCount = 900;
  static const int _ridgeSamples = 720;

  late final Float32List _dir; // xyz per star
  late final Float32List _mag;
  late final List<Float32List> _ridge; // elevation (rad) per azimuth sample, 3 layers
  final Float32List _p0 = Float32List(_starCount * 2);
  final Float32List _p1 = Float32List(_starCount * 2);
  final Float32List _p2 = Float32List(_starCount * 2);

  final Paint _faint = Paint()
    ..color = const Color(0x66C8D4FF)
    ..strokeWidth = 1.0
    ..strokeCap = StrokeCap.round;
  final Paint _mid = Paint()
    ..color = const Color(0xAADCE4FF)
    ..strokeWidth = 1.6
    ..strokeCap = StrokeCap.round;
  final Paint _bright = Paint()
    ..color = const Color(0xFFFFFFFF)
    ..strokeWidth = 2.4
    ..strokeCap = StrokeCap.round;
  final Paint _fill = Paint();
  final Path _ridgePath = Path();
  late final Shader _galaxyGlow = Gradient.radial(Offset.zero, 1.0, const <Color>[Color(0x18B8C8FF), Color(0x00B8C8FF)]);
  final Paint _cloudPaint = Paint();
  final Paint _meteor = Paint()
    ..strokeWidth = 1.8
    ..strokeCap = StrokeCap.round;
  double _mx0 = 0, _my0 = 0;
  bool _mok = false;
  late final Float32List _cloud; // az, el, size, drift per cloud
  static const int _cloudCount = 9;

  Sky() {
    final cr = math.Random(17);
    _cloud = Float32List(_cloudCount * 4);
    for (var i = 0; i < _cloudCount; i++) {
      _cloud[i * 4] = cr.nextDouble() * kTwoPi;
      _cloud[i * 4 + 1] = 0.22 + cr.nextDouble() * 0.7;
      _cloud[i * 4 + 2] = 0.22 + cr.nextDouble() * 0.30;
      _cloud[i * 4 + 3] = 0.6 + cr.nextDouble() * 0.8;
    }
    final rng = math.Random(3);
    _dir = Float32List(_starCount * 3);
    _mag = Float32List(_starCount);
    for (var i = 0; i < _starCount; i++) {
      var az = rng.nextDouble() * kTwoPi;
      var el = math.asin(0.02 + rng.nextDouble() * 0.98);
      var mag = math.pow(rng.nextDouble(), 3.2).toDouble();
      if (rng.nextDouble() < 0.45) {
        // milky way band
        final t = rng.nextDouble() * kTwoPi;
        az = t;
        el = (35 + 22 * math.sin(t + 0.6)) * kPi / 180 + (rng.nextDouble() - 0.5) * 0.3;
        el = clampD(el, 0.03, 1.5);
        mag *= 0.6;
      }
      _dir[i * 3] = (math.cos(el) * math.sin(az)).toDouble();
      _dir[i * 3 + 1] = math.sin(el).toDouble();
      _dir[i * 3 + 2] = (math.cos(el) * math.cos(az)).toDouble();
      _mag[i] = mag;
    }
    _ridge = <Float32List>[];
    for (var layer = 0; layer < 3; layer++) {
      final arr = Float32List(_ridgeSamples);
      for (var i = 0; i < _ridgeSamples; i++) {
        final az = kTwoPi * i / _ridgeSamples;
        final sd = layer * 11.0;
        arr[i] = 0.05 + 0.07 * fbm(math.cos(az) * 1.8 + sd, math.sin(az) * 1.8 + sd * 0.5, 40 + layer, 4) + 0.02 * layer;
      }
      _ridge.add(arr);
    }
  }

  void _paintClouds(Canvas canvas, SceneEnv env, H3Camera cam, double focal, double cx, double cy, double time,
      double cyaw, double syaw, double cp, double sp) {
    final base = env.skyHorizon;
    final r = base.red, g = base.green, b = base.blue;
    for (var i = 0; i < _cloudCount; i++) {
      final az = _cloud[i * 4] + time * 0.0016 * _cloud[i * 4 + 3];
      final el = _cloud[i * 4 + 1];
      final dx = math.cos(el) * math.sin(az), dy = math.sin(el), dz = math.cos(el) * math.cos(az);
      final x1 = dx * cyaw - dz * syaw;
      final z1 = dx * syaw + dz * cyaw;
      final y2 = dy * cp - z1 * sp;
      final z2 = dy * sp + z1 * cp;
      if (z2 < 0.15) continue;
      final px = cx + x1 / z2 * focal, py = cy - y2 / z2 * focal;
      final w = focal * _cloud[i * 4 + 2] / z2 * 0.9;
      if (px < -w || px > cx * 2 + w) continue;
      // flat-bottomed puffs: a pale body, a brighter top, a faintly tinted base
      _cloudPaint.color = Color.fromARGB(46, (r + 255) ~/ 2, (g + 255) ~/ 2, (b + 255) ~/ 2);
      canvas.drawOval(Rect.fromCenter(center: Offset(px, py), width: w, height: w * 0.20), _cloudPaint);
      _cloudPaint.color = const Color(0x40FFFFFF);
      canvas.drawOval(Rect.fromCenter(center: Offset(px - w * 0.08, py - w * 0.035), width: w * 0.66, height: w * 0.17), _cloudPaint);
      _cloudPaint.color = const Color(0x38FFFFFF);
      canvas.drawOval(Rect.fromCenter(center: Offset(px + w * 0.14, py - w * 0.05), width: w * 0.40, height: w * 0.14), _cloudPaint);
    }
  }

  double _ridgeAt(int layer, double az) {
    var a = az % kTwoPi;
    if (a < 0) a += kTwoPi;
    final f = a / kTwoPi * _ridgeSamples;
    final i0 = f.floor() % _ridgeSamples;
    final i1 = (i0 + 1) % _ridgeSamples;
    final t = f - f.floor();
    final r = _ridge[layer];
    return r[i0] * (1 - t) + r[i1] * t;
  }

  void paint(Canvas canvas, Size size, SceneEnv env, H3Camera cam, double focal, double time) {
    final w = size.width, h = size.height;
    final cx = w / 2, cy = h / 2;
    final hy = cy + math.tan(cam.pitch) * focal; // horizon line
    // ground / far haze below the horizon
    final groundTop = hy < 0 ? 0.0 : (hy > h ? h : hy);
    _fill.shader = null;
    _fill.color = env.groundFill;
    canvas.drawRect(Rect.fromLTRB(-20, groundTop, w + 20, h + 20), _fill);
    final skyShader = HijraShaders.sky;
    if (hy > 1 && skyShader != null) {
      HijraShaders.setSky(skyShader, env, w, h, time, cam.yaw, cam.pitch, focal, quality);
      _fill.shader = skyShader;
      canvas.drawRect(Rect.fromLTRB(-20, -20, w + 20, hy.clamp(0.0, h).toDouble()), _fill);
      _fill.shader = null;
    } else if (hy > 1) {
      _fill.shader = Gradient.linear(
        Offset(0, hy - math.min(hy, focal * 1.6)),
        Offset(0, hy),
        <Color>[env.skyTop, env.skyMid, env.skyHorizon],
        const <double>[0.0, 0.62, 1.0],
      );
      canvas.drawRect(Rect.fromLTRB(-20, -20, w + 20, hy.clamp(0.0, h).toDouble()), _fill);
      _fill.shader = null;
    }

    final cyaw = math.cos(cam.yaw), syaw = math.sin(cam.yaw);
    final cp = math.cos(cam.pitch), sp = math.sin(cam.pitch);

    if (env.night) {
      // a faint glow along the Milky Way band
      for (var gI = 0; gI < 12; gI++) {
        final az = kTwoPi * gI / 12;
        final el = (35 + 22 * math.sin(az + 0.6)) * kPi / 180;
        final dx = math.cos(el) * math.sin(az), dy = math.sin(el), dz = math.cos(el) * math.cos(az);
        final x1 = dx * cyaw - dz * syaw;
        final z1 = dx * syaw + dz * cyaw;
        final y2 = dy * cp - z1 * sp;
        final z2 = dy * sp + z1 * cp;
        if (z2 < 0.2) continue;
        final gx = cx + x1 / z2 * focal, gy = cy - y2 / z2 * focal;
        final gr = focal * 0.30 / z2;
        if (gx < -gr || gx > w + gr || gy < -gr || gy > hy + gr) continue;
        canvas.save();
        canvas.translate(gx, gy);
        canvas.scale(gr);
        _fill.shader = _galaxyGlow;
        canvas.drawCircle(Offset.zero, 1.0, _fill);
        _fill.shader = null;
        canvas.restore();
      }
      // stars
      var n0 = 0, n1 = 0, n2 = 0;
      for (var i = 0; i < _starCount; i++) {
        final dx = _dir[i * 3], dy = _dir[i * 3 + 1], dz = _dir[i * 3 + 2];
        final x1 = dx * cyaw - dz * syaw;
        final z1 = dx * syaw + dz * cyaw;
        final y2 = dy * cp - z1 * sp;
        final z2 = dy * sp + z1 * cp;
        if (z2 <= 0.05) continue;
        final sx = cx + x1 / z2 * focal;
        final sy = cy - y2 / z2 * focal;
        if (sx < -4 || sx > w + 4 || sy < -4 || sy > hy - 2) continue;
        final m = _mag[i];
        if (m < 0.2) {
          _p0[n0++] = sx;
          _p0[n0++] = sy;
        } else if (m < 0.6) {
          _p1[n1++] = sx;
          _p1[n1++] = sy;
        } else {
          _p2[n2++] = sx;
          _p2[n2++] = sy;
        }
      }
      final tw = 0.75 + 0.25 * math.sin(time * 2.3);
      if (n0 > 0) canvas.drawRawPoints(PointMode.points, Float32List.sublistView(_p0, 0, n0), _faint);
      if (n1 > 0) canvas.drawRawPoints(PointMode.points, Float32List.sublistView(_p1, 0, n1), _mid);
      if (n2 > 0) {
        _bright.color = Color.fromRGBO(255, 255, 255, tw);
        canvas.drawRawPoints(PointMode.points, Float32List.sublistView(_p2, 0, n2), _bright);
      }
      // an occasional shooting star
      const period = 17.0;
      final ph = time % period;
      if (ph < 0.9) {
        final k = (time / period).floor();
        final maz = hash2(k, 7, 5) * kTwoPi;
        final mel = 0.6 + hash2(k, 9, 5) * 0.7;
        final dir = hash2(k, 11, 5) < 0.5 ? 1.0 : -1.0;
        final u = ph / 0.9;
        for (var side = 0; side < 2; side++) {
          final uu = u - side * 0.12;
          final az = maz + dir * uu * 0.35;
          final el = mel - uu * 0.22;
          final dx = math.cos(el) * math.sin(az), dy = math.sin(el), dz = math.cos(el) * math.cos(az);
          final x1 = dx * cyaw - dz * syaw;
          final z1 = dx * syaw + dz * cyaw;
          final y2 = dy * cp - z1 * sp;
          final z2 = dy * sp + z1 * cp;
          if (z2 > 0.05) {
            final px = cx + x1 / z2 * focal, py = cy - y2 / z2 * focal;
            if (side == 0) {
              _mx0 = px;
              _my0 = py;
              _mok = py < hy - 2;
            } else if (_mok && py < hy - 2) {
              final a = math.sin(u * math.pi);
              _meteor.color = Color.fromRGBO(255, 255, 255, 0.85 * a);
              canvas.drawLine(Offset(px, py), Offset(_mx0, _my0), _meteor);
            }
          } else if (side == 0) {
            _mok = false;
          }
        }
      }
    } else if (skyShader == null) {
      // the sun: soft halo + disc
      final dx = math.cos(env.sunEl) * math.sin(env.sunAz);
      final dy = math.sin(env.sunEl);
      final dz = math.cos(env.sunEl) * math.cos(env.sunAz);
      final x1 = dx * cyaw - dz * syaw;
      final z1 = dx * syaw + dz * cyaw;
      final y2 = dy * cp - z1 * sp;
      final z2 = dy * sp + z1 * cp;
      if (z2 > 0.05) {
        final sx = cx + x1 / z2 * focal;
        final sy = cy - y2 / z2 * focal;
        final halo = focal * 0.55;
        if (sx > -halo && sx < w + halo && sy > -halo && sy < h + halo) {
          _fill.shader = Gradient.radial(
            Offset(sx, sy),
            halo,
            const <Color>[Color(0xAAFFF3D0), Color(0x33FFE9B0), Color(0x00FFE9B0)],
            const <double>[0.0, 0.25, 1.0],
          );
          canvas.drawCircle(Offset(sx, sy), halo, _fill);
          _fill.shader = null;
          _fill.color = const Color(0xFFFFFBEA);
          canvas.drawCircle(Offset(sx, sy), focal * 0.034, _fill);
        }
      }
    }

    if (!env.night && skyShader == null) _paintClouds(canvas, env, cam, focal, cx, cy, time, cyaw, syaw, cp, sp);

    // ridge silhouettes (3 layers: far -> near)
    for (var layer = 2; layer >= 0; layer--) {
      final path = _ridgePath;
      path
        ..reset()
        ..moveTo(-10, h + 10);
      for (var x = -10.0; x <= w + 18; x += 8) {
        final az = cam.yaw + math.atan((x - cx) / focal);
        final el = _ridgeAt(layer, az);
        final y = cy - focal * math.tan(el - cam.pitch);
        path.lineTo(x, y);
      }
      path.lineTo(w + 18, h + 10);
      path.close();
      _fill.color = env.ridges[2 - layer]; // list is far -> near; layer 2 is the farthest
      canvas.drawPath(path, _fill);
    }
  }
}

// =================================================================== dust

/// Floating dust motes around the camera (they catch the light).
class Dust {
  static const int _max = 80;
  final Float32List _px = Float32List(_max * 3);
  final Float32List _pts = Float32List(_max * 2);
  bool _init = false;
  final Paint _paint = Paint()
    ..strokeCap = StrokeCap.round
    ..strokeWidth = 1.8;

  void paint(Canvas canvas, Size size, SceneEnv env, H3Camera cam, double focal, double time, double dt, int count, double cave) {
    if (count <= 0) return;
    final n = count > _max ? _max : count;
    if (!_init) {
      final rng = math.Random(5);
      for (var i = 0; i < _max; i++) {
        _px[i * 3] = cam.x + (rng.nextDouble() - 0.5) * 20;
        _px[i * 3 + 1] = cam.y + (rng.nextDouble() - 0.5) * 8;
        _px[i * 3 + 2] = cam.z + (rng.nextDouble() - 0.5) * 20;
      }
      _init = true;
    }
    final cyaw = math.cos(cam.yaw), syaw = math.sin(cam.yaw);
    final cp = math.cos(cam.pitch), sp = math.sin(cam.pitch);
    var k = 0;
    for (var i = 0; i < n; i++) {
      var x = _px[i * 3], y = _px[i * 3 + 1], z = _px[i * 3 + 2];
      x += math.sin(time * 0.31 + i * 1.7) * dt * 0.22;
      y += 0.035 * dt * math.sin(time * 0.2 + i);
      z += math.cos(time * 0.27 + i * 0.9) * dt * 0.22;
      // keep inside a box around the camera
      if (x - cam.x > 10) x -= 20;
      if (x - cam.x < -10) x += 20;
      if (y - cam.y > 4) y -= 8;
      if (y - cam.y < -4) y += 8;
      if (z - cam.z > 10) z -= 20;
      if (z - cam.z < -10) z += 20;
      _px[i * 3] = x;
      _px[i * 3 + 1] = y;
      _px[i * 3 + 2] = z;
      final dx = x - cam.x, dy = y - cam.y, dz = z - cam.z;
      final x1 = dx * cyaw - dz * syaw;
      final z1 = dx * syaw + dz * cyaw;
      final y2 = dy * cp - z1 * sp;
      final z2 = dy * sp + z1 * cp;
      if (z2 < 0.6) continue;
      final sx = size.width / 2 + x1 / z2 * focal;
      final sy = size.height / 2 - y2 / z2 * focal;
      if (sx < 0 || sx > size.width || sy < 0 || sy > size.height) continue;
      _pts[k++] = sx;
      _pts[k++] = sy;
    }
    if (k == 0) return;
    final a = (env.dustAlpha + 0.25 * cave).clamp(0.0, 1.0).toDouble();
    _paint.color = env.dust.withAlpha((a * 255).round().clamp(0, 255).toInt());
    canvas.drawRawPoints(PointMode.points, Float32List.sublistView(_pts, 0, k), _paint);
  }
}
