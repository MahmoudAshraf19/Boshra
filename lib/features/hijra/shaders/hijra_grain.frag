#version 460 core
#include <flutter/runtime_effect.glsl>

// Film grain + dither overlay. Drawn with BlendMode.overlay: mid-grey (0.5) changes nothing,
// the noise around it adds fine grain.
uniform vec2 uSize;      // 0,1
uniform float uTime;     // 2
uniform float uStrength; // 3

out vec4 fragColor;

float hash21(vec2 p) {
  p = fract(p * vec2(123.34, 456.21));
  p += dot(p, p + 45.32);
  return fract(p.x * p.y);
}

void main() {
  vec2 p = FlutterFragCoord().xy;
  float t = fract(uTime * 0.37);
  // two uniform samples -> triangular noise in -1..1 (no visible pattern)
  float n = hash21(p + t * vec2(37.1, 91.7)) + hash21(p * 1.37 + t * vec2(12.3, 45.6)) - 1.0;
  fragColor = vec4(vec3(0.5 + n * uStrength), 1.0);
}
