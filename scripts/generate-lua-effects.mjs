// Generates Lua card logic from the printed card text.
//   node scripts/generate-lua-effects.mjs --missing   # only cards without a Lua script
//   node scripts/generate-lua-effects.mjs --all       # rebuild every generated script (keeps hand-written ones)
//   node scripts/generate-lua-effects.mjs --ids 123,456 --print
// The output is plain Lua in lua/cards/<id>.lua using the shared helpers in lua/lib/card-kit.lua.
// It parses the PSCT sentences into effects: trigger/ignition/quick/continuous, with conditions,
// costs, targets and resolution steps. Nothing is interpreted at runtime.
import { readFileSync, writeFileSync, existsSync, readdirSync } from 'fs';
import { resolve, join } from 'path';
import { PROJECT_ROOT } from '../src/config.js';
import { auditScript } from './audit-card-logic.mjs';
import { createExtras } from './generate-extra-rules.mjs';

const DATA = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-data.json'), 'utf8')).data;
const POOL = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-pool.json'), 'utf8')).cards;
const LUA_DIR = resolve(PROJECT_ROOT, 'lua/cards');
const poolIds = new Set(POOL.map((c) => c.id));
const cards = DATA.filter((c) => poolIds.has(c.id));
const args = process.argv.slice(2);
const hasArg = (a) => args.includes(a);
const argValue = (a) => { const i = args.indexOf(a); return i >= 0 ? args[i + 1] : null; };
const PRINT = hasArg('--print') || hasArg('--dry');
const HEADER_GEN = '-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.';
const GEN_MARKERS = [HEADER_GEN, '-- GENERATED from src/game/scripts/gen', 'scripts/generate-lua-effects.mjs'];

// ------------------------------------------------------------------ Lua literals
function luaStr(s) {
  let out = '"';
  for (const ch of String(s)) {
    const cp = ch.codePointAt(0);
    if (ch === '"') out += '\\"';
    else if (ch === '\\') out += '\\\\';
    else if (ch === '\n') out += '\\n';
    else if (ch === '\r') out += '\\r';
    else if (ch === '\t') out += '\\t';
    else if (cp < 0x20) out += `\\u{${cp.toString(16)}}`;
    else if (cp >= 0x7f) out += `\\u{${cp.toString(16)}}`;
    else out += ch;
  }
  return out + '"';
}
const RAW = (s) => ({ __raw: s });
function luaVal(v) {
  if (v === null || v === undefined) return 'nil';
  if (typeof v === 'number') return Number.isFinite(v) ? String(v) : '0';
  if (typeof v === 'boolean') return v ? 'true' : 'false';
  if (typeof v === 'string') return luaStr(v);
  if (v && typeof v === 'object' && v.__raw !== undefined) return v.__raw;
  if (Array.isArray(v)) return v.length ? `{ ${v.map(luaVal).join(', ')} }` : '{}';
  const keys = Object.keys(v).filter((k) => v[k] !== undefined && v[k] !== null);
  if (!keys.length) return '{}';
  return `{ ${keys.map((k) => `${k} = ${luaVal(v[k])}`).join(', ')} }`;
}

// ------------------------------------------------------------------ text helpers
const numWords = { a: 1, an: 1, one: 1, two: 2, three: 3, four: 4, five: 5, six: 6, seven: 7, eight: 8, nine: 9, ten: 10 };
const wordNum = (w) => (/^\d+$/.test(w) ? parseInt(w, 10) : numWords[String(w).toLowerCase()] ?? 0);

const RACES = ['Winged Beast', 'Beast-Warrior', 'Sea Serpent', 'Divine-Beast', 'Spellcaster', 'Creator God', 'Dragon', 'Zombie', 'Warrior', 'Beast', 'Fiend', 'Fairy', 'Insect', 'Dinosaur', 'Reptile', 'Fish', 'Machine', 'Thunder', 'Aqua', 'Pyro', 'Rock', 'Plant', 'Psychic', 'Cyberse', 'Illusion', 'Wyrm'];
const ATTRS = ['LIGHT', 'DARK', 'EARTH', 'WATER', 'FIRE', 'WIND', 'DIVINE'];

function findRace(text) {
  for (const r of RACES) {
    if (new RegExp(`\\b${r.replace(/[-]/g, '[- ]')}(?:[- ]type)?\\b`, 'i').test(text)) return r;
  }
  return null;
}

/** Parse a noun phrase into a card filter + source zone / owner. */
function parseQualifiers(text, opts = {}) {
  const raw = text || '';
  const low = ' ' + raw.toLowerCase() + ' ';
  const f = {};
  const quoted = [...raw.matchAll(/"([^"]+)"/g)].map((m) => m[1].toLowerCase()).filter((s) => s && s !== 'the');
  if (quoted.length) f.names = [...new Set(quoted)];
  const race = findRace(raw);
  if (race) f.race = race;
  for (const a of ATTRS) {
    if (new RegExp(`\\b${a}\\b`).test(raw)) { f.attribute = a; break; }
  }
  // kind
  let kind;
  if (/spell\s*\/\s*trap|spell and trap|spell & trap|spells?\/traps?/i.test(raw)) kind = 'spelltrap';
  else if (/\btrap monster\b/i.test(raw)) kind = 'monster';
  else if (/\bspell\b/i.test(raw)) kind = 'spell';
  else if (/\btrap\b/i.test(raw)) kind = 'trap';
  else if (/\bmonsters?\b/i.test(raw) || opts.kind === 'monster') kind = 'monster';
  else kind = opts.kind;
  if (kind) f.kind = kind;

  let m;
  if ((m = low.match(/\blevels?\s+(\d+)\s+or\s+(?:lower|less)\b/))) f.levelMax = +m[1];
  else if ((m = low.match(/\blevels?\s+(\d+)\s+or\s+(?:higher|more)\b/))) f.levelMin = +m[1];
  else if ((m = low.match(/\blevels?\s+(\d+)\b/))) f.level = +m[1];
  else if ((m = low.match(/\blevels?\s+(?:is|of)\s+(\d+)\b/))) f.level = +m[1];
  if ((m = low.match(/(\d+)\s+or\s+(?:less|lower)\s+atk\b/))) f.atkMax = +m[1];
  else if ((m = low.match(/(\d+)\s+or\s+(?:more|higher)\s+atk\b/))) f.atkMin = +m[1];
  else if ((m = low.match(/(?:with|has|of)\s+(?:exactly\s+)?(\d+)\s+atk\b/))) f.atk = +m[1];
  if ((m = low.match(/(\d+)\s+or\s+(?:less|lower)\s+def\b/))) f.defMax = +m[1];
  else if ((m = low.match(/(\d+)\s+or\s+(?:more|higher)\s+def\b/))) f.defMin = +m[1];
  else if ((m = low.match(/(?:with|has|of)\s+(?:exactly\s+)?(\d+)\s+def\b/))) f.def = +m[1];

  if (/\bnon-fusion\b|\bnon fusion\b/i.test(raw)) f.notFusion = true;
  else if (/\bfusion\b/i.test(raw) && !/fusion summon/i.test(raw)) f.isFusion = true;
  if (/\bnon-synchro\b/i.test(raw)) f.notSynchro = true;
  else if (/\bsynchro\b/i.test(raw) && !/synchro summon/i.test(raw)) f.isSynchro = true;
  if (/\bnon-xyz\b/i.test(raw)) f.notXyz = true;
  else if (/\bxyz\b/i.test(raw) && !/xyz summon/i.test(raw)) f.isXyz = true;
  if (/\bnon-link\b/i.test(raw)) f.notLink = true;
  else if (/\blink\b/i.test(raw) && !/link summon/i.test(raw)) f.isLink = true;
  if (/\bnon-ritual\b/i.test(raw)) f.notRitual = true;
  else if (/\britual\b/i.test(raw) && !/ritual summon/i.test(raw)) f.isRitual = true;
  if (/\bnormal monster\b|\bis normal\b/i.test(raw)) f.isNormal = true;
  if (/\beffect monster\b|\bis an effect\b/i.test(raw)) f.isEffect = true;
  if (/\btuner\b/i.test(raw) && !/non-tuner/i.test(raw)) f.isTuner = true;
  if (/non-tuner/i.test(raw)) f.nonTuner = true;
  if (/\bnon-token\b/i.test(raw)) f.notToken = true;
  if (/\bcontinuous\b/i.test(raw)) f.isContinuous = true;
  if (/quick-play/i.test(raw)) f.isQuickPlay = true;
  if (/field spell/i.test(raw)) f.isFieldSpell = true;
  if (/\bpendulum\b/i.test(raw) && !/pendulum (?:summon|zone|scale|monster)/i.test(raw)) f.isPendulum = true;
  if (/face-up/i.test(raw)) f.faceUp = true;
  if (/face-down/i.test(raw)) f.faceUp = false;
  if (/\bset (?:spell|trap|card)/i.test(raw)) f.faceUp = false;
  if (/\btokens?\b/i.test(raw) && /token/i.test(raw)) f.isToken = true;

  // owner / controller
  let who = null;
  if (/both (?:players|fields)|either player|each player|on (?:the )?field|on either side|of the field|from the field/i.test(raw)) who = 'both';
  else if (/opponent/i.test(raw)) who = 'opponent';
  else if (/your|you control|you own/i.test(raw)) who = 'me';
  if (who === null) who = opts.who ?? 'both';

  // source zone
  const locs = [];
  if (/extra deck/i.test(raw)) locs.push('extra');
  if (/\bdeck\b/i.test(raw)) locs.push('deck');
  if (/\b(?:gy|graveyard|graveyards)\b/i.test(raw)) locs.push('grave');
  if (/banish(?:ed|ment)?\b/i.test(raw)) locs.push('banished');
  if (/\bhand\b/i.test(raw)) locs.push('hand');
  let where;
  if (opts.where) where = opts.where;
  else if (locs.length === 1) where = locs[0];
  else if (locs.length > 1) {
    if (/\bhand\b/i.test(raw) && /field|control/i.test(raw)) where = ['hand', 'field'];
    else where = locs;
  } else if (kind === 'monster') where = 'monster';
  else if (kind === 'spell' || kind === 'trap' || kind === 'spelltrap') where = 'spelltrap';
  else where = opts.kind === 'monster' ? 'monster' : 'field';

  return { filter: f, who, where };
}

function countFromPhrase(text) {
  const low = (text || '').toLowerCase();
  if (/\bany number\b|\ball\b|\beach\b|\bevery\b|\bup to all\b/.test(low)) return { min: 1, max: 99, all: true };
  let m = low.match(/\bup to (\d+|a|an|one|two|three|four|five|six)\b/);
  if (m) return { min: 1, max: Math.max(1, wordNum(m[1])) };
  m = low.match(/^\s*(\d+|a|an|one|two|three|four|five|six)\b/);
  if (m) { const n = Math.max(1, wordNum(m[1])); return { min: n, max: n }; }
  return null;
}

const ALL_N = { min: 1, max: 99, all: true };

function refSelector(phrase, ctx = {}, opts = {}) {
  const low = (phrase || '').trim().toLowerCase();
  if (/^(?:it|they|them|itself)\b/.test(low) || /^(?:that|those|the)\s+(?:target|targeted|card|monster|monsters)|^that target|^those targets/.test(low)) {
    if (ctx.fixedSel) return { ...ctx.fixedSel, t: 'cards', n: ALL_N };
    if (ctx.hasTarget) return { t: 'target', n: ALL_N };
    if (ctx.hasEvent) return { t: 'event', n: ALL_N };
    return { t: 'target', n: ALL_N };
  }
  if (/^this card\b/.test(low)) return { t: 'self', n: ALL_N };
  if (/^the (?:equipped|targeted)\b/.test(low)) return { t: 'target', n: ALL_N };
  return null;
}

/** Build a kit selector from a noun phrase. */
function makeSelector(phrase, opts = {}) {
  const ctx = opts.ctx || {};
  const ref = opts.noRef ? null : refSelector(phrase, ctx, opts);
  if (ref) return mergeN(ref, opts);
  const p = String(phrase || '').replace(/^(?:up to|any number of|\d+|a|an|one)\s+/i, '');
  const q = parseQualifiers(p, { who: opts.who, where: opts.where, kind: opts.kind });
  const sel = { t: opts.t || 'cards', who: q.who, where: q.where, filter: q.filter };
  const n = opts.n || countFromPhrase(phrase) || { min: 1, max: 1 };
  sel.n = n;
  if (/\b(?:other|another)\b/i.test(p) || /\bexcept this card\b/i.test(p)) sel.filter.excludeSelf = true;
  return sel;
}
function mergeN(sel, opts) {
  if (opts.n && sel.t !== 'self') sel.n = opts.n;
  return sel;
}

