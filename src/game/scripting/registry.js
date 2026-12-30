// Card script registry. Hand-written card logic lives in Lua (lua/cards/<id>.lua) and is COMPILED to
// JavaScript by `npm run build:cards`; at runtime we only load the generated modules (src/game/scripts/dist).
// Every other card comes from the text-compiled effect IR (src/game/scripts/effects.json, built by
// `npm run effects:compile`) which is turned into the same effect templates by ./ir-run.js.
// Cards WITHOUT either keep their printed stats and no effects (vanilla monsters need nothing).
import { existsSync, readFileSync } from 'fs';
import { resolve } from 'path';
import { pathToFileURL } from 'url';
import { PROJECT_ROOT } from '../../config.js';
import { registerIR } from './ir-run.js';

export { defineCard } from './define.js';
export const DIST_INDEX = resolve(PROJECT_ROOT, 'src/game/scripts/dist/index.js');
export const IR_FILE = resolve(PROJECT_ROOT, 'src/game/scripts/effects.json');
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
    if (log) console.log(`[scripts] loaded ${scripts.length} hand-written card scripts`);
  } else {
    console.warn('[scripts] no compiled card scripts found - run `npm run build:cards`');
  }
  // text-compiled effects for every other card (hand-written Lua always wins)
  let irCount = 0;
  if (existsSync(IR_FILE)) {
    try {
      irCount = registerIR(JSON.parse(readFileSync(IR_FILE, 'utf8')), registry);
    } catch (err) {
      console.error('[scripts] could not load the effect IR (run `npm run effects:compile`):', err.message);
    }
  } else if (log) console.warn('[scripts] no effect IR found - run `npm run effects:compile`');
  if (log) console.log(`[scripts] ${registry.size} card scripts ready (${irCount} text-compiled)`);
  return registry;
}

export const getScript = (id) => registry.get(id);
export const listScripts = () => [...registry.values()];
export const scriptCount = () => registry.size;
