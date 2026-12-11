#version 460 core

#include <flutter/runtime_effect.glsl>

// Required first uniform for ui.ImageFilter.shader: bound texture size.
uniform vec2 uSize;

// Logical widget coordinates and cloth animation uniforms.
uniform vec2 uResolution;
uniform vec2 uGrabPoint;
uniform float uPinchStrength;
uniform float uPullProgress;
uniform float uDensity;
uniform vec3 uShadowColor;
uniform vec3 uHighlightColor;
uniform float uShadowIntensity;
uniform float uHighlightIntensity;

// Required sampler uniform for ui.ImageFilter.shader: input layer content.
uniform sampler2D uContent;

out vec4 fragColor;

const float PI = 3.14159265;
const float TWO_PI = 6.2831853;
const float CREASES = 24.0;

float hash(float n) {
  return fract(sin(n * 127.1 + 311.7) * 43758.5453);
}

vec2 toSampleUv(vec2 coord, vec2 res) {
  vec2 uv = clamp(coord / max(res, vec2(1.0)), vec2(0.0), vec2(1.0));
#ifdef IMPELLER_TARGET_OPENGLES
  uv.y = 1.0 - uv.y;
#endif
  return uv;
}

void main() {
  vec2 screenUv = FlutterFragCoord().xy / max(uSize, vec2(1.0));
  vec2 res = max(uResolution, vec2(1.0));
  vec2 fragCoord = screenUv * res;

  if (uPinchStrength <= 0.001) {
    fragColor = texture(uContent, toSampleUv(fragCoord, res));
    return;
  }

  vec2 d = fragCoord - uGrabPoint;
  float r = length(d);
  vec2 dir = r > 0.5 ? d / r : vec2(0.0, 1.0);

  float width = res.x;
  float reach = width * (0.30 + 0.22 * uPinchStrength + 0.50 * uPullProgress);

  float angle = r > 0.5 ? atan(d.y, d.x) : 0.0;
  float base = floor((angle + PI) / TWO_PI * CREASES);

  float shadow = 0.0;
  float light = 0.0;

  // Each pixel evaluates its own angular slot and two immediate neighbors.
  for (int j = -1; j <= 1; j++) {
    float k = base + float(j);
    float kw = mod(k + CREASES, CREASES);

    float h1 = hash(kw + 1.0);
    float h2 = hash(kw + 17.0);
    float h3 = hash(kw + 43.0);

    float strength = 0.50 + 0.50 * h2;
    float len = reach * (0.35 + 0.65 * h3);
    float t = clamp(r / max(len, 1.0), 0.0, 1.0);

    // Crease direction, gently curved along its length.
    float centerAngle = (k + 0.15 + 0.7 * h1) / CREASES * TWO_PI - PI;
    centerAngle += (h2 - 0.5) * 0.45 * t;

    float da = angle - centerAngle;
    da -= TWO_PI * floor((da + PI) / TWO_PI);

    // Distance across the crease; width widens gradually away from the fist.
    float across = da * r;
    float w = uDensity * (2.6 + 3.6 * h1) * (0.35 + 1.3 * t);
    float x = across / max(w, 0.001);
    float g = exp(-x * x);

    // Fade in away from the fist, taper at the far end.
    float dirBias = mix(0.45, 1.0, smoothstep(-0.7, 0.5, sin(centerAngle)));
    float startR = width * (0.005 + 0.04 * h2);
    float env = smoothstep(startR, startR + 0.05 * width, r) *
                (1.0 - smoothstep(0.55, 1.0, t)) *
                strength * dirBias * uPinchStrength * (1.0 + 0.5 * uPullProgress);

    // Shade the flanks of the crease from a top-left light source.
    vec2 nrm = vec2(-sin(centerAngle), cos(centerAngle));
    float lit = dot(nrm, vec2(-0.55, -0.83));
    float grad = -2.0 * x * g;
    float ridge = -grad * lit * 1.3;

    shadow += (g * 0.30 + max(-ridge, 0.0) * 0.6) * env;
    light += max(ridge, 0.0) * env;
  }

  // Soft darkening where the fabric bunches up around the fist.
  float ambientR = width * (0.50 + 0.25 * uPullProgress);
  float ambient = 1.0 - smoothstep(0.0, max(ambientR, 1.0), r);
  shadow += ambient * ambient * 0.45 * uPinchStrength;

  // Gentle gathering of the content towards the fist (no rotational swirl).
  float gather = uDensity *
                 (4.0 + 8.0 * uPullProgress) *
                 uPinchStrength *
                 exp(-r / max(width * 0.45, 1.0));

  vec2 warped = clamp(
    fragCoord + dir * gather,
    vec2(0.0),
    res - vec2(1.0)
  );

  vec4 baseColor = texture(uContent, toSampleUv(warped, res));

  float s = clamp(shadow * uShadowIntensity * 2.2, 0.0, 0.38);
  float h = clamp(light * uHighlightIntensity * 5.0, 0.0, 0.5);

  vec3 rgb = mix(baseColor.rgb, uShadowColor * baseColor.a, s);
  rgb = mix(rgb, uHighlightColor * baseColor.a, h);

  fragColor = vec4(rgb, baseColor.a);
}
