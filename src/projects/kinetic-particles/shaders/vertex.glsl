uniform float uSize;
uniform float uTime;
uniform float uSpeed;
uniform int uPattern; // 0 = Vortex, 1 = Ribbon

attribute float aScale;

varying vec3 vColor;

void main() {
  /**
   * Position
   */
  vec4 modelPosition = modelMatrix * vec4(position, 1);

  // Warp: the angle turns faster near the centre (1 / distance)
  float angle = atan(modelPosition.x, modelPosition.z);
  float distanceToCenter = length(modelPosition.xz);
  float angleOffset = (1.0 / distanceToCenter) * uTime * uSpeed;
  angle += angleOffset;

  if (uPattern == 0) {
    // Vortex: each particle circles its own spot on a unit circle
    modelPosition.x += cos(angle);
    modelPosition.z += sin(angle);
  } else {
    // Ribbon: x and z are scaled by cos/sin, folding the disc into a sheet
    modelPosition.x *= cos(angle);
    modelPosition.z *= sin(angle);
  }

  vec4 viewPosition = viewMatrix * modelPosition;
  vec4 projectedPosition = projectionMatrix * viewPosition;

  gl_Position = projectedPosition;

  /**
   * Size
   */
  gl_PointSize = uSize * aScale;
  gl_PointSize *= 1.0 / -viewPosition.z;

  /**
   * Color
   */
  vColor = color;
}