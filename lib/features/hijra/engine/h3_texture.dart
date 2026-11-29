import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/foundation.dart';

/// One small tileable "surface detail" texture, generated at run time (no image files).
/// It is multiplied over the vertex colours of every mesh, so sand, stone, mud-brick and
/// plaster get fine grain and mottling instead of smooth plastic gradients.
/// The texture's mean is [kMean]; the renderer lifts vertex colours by 1 / kMean so the
/// overall brightness stays the same.
class H3Texture {
  H3Texture._();

  static const int size = 256;
  static const double kMean = 0.89;

  /// Texels per metre: one tile covers size / texelsPerMetre = 3.2 m of surface.
  static const double texelsPerMetre = 80.0;

  static Image? image;
  static ImageShader? shader;
  static bool _tried = false;

  static Future<void> load() async {
    if (_tried) return;
    _tried = true;
    try {
      final px = await compute<int, Uint8List>(buildPixels, size);
      final done = Completer<Image>();
      decodeImageFromPixels(px, size, size, PixelFormat.rgba8888, done.complete);
      image = await done.future;
      shader = ImageShader(
        image!,
        TileMode.repeated,
        TileMode.repeated,
        Float64List.fromList(<double>[1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]),
        filterQuality: FilterQuality.medium, // mip-mapped: detail fades out with distance
      );
    } catch (e) {
      debugPrint('H3Texture: $e');
    }
  }

  /// Tileable fractal value-noise + fine grains; runs in an isolate. Public for testing.
  static Uint8List buildPixels(int n) {
    final rng = math.Random(20260);
    const octaves = <int>[8, 16, 32, 64, 128];
    const weights = <double>[0.14, 0.20, 0.24, 0.24, 0.18];
    final grids = <Float64List>[
      for (final g in octaves) Float64List.fromList(List<double>.generate(g * g, (_) => rng.nextDouble())),
    ];
    final out = Uint8List(n * n * 4);
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        var v = 0.0;
        for (var o = 0; o < octaves.length; o++) {
          final g = octaves[o];
          final fx = x * g / n, fy = y * g / n;
          final ix = fx.floor(), iy = fy.floor();
          var tx = fx - ix, ty = fy - iy;
          tx = tx * tx * (3 - 2 * tx);
          ty = ty * ty * (3 - 2 * ty);
          final gr = grids[o];
          final x0 = ix % g, x1 = (ix + 1) % g, y0 = iy % g, y1 = (iy + 1) % g;
          final a = gr[y0 * g + x0], b = gr[y0 * g + x1], c = gr[y1 * g + x0], d = gr[y1 * g + x1];
          v += weights[o] * ((a + (b - a) * tx) + ((c + (d - c) * tx) - (a + (b - a) * tx)) * ty);
        }
        v = ((v - 0.5) * 2.2 + 0.5).clamp(0.0, 1.0).toDouble();
        var m = 0.74 + 0.30 * v;
        final sp = rng.nextDouble();
        if (sp < 0.02) {
          m *= 0.78; // dark grains
        } else if (sp > 0.985) {
          m *= 1.06; // a few bright ones
        }
        final b8 = (m.clamp(0.0, 1.0) * 255).round();
        final i = (y * n + x) * 4;
        out[i] = b8;
        out[i + 1] = b8;
        out[i + 2] = b8;
        out[i + 3] = 255;
      }
    }
    return out;
  }
}
