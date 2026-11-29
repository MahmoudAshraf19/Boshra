import 'dart:math' as math;
import 'dart:ui';

import 'h3_env.dart';
import 'h3_shaders.dart';

/// Post pass: the scene is recorded into an image, then drawn through `hijra_post.frag`
/// (bloom, colour grade, horizon heat shimmer, lens fringing).
/// Costs one extra full-screen pass; the screen turns it off first when frames get slow.
class H3Post {
  final Paint _paint = Paint();

  /// True when the shader is loaded (otherwise the caller draws the scene directly).
  static bool get available => HijraShaders.post != null;

  void paint(Canvas canvas, Size size, double pixelScale, void Function(Canvas) drawScene, SceneEnv env, double horizonY, double time, int quality) {
    final sh = HijraShaders.post;
    if (sh == null) {
      drawScene(canvas);
      return;
    }
    final iw = math.max(1, (size.width * pixelScale).round());
    final ih = math.max(1, (size.height * pixelScale).round());

    final rec = PictureRecorder();
    final rc = Canvas(rec);
    rc.scale(iw / size.width, ih / size.height);
    drawScene(rc);
    final pic = rec.endRecording();
    final img = pic.toImageSync(iw, ih);
    pic.dispose();

    HijraShaders.setPost(sh, env, size.width, size.height, iw, ih, time, horizonY, quality);
    sh.setImageSampler(0, img);
    _paint.shader = sh;
    canvas.drawRect(Offset.zero & size, _paint);
    _paint.shader = null;
    img.dispose();
  }
}
