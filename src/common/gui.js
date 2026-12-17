import GUI from "lil-gui";

/**
 * Creates the lil-gui controls panel: expanded in development, collapsed in
 * production. Vite sets `import.meta.env.DEV` to true for `npm run dev` and to
 * false in the `npm run build` output, so no .env file is needed.
 */
export const createGui = (options) => {
  const gui = new GUI(options);

  if (!import.meta.env.DEV) gui.close();

  return gui;
};
