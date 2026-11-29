import 'dart:ui';

import 'h3_mesh.dart';

/// How a scene looks: sky, fog, sun / stars, haze. (Colours of the baked meshes
/// come from [ShadeStyle]; this is the part that is applied per frame.)
class SceneEnv {
  final bool night;
  final double fogR, fogG, fogB;
  final double fogNearK, fogFarK; // fractions of the view radius
  final Color skyTop, skyMid, skyHorizon, groundFill;
  final List<Color> ridges; // far -> near (3)
  final double sunAz, sunEl; // radians (day only)
  final Color dust;
  final double dustAlpha;
  final double vignette;
  final double sunGlow; // warm haze towards the sun (0 = none)
  final double clouds; // cloud coverage for the sky shader (0..1)
  final double heat; // heat shimmer at the horizon for the post pass (0..1)

  const SceneEnv({
    required this.night,
    required this.fogR,
    required this.fogG,
    required this.fogB,
    required this.fogNearK,
    required this.fogFarK,
    required this.skyTop,
    required this.skyMid,
    required this.skyHorizon,
    required this.groundFill,
    required this.ridges,
    required this.sunAz,
    required this.sunEl,
    required this.dust,
    required this.dustAlpha,
    required this.vignette,
    this.sunGlow = 0.0,
    this.clouds = 0.45,
    this.heat = 0.0,
  });

  static const SceneEnv nightEnv = SceneEnv(
    night: true,
    fogR: 0.075,
    fogG: 0.095,
    fogB: 0.175,
    fogNearK: 0.3,
    fogFarK: 0.95,
    skyTop: Color(0xFF030614),
    skyMid: Color(0xFF0A1022),
    skyHorizon: Color(0xFF131830),
    groundFill: Color(0xFF111426),
    ridges: <Color>[Color(0xFF101730), Color(0xFF0C1226), Color(0xFF090D1C)],
    sunAz: 0,
    sunEl: 0,
    dust: Color(0xFFBECDFF),
    dustAlpha: 0.30,
    vignette: 0.50,
  );

  /// Hot, hazy midday on the Hijaz coastal plain.
  static const SceneEnv noonEnv = SceneEnv(
    night: false,
    fogR: 0.80,
    fogG: 0.72,
    fogB: 0.60,
    fogNearK: 0.22,
    fogFarK: 0.98,
    skyTop: Color(0xFF3E6FB0),
    skyMid: Color(0xFF8FB0CC),
    skyHorizon: Color(0xFFD9CDB4),
    groundFill: Color(0xFFCDBB9C),
    ridges: <Color>[Color(0xFFB7A68C), Color(0xFFA08E76), Color(0xFF8A7861)],
    sunAz: 3.5,
    sunEl: 0.82,
    dust: Color(0xFFFFF1D0),
    dustAlpha: 0.45,
    vignette: 0.30,
    sunGlow: 0.12,
    clouds: 0.40,
    heat: 0.85,
  );

  /// Early morning in the oasis: low sun ahead, cool golden haze.
  static const SceneEnv morningEnv = SceneEnv(
    night: false,
    fogR: 0.86,
    fogG: 0.79,
    fogB: 0.65,
    fogNearK: 0.20,
    fogFarK: 0.98,
    skyTop: Color(0xFF5A86C0),
    skyMid: Color(0xFFB7C8D4),
    skyHorizon: Color(0xFFF4DDB2),
    groundFill: Color(0xFFD6C8A4),
    ridges: <Color>[Color(0xFFBDB5A6), Color(0xFFA29988), Color(0xFF857D6C)],
    sunAz: 0.75,
    sunEl: 0.30,
    dust: Color(0xFFFFF0C8),
    dustAlpha: 0.50,
    vignette: 0.30,
    sunGlow: 0.24,
    clouds: 0.50,
    heat: 0.25,
  );

  /// Late afternoon: low golden sun, warm haze.
  static const SceneEnv afternoonEnv = SceneEnv(
    night: false,
    fogR: 0.86,
    fogG: 0.69,
    fogB: 0.50,
    fogNearK: 0.20,
    fogFarK: 0.98,
    skyTop: Color(0xFF446FA8),
    skyMid: Color(0xFFC3B49C),
    skyHorizon: Color(0xFFF0C990),
    groundFill: Color(0xFFD8B98E),
    ridges: <Color>[Color(0xFFC9A682), Color(0xFFB58F6E), Color(0xFF9A7658)],
    sunAz: 4.2,
    sunEl: 0.50,
    dust: Color(0xFFFFE3A8),
    dustAlpha: 0.50,
    vignette: 0.34,
    sunGlow: 0.20,
    clouds: 0.55,
    heat: 0.55,
  );

  /// Sunset: a low orange sun straight ahead, long shadows towards the walker.
  static const SceneEnv sunsetEnv = SceneEnv(
    night: false,
    fogR: 0.88,
    fogG: 0.58,
    fogB: 0.40,
    fogNearK: 0.18,
    fogFarK: 0.98,
    skyTop: Color(0xFF2E4C86),
    skyMid: Color(0xFFC79A88),
    skyHorizon: Color(0xFFFFB462),
    groundFill: Color(0xFFC49B70),
    ridges: <Color>[Color(0xFFC69674), Color(0xFFA77C62), Color(0xFF7F5C4A)],
    sunAz: 0.25,
    sunEl: 0.17,
    dust: Color(0xFFFFD79A),
    dustAlpha: 0.55,
    vignette: 0.36,
    sunGlow: 0.34,
    clouds: 0.50,
    heat: 0.25,
  );
}

/// Light sources used by the cave interior lighting model.
class InteriorLight {
  final double ex, ey, ez; // light coming in through the entrance
  final double entrance; // strength
  final double hx, hy, hz; // optional second light (a crack / opening)
  final double hole; // strength (0 = none)
  final double glow; // the walker's own dark-adapted "glow"
  const InteriorLight({
    required this.ex,
    required this.ey,
    required this.ez,
    this.entrance = 0.7,
    this.hx = 0,
    this.hy = 0,
    this.hz = 0,
    this.hole = 0,
    this.glow = 0.42,
  });
}

/// A burning flame (torch / lamp): drawn as a flickering glow with sparks, and it makes the
/// lit surfaces around it flicker too. Position is the centre of the flame in world space.
class FireSource {
  final double x, y, z;
  final double size; // flame height in metres
  const FireSource(this.x, this.y, this.z, {this.size = 0.5});
}

class WorldData {
  final List<Mesh3D> exterior;
  final List<Mesh3D> interior;
  final InteriorLight? light;
  final List<FireSource> fires;
  WorldData(this.exterior, this.interior, {this.light, this.fires = const <FireSource>[]});
}