// ------------------------------------------------------------------ conditions
// Returns Lua boolean expressions (inside condition = function(g) ... end).
function parseCondition(text, createCard) {
  const out = [];
  const low = ' ' + String(text || '').toLowerCase() + ' ';
  if (!text) return out;
  if (/you control no monsters/.test(low)) out.push('#g:monsters(g.player) == 0');
  if (/you control no cards/.test(low)) out.push('(#g:monsters(g.player) == 0 and #g:spellTraps(g.player) == 0)');
  if (/your opponent controls no monsters/.test(low)) out.push('#g:monsters(g.opponent) == 0');
  if (/your opponent controls more monsters than you do/.test(low)) out.push('#g:monsters(g.opponent) > #g:monsters(g.player)');
  if (/you control more monsters than your opponent does/.test(low)) out.push('#g:monsters(g.player) > #g:monsters(g.opponent)');
  if (/your opponent controls more cards than you do/.test(low)) out.push('(#g:monsters(g.opponent) + #g:spellTraps(g.opponent)) > (#g:monsters(g.player) + #g:spellTraps(g.player))');
  if (/your opponent controls more monsters than you do|more monsters than your opponent/.test(low)) { /* handled above */ }
  let m;
  if ((m = low.match(/you control no other cards/))) out.push('((#g:monsters(g.player) + #g:spellTraps(g.player)) == 1)');
  if ((m = low.match(/there are (?:\d+|\w+) face-up "([^"]+)" cards? on your side of the field/))) {
    const need = (low.match(/there are (\d+)/) || [])[1] || wordNum((low.match(/there are (\w+)/) || [])[1]);
    out.push(`#kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { ${JSON.stringify(m[1].toLowerCase())} }, faceUp = true } }, g) >= ${+need || 3}`);
  }
  if ((m = low.match(/you control (?:a|an|1) (?:face-up )?([^,.;]+?)(?=,| you can| you may|:)/))) {
    const q = parseQualifiers(m[1], { kind: 'monster' });
    out.push(`#kit.candidates({ t = "cards", who = "me", where = "field", filter = ${luaVal(q.filter)} }, g) > 0`);
  }
  if ((m = low.match(/your opponent controls (?:a|an|1) (?:face-up )?([^,.;]+?)(?=,| you can| you may|:)/))) {
    const q = parseQualifiers(m[1], { kind: 'monster' });
    out.push(`#kit.candidates({ t = "cards", who = "opponent", where = "field", filter = ${luaVal(q.filter)} }, g) > 0`);
  }
  if ((m = low.match(/you have no cards in your hand/))) out.push('#g:hand(g.player) == 0');
  else if ((m = low.match(/you have (\d+) or (?:less|fewer) cards in your hand/))) out.push(`#g:hand(g.player) <= ${+m[1]}`);
  else if ((m = low.match(/you have (\d+) or more cards in your hand/))) out.push(`#g:hand(g.player) >= ${+m[1]}`);
  if ((m = low.match(/your opponent has (\d+) or (?:less|fewer) cards in their hand/))) out.push(`#g:hand(g.opponent) <= ${+m[1]}`);
  if (/your lp (?:is|are) (?:lower|less) than your opponent's/.test(low)) out.push('g:lp(g.player) < g:lp(g.opponent)');
  if (/your lp (?:is|are) (?:higher|greater) than your opponent's/.test(low)) out.push('g:lp(g.player) > g:lp(g.opponent)');
  if ((m = low.match(/your lp (?:is|are) (\d+) or (?:less|lower)/))) out.push(`g:lp(g.player) <= ${+m[1]}`);
  if ((m = low.match(/your opponent's lp (?:is|are) (\d+) or (?:less|lower)/))) out.push(`g:lp(g.opponent) <= ${+m[1]}`);
  if (/it is your opponent's turn|during your opponent's turn/.test(low)) out.push('(not g.isMyTurn)');
  if (/it is your turn|during your turn/.test(low)) out.push('g.isMyTurn');
  if (/during your main phase/.test(low)) out.push('(g.isMyTurn and g.isMainPhase)');
  if (/during your opponent's main phase/.test(low)) out.push('((not g.isMyTurn) and g.isMainPhase)');
  if (/this card is equipped to a monster/.test(low)) out.push('g:flag(g.card, "equip") ~= nil');
  if (/while you have a .*? in your pendulum zone|pendulum zone/.test(low) && /2 .* pendulum/i.test(low)) {
    // two cards in the pendulum zones (the outer Spell & Trap Zones)
    out.push('(g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[1] ~= nil and g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[2] ~= nil)');
  }
  return [...new Set(out)];
}

// ------------------------------------------------------------------ resolution steps
const STOP = /,\s*(?:and if you do|then|also|and then|and if that|and draw|and inflict|and destroy|and send|and banish|and add|and special summon|and return|and place)\b[\s\S]*$/i;

function cleanObject(phrase) {
  let p = String(phrase || '').trim();
  p = p.replace(/\s+(?:instead|and if you do|then|also)\b[\s\S]*$/i, '');
  p = p.replace(/[,;.].*$/, '');
  return p.trim();
}

function selLua(sel) { return luaVal(sel); }

function opLua(opObj) {
  // drop empty filters
  return `kit.op(g, ${luaVal(opObj)})`;
}
function hasTargetRef(sel) { return sel && (sel.t === 'target' || sel.t === 'event'); }

function damageLines(who, amount) {
  if (!amount) return [];
  if (who === 'both') return [`g:damage(g.player, ${amount})`, `g:damage(g.opponent, ${amount})`];
  return [opLua({ op: 'damage', n: amount, who: who === 'me' ? 'me' : who })];
}
function drawLines(who, n) {
  return [opLua({ op: 'draw', n, who: who === 'me' ? 'me' : who })];
}
function healLines(who, n) {
  return [opLua({ op: 'heal', n, who: who === 'me' ? 'me' : who })];
}

const ACTION_MATCHERS = [
  // ---- draw
  {
    id: 'draw',
    find(text) {
      let m = /\b(each player|both players|you|your opponent)\s+draws?\s+(\d+|a|an|one|two|three|four|five|six)\s+cards?\b/i.exec(text);
      let who = 'me';
      let n = 0;
      if (m) {
        who = /each|both/i.test(m[1]) ? 'both' : /opponent/i.test(m[1]) ? 'opponent' : 'me';
        n = wordNum(m[2]);
      } else {
        m = /\bdraw\s+(\d+|a|an|one|two|three|four|five|six)\s+cards?\b/i.exec(text);
        if (!m) return null;
        n = wordNum(m[1]);
      }
      if (!n) return null;
      return { start: m.index, len: m[0].length, lua: drawLines(who, n) };
    },
  },
  // ---- damage (fixed numbers)
  {
    id: 'damage',
    find(text) {
      const tries = [
        [/\binflict(?:s)? (\d+) (?:points of )?damage to your opponent\b/i, 'opponent'],
        [/\binflict(?:s)? (\d+) (?:points of )?damage to both players\b/i, 'both'],
        [/\bboth players take (\d+) (?:points of )?damage\b/i, 'both'],
        [/\beach player takes (\d+) (?:points of )?damage\b/i, 'both'],
        [/\byour opponent takes (\d+) (?:points of )?damage\b/i, 'opponent'],
        [/\byou take (\d+) (?:points of )?damage\b/i, 'me'],
        [/\bdeal (\d+) damage to your opponent\b/i, 'opponent'],
      ];
      for (const [re, who] of tries) {
        const m = re.exec(text);
        if (m) return { start: m.index, len: m[0].length, lua: damageLines(who, +m[1]) };
      }
      return null;
    },
  },
  // ---- LP gain
  {
    id: 'heal',
    find(text) {
      const tries = [
        [/\b(?:increase|gain|recover)(?:s)? your life points by (\d+)\b/i, 'me'],
        [/\b(?:you )?gain(?:s)? (\d+) life points?\b/i, 'me'],
        [/\byour opponent gains (\d+) life points?\b/i, 'opponent'],
      ];
      for (const [re, who] of tries) {
        const m = re.exec(text);
        if (m) return { start: m.index, len: m[0].length, lua: healLines(who, +m[1]) };
      }
      return null;
    },
  },
  // ---- tribute (resolution)
  {
    id: 'tribute',
    find(text, ctx) {
      const m = /\btribute\s+(?:up to\s+)?(?:(\d+|a|an|one|two)\s+)?([^,.;]*?monsters?[^,.;]*)/i.exec(text);
      if (!m) return null;
      const n = m[1] ? wordNum(m[1]) : 1;
      let phrase = m[2];
      const sel = makeSelector(phrase, { t: 'cards', ctx, kind: 'monster', n: { min: 1, max: Math.max(1, n) } });
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'tribute', sel })] };
    },
  },
  // ---- extra attack
  {
    id: 'attackTwice',
    find(text, ctx) {
      const m = /\b(?:it|this card|that monster)\s+can make a second attack\b|\bcan make a second attack in a row\b/i.exec(text);
      if (!m) return null;
      const sel = ctx.hasTarget || ctx.hasEvent ? targetSelFor(ctx) : { t: 'self', n: ALL_N };
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'addProp', sel, prop: 'attack_twice', dur: 'end_turn' })] };
    },
  },
  // ---- special summon
  {
    id: 'summon',
    find(text, ctx) {
      const m = /\bSpecial Summon(?:\s+up to)?\s+/i.exec(text);
      if (!m) return null;
      const before = text.slice(Math.max(0, m.index - 40), m.index);
      if (/(?:cannot|can't|can only|except)\s*$/i.test(before)) return null;
      // Skip Fusion/Synchro/Xyz/Link/Ritual Summon instructions that are not Special Summons
      const tail = text.slice(m.index + m[0].length);
      const stopMatch = tail.search(/[.;]|, then| and if you do| also /i);
      let phrase = (stopMatch >= 0 ? tail.slice(0, stopMatch) : tail).trim();
      if (!phrase) return null;
      // remove position + qualifiers for the object phrase
      let pos = 'attack';
      if (/\bin Defense Position\b/i.test(phrase)) pos = 'defense';
      let toOpp = false;
      if (/to your opponent's field/i.test(phrase)) toOpp = true;
      phrase = phrase.replace(/\s*\([^)]*\)\s*$/, '').replace(/\s+to your opponent's field\b.*$/i, '').replace(/\s+in (?:face-up )?(?:Attack|Defense) Position\b.*$/i, '').replace(/\s*,?\s*ignoring (?:its|their) Summoning conditions\b.*$/i, '').trim();
      const ref = refSelector(phrase, ctx);
      if (ref && ref.t === 'self') {
        return { start: m.index, len: m[0].length + phrase.length, lua: [`if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "${pos}" }) end`], selfSummon: true };
      }
      if (ref) {
        // "Special Summon it" / "Special Summon that monster"
        return { start: m.index, len: m[0].length + Math.max(phrase.length, 1), lua: [opLua({ op: 'summon', sel: { t: ref.t, n: ALL_N }, pos })] };
      }
      // location(s) in the phrase
      const phraseFull = phrase;
      // keep only the object phrase + its source zone (stop before later clauses)
      let phraseScan = phraseFull.replace(/(from your (?:hand|deck|gy|graveyard|extra deck|banished)(?:,? or (?:your )?(?:hand|deck|gy|graveyard|extra deck|banished))*)(?:,.*|$)/i, '$1').replace(/,\s*(?:up to|then|also|and if\b).*$/i, '').trim();
      const src = [];
      if (/extra deck/i.test(phraseScan)) src.push('extra');
      if (/from your deck|Deck,/i.test(phraseScan) || /\bDeck\b/.test(phraseScan)) src.push('deck');
      if (/\b(?:GY|Graveyard)\b/i.test(phraseScan)) src.push('grave');
      if (/banish/i.test(phraseScan)) src.push('banished');
      if (/hand/i.test(phraseScan)) src.push('hand');
      const where = src.length ? (src.length === 1 ? src[0] : src) : 'deck';
      const objPhrase = phraseScan.replace(/\s+from (?:your|the) [^,]*?$/i, '').trim();
      // owner: 'from your opponent's GY' -> opponent, otherwise the effect owner
      const who = /from your opponent/i.test(phraseScan) ? 'opponent' : 'me';
      const sel = makeSelector((objPhrase || phraseScan), { t: 'search', who, where, kind: 'monster', ctx });
      sel.where = where; sel.who = who;
      if (toOpp) {
        return {
          start: m.index, len: m[0].length + phraseFull.length,
          lua: [`local pick = kit.pick(g, ${selLua(sel)}, "Choose a monster to Special Summon")`, 'for i, h in ipairs(pick) do', `  if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "${pos}" }) end`, 'end'],
        };
      }
      return { start: m.index, len: m[0].length + phraseFull.length, lua: [opLua({ op: 'summon', sel, pos })] };
    },
  },
  // ---- send top cards to GY (mill)
  {
    id: 'mill',
    find(text) {
      const m = /\bsend the top (\d+) cards? of your (?:deck|Deck) to the (?:GY|Graveyard)\b/i.exec(text);
      if (!m) return null;
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'mill', who: 'me', n: +m[1] })] };
    },
  },
  // ---- add from Deck/GY to hand
  {
    id: 'add',
    find(text, ctx) {
      // "add it/that card to your hand"
      let m = /\badd (it|that card|those cards|that target|this card) to your hand\b/i.exec(text);
      if (m) {
        const sel = makeSelector(m[1], { ctx });
        return { start: m.index, len: m[0].length, lua: [opLua({ op: 'toHand', sel })] };
      }
      m = /\badd (?:up to )?(?:(\d+|a|an|one|two)\s+)?(.+?)\s+from (?:your|the) (deck|gy|graveyard|banished|extra deck)(?:\s*(?:,|or|and|\/)\s*(deck|gy|graveyard|banished))?\s+to your hand\b/i.exec(text);
      if (m) {
        const n = m[1] ? wordNum(m[1]) : 1;
        const where = [m[3], m[4]].filter(Boolean).map((w) => (/gy|graveyard/i.test(w) ? 'grave' : /extra/i.test(w) ? 'extra' : w.toLowerCase()));
        const uniq = [...new Set(where)];
        const objPhrase = m[2].replace(/^"([^"]+)"\s*/, '"$1" ');
        const q = parseQualifiers(objPhrase, { who: 'me', where: uniq.length === 1 ? uniq[0] : uniq });
        const sel = { t: 'search', who: 'me', where: uniq.length === 1 ? uniq[0] : uniq, filter: q.filter, n: /\bup to\b/i.test(m[0]) ? { min: 1, max: n } : { min: n, max: n } };
        if (/\bexcept\b/i.test(objPhrase)) { const ex = objPhrase.match(/\bexcept\s+"([^"]+)"/i); if (ex) sel.filter.exclude = ex[1].toLowerCase(); if (/\bexcept this card\b/i.test(objPhrase)) sel.filter.excludeSelf = true; }
        return { start: m.index, len: m[0].length, lua: [opLua({ op: 'add', sel, reveal: true })] };
      }
      return null;
    },
  },
  // ---- destroy
  {
    id: 'destroy',
    find(text, ctx) {
      const m = /\bdestroy\b(?!ed|s|ing)\s+([^,.;]+)/i.exec(text);
      if (!m) return null;
      const pre = text.slice(Math.max(0, m.index - 24), m.index);
      if (/(?:cannot|can't|not|never|would)\s+be\s+$/i.test(pre) || /(?:cannot|can't)\s+$/i.test(pre)) return null;
      let phrase = m[1].trim();
      phrase = phrase.replace(/\s+and if you do[\s\S]*$/i, '').replace(/\s+then[\s\S]*$/i, '');
      const sel = makeSelector(phrase, { t: 'cards', where: 'monster', kind: /monster/i.test(phrase) ? 'monster' : undefined, ctx });
      if (sel.t === 'cards' && sel.filter.kind === undefined && /card|monster/i.test(phrase)) sel.filter.kind = /monster/i.test(phrase) ? 'monster' : undefined;
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'destroy', sel })] };
    },
  },
  // ---- banish
  {
    id: 'banish',
    find(text, ctx) {
      const m = /\bbanish\b\s+([^,.;]+)/i.exec(text);
      if (!m) return null;
      let phrase = m[1].trim().replace(/\s+instead[\s\S]*$/i, '').replace(/\s+and if you do[\s\S]*$/i, '');
      const faceDown = /face-down/i.test(phrase);
      const sel = makeSelector(phrase, { t: 'cards', ctx });
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'banish', sel, faceDown: faceDown || undefined })] };
    },
  },
  // ---- send to GY
  {
    id: 'toGrave',
    find(text, ctx) {
      let m = /\bsend\s+([^,.;]+?)\s+to the (?:GY|Graveyard)\b/i.exec(text);
      if (!m) return null;
      const pre = text.slice(Math.max(0, m.index - 30), m.index);
      if (/cannot be\s*$/i.test(pre)) return null;
      const sel = makeSelector(m[1], { t: 'cards', ctx });
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'toGrave', sel })] };
    },
  },
  // ---- return to hand / deck
  {
    id: 'toHand',
    find(text, ctx) {
      const m = /\breturn\s+([^,.;]+?)\s+to (?:the|your|their owner's|its owner's) hand\b/i.exec(text);
      if (!m) return null;
      const sel = makeSelector(m[1], { t: 'cards', ctx });
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'toHand', sel })] };
    },
  },
  {
    id: 'toDeck',
    find(text, ctx) {
      let m = /\b(?:return|shuffle|place|put)\s+([^,.;]+?)\s+(?:into|to) the (bottom of (?:your|the) |top of (?:your|the) )?(?:deck|extra deck)\b/i.exec(text);
      if (!m) m = /\b(?:return|shuffle|place|put)\s+([^,.;]+?)\s+(?:on|at) (?:the )?(top|bottom) of (?:your|their|the) (?:Main )?(?:Deck|Extra Deck)\b/i.exec(text);
      if (!m) return null;
      let pos = 'shuffle';
      if (/bottom/i.test(m[1] + m[0])) pos = 'bottom';
      else if (/top/i.test(m[1] + m[0])) pos = 'top';
      const obj = m[1].replace(/\s+on the (?:top|bottom)$/i, '').replace(/\s+from your (?:hand|field|gy|graveyard|deck)/i, '');
      const sel = makeSelector(obj, { t: 'cards', ctx });
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'toDeck', sel, pos })] };
    },
  },
  // ---- negate activation (chain) / negate effects (target)
  {
    id: 'negate',
    find(text, ctx) {
      let m = /\bnegate the activation\b[\s\S]*?(?=[,.;]|$)/i.exec(text);
      if (m) {
        const destroy = /\bdestroy (?:it|that card|that monster|the card)\b/i.test(m[0]) || /\bdestroy (?:it|that card|that monster)\b/i.test(text.slice(m.index, m.index + m[0].length + 40));
        return { start: m.index, len: m[0].length, lua: [opLua({ op: 'negate', destroy: destroy || undefined })] };
      }
      m = /\bnegate (?:its|their|that (?:card|monster)'s|the (?:targeted )?monster's|that effect)\s*effects?\b|\bnegate that effect\b/i.exec(text);
      if (m) {
        const sel = ctx.fixedSel ? { ...ctx.fixedSel, t: 'cards', n: ALL_N } : ctx.hasTarget ? { t: 'target', n: ALL_N } : ctx.hasEvent ? { t: 'event', n: ALL_N } : null;
        if (!sel) {
          if (ctx.hasChain) return { start: m.index, len: m[0].length, lua: [opLua({ op: 'negate', destroy: /destroy/i.test(text) || undefined })] };
          return null;
        }
        const dur = /(?:until|for) the (?:end of this turn|rest of this turn)/i.test(text) ? 'end_turn' : 'permanent';
        return { start: m.index, len: m[0].length, lua: [opLua({ op: 'addProp', sel, prop: 'negated_effects', dur })] };
      }
      return null;
    },
  },
  // ---- stat changes on targets / all monsters
  {
    id: 'stat',
    find(text, ctx) {
      // ATK/DEF becomes X
      let m = /\b(?:its|that monster's|the targeted monster's|this card's)?\s*(ATK|DEF)\s+(?:becomes?|is)\s+(\d+)\b/i.exec(text);
      if (m) {
        const sel = ctx.hasTarget ? { t: 'target', n: ALL_N } : ctx.hasEvent ? { t: 'event', n: ALL_N } : { t: 'self', n: ALL_N };
        return { start: m.index, len: m[0].length, lua: [opLua({ op: 'setStat', sel, key: m[1].toLowerCase(), value: +m[2] })] };
      }
      m = /\b(?:gains?|loses?|gain|lose)\s+(\d+)\s+(?:points of\s+)?(ATK|DEF)(?:\s*(?:\/|and)\s*(\d+)\s*(ATK|DEF))?/i.exec(text);
      if (m) {
        const lose = /^los/i.test(m[0]);
        const amount = +m[1] * (lose ? -1 : 1);
        const key = m[2].toLowerCase();
        let sel;
        const before = text.slice(Math.max(0, m.index - 80), m.index);
        if (ctx.lastStatSel && /^\s*(?:and|also|,)\s*$/i.test(before)) {
          sel = ctx.lastStatSel;
        } else if (/\b(?:all|each|every)\s+[^,]*$/i.test(before) || /\bmonsters?\s+(?:you control|your opponent controls|on the field)\s*$/i.test(before)) {
          const phraseMatch = before.match(/((?:all |each |every )?[^,]*?(?:monsters?|cards?)(?:\s+(?:you control|your opponent controls|on the field))?)\s*$/i);
          sel = makeSelector(phraseMatch ? phraseMatch[1] : before, { t: 'cards', ctx });
          ctx.lastStatSel = sel;
        } else {
          sel = ctx.hasTarget ? { t: 'target', n: ALL_N } : ctx.hasEvent ? { t: 'event', n: ALL_N } : { t: 'self', n: ALL_N };
          if (/^\s*(?:and|also|,)\s*$/i.test(before)) ctx.lastStatSel = sel;
        }
        const dur = /(?:until|for) the (?:end of this turn|rest of this turn)/i.test(text) ? 'end_turn' : /while face-up|permanently/i.test(text) ? 'permanent' : 'end_turn';
        const op = { op: 'stat', sel, atk: key === 'atk' ? amount : 0, dur };
        if (key === 'def') { delete op.atk; op.def = amount; }
        if (m[3] && m[4]) { if (/atk/i.test(m[4])) op.atk = +m[3] * (lose ? -1 : 1); else op.def = +m[3] * (lose ? -1 : 1); }
        return { start: m.index, len: m[0].length, lua: [opLua(op)] };
      }
      return null;
    },
  },
  // ---- position change
  {
    id: 'pos',
    find(text, ctx) {
      let m = /\bchange\s+([^,.;]+?)\s+to\s+(face-down\s+)?(attack|defense) position\b/i.exec(text);
      if (!m) return null;
      const sel = makeSelector(m[1], { t: 'cards', ctx });
      const pos = m[2] ? 'facedown' : m[3].toLowerCase();
      return { start: m.index, len: m[0].length, lua: [opLua({ op: 'changePos', sel, pos })] };
    },
  },
  // ---- restrictions / props applied in resolution
  {
    id: 'props',
    find(text, ctx) {
      const patterns = [
        [/\b(?:it|that monster|this card|the targeted monster|them|those monsters) cannot be destroyed by battle or (?:by )?card effects\b/i, () => { const sel = targetSelFor(ctx); return [opLua({ op: 'addProp', sel, prop: 'indestructible_battle', dur: 'end_turn' }), opLua({ op: 'addProp', sel, prop: 'indestructible_effect', dur: 'end_turn' })]; }],
        [/\b(?:it|that monster|this card|the targeted monster|them|those monsters) cannot be destroyed by card effects or (?:by )?battle\b/i, () => { const sel = targetSelFor(ctx); return [opLua({ op: 'addProp', sel, prop: 'indestructible_battle', dur: 'end_turn' }), opLua({ op: 'addProp', sel, prop: 'indestructible_effect', dur: 'end_turn' })]; }],
        [/\byour opponent cannot activate cards or effects\b/i, () => opLua({ op: 'lock', who: 'opponent', dur: 'end_turn' })],
        [/\byour opponent cannot activate (Trap Cards?|Spell Cards?|monster effects?)\b/i, (m) => opLua({ op: 'lock', who: 'opponent', kind: /trap/i.test(m[1]) ? 'trap' : /spell/i.test(m[1]) ? 'spell' : 'monster', dur: 'end_turn' })],
        [/\bneither player can activate\b[^,.;]*/i, () => opLua({ op: 'lock', who: 'both', dur: 'end_turn' })],
        [/\b(?:your opponent|both players) cannot Special Summon\b[^,.;]*/i, () => opLua({ op: 'lock', who: /both/i.test('') ? 'both' : 'opponent', kind: 'summon' })],
        [/\b(?:it|that monster|this card|the targeted monster|them) cannot be destroyed by battle\b/i, () => opLua({ op: 'addProp', sel: targetSelFor(ctx), prop: 'indestructible_battle', dur: 'end_turn' })],
        [/\b(?:it|that monster|this card|the targeted monster|them) cannot be destroyed by card effects\b/i, () => opLua({ op: 'addProp', sel: targetSelFor(ctx), prop: 'indestructible_effect', dur: 'end_turn' })],
        [/\b(?:it|that monster|this card|the targeted monster|them) cannot be targeted\b/i, () => opLua({ op: 'addProp', sel: targetSelFor(ctx), prop: 'cannot_be_targeted', dur: 'end_turn' })],
        [/\b(?:it|that monster|this card|the targeted monster|them) cannot attack\b/i, (m) => opLua({ op: 'addProp', sel: /^this card/i.test(m[0]) ? { t: 'self', n: ALL_N } : ctx.fixedSel ? { ...ctx.fixedSel, t: 'cards', n: ALL_N } : (ctx.hasTarget || ctx.hasEvent ? targetSelFor(ctx) : { t: 'self', n: ALL_N }), prop: 'cannot_attack', dur: 'end_turn' })],
        [/\b(?:it|that monster) can attack your opponent directly\b/i, () => opLua({ op: 'addProp', sel: targetSelFor(ctx), prop: 'direct_attack', dur: 'end_turn' })],
      ];
      for (const [re, make] of patterns) {
        const m = re.exec(text);
        if (m) return { start: m.index, len: m[0].length, lua: [].concat(make(m)) };
      }
      // "<filter> monsters cannot be destroyed by battle / card effects"
      const gm = /\b((?:face-up\s+)?[^.;]*?monsters?[^.;]*?|cards?[^.;]*?)\s+cannot be destroyed by (battle|card effects)(?:\s+or\s+(?:by\s+)?(?:battle|card effects))?/i.exec(text);
      if (gm) {
        const phrase = gm[1].trim();
        if (!/^(?:it|this card|that monster|the targeted monster)$/i.test(phrase)) {
          const sel = makeSelector(phrase, { t: 'cards', ctx, kind: 'monster' });
          sel.n = ALL_N;
          const both = /\bor\b/i.test(gm[0]);
          const props = both ? ['indestructible_battle', 'indestructible_effect'] : [/^battle/i.test(gm[2]) ? 'indestructible_battle' : 'indestructible_effect'];
          return { start: gm.index, len: gm[0].length, lua: props.map((prop) => opLua({ op: 'addProp', sel, prop, dur: 'end_turn' })) };
        }
      }
      return null;
    },
  },
];

