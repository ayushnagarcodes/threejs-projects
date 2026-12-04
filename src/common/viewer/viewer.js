import * as THREE from "three";
import { OrbitControls } from "three/examples/jsm/controls/OrbitControls.js";
import "./viewer.css";

/**
 * A modal dialog with its own canvas, renderer, camera and OrbitControls.
 * It only renders while open. Add objects to `viewer.scene`, then call
 * `viewer.open(title)`.
 *
 * @param {object} [options]
 * @param {string} [options.hint] Text in the bottom-left corner
 * @param {string} [options.background] CSS colour behind the scene. Defaults to the
 *   theme's --surface (see src/common/theme.css), or a dark grey without it
 * @param {[number, number, number]} [options.cameraPosition] Where the camera starts on every open
 * @param {number} [options.fov] Camera field of view
 * @param {(elapsed: number) => void} [options.onTick] Runs every frame while open, with seconds since opening
 */
export function createViewer({
  hint = "Drag to rotate · Scroll to zoom",
  background,
  cameraPosition = [0, 0, 2],
  fov = 50,
  onTick,
} = {}) {
  /**
   * DOM
   */
  const dialog = document.createElement("dialog");
  dialog.className = "viewer";
  dialog.innerHTML = `
    <canvas class="viewer-canvas"></canvas>
    <p class="viewer-title"></p>
    <p class="viewer-hint"></p>
    <button type="button" class="viewer-close" aria-label="Close">×</button>
  `;
  document.body.appendChild(dialog);

  const canvas = dialog.querySelector(".viewer-canvas");
  const titleElement = dialog.querySelector(".viewer-title");
  dialog.querySelector(".viewer-hint").textContent = hint;

  if (background) dialog.style.setProperty("--viewer-background", background);

  /**
   * Three.js
   */
  const scene = new THREE.Scene();

  const camera = new THREE.PerspectiveCamera(fov, 1, 0.1, 100);
  camera.position.set(...cameraPosition);

  const controls = new OrbitControls(camera, canvas);
  controls.enableDamping = true;
  controls.saveState();

  // Transparent, so the dialog's CSS background (and the theme) shows through
  const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, alpha: true });
  renderer.setClearAlpha(0);

  const resize = () => {
    const width = canvas.clientWidth;
    const height = canvas.clientHeight;
    if (!width || !height) return; // Dialog is closed

    camera.aspect = width / height;
    camera.updateProjectionMatrix();

    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    // false: let CSS size the canvas, only update its drawing buffer
    renderer.setSize(width, height, false);
  };
  new ResizeObserver(resize).observe(canvas);

  /**
   * Render loop, only while open
   */
  const clock = new THREE.Clock(false);
  let frameId = null;

  const tick = () => {
    onTick?.(clock.getElapsedTime());
    controls.update();
    renderer.render(scene, camera);
    frameId = window.requestAnimationFrame(tick);
  };

  /**
   * Open / close
   */
  const open = (title = "") => {
    titleElement.textContent = title;
    dialog.setAttribute("aria-label", title || "Viewer");
    controls.reset(); // Start from the same angle every time

    dialog.showModal();
    resize();
    clock.start();
    if (frameId === null) tick();
  };

  const close = () => dialog.close();

  // Fires for Esc, the close button and backdrop clicks
  dialog.addEventListener("close", () => {
    window.cancelAnimationFrame(frameId);
    frameId = null;
    clock.stop();
  });

  dialog.querySelector(".viewer-close").addEventListener("click", close);

  // Close on a backdrop click. The press must start on the backdrop too,
  // otherwise ending an orbit drag outside the dialog would close it
  let pressedBackdrop = false;
  dialog.addEventListener("pointerdown", (event) => {
    pressedBackdrop = event.target === dialog;
  });
  dialog.addEventListener("click", (event) => {
    if (pressedBackdrop && event.target === dialog) close();
  });

  return { open, close, scene, camera, controls, renderer, element: dialog };
}
