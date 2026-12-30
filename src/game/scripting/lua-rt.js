// Tiny runtime used by code generated from Lua. Everything here is pure JS (no Node APIs).
// Lua semantics that differ from JS are implemented here; the compiler inlines the cheap ones.

/** Lua truthiness: only nil and false are falsy (0 and "" are truthy). */
export const T = (x) => x != null && x !== false;

/** Full JS truthiness (0, "" and NaN are falsy too) - used where a JS condition
 *  is ported verbatim and Lua truthiness would diverge (e.g. `if (ts.length)`). */
export const truthy = (x) => x != null && x !== false && x !== 0 && x !== '' && !(typeof x === 'number' && Number.isNaN(x));

/** #t : array length, or number of keys for dictionary-like tables, or string length */
export const len = (t) => (Array.isArray(t) || typeof t === 'string' ? t.length : t == null ? 0 : Object.keys(t).length);

/** Lua arrays are 1-based; the compiler emits [n-1] for literal indices, idx() for dynamic ones. */
export const idx = (t, i) => (Array.isArray(t) ? t[i - 1] : t == null ? undefined : t[i]);
export const setIdx = (t, i, v) => { if (Array.isArray(t)) t[i - 1] = v; else t[i] = v; return v; };

/** Lua % has the sign of the divisor */
export const mod = (a, b) => { const r = a % b; return r !== 0 && (r < 0) !== (b < 0) ? r + b : r; };

export const tostr = (x) => (x == null ? 'nil' : typeof x === 'object' && x.name !== undefined ? String(x.name) : String(x));
export const tonum = (x) => { const n = typeof x === 'number' ? x : Number(x); return Number.isNaN(n) ? null : n; };
export const typeOf = (x) => (x == null ? 'nil' : Array.isArray(x) || typeof x === 'object' ? 'table' : typeof x === 'function' ? 'function' : typeof x);
export const fail = (msg) => { throw new Error(String(msg)); };
export const assert_ = (c, msg = 'assertion failed!') => { if (!T(c)) throw new Error(String(msg)); return c; };

/** pairs(): arrays yield (1-based index, value), objects yield (key, value) */
export const pairsOf = (t) => (Array.isArray(t) ? t.map((v, i) => [i + 1, v]) : t == null ? [] : Object.entries(t));

/** table.sort with a Lua "less than" comparator */
export const tsort = (t, lt) => {
  if (!lt) return t.sort((a, b) => (a < b ? -1 : a > b ? 1 : 0));
  return t.sort((a, b) => (T(lt(a, b)) ? -1 : T(lt(b, a)) ? 1 : 0));
};

/** math.random(n) -> 1..n, math.random(a,b) -> a..b, math.random() -> [0,1) */
export const rnd = (a, b) => (a === undefined ? Math.random() : b === undefined ? 1 + Math.floor(Math.random() * a) : a + Math.floor(Math.random() * (b - a + 1)));

/** string.format with %d %s %i %f %x %% */
export const fmt = (f, ...args) => {
  let i = 0;
  return String(f).replace(/%(-?\d*)(?:\.(\d+))?([dsifx%])/g, (m, w, p, c) => {
    if (c === '%') return '%';
    const v = args[i++];
    let out;
    if (c === 'd' || c === 'i') out = String(Math.trunc(Number(v)));
    else if (c === 'f') out = Number(v).toFixed(p === undefined ? 6 : Number(p));
    else if (c === 'x') out = Number(v).toString(16);
    else out = tostr(v);
    const width = parseInt(w, 10);
    if (Number.isFinite(width)) out = width < 0 ? out.padEnd(-width) : out.padStart(width);
    return out;
  });
};

/** aconcat(a, b, ...): concatenate lists, like the JS spread literal [...a, ...b, ...]. */
export const aconcat = (...ts) => [].concat(...ts);

/** string.find(s, pat, init, plain): plain substring search (no Lua patterns). Returns 1-based index or nil. */
export const sfind = (s, pat, init, plain) => {
  const from = init ? Math.max(0, Number(init) - 1) : 0;
  const i = String(s).indexOf(String(pat), from);
  return i < 0 ? null : i + 1;
};

/** string.sub(s, i, j): Lua substring with negative indexes. */
export const ssub = (s, i = 1, j = -1) => {
  const str = String(s);
  const len = str.length;
  let start = Number(i) < 0 ? len + Number(i) + 1 : Number(i);
  let end = j === undefined || j === null ? len : Number(j) < 0 ? len + Number(j) + 1 : Number(j);
  start = Math.max(1, start); end = Math.min(len, end);
  if (end < start) return '';
  return str.slice(start - 1, end);
};