function targetSelFor(ctx) {
  if (ctx.hasTarget) return { t: 'target', n: ALL_N };
  if (ctx.hasEvent) return { t: 'event', n: ALL_N };
  return { t: 'self', n: ALL_N };
}

let _extras = null;
function extras() {
  if (!_extras) _extras = createExtras({ ALL_N, wordNum, countFromPhrase, parseQualifiers, makeSelector, parseTarget, opLua, luaVal, targetSelFor, damageLines, drawLines, healLines, parseCondition, parseOps });
  return _extras;
}
function parseStaticAll(s, card, state) {
  const own = parseStatic(s, card, state);
  if (own.length) return own;
  return extras().parseStatic(s, card, state) || [];
}

function parseOps(text, ctx) {
  const lines = [];
  let rest = String(text || '');
  let guard = 0;
  while (guard++ < 14 && rest.length) {
    let best = null;
    for (const matcher of [...ACTION_MATCHERS, ...extras().actionMatchers]) {
      let hit = null;
      try { hit = matcher.find(rest, ctx); } catch { hit = null; }
      if (!hit) continue;
      if (!best || hit.start < best.start || (hit.start === best.start && hit.len > best.len)) best = { ...hit, id: matcher.id };
    }
    if (!best) break;
    if (best.lua) for (const l of best.lua) lines.push(l);
    if (best.id === 'summon' && best.selfSummon && ctx.onSelfSummon) ctx.onSelfSummon();
    const cut = best.start + Math.max(1, best.len);
    rest = rest.slice(cut);
  }
  return lines;
}

