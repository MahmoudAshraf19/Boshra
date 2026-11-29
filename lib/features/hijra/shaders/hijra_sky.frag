#version 460 core
#include <flutter/runtime_effect.glsl>

// Sky dome for "On the road of the Hijrah": gradient + sun glare + procedural clouds.
// Uniform order MUST match HijraShaders.setSky() in h3_shaders.dart.
uniform vec2 uSize;      // 0,1   canvas size (logical px)
uniform float uTime;     // 2
uniform float uYaw;      // 3
uniform float uPitch;    // 4
uniform float uFocal;    // 5
uniform vec3 uTop;       // 6,7,8
uniform vec3 uMid;       // 9,10,11
uniform vec3 uHorizon;   // 12,13,14
uniform vec3 uSunDir;    // 15,16,17  world direction TO the sun
uniform float uSunGlow;  // 18  0..0.4 (0 = none)
uniform float uNight;    // 19  1 = night
uniform float uClouds;   // 20  cloud coverage 0..1
uniform float uDetail;   // 21  cloud octaves (3..5)

out vec4 fragColor;

float hash21(vec2 p) {
  p = fract(p * vec2(123.34, 456.21));
  p += dot(p, p + 45.32);
  return fract(p.x * p.y);
}

float vnoise(vec2 p) {
  vec2 i = floor(p);
  vec2 f = fract(p);
  f = f * f * (3.0 - 2.0 * f);
  float a = hash21(i);
  float b = hash21(i + vec2(1.0, 0.0));
  float c = hash21(i + vec2(0.0, 1.0));
  float d = hash21(i + vec2(1.0, 1.0));
  return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p) {
  float s = 0.0;
  float a = 0.5;
  for (int i = 0; i < 5; i++) {
    if (float(i) >= uDetail) break;
    s += a * vnoise(p);
    p = p * 2.03 + vec2(17.0, 9.0);
    a *= 0.5;
  }
  return s;
}

void main() {
  vec2 frag = FlutterFragCoord().xy;
  // camera-space ray (same convention as the CPU renderer: x right, y up, z forward)
  vec3 c = vec3((frag.x - uSize.x * 0.5) / uFocal, -(frag.y - uSize.y * 0.5) / uFocal, 1.0);
  c = normalize(c);
  float cy = cos(uYaw), sy = sin(uYaw);
  float cp = cos(uPitch), sp = sin(uPitch);
  float dy = c.y * cp + c.z * sp;
  float z1 = c.z * cp - c.y * sp;
  float dx = c.x * cy + z1 * sy;
  float dz = -c.x * sy + z1 * cy;
  vec3 dir = vec3(dx, dy, dz);

  float h = max(dir.y, 0.0);

  // base gradient: horizon -> mid -> zenith, plus a thin brighter haze band at the horizon
  vec3 col = mix(uHorizon, uMid, smoothstep(0.0, 0.20, h));
  col = mix(col, uTop, smoothstep(0.10, 0.80, h));
  col += uHorizon * pow(1.0 - h, 9.0) * 0.18;

  float sd = max(dot(dir, normalize(uSunDir)), 0.0);

  if (uNight < 0.5) {
    // scattering towards the sun (warm), a soft glare and the disc
    float mie = 0.25 + uSunGlow * 1.2;
    vec3 warm = vec3(1.0, 0.72, 0.42);
    vec3 glare = warm * pow(sd, 6.0) * 0.12 * mie + vec3(1.0, 0.86, 0.60) * pow(sd, 48.0) * 0.30 * mie;
    glare = 1.0 - exp(-glare * 1.6);                 // soft shoulder: no blown-out wash
    col += glare;
    float disc = smoothstep(0.99940, 0.99975, sd);
    col = mix(col, vec3(1.0, 0.97, 0.88), disc);
    col += vec3(1.0, 0.95, 0.80) * pow(sd, 700.0) * 0.5;

    // clouds: a noisy layer projected on a plane above the walker, lit from the sun side
    if (dir.y > 0.015 && uClouds > 0.01) {
      vec2 p = dir.xz / (dir.y + 0.18) * 1.15 + vec2(uTime * 0.012, uTime * 0.004);
      float n = fbm(p);
      float cov = 0.62 - 0.30 * uClouds;
      float dens = smoothstep(cov, cov + 0.22, n);
      vec2 sdir = normalize(uSunDir.xz + vec2(0.0001, 0.0));
      float n2 = fbm(p + sdir * 0.10);
      float lit = clamp(0.62 + (n - n2) * 3.2, 0.0, 1.0);
      vec3 shadow = mix(uMid, uHorizon, 0.35) * 0.78;
      vec3 bright = mix(vec3(1.0), uHorizon, 0.30) + warm * pow(sd, 3.0) * 0.30;
      vec3 cc = mix(shadow, bright, lit);
      float edge = smoothstep(0.015, 0.22, dir.y);   // thin out towards the horizon
      col = mix(col, cc, dens * 0.88 * edge);
    }
  } else {
    // night: a faint warm-grey airglow low on the horizon
    col += vec3(0.020, 0.024, 0.040) * pow(1.0 - h, 5.0);
  }

  // dither: breaks the banding of the smooth gradient
  float dither = (hash21(frag + fract(uTime) * vec2(61.7, 17.3)) - 0.5) / 255.0;
  col += vec3(dither);

  fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
