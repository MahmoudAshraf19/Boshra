import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';

import 'h3_env.dart';

/// Fragment shaders of the Hijra experience (tiny GLSL files, no images).
/// Everything has a fallback: if a shader fails to load (old device / unsupported), the code
/// paths that use it draw the previous CPU-only look instead.
///
/// pubspec.yaml must list them:
///   flutter:
///     shaders:
///       - lib/features/hijra/shaders/hijra_sky.frag
///       - lib/features/hijra/shaders/hijra_grain.frag
///       - lib/features/hijra/shaders/hijra_post.frag
class HijraShaders {
  HijraShaders._();

  static const String skyAsset = 'lib/features/hijra/shaders/hijra_sky.frag';
  static const String grainAsset = 'lib/features/hijra/shaders/hijra_grain.frag';
  static const String postAsset = 'lib/features/hijra/shaders/hijra_post.frag';

  static FragmentShader? sky;
  static FragmentShader? grain;
  static FragmentShader? post;
  static bool _tried = false;

  /// Loads the programs once (safe to call from every screen).
  static Future<void> load() async {
    if (_tried) return;
    _tried = true;
    try {
      final p = await FragmentProgram.fromAsset(skyAsset);
      sky = p.fragmentShader();
    } catch (e) {
      debugPrint('HijraShaders sky: $e');
    }
    try {
      final p = await FragmentProgram.fromAsset(grainAsset);
      grain = p.fragmentShader();
    } catch (e) {
      debugPrint('HijraShaders grain: $e');
    }
    try {
      final p = await FragmentProgram.fromAsset(postAsset);
      post = p.fragmentShader();
    } catch (e) {
      debugPrint('HijraShaders post: $e');
    }
  }

  /// Sets the sky uniforms. The order matches the `uniform` list of hijra_sky.frag.
  static void setSky(FragmentShader s, SceneEnv env, double w, double h, double time, double yaw, double pitch, double focal, int quality) {
    var i = 0;
    void f(double v) => s.setFloat(i++, v);
    void c(Color c0) {
      f(c0.red / 255.0);
      f(c0.green / 255.0);
      f(c0.blue / 255.0);
    }

    f(w);
    f(h);
    f(time);
    f(yaw);
    f(pitch);
    f(focal);
    c(env.skyTop);
    c(env.skyMid);
    c(env.skyHorizon);
    f(math.cos(env.sunEl) * math.sin(env.sunAz));
    f(math.sin(env.sunEl));
    f(math.cos(env.sunEl) * math.cos(env.sunAz));
    f(env.sunGlow);
    f(env.night ? 1.0 : 0.0);
    f(quality == 0 ? env.clouds * 0.7 : env.clouds);
    f(quality == 0 ? 3.0 : (quality == 1 ? 4.0 : 5.0));
  }

  /// Post-pass uniforms (order = `hijra_post.frag`). Look per time of day: the night leans cool with
  /// a stronger bloom for the fires; the day is warmer with only the brightest cores blooming.
  static void setPost(FragmentShader s, SceneEnv env, double w, double h, int iw, int ih, double time, double horizonY, int quality) {
    final night = env.night;
    var i = 0;
    void f(double v) => s.setFloat(i++, v);
    f(w);
    f(h);
    f(1.0 / iw);
    f(1.0 / ih);
    f(time);
    f(night ? 0.50 : 0.22); // bloom
    f(night ? 22.0 : 18.0); // radius (image px)
    f(quality >= 2 ? 12.0 : 8.0); // taps
    f(night ? 0.18 : 0.22); // contrast
    f(night ? 0.92 : 1.06); // saturation
    if (night) {
      f(0.94);
      f(0.98);
      f(1.08); // shadow tint
      f(1.06);
      f(1.0);
      f(0.92); // highlight tint
    } else {
      f(0.96);
      f(0.98);
      f(1.03);
      f(1.04);
      f(1.0);
      f(0.94);
    }
    f(quality >= 1 ? env.heat : 0.0);
    f(horizonY);
    f(quality >= 2 ? 1.0 : 0.5); // fringing
    f(night ? 0.72 : 0.92); // bloom threshold
  }

  static void setGrain(FragmentShader s, double w, double h, double time, double strength) {
    s
      ..setFloat(0, w)
      ..setFloat(1, h)
      ..setFloat(2, time)
      ..setFloat(3, strength);
  }
}