// ------------------------------------------------------------------ costs / targets
function parseTarget(targetText, ctx) {
  if (!targetText) return null;
  const phrase = targetText.trim();
  const upTo = /\bup to\s+(\d+|a|an|one|two)\b/i.exec(phrase);
  const n = upTo ? { min: 1, max: wordNum(upTo[1]) } : countFromPhrase(phrase) || { min: 1, max: 1 };
  const body = phrase.replace(/^target\s*(?:up to\s+)?(?:\d+|a|an|one|two)?\s*/i, '').trim();
  if (!body) return null;
  const q = parseQualifiers(body, { kind: undefined });
  const sel = { t: 'target', n, where: q.where, who: q.who, filter: q.filter };
  if (/\b(?:other|another)\b/i.test(body) || /\bexcept this card\b/i.test(body)) sel.filter.excludeSelf = true;
  return sel;
}

function parseCosts(preText, ctx) {
  const lines = [];
  let t = String(preText || '');
  // remove target clause and action words
  t = t.replace(/\btarget\s+(?:up to\s+)?(?:\d+|a|an|one|two)?\s*[^,;]*/i, '');
  t = t.replace(/^(?:once per turn|you can|you may)[,:]?\s*/i, '').trim();
  if (!t) return lines;
  let m;
  // Tribute this card
  if (/\btribute this card\b/i.test(t)) {
    lines.push('if kit.pay(g, { op = "tributeSelf" }) == false then return false end');
    t = t.replace(/\btribute this card\b/i, '');
  }
  // Tribute N <filter>
  if ((m = /\btribute\s+(?:(\d+|a|an|one|two)\s+)?([^,.;]*?monsters?[^,.;]*)/i.exec(t))) {
    const n = m[1] ? wordNum(m[1]) : 1;
    const q = parseQualifiers(m[2], { kind: 'monster' });
    lines.push(`if kit.pay(g, { op = "tribute", n = ${n}, filter = ${luaVal(q.filter)} }) == false then return false end`);
    t = t.replace(m[0], '');
  }
  // Discard this card / discard N <filter>
  if (/\bdiscard this card\b/i.test(t)) {
    lines.push('if kit.pay(g, { op = "discardSelf" }) == false then return false end');
    t = t.replace(/\bdiscard this card\b/i, '');
  } else if ((m = /\bdiscard\s+(?:(\d+|a|an|one|two)\s+)?([^,.;]*?(?:cards?|monsters?)[^,.;]*)/i.exec(t))) {
    const n = m[1] ? wordNum(m[1]) : 1;
    const q = parseQualifiers(m[2], { kind: undefined });
    lines.push(`if kit.pay(g, { op = "discard", n = ${n}, filter = ${luaVal(q.filter)} }) == false then return false end`);
    t = t.replace(m[0], '');
  }
  // Send this card from hand/field to GY
  if (/\bsend this card (?:from your (?:hand|field) )?to the (?:gy|graveyard)\b/i.test(t)) {
    lines.push('if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end');
    t = t.replace(/\bsend this card (?:from your (?:hand|field) )?to the (?:gy|graveyard)\b/i, '');
  } else if ((m = /\bsend\s+(?:(\d+|a|an|one|two)\s+)?([^,.;]*?)\s+(?:from your (hand|field|deck)|you control)\s+to the (?:gy|graveyard)\b/i.exec(t))) {
    const n = m[1] ? wordNum(m[1]) : 1;
    const from = (m[3] || 'field').toLowerCase() === 'hand' ? 'hand' : 'field';
    const q = parseQualifiers(m[2], { kind: undefined });
    lines.push(`if kit.pay(g, { op = "sendFrom", from = "${from}", n = ${n}, filter = ${luaVal(q.filter)} }) == false then return false end`);
    t = t.replace(m[0], '');
  }
  // Banish this card / banish N cards from your GY
  if (/\bbanish this card\b/i.test(t)) {
    const fromGrave = /\bfrom your (?:gy|graveyard)\b/i.test(t);
    lines.push(`if kit.pay(g, { op = "banishSelf" }) == false then return false end`);
    t = t.replace(/\bbanish this card(?:\s+from your (?:gy|graveyard))?/i, '');
    if (fromGrave) ctx.fromGrave = true;
  } else if ((m = /\bbanish\s+(?:(\d+|a|an|one|two)\s+)?([^,.;]*?)\s+from your (?:gy|graveyard)\b/i.exec(t))) {
    const n = m[1] ? wordNum(m[1]) : 1;
    const q = parseQualifiers(m[2], { kind: undefined });
    lines.push(`if kit.pay(g, { op = "banishFrom", from = "grave", n = ${n}, filter = ${luaVal(q.filter)} }) == false then return false end`);
    t = t.replace(m[0], '');
  }
  // Pay LP
  if ((m = /\bpay (\d+) life points?\b/i.exec(t))) {
    lines.push(`if kit.pay(g, { op = "payLp", n = ${+m[1]} }) == false then return false end`);
    t = t.replace(m[0], '');
  } else if (/\bpay half your life points\b/i.test(t)) {
    lines.push('if kit.pay(g, { op = "payLpHalf" }) == false then return false end');
    t = t.replace(/\bpay half your life points\b/i, '');
  }
  // Detach N materials
  if ((m = /\bdetach\s+(\d+|a|an|one|two)\s+materials?\b/i.exec(t))) {
    lines.push(`if kit.pay(g, { op = "detach", n = ${wordNum(m[1])} }) == false then return false end`);
    t = t.replace(m[0], '');
  }
  // Reveal this card
  if (/\breveal this card(?: in your hand)?\b/i.test(t)) {
    lines.push('g:reveal({ g.card })');
    t = t.replace(/\breveal this card(?: in your hand)?\b/i, '');
  }
  // Destroy this card
  if (/\bdestroy this card\b/i.test(t)) {
    lines.push('if kit.pay(g, { op = "destroySelf" }) == false then return false end');
    t = t.replace(/\bdestroy this card\b/i, '');
  }
  return lines;
}

// ------------------------------------------------------------------ static / continuous effects
function stripDeterminer(s) { return s.replace(/^(?:all|each|every|any|a|an|the)\s+/i, '').trim(); }

function subjectApplies(text) {
  // Returns Lua predicate for a continuous effect's appliesTo, or null for self-only.
  const low = text.toLowerCase();
  if (/^(?:this card|it)\b/.test(low) || /\bthis card\b/.test(low.slice(0, 40)) && !/monsters? you control|monsters? your opponent|all /.test(low)) return null;
  if (/\byour opponent's\b|\bopponent controls\b/.test(low)) {
    const q = parseQualifiers(text, { who: 'opponent' });
    return `function(g, t) return kit.matches(${luaVal({ ...q.filter, excludeSelf: undefined })}, t, g) end`;
  }
  if (/\byou control\b|\bfriendly\b/.test(low) || /\byour\b/.test(low)) {
    const m = text.match(/^(?:all\s+)?([^,.;]*?(?:monsters?|cards?))/i);
    const q = parseQualifiers(m ? m[1] : text, { who: 'me' });
    return `function(g, t) return kit.matches(${luaVal(q.filter)}, t, g) end`;
  }
  if (/^all\b|^every\b/i.test(low)) {
    const q = parseQualifiers(text, { who: 'both' });
    return `function(g, t) return kit.matches(${luaVal(q.filter)}, t, g) end`;
  }
  if (/monsters? (?:you control|on the field)/i.test(low)) {
    const q = parseQualifiers(text, { who: /opponent/i.test(text) ? 'opponent' : 'me' });
    return `function(g, t) return kit.matches(${luaVal(q.filter)}, t, g) end`;
  }
  return null;
}

