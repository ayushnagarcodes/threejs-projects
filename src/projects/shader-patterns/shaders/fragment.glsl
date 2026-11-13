varying vec2 vUV;

float random(vec2 st) {
  return fract(sin(dot(st.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

void main() {
  /* Pattern 1 */
  //   gl_FragColor = vec4(vUV, 1.0, 1.0);

  /* Pattern 2 */
  //   gl_FragColor = vec4(vUV, 0.0, 1.0);

  /* Pattern 3 */
  // Method A
  //   float strength = vUV.x;
  //   gl_FragColor = vec4(vec3(strength), 1.0);
  // Method B
  //   gl_FragColor = vec4(1.0, 1.0, 1.0, vUV.x);

  /* Pattern 4 */
  //   float strength = vUV.y;
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 5 */
  //   float strength = 1.0 - vUV.y;
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 6 */
  //   float strength = vUV.y * 10.0;
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 7 */
  // Method A
  //   float strength = abs(sin(vUV.y * 30.0));
  //   gl_FragColor = vec4(vec3(strength), 1.0);
  // Method B
  //   float strength = mod(vUV.y * 10.0, 1.0);
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 8 */
  // Method A - skip because of performance issues
  //   float strength = mod(vUV.y * 10.0, 1.0);
  //   strength = strength < 0.5 ? 0.0 : 1.0;
  //   gl_FragColor = vec4(vec3(strength), 1.0);
  // Method B
  //   float strength = mod(vUV.y * 10.0, 1.0);
  //   strength = step(0.5, strength);
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 9 */
  //   float strength = mod(vUV.y * 10.0, 1.0);
  //   strength = step(0.8, strength);
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 10 */
  //   float strength = mod(vUV.x * 10.0, 1.0);
  //   strength = step(0.8, strength);
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 11 */
  //   float strength = step(0.8, mod(vUV.x * 10.0, 1.0));
  //   strength += step(0.8, mod(vUV.y * 10.0, 1.0));
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 12 */
  //   float strength = step(0.8, mod(vUV.x * 10.0, 1.0));
  //   strength *= step(0.8, mod(vUV.y * 10.0, 1.0));
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 13 */
  //   float strength = step(0.4, mod(vUV.x * 10.0, 1.0));
  //   strength *= step(0.8, mod(vUV.y * 10.0, 1.0));
  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 14 */
  //   float barX = step(0.4, mod(vUV.x * 10.0, 1.0));
  //   barX *= step(0.8, mod(vUV.y * 10.0, 1.0));

  //   float barY = step(0.8, mod(vUV.x * 10.0, 1.0));
  //   barY *= step(0.4, mod(vUV.y * 10.0, 1.0));

  //   float strength = barX + barY;

  //   gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 15 */
  // float barX = step(0.4, mod((vUV.x * 10.0) - 0.2, 1.0));
  // barX *= step(0.8, mod(vUV.y * 10.0, 1.0));

  // float barY = step(0.8, mod(vUV.x * 10.0, 1.0));
  // barY *= step(0.4, mod((vUV.y * 10.0) - 0.2, 1.0));

  // float strength = barX + barY;

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 16 */
  // float strength = abs(vUV.x - 0.5);

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 17 */
  // float gradientX = abs(vUV.x - 0.5);
  // float gradientY = abs(vUV.y - 0.5);

  // float strength = min(gradientX, gradientY);

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 18 */
  // float gradientX = abs(vUV.x - 0.5);
  // float gradientY = abs(vUV.y - 0.5);

  // float strength = max(gradientX, gradientY);

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 19 */
  // float gradientX = step(0.2, abs(vUV.x - 0.5));
  // float gradientY = step(0.2, abs(vUV.y - 0.5));

  // float strength = gradientX + gradientY;

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 20 */
  // float gradientX = step(0.4, abs(vUV.x - 0.5));
  // float gradientY = step(0.4, abs(vUV.y - 0.5));

  // float strength = gradientX + gradientY;

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 21 */
  // float strength = floor(vUV.x * 10.0) / 10.0;

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 22 */
  // float patternX = floor(vUV.x * 10.0) / 10.0;
  // float patternY = floor(vUV.y * 10.0) / 10.0;

  // float strength = patternX * patternY;

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 23 */
  // float strength = random(vUV);

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 24 */
  // float patternX = floor(vUV.x * 10.0) / 10.0;
  // float patternY = floor(vUV.y * 10.0) / 10.0;

  // vec2 gridUV = vec2(patternX, patternY);

  // float strength = random(gridUV);

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 25 */
  // float patternX = floor(vUV.x * 10.0) / 10.0;
  // float patternY = floor(vUV.y * 10.0 + vUV.x * 5.0) / 10.0;

  // vec2 gridUV = vec2(patternX, patternY);

  // float strength = random(gridUV);

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 26 */
  // float strength = length(vUV);
  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 27 */
  // Method A
  //  float strength = length(vUV - 0.5);
  //  gl_FragColor = vec4(vec3(strength), 1.0);
  // Method B
  //  float strength = distance(vUV, vec2(0.5));
  //  gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 28 */
  // float strength = 1.0 - distance(vUV, vec2(0.5));

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 29 */
  // float strength = 0.02 / distance(vUV, vec2(0.5));

  // gl_FragColor = vec4(vec3(strength), 1.0);

  /* Pattern 30 */
  vec2 lightUV = vec2(vUV.x * 0.15 + 0.425, vUV.y * 0.5 + 0.25);
  float strength = 0.015 / distance(lightUV, vec2(0.5));

  gl_FragColor = vec4(vec3(strength), 1.0);
}