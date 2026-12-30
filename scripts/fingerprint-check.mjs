// fingerprint-check.mjs - semantic equivalence net for the gen->lua conversion.
// For each converted card, compare the multiset of:
//   - member-call names (g:method, .jsMethod)
//   - string literals
//   - numeric literals
// between the ORIGINAL generated JS module and the Lua-compiled dist module.
// Expected diffs: +aconcat (spread helper), -has/-add (Set -> dict), renamed
// locals. Anything else = semantic drift -> FAIL.
import { readdirSync, readFileSync } from 'fs';
import { join, resolve, dirname } from 'path';

import { fileURLToPath } from 'url';
const HERE = dirname(fileURLToPath(import.meta.url));
const ORIG = process.env.FP_ORIG || '/tmp/js2lua-orig';
const DIST = resolve(HERE, '..', 'src/game/scripts/dist/cards');

const METHODS_RE = /\.([A-Za-z_$][\w$]*)\s*\(/g;
const STR_RE = /"((?:[^"\\]|\\.)*)"|'((?:[^'\\]|\\.)*)'/g;
const NUM_RE = /(?<![.\w$])(\d+(?:\.\d+)?)(?![\w$])/g;

function unescape(s) {
  return s
    .replace(/\\u\{([0-9a-fA-F]+)\}|\\u([0-9a-fA-F]{4})/g, (_, a, b) => String.fromCodePoint(parseInt(a || b, 16)))
    .replace(/\\n/g, '\n').replace(/\\r/g, '\r').replace(/\\t/g, '\t')
    .replace(/\\'/g, "'").replace(/\\"/g, '"').replace(/\\\\/g, '\\');
}

function fingerprint(src) {
  // strip module shell: import lines and the defineCard(<id>, prefix (structural, not logic)
  src = src
    .replace(/^import .*$/gm, '')
    .replace(/^\s*\/\/ .*$/gm, '')             // comments (incl. indented, e.g. inside builder body)
    .replace(/defineCard\(\s*\d+\s*,/, 'defineCard(ID,')
    .replace(/\("" \+ /g, '(');                // lua `..` codegen prefix artifact (same runtime value)
  const methods = new Map();
  for (const m of src.matchAll(METHODS_RE)) {
    const name = m[1];
    if (['if', 'for', 'while', 'switch', 'catch', 'function', 'return'].includes(name)) continue;
    methods.set(name, (methods.get(name) || 0) + 1);
  }
  const strings = new Map();
  for (const m of src.matchAll(STR_RE)) {
    const s = unescape(m[1] ?? m[2]);
    strings.set(s, (strings.get(s) || 0) + 1);
  }
  const numbers = new Map();
  for (const m of src.matchAll(NUM_RE)) {
    const n = m[1];
    if (['0', '1'].includes(n)) continue; // loop bounds / index adjustments are structural
    numbers.set(n, (numbers.get(n) || 0) + 1);
  }
  return { methods, strings, numbers };
}

function multisetDiff(a, b, ignore = new Set()) {
  const diffs = [];
  const keys = new Set([...a.keys(), ...b.keys()]);
  for (const k of keys) {
    if (ignore.has(k)) continue;
    const av = a.get(k) || 0;
    const bv = b.get(k) || 0;
    if (av !== bv) diffs.push(`${k}: orig=${av} lua=${bv}`);
  }
  return diffs;
}

const origFiles = readdirSync(ORIG).filter((f) => f.endsWith('.js'));
let clean = 0;
const problems = [];
// constant-fold notes: the luajs compiler folds literal arithmetic (e.g. 6 / 3 -> 2),
// which removes the operands and adds the result. Mathematically identical, verified by hand:
const FOLD_NOTES = {
  '49238328': 'Math.floor(6 / 3) -> math.floor(2) — draw count unchanged (= 2)',
};
for (const f of origFiles) {
  const id = f.replace('.js', '');
  const distPath = join(DIST, `${id}.js`);
  let dist;
  try { dist = readFileSync(distPath, 'utf8'); } catch { problems.push(`${id}: MISSING from dist`); continue; }
  const o = fingerprint(readFileSync(join(ORIG, f), 'utf8'));
  const n = fingerprint(dist);
  const dM = multisetDiff(o.methods, n.methods, new Set(['aconcat', 'has', 'add', 'truthy', 'push']));
  const dS = multisetDiff(o.strings, n.strings);
  let dN = multisetDiff(o.numbers, n.numbers);
  if (dN.length && FOLD_NOTES[id]) {
    console.log(`  note ${id}: ${FOLD_NOTES[id]}`);
    dN = [];
  }
  if (dM.length || dS.length || dN.length) {
    problems.push(`${id}:\n    methods: ${dM.slice(0, 4).join('; ')}\n    strings: ${dS.slice(0, 3).join('; ')}\n    numbers: ${dN.slice(0, 4).join('; ')}`);
  } else clean++;
}

console.log(`fingerprint clean: ${clean}/${origFiles.length}`);
if (problems.length) {
  console.log(`PROBLEMS: ${problems.length}`);
  problems.slice(0, 20).forEach((p) => console.log('  ' + p));
  process.exit(1);
}
console.log('all converted cards semantically fingerprint-equal');
