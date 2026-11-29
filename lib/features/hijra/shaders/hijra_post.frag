#version 460 core
#include <flutter/runtime_effect.glsl>

// Cinematic post pass over the rendered scene: bloom, colour grade, heat shimmer on the horizon
// and a hint of lens fringing. Uniform order MUST match HijraShaders.setPost().
uniform vec2 uSize;        // 0,1   canvas size (logical px)
uniform vec2 uTexel;       // 2,3   1 / scene image size (uv units per image pixel)
uniform float uTime;       // 4
uniform float uBloom;      // 5   bloom strength
uniform float uRadius;     // 6   bloom radius in image pixels
uniform float uTaps;       // 7   bloom taps (6..12)
uniform float uContrast;   // 8   S-curve strength 0..1
uniform float uSat;        // 9   saturation (1 = unchanged)
uniform vec3 uShadowTint;  // 10,11,12
uniform vec3 uHighTint;    // 13,14,15
uniform float uHeat;       // 16  heat shimmer 0..1
uniform float uHorizonY;   // 17  horizon line, logical px from top
uniform float uCA;         // 18  chromatic fringing 0..1
uniform float uThresh;     // 19  bloom threshold (luminance)
uniform sampler2D uScene;

out vec4 fragColor;

float hash21(vec2 p) {
  p = fract(p * vec2(123.34, 456.21));
  p += dot(p, p + 45.32);
  return fract(p.x * p.y);
}

void main() {
  vec2 frag = FlutterFragCoord().xy;
  vec2 uv = frag / uSize;

  // heat shimmer: a thin band around the horizon wobbles sideways (far ridges, haze)
  if (uHeat > 0.001) {
    float d = (frag.y - uHorizonY) / (uSize.y * 0.07);
    float band = exp(-d * d);
    float wob = sin(frag.y * 0.45 + uTime * 2.4 + sin(frag.x * 0.012 + uTime * 0.7) * 2.5);
    uv.x += wob * band * uHeat * uTexel.x * 2.2;
  }

  // lens fringing (only felt at the corners)
  vec2 cc = uv - vec2(0.5);
  float r2 = dot(cc, cc);
  vec2 shift = cc * r2 * uCA * 0.012;
  vec3 col;
  col.r = texture(uScene, uv + shift).r;
  col.g = texture(uScene, uv).g;
  col.b = texture(uScene, uv - shift).b;

  // bloom: a rotated spiral of taps; only bright pixels contribute
  if (uBloom > 0.001) {
    vec3 acc = vec3(0.0);
    float ang = hash21(frag) * 6.2831853;
    float cnt = 0.0;
    for (int i = 0; i < 12; i++) {
      if (float(i) >= uTaps) break;
      float fi = float(i);
      float r = sqrt((fi + 0.5) / uTaps);
      float a = ang + fi * 2.3999632;
      vec2 o = vec2(cos(a), sin(a)) * r * uRadius * uTexel;
      vec3 s = texture(uScene, uv + o).rgb;
      float l = dot(s, vec3(0.299, 0.587, 0.114));
      float w = smoothstep(uThresh, 1.02, l);
      acc += s * w;
      cnt += 1.0;
    }
    col += (acc / max(cnt, 1.0)) * uBloom;
  }

  // grade: gentle S-curve, saturation, cool shadows / warm highlights
  col = clamp(col, 0.0, 1.0);
  col = mix(col, col * col * (3.0 - 2.0 * col), uContrast);
  float l = dot(col, vec3(0.299, 0.587, 0.114));
  col = mix(vec3(l), col, uSat);
  col *= mix(uShadowTint, uHighTint, smoothstep(0.15, 0.85, l));

  fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
