// Selected patterns, rendered white on black.
// Full notes for all 50 patterns live in fragment-notes.glsl (not imported).

#define PI 3.1415926535897932384626433832795

uniform int uPattern;

varying vec2 vUV;

/**
 * Helpers
 */
float random(vec2 st) {
  return fract(sin(dot(st.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

vec2 rotate(vec2 uv, float rotation, vec2 mid) {
  return vec2(
      cos(rotation) * (uv.x - mid.x) + sin(rotation) * (uv.y - mid.y) + mid.x,
      cos(rotation) * (uv.y - mid.y) - sin(rotation) * (uv.x - mid.x) + mid.y);
}

/*	Classic Perlin 2D Noise
        by Stefan Gustavson
*/
vec2 fade(vec2 t) { return t * t * t * (t * (t * 6.0 - 15.0) + 10.0); }

vec4 permute(vec4 x) { return mod(((x * 34.0) + 1.0) * x, 289.0); }

float cnoise(vec2 P) {
  vec4 Pi = floor(P.xyxy) + vec4(0.0, 0.0, 1.0, 1.0);
  vec4 Pf = fract(P.xyxy) - vec4(0.0, 0.0, 1.0, 1.0);
  Pi = mod(Pi, 289.0); // To avoid truncation effects in permutation
  vec4 ix = Pi.xzxz;
  vec4 iy = Pi.yyww;
  vec4 fx = Pf.xzxz;
  vec4 fy = Pf.yyww;
  vec4 i = permute(permute(ix) + iy);
  vec4 gx = 2.0 * fract(i * 0.0243902439) - 1.0; // 1/41 = 0.024...
  vec4 gy = abs(gx) - 0.5;
  vec4 tx = floor(gx + 0.5);
  gx = gx - tx;
  vec2 g00 = vec2(gx.x, gy.x);
  vec2 g10 = vec2(gx.y, gy.y);
  vec2 g01 = vec2(gx.z, gy.z);
  vec2 g11 = vec2(gx.w, gy.w);
  vec4 norm =
      1.79284291400159 - 0.85373472095314 * vec4(dot(g00, g00), dot(g01, g01),
                                                 dot(g10, g10), dot(g11, g11));
  g00 *= norm.x;
  g01 *= norm.y;
  g10 *= norm.z;
  g11 *= norm.w;
  float n00 = dot(g00, vec2(fx.x, fy.x));
  float n10 = dot(g10, vec2(fx.y, fy.y));
  float n01 = dot(g01, vec2(fx.z, fy.z));
  float n11 = dot(g11, vec2(fx.w, fy.w));
  vec2 fade_xy = fade(Pf.xy);
  vec2 n_x = mix(vec2(n00, n01), vec2(n10, n11), fade_xy.x);
  float n_xy = mix(n_x.x, n_x.y, fade_xy.y);
  return 2.3 * n_xy;
}

/**
 * Patterns: each returns a strength (0 = black, 1 = white)
 */

// Crosses
float pattern15(vec2 uv) {
  float barX = step(0.4, mod((uv.x * 10.0) - 0.2, 1.0));
  barX *= step(0.8, mod(uv.y * 10.0, 1.0));

  float barY = step(0.8, mod(uv.x * 10.0, 1.0));
  barY *= step(0.4, mod((uv.y * 10.0) - 0.2, 1.0));

  return barX + barY;
}

// Diagonal cross gradient
float pattern17(vec2 uv) { return min(abs(uv.x - 0.5), abs(uv.y - 0.5)); }

// Random noise
float pattern23(vec2 uv) { return random(uv); }

// Random grid
float pattern24(vec2 uv) {
  vec2 gridUV = vec2(floor(uv.x * 10.0) / 10.0, floor(uv.y * 10.0) / 10.0);
  return random(gridUV);
}

// Point light
float pattern29(vec2 uv) { return 0.02 / distance(uv, vec2(0.5)); }

// Stretched light
float pattern30(vec2 uv) {
  vec2 lightUV = vec2(uv.x * 0.15 + 0.425, uv.y * 0.5 + 0.25);
  return 0.015 / distance(lightUV, vec2(0.5));
}

// Rotated star
float pattern32(vec2 uv) {
  vec2 rotatedUV = rotate(uv, PI * 0.25, vec2(0.5));

  vec2 lightUVX = vec2(rotatedUV.x * 0.1 + 0.45, rotatedUV.y * 0.5 + 0.25);
  float lightX = 0.015 / distance(lightUVX, vec2(0.5));

  vec2 lightUVY = vec2(rotatedUV.y * 0.1 + 0.45, rotatedUV.x * 0.5 + 0.25);
  float lightY = 0.015 / distance(lightUVY, vec2(0.5));

  return lightX * lightY;
}

// Wavy ring
float pattern37(vec2 uv) {
  vec2 wavedUV = vec2(uv.x, uv.y + sin(uv.x * 30.0) * 0.1);
  return 1.0 - step(0.01, abs(distance(wavedUV, vec2(0.5)) - 0.25));
}

// Distorted ring, shared by 39-B and 39-C
float wavedRing(vec2 uv, float frequency) {
  vec2 wavedUV = vec2(uv.x + sin(uv.y * frequency) * 0.1,
                      uv.y + sin(uv.x * frequency) * 0.1);
  return 1.0 - step(0.01, abs(distance(wavedUV, vec2(0.5)) - 0.25));
}

// Angular rays
float pattern44(vec2 uv) {
  float angle = atan(uv.x - 0.5, uv.y - 0.5);
  angle /= PI * 2.0;
  angle += 0.5;
  return sin(angle * 100.0);
}

// Spiky ring
float pattern45(vec2 uv) {
  float angle = atan(uv.x - 0.5, uv.y - 0.5);
  angle /= PI * 2.0;
  angle += 0.5;
  float sinusoid = sin(angle * 100.0);

  float radius = 0.25 + sinusoid * 0.02;
  return 1.0 - step(0.01, abs(distance(uv, vec2(0.5)) - radius));
}

// Perlin noise
float pattern46(vec2 uv) { return cnoise(uv * 10.0); }

// Noise contour lines
float pattern50(vec2 uv) { return step(0.9, sin(cnoise(uv * 10.0) * 20.0)); }

void main() {
  float strength = 0.0;

  // 39-B and 39-C use ids 392 and 393 (see script.js)
  if (uPattern == 15)
    strength = pattern15(vUV);
  else if (uPattern == 17)
    strength = pattern17(vUV);
  else if (uPattern == 23)
    strength = pattern23(vUV);
  else if (uPattern == 24)
    strength = pattern24(vUV);
  else if (uPattern == 29)
    strength = pattern29(vUV);
  else if (uPattern == 30)
    strength = pattern30(vUV);
  else if (uPattern == 32)
    strength = pattern32(vUV);
  else if (uPattern == 37)
    strength = pattern37(vUV);
  else if (uPattern == 392)
    strength = wavedRing(vUV, 300.0);
  else if (uPattern == 393)
    strength = wavedRing(vUV, 500.0);
  else if (uPattern == 44)
    strength = pattern44(vUV);
  else if (uPattern == 45)
    strength = pattern45(vUV);
  else if (uPattern == 46)
    strength = pattern46(vUV);
  else if (uPattern == 50)
    strength = pattern50(vUV);

  // Some patterns go below 0 or above 1
  strength = clamp(strength, 0.0, 1.0);

  gl_FragColor = vec4(vec3(strength), 1.0);
}