function parseStatic(sentence, card, ctx) {
  let s = sentence.trim();
  s = s.replace(/\(This card's name is always treated as[^)]*\)/gi, '').trim();
  const low = s.toLowerCase();
  const out = [];
  if (!s) return out;
  // Skip lines that are clearly activation triggers or rules text with unresolved clauses
  if (/\b(?:when|if)\b.+\byou can\b|\byou can\b.*;|\bwhen \(/i.test(s)) return out;
  const cardRange = card.type === 'Spell Card' || card.type === 'Trap Card' ? ['spell', 'field'] : ['monster'];
  const srcRange = cardRange;

  // self / global rule flags
  const addContinuous = (props, opts = {}) => {
    const e = { kind: 'continuous', fields: {} };
    e.fields.range = opts.range || srcRange;
    if (!opts.global) e.fields.range = opts.appliesRange || srcRange;
    if (props && props.length) e.fields.props = props;
    if (opts.stat) e.fields.stat = opts.stat;
    if (opts.appliesTo) e.fields.appliesTo = RAW(opts.appliesTo);
    else if (opts.appliesToLua) e.fields.appliesTo = RAW(opts.appliesToLua);
    e.fields.description = s.slice(0, 300);
    e.method = 'continuous';
    out.push(e);
  };

  // "This card can attack your opponent directly"
  if (/this card can attack (?:your opponent(?:'s Life Points)? )?directly/i.test(s)) {
    addContinuous(['direct_attack']);
    return out;
  }
  // "can make a second attack" / "can attack twice"
  if (/this card can (?:make a second attack|attack twice)/i.test(s)) {
    addContinuous(['attack_twice']);
    return out;
  }
  // piercing
  if (/(?:inflicts? piercing battle damage|piercing battle damage)/i.test(s) && /this card|it\b/i.test(s)) {
    addContinuous(['piercing']);
  }
  // protection on self (battle, effects, or both)
  if (/this card cannot be destroyed by battle/i.test(s)) {
    const both = /by battle or (?:by )?card effects|by card effects or (?:by )?battle/i.test(s);
    addContinuous(both ? ['indestructible_battle', 'indestructible_effect'] : ['indestructible_battle']);
  }
  if (/this card (?:cannot be destroyed by card effects|is unaffected by (?:other cards'? )?card effects|is unaffected by your opponent's card effects)/i.test(s)) addContinuous(['indestructible_effect']);
  if (/this card (?:would be destroyed by an effect that does not target it|would be destroyed by a card effect)/i.test(s)) addContinuous(['indestructible_effect']);
  if (/your opponent cannot target this card/i.test(s) || /this card cannot be targeted/i.test(s)) addContinuous(['cannot_be_targeted']);
  // group cannot be targeted / destroyed by battle ("X monsters you control cannot be targeted ... or be destroyed by battle")
  if (out.length === 0 && /\bmonsters?[^.;]*?cannot be targeted\b/i.test(s)) {
    const tm = /\b([^.;]*?monsters?[^.;]*?)\s+cannot be targeted\b/i.exec(s);
    if (tm) {
      const q = parseQualifiers(tm[1], { who: /opponent/i.test(tm[1]) ? 'opponent' : /\byou control\b|\byour\b/i.test(tm[1]) ? 'me' : 'both', kind: 'monster' });
      const cond = q.who === 'opponent' ? 't.controller == g.opponent' : q.who === 'me' ? 't.controller == g.player' : null;
      const props = ['cannot_be_targeted'];
      if (/destroyed by battle/i.test(s)) props.push('indestructible_battle');
      if (/destroyed by card effects/i.test(s)) props.push('indestructible_effect');
      addContinuous(props, { appliesToLua: `function(g, t) return ${cond ? cond + ' and ' : ''}kit.matches(${luaVal(q.filter)}, t, g) end` });
      return out;
    }
  }
  // protection granted to a group ("Amazoness monsters you control cannot be destroyed by battle")
  if (out.length === 0) {
    const gp = /\b([^.;]*?monsters?[^.;]*?)\s+cannot be destroyed by (battle|card effects)(?:\s+or\s+(?:by\s+)?(?:battle|card effects))?/i.exec(s);
    if (gp && !/^this card$/i.test(gp[1].trim()) && !/would be destroyed/i.test(s)) {
      const q = parseQualifiers(gp[1], { who: /opponent/i.test(gp[1]) ? 'opponent' : /\byou control\b|\byour\b/i.test(gp[1]) ? 'me' : 'both', kind: 'monster' });
      const cond = q.who === 'opponent' ? 't.controller == g.opponent' : q.who === 'me' ? 't.controller == g.player' : null;
      const both = /\bor\b/i.test(gp[0]);
      const props = both ? ['indestructible_battle', 'indestructible_effect'] : [/^battle/i.test(gp[2]) ? 'indestructible_battle' : 'indestructible_effect'];
      addContinuous(props, { appliesToLua: `function(g, t) return ${cond ? cond + ' and ' : ''}kit.matches(${luaVal(q.filter)}, t, g) end` });
      return out;
    }
  }
  // "All monsters on the field lose ATK and DEF equal to their own Level x 300"
  let dm = /\b([^.;]*?monsters?[^.;]*?)\s+(?:lose|gain)\s+atk and def equal to (?:their own|its) (level|rank)(?:\s*\/\s*(?:level|rank))?\s*x\s*(\d+)/i.exec(s);
  if (dm) {
    const sign = /\blose\b/i.test(dm[0]) ? -1 : 1;
    const amount = +dm[3] * sign;
    const fnLua = `function(g, t) return ${amount} * (t.level or 0) end`;
    addContinuous(null, { stat: { atk: RAW(fnLua), def: RAW(fnLua) }, appliesToLua: 'function(g, t) return t:isMonster() end' });
    return out;
  }
  // global locks (Jinzo-like)
  if (/trap cards? cannot be activated|neither player can activate trap/i.test(s) && !/^when|^if/i.test(s)) addContinuous(['negate_traps'], { global: true });
  if (/your opponent cannot activate (?:any )?spell cards?/i.test(s) && !/^when|^if/i.test(s)) addContinuous(['lock_spell'], { global: true });

  // "All <filter> monsters gain/lose N ATK/DEF" and "This card gains N ATK/DEF"
  if (/this card cannot attack/i.test(s) && !/\bturn\b/i.test(s)) addContinuous(['cannot_attack']);
  let m = /(?:^|\.\s*)(?:(all|each|every)\s+)?([^.;]*?monsters?[^.;]*?)\s+(gain|lose)\s+(\d+)\s+atk(?:\s*(?:\/|and)\s*(?:(gain|lose)\s+)?(?:(\d+)\s*)?def)?/i.exec(s);
  if (m) {
    const q = parseQualifiers(m[2] + ' ' + s, { kind: 'monster' });
    const sign = /^los/i.test(m[3]) ? -1 : 1;
    const stat = { atk: sign * +m[4] };
    if (m[6]) stat.def = (m[5] ? (/^los/i.test(m[5]) ? -1 : 1) : sign) * +m[6];
    else if (/\batk\s*(?:\/|and)\s*(?:(?:gain|lose)\s+)?def\b/i.test(m[0])) stat.def = sign * +m[4];
    const tail = s.slice(m.index + m[0].length);
    for (const em of tail.matchAll(/(?:and|also)\s+(gain|lose)\s+(\d+)\s+(atk|def)/gi)) {
      const k = em[3].toLowerCase() === 'atk' ? 'atk' : 'def';
      stat[k] = (stat[k] || 0) + (/^los/i.test(em[1]) ? -1 : 1) * +em[2];
    }
    const cond = /opponent/i.test(m[2]) ? 't.controller == g.opponent' : (/\byou control\b|\byour\b/i.test(m[2]) ? 't.controller == g.player' : null);
    const appliesToLua = `function(g, t) return ${cond ? cond + ' and ' : ''}kit.matches(${luaVal(q.filter)}, t, g) end`;
    addContinuous(null, { stat, appliesToLua, appliesRange: srcRange });
    return out;
  }
  // "This card gains/loses N ATK/DEF" (equip cards give it to the equipped monster)
  m = /\b(?:this card|it|the equipped monster)\s+(gains?|loses?)\s+(\d+)\s+atk(?:\s*(?:\/|and)\s*(?:(gain|lose)\s+)?(?:(\d+)\s*)?def)?/i.exec(s);
  if (m) {
    if (!/for each/i.test(s)) {
      const sign = /^los/i.test(m[1]) ? -1 : 1;
      const stat = { atk: sign * +m[2] };
      if (m[4]) stat.def = (m[3] ? (/^los/i.test(m[3]) ? -1 : 1) : sign) * +m[4];
      else if (/\batk\s*(?:\/|and)\s*(?:(?:gain|lose)\s+)?def\b/i.test(m[0])) stat.def = sign * +m[2];
      if (card.race === 'Equip') addContinuous(null, { stat, appliesToLua: 'function(g, t) return g:flag(g.card, "equip") == t.uid end' });
      else addContinuous(null, { stat });
    }
  }
  // "gains N ATK for each <X>"
  m = /\b(?:this card|it)\s+gains\s+(\d+)\s+atk\s+for each\s+([^.;]+)/i.exec(s);
  if (m) {
    const amount = +m[1];
    const rest = m[2];
    const q = parseQualifiers(rest, { kind: /monster/i.test(rest) ? 'monster' : undefined });
    const n = rest.match(/^(?:other\s+)?([^ ]+)/);
    const sel = { t: 'cards', who: q.who, where: q.where, filter: q.filter };
    const luaFn = `function(g, t) return ${amount} * #kit.candidates(${luaVal(sel)}, g) end`;
    addContinuous(null, { stat: { atk: RAW(luaFn) } });
  }
  // "your opponent's monsters lose N ATK/DEF"
  m = /\b(?:all )?(?:your )?opponent's monsters?\s+(?:you control )?(gain|lose)\s+(\d+)\s+atk(?:\s*(?:\/|and)\s*(\d+)\s*def)?/i.exec(s);
  if (m) {
    const sign = /^los/i.test(m[1]) ? -1 : 1;
    const stat = { atk: sign * +m[2] };
    if (m[3]) stat.def = sign * +m[3];
    addContinuous(null, { stat, appliesToLua: 'function(g, t) return t.controller == g.opponent and t:isMonster() end' });
    return out;
  }
  // "Monsters your opponent controls lose N ATK" (already covered above for "all"; handle bare too)
  m = /\bmonsters? your opponent controls (gain|lose)\s+(\d+)\s+atk(?:\s*(?:\/|and)\s*(\d+)\s*def)?/i.exec(s);
  if (m && out.length === 0) {
    const sign = /^los/i.test(m[1]) ? -1 : 1;
    const stat = { atk: sign * +m[2] };
    if (m[3]) stat.def = sign * +m[3];
    addContinuous(null, { stat, appliesToLua: 'function(g, t) return t.controller == g.opponent and t:isMonster() end' });
    return out;
  }
  // "monsters you control gain N ATK" without leading all
  m = /\bmonsters? you control (gain|lose)\s+(\d+)\s+atk(?:\s*(?:\/|and)\s*(\d+)\s*def)?/i.exec(s);
  if (m && out.length === 0) {
    const sign = /^los/i.test(m[1]) ? -1 : 1;
    const stat = { atk: sign * +m[2] };
    if (m[3]) stat.def = sign * +m[3];
    addContinuous(null, { stat, appliesToLua: 'function(g, t) return t.controller == g.player and t:isMonster() end' });
    return out;
  }
  return out;
}

// ------------------------------------------------------------------ effect builder
function effectLua(e) {
  const method = e.method;
  const f = e.fields || {};
  const parts = [];
  const put = (k, v, raw) => {
    if (raw !== undefined) parts.push(`${k} = ${raw}`);
    else if (v !== undefined && v !== null) parts.push(`${k} = ${luaVal(v)}`);
  };
  if (f.range) put('range', f.range);
  if (f.speed) put('speed', f.speed);
  if (f.event) put('event', f.event);
  if (f.mandatory) put('mandatory', true);
  if (f.limit) put('limit', f.limit);
  if (f.stays) put('stays', true);
  if (f.description) put('description', f.description);
  if (f.condition) put('condition', null, `function(g) return ${f.condition} end`);
  if (f.cost) put('cost', null, `function(g)\n      ${f.cost.join('\n      ')}\n      return true\n    end`);
  if (f.target) put('target', null, `function(g)\n      return kit.target(g, ${luaVal(f.target)})\n    end`);
  if (f.operation) put('operation', null, `function(g)\n      ${f.operation.join('\n      ')}\n    end`);
  if (f.stat) put('stat', f.stat);
  if (f.props) put('props', f.props);
  if (f.appliesTo) put('appliesTo', null, f.appliesTo.__raw);
  return `  c:${method}{
    ${parts.join(',\n    ')},
  }`;
}

// ------------------------------------------------------------------ sentence parsing
function preprocess(card) {
  let d = String(card.desc || '').replace(/\r/g, '').replace(/[ \t]+/g, ' ').trim();
  // keep a coin-toss effect in one sentence so its three clauses stay together
  d = d.replace(/(toss a coin[^.]*\.)\s+(if you call it right[^.]*\.)\s*(if you call it wrong[^.]*\.)?/gi, (m, a, b, c) => [a, b, c].filter(Boolean).join(' '));
  // strip Extra Deck material line
  if (['fusion', 'synchro', 'xyz', 'link'].includes(card.frameType)) {
    const nl = d.indexOf('\n');
    if (nl >= 0) {
      const first = d.slice(0, nl);
      if (/\+|tuner|material|monster\w*$/i.test(first) && !/once per turn|when |if |you can/i.test(first)) d = d.slice(nl + 1).trim();
    }
  }
  return d;
}

function splitSentences(text) {
  const withBullets = text.replace(/\s*●\s*/g, ' ● ');
  const parts = withBullets
    .split(/(?<=[.!?])\s+(?=[A-Z("●])/)
    .map((s) => s.trim())
    .filter(Boolean);
  const out = [];
  for (let i = 0; i < parts.length; i++) {
    if (/toss a coin/i.test(parts[i])) {
      let merged = parts[i];
      while (i + 1 < parts.length && /^(?:If you call it (?:right|wrong)|If it is (?:right|wrong)|If you called it (?:right|wrong))/i.test(parts[i + 1])) merged += ' ' + parts[++i];
      out.push(merged);
    } else if (out.length && /^●/.test(out[out.length - 1]) && !/^●/.test(parts[i]) && !/^(?:You can only|Once per turn|During (?:your|each|the)|When this card|If this card|At the (?:start|end)|Each time|While (?:this|you)|Neither player|Your opponent cannot activate)/i.test(parts[i])) {
      // a sentence that continues the bullet option above it
      out[out.length - 1] += ' ' + parts[i];
    } else out.push(parts[i]);
  }
  return out;
}

function splitColon(s) {
  const i = s.indexOf(': ');
  if (i < 0) return null;
  return [s.slice(0, i).trim(), s.slice(i + 2).trim()];
}

function selfRangeForCard(card, text) {
  const isMonster = String(card.type).includes('Monster');
  const low = text.toLowerCase();
  if (!isMonster) {
    // Spell/Trap effects used outside the field
    if (/from your (?:gy|graveyard)|in your (?:gy|graveyard)|banished/.test(low)) return /banished/.test(low) ? ['banished'] : ['grave'];
    return ['hand', 'set'];
  }
  const ranges = new Set();
  if (/from your hand|in your hand|discard this card|reveal this card/.test(low)) ranges.add('hand');
  if (/from your (?:gy|graveyard)|in your (?:gy|graveyard)|banish this card/.test(low)) ranges.add('grave');
  if (/banished/.test(low)) ranges.add('banished');
  if (/while (?:this card is )?equipped|equipped to a monster/.test(low)) { ranges.add('spell'); ranges.add('field'); }
  if (/special summon this card from your deck/i.test(low)) ranges.add('deck');
  if (!ranges.size) ranges.add('monster');
  // effects that special summon themselves from the hand / grave add that zone
  return [...ranges];
}

const TRIGGER_RULES = [
  {
    id: 'flip',
    re: /^FLIP:\s*/i,
    make: (card) => ({ event: 'flipped', range: ['monster'], cond: ['kit.self_ok(g, "card")'], mandatory: true }),
  },
  {
    id: 'battleDestroyBySelf',
    re: /^(?:When|If) this card destroys (?:a|an|1) (?:monster|card)[^,:.]*(?:by battle|as a result of battle)/i,
    make: () => ({ event: 'battle_destroyed', range: ['monster'], cond: ['kit.self_ok(g, "by")'], mandatory: null }),
  },
  {
    id: 'battleDamageSelf',
    re: /^(?:When|If) this card inflicts battle damage to your opponent/i,
    make: () => ({ event: 'battle_end', range: ['monster'], cond: ['(g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid)'], mandatory: null }),
  },
  {
    id: 'oppAttack',
    re: /^(?:When|If) (?:an?|your opponent's) (?:opponent's )?monster declares an? (?:direct )?attack/i,
    make: (card, m) => ({ event: 'attack_declared', range: card.type === 'Trap Card' ? ['set'] : null, speed: card.type === 'Trap Card' ? 2 : undefined, cond: [/opponent/.test(m[0]) ? '(g.attack ~= nil and g.attack.player ~= g.player)' : '(g.attack ~= nil)'], mandatory: null }),
  },
  {
    id: 'anyActivate',
    re: /^(?:When|If) (?:a card or effect|a Spell\/Trap Card or effect|a Spell\/Trap Card, or monster effect|a Spell Card or effect|a Trap Card or effect|a monster effect) is activated/i,
    make: () => ({ event: null, quick: true, speed: 3, range: null, cond: ['(g.chainLink ~= nil)'], mandatory: null }),
  },
  {
    id: 'opponentActivate',
    re: /^(?:When|If) your opponent activates (?:a|an) (card|Spell Card|Trap Card|monster effect|monster's effect|card or effect|Spell\/Trap Card or effect|Spell or Trap Card or effect)/i,
    make: (card, m) => ({ event: null, quick: true, speed: 3, range: card.type === 'Trap Card' ? ['set'] : (card.type === 'Spell Card' ? ['hand', 'set'] : ['monster']), cond: ['(g.chainLink ~= nil and g.chainLink.player ~= g.player)'], chainKind: /spell/i.test(m[1]) ? 'spell' : /trap/i.test(m[1]) ? 'trap' : /monster/i.test(m[1]) ? 'monster' : null }),
  },
  {
    id: 'summoned',
    re: /^(?:When|If) (?:this card|a card) is (Normal or Special|Special|Normal|Flip) Summoned/i,
    make: (card, m) => ({ event: /Normal or Special/i.test(m[1]) ? 'summoned' : /Special/i.test(m[1]) ? 'special_summoned' : /Flip/i.test(m[1]) ? 'flip_summoned' : 'normal_summoned', range: ['monster'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'destroyed',
    re: /^(?:When|If) this card is (?:destroyed by battle[^,:.]*?(?:and sent to the (?:GY|Graveyard))?|destroyed[^,:.]*)/i,
    make: (card, m) => {
      const battle = /by battle/i.test(m[0]);
      return { event: battle ? 'battle_destroyed' : 'destroyed', range: ['grave'], cond: ['kit.self_ok(g, "card")'], mandatory: null };
    },
  },
  {
    id: 'sentGrave',
    re: /^(?:When|If) this card is sent (?:from the field )?to the (?:GY|Graveyard)/i,
    make: (card, m) => {
      const cond = ['kit.self_ok(g, "card")'];
      if (/from the field/i.test(m[0])) cond.push('g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra"');
      return { event: 'sent_to_grave', range: ['grave'], cond, mandatory: null };
    },
  },
  {
    id: 'banished',
    re: /^(?:When|If) this card is banished/i,
    make: () => ({ event: 'banished', range: ['banished'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'leftField',
    re: /^(?:When|If) this card leaves the field/i,
    make: () => ({ event: 'left_field', range: ['grave', 'banished', 'hand', 'deck', 'extra'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'addedHand',
    re: /^(?:When|If) this card is added to (?:your|the) hand/i,
    make: () => ({ event: 'added_to_hand', range: ['hand'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'returnedHand',
    re: /^(?:When|If) this card is returned to the hand/i,
    make: () => ({ event: 'returned_to_hand', range: ['hand'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'returnedDeck',
    re: /^(?:When|If) this card is returned to the (?:Deck|Extra Deck)/i,
    make: () => ({ event: 'returned_to_deck', range: ['deck', 'extra'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'tributed',
    re: /^(?:When|If) this card is (?:Tributed|destroyed by battle or card effect and sent to the GY)/i,
    make: (card, m) => (/Tributed/i.test(m[0])
      ? { event: 'sent_to_grave', range: ['grave'], cond: ['kit.self_ok(g, "card") and g.event.reason == "tribute"'], mandatory: null }
      : { event: 'battle_destroyed', range: ['grave'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'specialOrFlip',
    re: /^(?:When|If) this card is (?:Special Summoned|Pendulum Summoned) or flipped face-up/i,
    make: () => ({ event: ['special_summoned', 'flipped'], range: ['monster'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'ownMonsterBattleDestroyed',
    re: /^(?:When|If) (?:a|an|1) ([^,:.]*?monster) you control is destroyed by battle/i,
    make: (card, m) => {
      const q = parseQualifiers(m[1], { who: 'me', kind: 'monster' });
      return { event: 'battle_destroyed', range: ['grave'], cond: [`(g.event.card ~= nil and g.event.card.owner == g.player and kit.matches(${luaVal(q.filter)}, g.event.card, g))`], mandatory: null, eventFilter: true };
    },
  },
  {
    id: 'monsterReturned',
    re: /^(?:When|If) (?:another |a )?monster\(?s?\)?(?: on the field)? (?:is )?returns? to the (?:hand|Main Deck|Deck)/i,
    make: () => ({ event: ['returned_to_hand', 'returned_to_deck'], range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
  },
  {
    id: 'mainPhaseStart',
    re: /^At the start of (?:your |the )?(Main Phase 1|Main Phase 2|Standby Phase|End Phase|Battle Phase)/i,
    make: (card, m) => {
      const ph = m[1].toLowerCase();
      const phase = ph.includes('standby') ? 'standby' : ph.includes('end') ? 'end' : ph.includes('battle') ? 'battle' : ph.includes('2') ? 'main2' : 'main1';
      const cond = [`(g.phase == "${phase}" or ("${phase}" == "main1" and g.phase == "main2"))`];
      if (!/opponent/i.test(m[0])) cond.push('g.isMyTurn');
      const range = card.type === 'Spell Card' || card.type === 'Trap Card' ? ['spell', 'field'] : ['monster'];
      return { event: 'phase_start', range, cond, mandatory: null, phase };
    },
  },
  {
    id: 'attackDeclaredSelf',
    re: /^(?:When|If) this card declares an attack/i,
    make: () => ({ event: 'attack_declared', range: ['monster'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
  },
  {
    id: 'oppSpecial',
    re: /^(?:When|If) (?:your opponent|a monster\(s\)|a monster) (?:Special Summons?|is Special Summoned)/i,
    make: (card, m) => {
      const opp = /opponent/i.test(m[0]);
      const cond = [opp ? '(g.event.player ~= g.player)' : 'true'];
      return { event: 'special_summoned', range: ['monster', 'spell', 'field'], cond, mandatory: null, eventFilter: true };
    },
  },
  {
    id: 'oppNormal',
    re: /^(?:When|If) your opponent Normal Summons?/i,
    make: () => ({ event: 'normal_summoned', range: ['monster', 'spell', 'field'], cond: ['(g.event.player ~= g.player)'], mandatory: null }),
  },
  {
    id: 'anySummon',
    re: /^(?:When|If) a monster\(s\) is Summoned/i,
    make: () => ({ event: 'summoned', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
  },
  {
    id: 'cardBanish',
    re: /^(?:When|If) a card\(s\) is banished/i,
    make: () => ({ event: 'banished', range: ['monster', 'spell', 'field'], cond: [], mandatory: null, eventFilter: true }),
  },
  {
    id: 'cardSentGrace',
    re: /^(?:When|If) (?:a card|your opponent's card)\(?s?\)? is sent to the (?:GY|Graveyard)/i,
    make: (card, m) => ({ event: 'sent_to_grave', range: ['monster', 'spell', 'field'], cond: [/opponent/i.test(m[0]) ? '(g.event.player ~= g.player)' : 'true'], mandatory: null, eventFilter: true }),
  },
  {
    id: 'cardAdded',
    re: /^(?:When|If) (?:a card|your opponent)\(?s?\)? (?:is|are) added (?:from the Main Deck )?to (?:your|their|the) hand/i,
    make: (card, m) => ({ event: 'added_to_hand', range: ['monster', 'spell', 'field'], cond: [/opponent/i.test(m[0]) ? '(g.event.player ~= g.player)' : 'true'], mandatory: null, eventFilter: true }),
  },
  {
    id: 'phase',
    re: /^(?:Once per turn, )?During (?:each of )?(your|your opponent's)? ?(Standby|End|Main) Phase/i,
    make: (card, m) => {
      const who = /opponent/i.test(m[1] || '') ? 'opponent' : 'me';
      const phase = m[2].toLowerCase() === 'standby' ? 'standby' : m[2].toLowerCase() === 'end' ? 'end' : 'main';
      const cond = [];
      if (phase === 'main') cond.push('g.isMyTurn and g.isMainPhase');
      else cond.push(`g.phase == "${phase}"`);
      cond.push(who === 'me' ? 'g.isMyTurn' : '(not g.isMyTurn)');
      const range = card.type === 'Spell Card' || card.type === 'Trap Card' ? ['spell', 'field'] : ['monster'];
      return { event: 'phase_start', range, cond, mandatory: null, phase };
    },
  },
  {
    id: 'battlePhase',
    re: /^At the (start|end) of the Battle Phase/i,
    make: (card, m) => ({ event: m[1].toLowerCase() === 'start' ? 'phase_start' : 'battle_end', range: ['monster', 'spell', 'field'], cond: m[1].toLowerCase() === 'start' ? ['g.phase == "battle"'] : [], mandatory: null }),
  },
  {
    id: 'turnEndPhase',
    re: /^At the end of the (?:turn|End Phase)/i,
    make: () => ({ event: 'turn_end', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
  },
];

function mergeConditions(a, b) {
  return [...new Set([...(a || []), ...(b || [])].filter(Boolean))];
}

function buildEffectFromSentence(sentence, card, state) {
  const isSpell = card.type === 'Spell Card';
  const isTrap = card.type === 'Trap Card';
  const isMonster = String(card.type).includes('Monster');
  const isContinuousCard = /Continuous/.test(card.humanReadableCardType || '');
  const isField = /Field/.test(card.humanReadableCardType || '');
  const isEquip = /Equip/.test(card.humanReadableCardType || '');
  const isQuickPlay = /Quick-Play/.test(card.humanReadableCardType || '');
  const isCounter = /Counter/.test(card.humanReadableCardType || '');

  let s = sentence.trim();
  if (!s) return [];
  // bullet options belong to the previous effect
  if (/^●/.test(s)) {
    state.pendingBullets.push(s.replace(/^●\s*/, '').trim());
    return [];
  }

  // restrictions are handled globally
  if (/^You can only (?:use|activate)/i.test(s)) return [];
  if (/^If (?:Summoned|Special Summoned|Set) this way\b/i.test(s)) return [];
  // static / continuous text (field spells, continuous effects, protections)
  if (!/^(?:When|If|Once|During|You can|You may|FLIP|At the|Each time|After|While you|Neither player|Your opponent cannot activate)\b/i.test(s) && !/\byou can\b|\byou may\b|\btarget\b/i.test(s)) {
    const st = parseStaticAll(s, card, state);
    if (st.length) return st;
  }
  // sentences that refer back to a chosen target / equipped monster are lingering rules
  if (/^(?:If|When) (?:the|that) (?:target|targeted|equipped|selected)/i.test(s) && !/\bthis card\b.*\bleaves the field/i.test(s)) return [];

  // ---------------------------------------------------------------- trigger / activation header
  let header = null;
  let body = s;
  let effectKind = null;
  let extraCond = [];
  let speed;
  let quick = false;
  let range = null;

  const oncePrefix = /^Once per turn,\s*(?=(?:when|if|during|whenever|after|at the)\b)/i;
  if (oncePrefix.test(s)) { state.once = true; s = s.replace(oncePrefix, ''); }
  for (const rule of [...TRIGGER_RULES, ...extras().triggerRules]) {
    const m = rule.re.exec(s);
    if (!m) continue;
    header = rule.make(card, m);
    body = s.slice(m[0].length).replace(/^[\s:,-]+/, '').trim();
    break;
  }

  if (header) {
    if (header.quick || isTrap) effectKind = isTrap && !header.quick ? 'trigger' : 'quick';
    else effectKind = 'trigger';
    if (isTrap && header.event) effectKind = 'trigger';
    range = header.range || selfRangeForCard(card, s);
    if (isMonster && Array.isArray(range) && !range.includes('hand') && /from your hand/i.test(s)) range = [...range, 'hand'];
    speed = header.speed || (isCounter ? 3 : (isTrap ? 2 : (isQuickPlay ? 2 : 1)));
    if (isTrap && header.event) speed = header.speed || (isCounter ? 3 : 2);
    if (header.event === null) { effectKind = isTrap ? 'activate' : 'quick'; }
    if (header.event === 'phase_start' && /^Once per turn/i.test(s)) header.limit1 = true;
  } else {
    // Quick Effect marker
    if (/^\(?Quick Effect\)?\s*[:)]/i.test(s) || /\(Quick Effect\)\s*:/i.test(s) || /(?:during either player's turn|During either player's turn)/.test(s)) {
      quick = true;
      s = s.replace(/^\(Quick Effect\)\s*:?\s*/i, '').replace(/^During either player's turn[: ,]*/i, '');
    }
    // Try colon header: "Once per turn: You can ...", "You can ...: ..." etc.
    let prefix = null;
    const ci = s.indexOf(': ');
    if (ci > 0 && ci < 200 && !/"[^"]*$/.test(s.slice(0, ci))) {
      const head = s.slice(0, ci);
      if (/^(?:once per turn|once while|you can|if |when |during |while |once per|after |at |each time|neither player|your opponent)/i.test(head) && !/\byou can$/i.test(head) === false ? true : true) {
        // header-like
        if (!/[.;]$/.test(head)) { prefix = head; body = s.slice(ci + 2).trim(); }
      }
    }
    if (prefix && !/^you can\b/i.test(prefix)) s = prefix + ': ' + body; else body = s;
  }

  // quick effect shown inside the body "(Quick Effect): You can ..."
  if (!header && /\(Quick Effect\)\s*:?/i.test(body)) {
    quick = true;
    body = body.replace(/^[^:]*\(Quick Effect\)\s*:?\s*/i, '').replace(/\(Quick Effect\)/gi, '');
  }

  // ---------------------------------------------------------------- classify non-trigger
  let condText = null;
  if (!header) {
    // Split a leading condition "If X, you can Y" or "While X: You can Y"
    let lead = s;
    let colonSplit = null;
    const ci = lead.indexOf(': ');
    if (ci > 0 && ci < 180) colonSplit = [lead.slice(0, ci).trim(), lead.slice(ci + 2).trim()];
    const head = colonSplit ? colonSplit[0] : lead.match(/^((?:If|While|During|When|Once|As long as)[^.;]*?)(?:,\s*|\s+you can\b|\s+you may\b)/i)?.[1];
    if (colonSplit && /^(?:If|While|During|When|Once|As long as|You can|Target)/i.test(colonSplit[0])) {
      condText = colonSplit[0];
      body = colonSplit[1];
    } else if (head) {
      condText = head;
      const idx = lead.indexOf(head) + head.length;
      body = lead.slice(idx).replace(/^[\s,:]+/, '').replace(/^you (?:can|may)\s+/i, '').trim();
    }
    // "Once per turn" prefix
    if (/^Once per turn\b/i.test(condText || '')) { state.once = true; condText = condText.replace(/^Once per turn[,:]?\s*/i, ''); }
    if (/^Once per turn\b/i.test(body)) { state.once = true; body = body.replace(/^Once per turn[,:]?\s*/i, '').trim(); }

    if (isSpell || isTrap) {
      effectKind = 'activate';
      range = isTrap ? (/(?:from|in) your hand/i.test(s) ? ['hand', 'set'] : ['set']) : ['hand', 'set'];
      speed = isCounter ? 3 : isTrap ? 2 : isQuickPlay ? 2 : 1;
      // A spell/trap effect usable in the GY / banished
      const allText = s;
      if (/\b(?:in|from) your (?:gy|graveyard)\b/i.test(allText) && !/activate this card from your hand/i.test(allText)) {
        if (/banish this card/i.test(allText) && !/set this card/i.test(allText) && /from your (?:gy|graveyard)/i.test(allText)) range = ['grave'];
        else if (/\b(?:in|from) your (?:gy|graveyard)\b/i.test(allText) && /(?:can|you)\s+(?:activate|use|banish|add|special summon|destroy|send)/i.test(allText)) range = ['grave'];
      }
      // Activation condition "Activate only if ..." or "If you control ..."
      const actCond = body.match(/^Activate (?:this card )?(?:only )?(?:if|while|when|during) ([^.;]+)/i);
      if (actCond) { condText = mergeConditions(condText ? [condText] : [], [actCond[1]]).join(', '); body = body.replace(actCond[0], '').trim(); }
      if (/^This card can only be activated during your opponent's turn/i.test(body)) { condText = mergeConditions(condText ? [condText] : [], ["during your opponent's turn"]).join(', '); body = body.replace(/^This card can only be activated during your opponent's turn\.?\s*/i, '').trim(); }
      if (/^This card can only be activated/i.test(s)) body = s.replace(/^This card can only be activated[^.]*\.\s*/i, '').trim();
      if (!body) body = s;

    } else if (quick) {
      effectKind = 'quick';
      range = selfRangeForCard(card, s);
      speed = 2;
    } else {
      // Monster: ignition if it says "you can" or "once per turn"; otherwise static continuous
      const hasAction = /\b(?:you can|you may|once per turn|special summon this card|draw|destroy|add|banish|inflict|target|these effects|following effects|choose 1|one of)\b/i.test(body) || /\bwhen\b/i.test(s);
      if (!hasAction) {
        return parseStaticAll(s, card, state);
      }
      effectKind = 'ignition';
      range = selfRangeForCard(card, s);
      speed = 1;
      if (!/^(?:If|While|When|During|Once)\b/i.test(s) && !/\byou can\b|\byou may\b/i.test(body)) {
        // description-only rule like "You can Special Summon this card (from your hand)" etc.
      }
    }
    // Threshold for static continuous cards: "You can only ... once per turn" ignored.
  }

  if (/includes (?:any of )?(?:these|the following) effects|includes any of the following/i.test(s)) state.skipBullets = true;

  // ---------------------------------------------------------------- common body split: cost/target ; resolution
  let pre = '';
  let resolution = body;
  const semi = body.indexOf(';');
  if (semi >= 0) { pre = body.slice(0, semi).trim(); resolution = body.slice(semi + 1).trim(); }
  // target clause can be in pre (before ;) or in resolution ("then target 1 ...;")
  let targetText = null;
  if (isEquip && !/\btarget\b/i.test(pre + body)) {
    const em = /\bEquip only to\s+(?:a|an|1)?\s*([^.;,]+)/i.exec(s);
    if (em) targetText = '1 ' + em[1].trim();
  }
  let tm = /\btarget\s+(?:up to\s+)?(?:\d+|a|an|one|two)?\s*([^;]*?)(?=;|, then|$)/i.exec(pre);
  if (tm) {
    targetText = tm[0].replace(/,\s*target/i, 'target');
    pre = pre.replace(tm[0], '').replace(/,\s*then\s*$/i, '').trim();
  } else if (semi < 0) {
    // "You can target 1 X to ..." (no semicolon)
    tm = /\btarget\s+(?:up to\s+)?(?:\d+|a|an|one|two)?\s*([^;]*?)(?=,|\s+to\s+|$)/i.exec(pre);
    if (tm) {
      const idx = pre.indexOf(tm[0]);
      const before = pre.slice(0, idx).trim();
      const after = pre.slice(idx + tm[0].length).trim();
      if (before === '' || /^(?:once per turn|you can|you may|then)$/i.test(before)) {
        targetText = tm[0];
        pre = before;
      }
    }
  }
  const ctx = { hasTarget: !!targetText, hasEvent: !!header && header.event !== null, hasChain: !!(header && header.cond && header.cond.some((c) => c.includes('chainLink'))), ...state.ctx };
  state.ctx = ctx;

  // Target selector
  let targetSel = null;
  if (targetText) targetSel = parseTarget(targetText, ctx);
  ctx.hasTarget = !!targetSel;

  // Costs
  const costLines = parseCosts(pre + (targetText ? '' : ''), ctx);
  // Extra conditions from pre (if not purely costs)
  const preCond = pre.replace(/\btarget[^;]*$/i, '').replace(/^(?:you can|you may)[,:]?\s*/i, '').trim();

  // For quick effects triggered by opponent's activation (chain responses)
  if (header && header.cond && header.cond.includes('(g.chainLink ~= nil and g.chainLink.player ~= g.player)')) {
    if (header.chainKind === 'spell') header.cond.push('g.chainLink.card ~= nil and g.chainLink.card:isSpell()');
    if (header.chainKind === 'trap') header.cond.push('g.chainLink.card ~= nil and g.chainLink.card:isTrap()');
    if (header.chainKind === 'monster') header.cond.push('g.chainLink.card ~= nil and g.chainLink.card:isMonster()');
  }
  // Event filters from the printed sentence (ATK / kind of summoned monster etc.)
  if (header && header.eventFilter) {
    let em;
    if ((em = /monster with (\d+) or (?:more|higher) atk/i.exec(s))) header.cond.push(`(g.event.card ~= nil and g.event.card.baseAtk >= ${+em[1]})`);
    if ((em = /monster with (\d+) or (?:less|lower) atk/i.exec(s))) header.cond.push(`(g.event.card ~= nil and g.event.card.baseAtk <= ${+em[1]})`);
    if ((em = /(?:Level|level) (\d+) or (?:higher|more)/.exec(s))) header.cond.push(`(g.event.card ~= nil and g.event.card.level >= ${+em[1]})`);
    if ((em = /(?:Level|level) (\d+) or (?:lower|less)/.exec(s))) header.cond.push(`(g.event.card ~= nil and g.event.card.level <= ${+em[1]})`);
    if (/face-up/i.test(s.match(/[^:]*/) ? s : '')) { /* no-op */ }
  }

  // Conditions from the prefix
  let conds = mergeConditions(header ? header.cond : [], []);
  if (condText) {
    const parsed = parseCondition(condText, card);
    conds = mergeConditions(conds, parsed);
    if (/once per turn/i.test(condText)) state.once = true;
  }
  if (preCond && !costLines.length) {
    const parsed = parseCondition(preCond, card);
    conds = mergeConditions(conds, parsed);
    if (/once per turn/i.test(preCond)) state.once = true;
  }
  if (header && header.phase === 'main' && header.event === 'phase_start') {
    header.event = null;
    // "During your Main Phase: You can ..." is an ignition (or Spell/Trap
    // activation) effect, not an event trigger. A trigger without an event
    // fails to compile at runtime.
    effectKind = isTrap ? 'activate' : 'ignition';
  }
  // "you can only use this effect once per turn" handled globally

  // Resolution steps
  let opText = resolution;

  // coin toss special
  let coinLines = null;
  if (/toss a coin/i.test(s)) {
    const right = /(?:inflict(?:s)?|deal(?:s)?) (\d+) damage/i.exec(s);
    const wrong = /(?:you take|take) (\d+) damage/i.exec(s);
    if (right || wrong) {
      coinLines = [
        'if g:random(2) == 0 then',
        ...(right ? [`  ${opLua({ op: 'damage', who: 'opponent', n: +right[1] })}`] : []),
        'else',
        ...(wrong ? [`  ${opLua({ op: 'damage', who: 'me', n: +wrong[1] })}`] : []),
        'end',
      ];
      opText = opText.replace(/toss a coin[\s\S]*$/i, '');
    }
  }

  let opLines = coinLines || [];
  if (!coinLines) {
    // "draw cards equal to X" is skipped by fixed-number matchers; handle "draw 1 card for each" not supported
    opLines = parseOps(opText, ctx);
  }
  // Nothing meaningful found: if it's a static card text, try static; else skip.
  if (!opLines.length && !costLines.length && !targetSel && !header && effectKind !== 'continuous') {
    const st = parseStaticAll(s, card, state);
    if (st.length) return st;
  }
  if (!opLines.length) {
    // keep an "activate 1 of these effects" stub - its bullet options attach after parsing
    if (!header && !costLines.length && !targetSel && !conds.length && !/these effects|of these|following effects|choose 1|one of/i.test(s)) return [];
  }

  // "Special Summon this card" in a trigger/ignition adds a zone condition
  if (/\bSpecial Summon this card\b/i.test(resolution)) {
    const selfSummonOp = opLines.some((l) => l.includes('g:specialSummon(g.card'));
    if (selfSummonOp) conds = mergeConditions(conds, ['g:freeMonsterZones(g.player) > 0']);
  }

  // Mandatory logic for triggers
  let mandatory = false;
  if (header) {
    if (header.mandatory === true) mandatory = true;
    else mandatory = !/\byou can\b|\byou may\b|\bcan\s+(?:Special Summon|target|add|draw|destroy|banish|send|return|reveal)\b/i.test(body) && !/^(?:you can|you may)/i.test(body) && header.id !== 'opponentActivate';
    if (header.id === 'flip') mandatory = !/\byou can\b/i.test(body);
    if (header.id === 'opponentActivate' || header.id === 'oppAttack' || header.id === 'attackDeclaredSelf') mandatory = false;
    if (header.event === null) mandatory = false;
  }

  // cost/target preconditions
  if (costLines.length && targetSel) {
    // If the target clause exists, targeting must be possible first; kit.target returns false otherwise.
  }

  // limit
  let limit = null;
  if (state.once || (header && header.limit1)) limit = { count: 1, per: 'turn', scope: 'name' };
  state.once = false;

  // Build the effect
  const e = { method: effectKind, fields: {} };
  e.fields.range = range || ['monster'];
  if (effectKind === 'trigger' || effectKind === 'quick' || effectKind === 'activate') {
    if (header) {
      if (header.event) e.fields.event = header.event;
      e.fields.speed = speed || 1;
      if (header.event === 'phase_start') e.fields.event = 'phase_start';
    } else {
      e.fields.speed = speed || (effectKind === 'quick' ? 2 : 1);
    }
  }
  if (mandatory) e.fields.mandatory = true;
  if (limit) e.fields.limit = limit;
  e.fields.description = s.slice(0, 300);
  if (conds.length) e.fields.condition = conds.join(' and ');
  if (costLines.length) e.fields.cost = costLines;
  if (targetSel) e.fields.target = targetSel;
  e.fields.operation = opLines.length ? opLines : ['-- effect resolves from the printed text'];
  e.fields.__textOnly = !opLines.length;
  return [e];
}

// ------------------------------------------------------------------ bullet options ("activate 1 of these effects")
function bulletOps(texts, card, state, ctx) {
  const opts = texts.map((t) => t.slice(0, 80));
  const lines = ['local opt = g:selectOption(g.player, ' + luaVal(opts) + ', "Choose an effect")'];
  let any = false;
  texts.forEach((b, i) => {
    let ops = [];
    let bctx = { ...ctx };
    const bm = /^Target\s+(?:up to\s+)?(?:\d+|a|an|one|two)?\s*([^;]+);\s*(.*)$/i.exec(b);
    if (bm) {
      const sel = parseTarget('Target ' + bm[1]);
      if (sel) { bctx = { ...bctx, hasTarget: true, fixedSel: sel }; ops = parseOps(bm[2], bctx); }
    } else {
      ops = parseOps(b, bctx);
    }
    if (ops.length) {
      any = true;
      lines.push(`if opt == ${i + 1} then`);
      for (const l of ops) lines.push('  ' + l);
      lines.push('end');
    }
  });
  return any ? lines : null;
}

// ------------------------------------------------------------------ card generator
function generateCard(card) {
  const desc = preprocess(card);
  if (!desc) return null;
  const state = { once: false, pendingBullets: [], globalLimit: null, sharedLimit: false, ctx: {} };

  // Determine limits from the full text
  if (/You can only use each effect of/i.test(desc) || /You can only use each of these effects/i.test(desc)) state.globalLimit = 'each';
  if (/You can only use 1 .*? effect per turn, and only once that turn/i.test(desc) || /You can only use 1 of these effects/i.test(desc)) { state.globalLimit = 'each'; state.sharedLimit = true; }
  if (/You can only use this effect of/i.test(desc)) state.globalLimit = 'each';
  if (/You can only activate 1 "[^"]+"/i.test(desc) || /You can only Special Summon "[^"]+" once per turn this way/i.test(desc)) state.globalLimit = 'each';

  const effects = [];
  const applyPendingBullets = () => {
    if (!state.pendingBullets.length) return;
    const texts = state.pendingBullets.splice(0);
    if (state.skipBullets) { state.skipBullets = false; return; }
    if (!effects.length) return;
    const owner = effects[effects.length - 1];
    if (owner.method === 'continuous') return;
    const ctx = { ...state.ctx, hasTarget: !!owner.fields.target, hasEvent: !!owner.fields.event, hasChain: !!(owner.fields.condition && String(owner.fields.condition).includes('chainLink')) };
    const lines = bulletOps(texts, card, state, ctx);
    if (lines) owner.fields.operation = lines;
  };
  const handleSentence = (s) => {
    if (/^●/.test(s)) { state.pendingBullets.push(s.replace(/^●\s*/, '').trim()); return; }
    applyPendingBullets();
    const effs = buildEffectFromSentence(s, card, state);
    for (const e of effs) effects.push(e);
  };
  // pendulum split
  let sections = [{ kind: 'monster', text: desc }];
  if (/\[\s*Pendulum Effect\s*\]/i.test(desc)) {
    const parts = desc.split(/\[\s*(Pendulum Effect|Monster Effect)\s*\]/i);
    sections = [];
    for (let i = 1; i + 1 < parts.length; i += 2) sections.push({ kind: parts[i].toLowerCase().includes('pendulum') ? 'pendulum' : 'monster', text: parts[i + 1].trim() });
    if (!sections.length) sections = [{ kind: 'monster', text: desc }];
  }
  for (const section of sections) {
    if (section.kind === 'pendulum') {
      // Pendulum Spell effect (while in the Pendulum Zone)
      const psentences = splitSentences(section.text);
      const before = effects.length;
      for (const s of psentences) handleSentence(s);
      applyPendingBullets();
      for (let i = before; i < effects.length; i++) effects[i].fields.range = ['spell', 'field'];
      continue;
    }
    const isSpellTrap = card.type === 'Spell Card' || card.type === 'Trap Card';
    if (isSpellTrap) {
      // Spell/Trap text: one activation effect, plus separate self-trigger / GY / phase effects.
      const rawSents = splitSentences(section.text);
      const groups = [];
      for (const s of rawSents) {
        if (/^You can only (?:use|activate)/i.test(s) || /^You can only Special Summon/i.test(s)) continue;
        if (/^(?:If|When) (?:the|that) (?:target|targeted|equipped|selected)/i.test(s)) continue;
        if (/^●/.test(s)) { groups.push(s); continue; }
        const newEffect = /^(?:If|When) this (?:card|face-up card|Set card)\b/i.test(s) || /^While this card\b/i.test(s) || /^(?:Once per turn,\s*)?During (?:your|each|the|your opponent's) (?:Standby|End|Main|Battle) Phase/i.test(s) || /^You can (?:banish|send|reveal|discard|pay) this (?:card|face-up card)\b/i.test(s) || /^Once per turn/i.test(s);
        if (!groups.length) { groups.push(s); continue; }
        if (newEffect) { groups.push(s); continue; }
        // continuation of the previous effect's resolution / lingering rules
        groups[groups.length - 1] += ' ' + s;
      }
      for (const g of groups) handleSentence(g);
      applyPendingBullets();
    } else {
      const sentences = splitSentences(section.text);
      for (const s of sentences) {
        if (/^You can only (?:use|activate)/i.test(s)) continue;
        if (/^You can only Special Summon/i.test(s)) continue;
        handleSentence(s);
      }
      applyPendingBullets();
    }
  }
  // remove bullets leftover that never attached
  state.pendingBullets = [];

  // A Continuous/Field/Equip Spell or Continuous Trap with only static effects still needs an
  // activation effect, otherwise the player cannot put it face-up on the field.
  if ((card.type === 'Spell Card' || card.type === 'Trap Card') && effects.length && !effects.some((e) => ['activate', 'trigger', 'quick', 'ignition'].includes(e.method))) {
    const isTrap = card.type === 'Trap Card';
    const hr = card.humanReadableCardType || '';
    const speed = /Counter/.test(hr) ? 3 : (isTrap || /Quick-Play/.test(hr)) ? 2 : 1;
    const actFields = { range: isTrap ? ['set'] : ['hand', 'set'], speed, description: card.name, operation: ['-- continuous effect card; this activation puts it on the field'] };
    if (card.race === 'Equip' || /Equip/.test(hr)) {
      const em = /Equip only to\s+(?:a|an|1)?\s*([^.;,]+)/i.exec(desc);
      if (em) { const tsel = parseTarget('1 ' + em[1].trim()); if (tsel) actFields.target = tsel; }
    }
    effects.unshift({ method: 'activate', fields: actFields });
  }
  // apply global limits
  if (state.globalLimit) {
    for (const e of effects) {
      if (e.method === 'continuous') continue;
      if (!e.fields.limit) e.fields.limit = { count: 1, per: 'turn', scope: 'name' };
      if (state.sharedLimit) e.fields.limit.group = 'all';
    }
  }
  if (!effects.length) {
    const fb = extras().fallback(card, desc, state);
    if (fb) effects.push(fb);
  }
  // Deduplicate identical trivial continuous placeholders / effects without operation
  const finalEffects = effects.filter((e) => {
    if (e.method === 'continuous') return true;
    if (e.fields.operation && e.fields.operation.length && e.fields.operation[0] !== '-- no resolution parsed') return true;
    return !!e.fields.cost || !!e.fields.target;
  });
  for (const e of finalEffects) delete e.fields.__textOnly;
  if (!finalEffects.length) return null;

  const name = card.name || '';
  const lines = [];
  lines.push('-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.');
  lines.push(`card(${card.id}, ${luaStr(name)}, function(c)`);
  for (const e of finalEffects) lines.push(effectLua(e));
  lines.push('end)');
  return { lua: lines.join('\n') + '\n', effects: finalEffects };
}

// ------------------------------------------------------------------ main
const onlyIds = argValue('--ids') ? new Set(argValue('--ids').split(',').map((x) => parseInt(x, 10))) : null;
const missingOnly = hasArg('--missing');
const allMode = hasArg('--all');
const upgradeMode = hasArg('--upgrade');
const mineOnly = hasArg('--mine');

function existingStatus(id) {
  const p = join(LUA_DIR, `${id}.lua`);
  if (!existsSync(p)) return 'missing';
  const src = readFileSync(p, 'utf8');
  return GEN_MARKERS.some((m) => src.startsWith(m) || src.includes(m)) ? 'generated' : 'hand';
}

const stats = { total: 0, written: 0, added: 0, upgraded: 0, kept: 0, handSkipped: 0, noLogic: 0, failed: 0 };
const noLogicCards = [];
for (const card of cards) {
  if (card.frameType === 'normal' || card.frameType === 'normal_pendulum') continue;
  stats.total++;
  if (onlyIds && !onlyIds.has(card.id)) continue;
  const st = existingStatus(card.id);
  if (st === 'hand') { stats.handSkipped++; continue; }
  const file = join(LUA_DIR, `${card.id}.lua`);
  const oldSrc = st === 'missing' ? '' : readFileSync(file, 'utf8');
  if (mineOnly && !oldSrc.includes('scripts/generate-lua-effects.mjs')) continue;
  if (missingOnly && st !== 'missing') continue;
  if (!allMode && !upgradeMode && !missingOnly && !onlyIds && !mineOnly && st !== 'missing') continue;
  let result;
  try { result = generateCard(card); } catch (err) { stats.failed++; console.error(`✗ ${card.id} ${card.name}: ${err.message}`); continue; }
  if (!result) {
    stats.noLogic++;
    if (st === 'missing') noLogicCards.push(card);
    continue;
  }
  let write = true;
  if (st === 'generated' && upgradeMode && !allMode) {
    const oldScore = auditScript(card, oldSrc).score;
    const newScore = auditScript(card, result.lua).score;
    const approx = /approximation|Printed text only|No similar effect/i.test(oldSrc);
    const oldEffects = (oldSrc.match(/c:(?:activate|ignition|quick|trigger|continuous)\s*\{/g) || []).length;
    const isPh = (src) => /-- (?:effect )?resolves from the printed|-- continuous effect card; this activation/.test(src) && !/kit\.op\(/.test(src);
    write = (newScore > oldScore && newScore > 0) || (newScore === oldScore && (newScore > 0 || result.effects.length > 0)) || (newScore < oldScore && approx && newScore >= Math.max(1, oldScore - 1) && result.effects.length > oldEffects);
    if (isPh(result.lua) && !isPh(oldSrc)) write = false;
  }
  if (!write) { stats.kept++; continue; }
  if (PRINT) {
    console.log(`\n===== ${card.id} ${card.name} (${st}) =====`);
    console.log(result.lua);
  } else {
    writeFileSync(file, result.lua);
  }
  stats.written++;
  if (st === 'missing') stats.added++; else stats.upgraded++;
}
if (!PRINT) {
  console.log(`written ${stats.written} scripts (added ${stats.added}, upgraded ${stats.upgraded}, kept old ${stats.kept}) | ${stats.handSkipped} hand-written kept | ${stats.noLogic} without parsed logic | ${stats.failed} errors`);
  if (noLogicCards.length && !onlyIds) {
    console.log('cards without parsed logic (first 30):');
    for (const c of noLogicCards.slice(0, 30)) console.log(`  ${c.id} ${c.name} [${c.humanReadableCardType}]`);
  }
}
