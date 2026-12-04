import * as THREE from "three";
import { createViewer } from "../../common/viewer/viewer.js";
import vertexShader from "./shaders/vertex.glsl";
import fragmentShader from "./shaders/fragment.glsl";

/**
 * Patterns to show
 * `id` must match a branch in fragment.glsl's main()
 */
const patterns = [
  { label: "15", id: 15 },
  { label: "17", id: 17 },
  { label: "23", id: 23 },
  { label: "24", id: 24 },
  { label: "29", id: 29 },
  { label: "30", id: 30 },
  { label: "32", id: 32 },
  { label: "37", id: 37 },
  { label: "39-B", id: 392 },
  { label: "39-C", id: 393 },
  { label: "44", id: 44 },
  { label: "45", id: 45 },
  { label: "46", id: 46 },
  { label: "50", id: 50 },
];

/**
 * DOM
 */
const container = document.getElementById("patterns");
const canvas = container.querySelector("canvas.webgl");

const cells = patterns.map((pattern) => {
  const figure = document.createElement("figure");
  figure.className = "pattern";
  figure.innerHTML = `
    <button type="button" class="pattern-view" aria-label="Open pattern ${pattern.label}"></button>
    <figcaption>Pattern ${pattern.label}</figcaption>
  `;
  container.appendChild(figure);

  // The whole card opens it; the button inside keeps it keyboard-accessible
  // (Enter on the button fires a click that bubbles up here)
  figure.addEventListener("click", () => openViewer(pattern));
  const element = figure.querySelector(".pattern-view");

  return { ...pattern, element };
});

/**
 * Scene
 */
const scene = new THREE.Scene();

// A 1x1 plane seen by a 1x1 orthographic camera fills each viewport exactly
const geometry = new THREE.PlaneGeometry(1, 1);
const material = new THREE.ShaderMaterial({
  vertexShader,
  fragmentShader,
  uniforms: {
    uPattern: { value: 0 },
  },
});
scene.add(new THREE.Mesh(geometry, material));

const camera = new THREE.OrthographicCamera(-0.5, 0.5, 0.5, -0.5, 0.1, 10);
camera.position.z = 1;

/**
 * Renderer
 */
const renderer = new THREE.WebGLRenderer({ canvas, alpha: true });
renderer.setClearColor(0x000000, 0);
renderer.setScissorTest(true);

// Keep the drawing buffer under ~16M pixels: on narrow screens the grid is
// one tall column, and big buffers can get silently downscaled
const MAX_PIXELS = 16_000_000;

/**
 * Render every cell into its own viewport of the shared canvas
 */
const render = () => {
  const width = container.clientWidth;
  const height = container.clientHeight;
  const pixelRatio = Math.min(
    window.devicePixelRatio,
    2,
    Math.sqrt(MAX_PIXELS / (width * height)),
  );

  renderer.setPixelRatio(pixelRatio);
  renderer.setSize(width, height);

  // Clear the whole canvas, including the gaps between cells
  renderer.setScissor(0, 0, width, height);
  renderer.clear();

  const containerRect = container.getBoundingClientRect();

  cells.forEach((cell) => {
    const rect = cell.element.getBoundingClientRect();

    // WebGL's origin is bottom-left, the DOM's is top-left
    const x = rect.left - containerRect.left;
    const y = containerRect.bottom - rect.bottom;

    renderer.setViewport(x, y, rect.width, rect.height);
    renderer.setScissor(x, y, rect.width, rect.height);

    material.uniforms.uPattern.value = cell.id;
    renderer.render(scene, camera);
  });
};

// The patterns are static, so only re-render when the layout changes
new ResizeObserver(render).observe(container);

/**
 * Viewer: a dialog with one pattern and orbit controls
 */
const viewer = createViewer({ cameraPosition: [0.4, -0.3, 1.6] });

// Its own copy of the material, so the grid setting uPattern can't change it
const viewerMaterial = material.clone();
viewerMaterial.side = THREE.DoubleSide;
viewer.scene.add(new THREE.Mesh(geometry, viewerMaterial));

function openViewer(pattern) {
  viewerMaterial.uniforms.uPattern.value = pattern.id;
  viewer.open(`Pattern ${pattern.label}`);
}
