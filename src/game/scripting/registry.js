// Card script registry. Every card's logic lives in Lua (lua/cards/<id>.lua) and is COMPILED to
// JavaScript by `npm run build:cards`; at runtime we only load the generated modules
// (src/game/scripts/dist). Shared Lua helpers live in lua/lib/card-kit.lua -> dist/kit.js.
// Cards without a script keep their printed stats and no effects (vanilla monsters need nothing).
import { existsSync } from 'fs';
import { resolve } from 'path';
import { pathToFileURL } from 'url';
import { PROJECT_ROOT } from '../../config.js';

export { defineCard } from './define.js';
export const DIST_INDEX = resolve(PROJECT_ROOT, 'src/game/scripts/dist/index.js');
const registry = new Map();

export function registerScripts(list) {
  for (const def of list) registry.set(def.id, def);
}

export async function loadScripts({ reload = false, log = true } = {}) {
  if (reload) registry.clear();
  if (existsSync(DIST_INDEX)) {
    const url = pathToFileURL(DIST_INDEX).href + (reload ? `?t=${Date.now()}` : '');
    const { scripts } = await import(url);
    registerScripts(scripts);
    if (log) console.log(`[scripts] loaded ${scripts.length} card scripts (Lua -> JS)`);
  } else {
    console.warn('[scripts] no compiled card scripts found - run `npm run build:cards`');
  }
  return registry;
}

export const getScript = (id) => registry.get(id);
export const listScripts = () => [...registry.values()];
export const scriptCount = () => registry.size;
