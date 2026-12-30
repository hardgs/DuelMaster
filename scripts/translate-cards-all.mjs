// Translates the card pool metadata (name + effect text) into Persian (fa) and Arabic (ar) with the
// z-ai LLM. Resumable: every finished batch is saved to scripts/card-translations.json, so the script
// can be stopped and restarted at any time (already translated cards are skipped).
//
//   node scripts/translate-cards-all.mjs                 # translate whatever is missing (stops when the daily quota is used up)
//   node scripts/translate-cards-all.mjs --check         # only report what is missing
//   node scripts/translate-cards-all.mjs --limit 5       # at most 5 requests (test run)
//   node scripts/translate-cards-all.mjs --force 55144522,89631139   # redo specific cards
//   TRANSLATE_DEBUG=1 node scripts/translate-cards-all.mjs            # log why an entry was rejected
//
// Quota (from the API's rate-limit headers): 300 requests per day and 30 per 10 minutes. The output window is
// 4096 tokens by default, but the API honours a larger max_tokens (16000 works: ~50 cards per request), so
// batches are sized to fill that window and the most relevant cards go first. The client files are rebuilt at
// the end of every run (scripts/gen-cards-i18n.mjs).
import { readFileSync, writeFileSync, existsSync, renameSync } from 'fs';
import { fileURLToPath } from 'url';
import { execFileSync } from 'child_process';
import { createClient, buildMessages, buildGlossary, parseBatch, acceptEntry, priorityOrder, echoOf } from './translate-lib.mjs';

const DATA = fileURLToPath(new URL('../src/game/card-data.json', import.meta.url));
const INFO = fileURLToPath(new URL('../cardsinfo.json', import.meta.url));
// TRANSLATE_OUT=<file> + TRANSLATE_REVERSE=1: a second process that works from the other end of the queue into
// its own store (the API quota counts requests, not concurrency); scripts/merge-translations.mjs joins the stores.
const OUT = fileURLToPath(process.env.TRANSLATE_OUT ? new URL(process.env.TRANSLATE_OUT, import.meta.url) : new URL('./card-translations.json', import.meta.url));
const IR = fileURLToPath(new URL('../src/game/scripts/effects.json', import.meta.url));
const LUA_MANIFEST = fileURLToPath(new URL('../public/card-scripts.json', import.meta.url));
const SPECIAL = fileURLToPath(new URL('../public/js/cards-i18n.js', import.meta.url));
const args = process.argv.slice(2);
const flag = (name) => { const i = args.indexOf(name); return i >= 0 ? args[i + 1] : null; };
const has = (name) => args.includes(name);
const DEBUG = !!process.env.TRANSLATE_DEBUG;

// English characters per request. Adapted to the model's output window during a run and remembered across runs,
// together with the rejection counter of every card (scripts/.translate-state.json, git-ignored).
const STATE = fileURLToPath(new URL('./.translate-state.json', import.meta.url));
const saved = existsSync(STATE) ? JSON.parse(readFileSync(STATE, 'utf8')) : {};
const attempts = saved.attempts && typeof saved.attempts === 'object' ? saved.attempts : {};
const lastBudget = Number(saved.budget);
let budget = Number(process.env.TRANSLATE_CHARS || (Number.isFinite(lastBudget) && lastBudget > 0 ? lastBudget : 7000));
const BUDGET_MIN = 3000, BUDGET_MAX = 16000;
const remember = () => { try { writeFileSync(STATE, JSON.stringify({ budget, attempts, savedAt: new Date().toISOString() })); } catch { /* ignore */ } };

const all = JSON.parse(readFileSync(DATA, 'utf8')).data;
// popularity signal: number of printed sets (reprints) from the full database
const setsOf = (() => {
  try { const m = new Map(JSON.parse(readFileSync(INFO, 'utf8')).data.map((c) => [c.id, c.card_sets?.length || 0])); return (id) => m.get(id); } catch { return () => 0; }
})();
// cards with compiled logic (effect IR or hand-written script) are more relevant than flavor text
const logicIds = new Set();
for (const f of [IR, LUA_MANIFEST]) {
  try { const j = JSON.parse(readFileSync(f, 'utf8')); for (const id of Object.keys(j.cards || j)) logicIds.add(Number(id)); } catch { /* optional */ }
}
const hasLogic = (id) => logicIds.has(id);
// cards already hand-translated (special scripted cards) — those win in the client, skip them here
const specialIds = new Set([...readFileSync(SPECIAL, 'utf8').matchAll(/^\s{4}(\d+):\s\{ name:/gm)].map((m) => Number(m[1])));

const done = existsSync(OUT) ? JSON.parse(readFileSync(OUT, 'utf8')) : { fa: {}, ar: {} };
done.fa ||= {}; done.ar ||= {};
const isDone = (c) => !!(done.fa[c.id]?.name && done.fa[c.id]?.desc && done.ar[c.id]?.name && done.ar[c.id]?.desc);
// a second store also skips everything the main store already has (re-read before every request)
const MAIN_OUT = fileURLToPath(new URL('./card-translations.json', import.meta.url));
let doneElsewhere = new Set();
const refreshElsewhere = () => {
  if (OUT === MAIN_OUT) return;
  try {
    const m = JSON.parse(readFileSync(MAIN_OUT, 'utf8'));
    doneElsewhere = new Set(Object.keys(m.fa || {}).filter((id) => m.fa[id]?.name && m.fa[id]?.desc && m.ar[id]?.name && m.ar[id]?.desc));
  } catch { /* main store not there (yet) */ }
};
refreshElsewhere();
for (const id of (flag('--force') || '').split(',').map(Number).filter(Boolean)) { delete done.fa[id]; delete done.ar[id]; delete attempts[id]; }

// A card whose translation failed the quality gate MAX_ATTEMPTS times is parked (until --force), so a few
// stubborn cards can never eat the daily quota in a retry loop.
const MAX_ATTEMPTS = Number(process.env.TRANSLATE_MAXATTEMPTS || 6);
const todo = all.filter((c) => !specialIds.has(Number(c.id)) && !isDone(c) && !doneElsewhere.has(String(c.id)) && (attempts[c.id] || 0) < MAX_ATTEMPTS);
const parked = all.filter((c) => !specialIds.has(Number(c.id)) && !isDone(c) && (attempts[c.id] || 0) >= MAX_ATTEMPTS).map((c) => c.id);
const translated = all.filter((c) => !specialIds.has(Number(c.id)) && isDone(c)).length;
console.log(`cards total=${all.length} hand-translated=${specialIds.size} translated=${translated} remaining=${todo.length}`);
if (has('--check')) {
  console.log(todo.length ? `missing ${todo.length}: first ${todo.slice(0, 30).map((c) => c.id).join(',')}${todo.length > 30 ? ' …' : ''}` : 'everything translated');
  if (parked.length) console.log(`parked after ${MAX_ATTEMPTS} failed attempts (retry with --force): ${parked.slice(0, 30).join(',')}${parked.length > 30 ? ' …' : ''}`);
  process.exit(0);
}
if (!todo.length) { console.log('everything translated'); process.exit(0); }

// ------------------------------------------------------------------------------- request budget
const MAX_REQUESTS = Number(flag('--limit') || 0);
const MAX_CARDS = Number(process.env.TRANSLATE_MAXCARDS || 70);
const MAX_TOKENS = Number(process.env.TRANSLATE_MAXTOKENS || 16000); // the API accepts max_tokens above its 4096 default
const MAX_PER_10MIN = 28;
const window = []; // request start times (sliding 10 minutes)
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
async function admit() {
  const now = Date.now();
  while (window.length && now - window[0] > 10 * 60 * 1000) window.shift();
  if (window.length >= MAX_PER_10MIN) { const wait = 10 * 60 * 1000 - (now - window[0]) + 1000; console.log(`  10-minute limit reached, waiting ${Math.round(wait / 1000)} s`); await sleep(wait); return admit(); }
  window.push(now);
}

const chat = await createClient();
let requests = 0, accepted = 0, stopReason = null, dailyLeft = null;
const rejects = new Map();
const note = (why) => rejects.set(why, (rejects.get(why) || 0) + 1);
const save = () => { writeFileSync(OUT + '.tmp', JSON.stringify(done)); renameSync(OUT + '.tmp', OUT); }; // atomic: a killed run never leaves a half-written store

// Already translated cards of an archetype (own store + main store): the glossary of the prompt, so the
// archetype word is translated the same way in every batch.
const byArchetype = new Map();
for (const c of all) if (c.archetype) (byArchetype.get(c.archetype) || byArchetype.set(c.archetype, []).get(c.archetype)).push(c);
const readMain = () => { try { return OUT !== MAIN_OUT && existsSync(MAIN_OUT) ? JSON.parse(readFileSync(MAIN_OUT, 'utf8')) : { fa: {}, ar: {} }; } catch { return { fa: {}, ar: {} }; } };
let mainStore = readMain();
function archetypeRefs(arch, batch) {
  const ids = new Set(batch.map((c) => String(c.id)));
  const name = (lang, id) => done[lang][id]?.name || mainStore[lang]?.[id]?.name;
  return (byArchetype.get(arch) || []).filter((c) => !ids.has(String(c.id)) && name('fa', c.id) && name('ar', c.id))
    .map((c) => ({ name: c.name, fa: name('fa', c.id), ar: name('ar', c.id) }));
}
const queue = priorityOrder(todo, { setsOf, hasLogic });
if (process.env.TRANSLATE_REVERSE) queue.reverse();
const takeBatch = () => {
  const batch = [];
  let chars = 0;
  while (queue.length && batch.length < MAX_CARDS) {
    const c = queue[0];
    const len = (c.desc || '').length + (c.name || '').length + 16;
    if (batch.length && chars + len > budget) break;
    batch.push(queue.shift()); chars += len;
  }
  return { batch, chars };
};

const t0 = Date.now();
let consecutive429 = 0, consecutiveErrors = 0;
while (queue.length && !stopReason) {
  if (MAX_REQUESTS && requests >= MAX_REQUESTS) { stopReason = `request limit ${MAX_REQUESTS} reached`; break; }
  if (dailyLeft !== null && dailyLeft <= 0) { stopReason = 'daily request quota of the API is used up'; break; }
  // drop cards the main store received meanwhile (second store only)
  refreshElsewhere();
  mainStore = readMain();
  for (let i = queue.length - 1; i >= 0; i--) if (doneElsewhere.has(String(queue[i].id))) queue.splice(i, 1);
  if (!queue.length) { stopReason = 'queue empty'; break; }
  const { batch, chars } = takeBatch();
  await admit();
  requests++;
  let res;
  try {
    res = await chat(buildMessages(batch, process.env.TRANSLATE_GLOSSARY ? buildGlossary(batch, (arch, b) => archetypeRefs(arch, b)) : ""), { max_tokens: MAX_TOKENS });
  } catch (err) {
    const rl = err.rl || {};
    if (rl.daily !== null && rl.daily !== undefined) dailyLeft = rl.daily;
    const left = Math.min(...[rl.daily, rl.userDaily].filter((v) => v !== null && v !== undefined));
    if (left <= 0) { stopReason = 'daily request quota of the API is used up'; break; }
    console.log(`  request ${requests} failed: ${err.message.slice(0, 120)}`);
    queue.unshift(...batch); // not the cards' fault: they go back to the front
    if (err.status === 429) { consecutive429++; if (consecutive429 >= 3) { stopReason = 'rate limit did not clear after 3 retries'; break; } await sleep(60_000); continue; }
    consecutiveErrors++; if (consecutiveErrors >= 5) { stopReason = 'too many request errors'; break; }
    await sleep(3000);
    continue;
  }
  consecutive429 = 0; consecutiveErrors = 0;
  const used = res.usage?.completion_tokens || 0;
  const left = Math.min(...[res.rl.daily, res.rl.userDaily].filter((v) => v !== null && v !== undefined));
  if (Number.isFinite(left)) dailyLeft = left;
  const parsed = parseBatch(res.text);
  if (DEBUG) writeFileSync('/tmp/translate-last-response.txt', res.text); // raw model answer of the last request
  let got = 0, truncated = 0;
  const retryBack = [];
  for (const c of batch) {
    const r = acceptEntry(c, parsed[String(c.id)]);
    if (r.fa) { done.fa[c.id] = r.fa; done.ar[c.id] = r.ar; got++; }
    else {
      note(r.problem);
      if (DEBUG) console.log(`    reject ${c.id} ${c.name}: ${r.problem}${echoOf(parsed[String(c.id)])}`);
      if (!parsed[String(c.id)]) truncated++;
      attempts[c.id] = (attempts[c.id] || 0) + 1;
      if (attempts[c.id] < MAX_ATTEMPTS) retryBack.push(c); // parked otherwise (see MAX_ATTEMPTS)
    }
  }
  accepted += got;
  save();
  // keep the raw answer of a weak request for inspection (half of the batch or more lost)
  if (got < batch.length * 0.5) { try { writeFileSync(`/tmp/translate-bad-${requests}.txt`, res.text); } catch { /* ignore */ } }
  // adapt the batch size to the model's output window
  if (res.finish === 'length') { budget = Math.max(BUDGET_MIN, Math.round(budget * 0.85)); queue.unshift(...retryBack.filter((c) => !parsed[String(c.id)])); }
  else if (used < MAX_TOKENS * 0.8) budget = Math.min(BUDGET_MAX, Math.round(budget * 1.1));
  else if (used > MAX_TOKENS * 0.93) budget = Math.max(BUDGET_MIN, Math.round(budget * 0.95));
  remember();
  // cards that got no usable entry keep their turn later (behind everything not yet tried)
  if (res.finish !== 'length') queue.push(...retryBack);
  const why = [...rejects].sort((a, b) => b[1] - a[1]).slice(0, 2).map(([k, v]) => `${k}×${v}`).join(', ');
  console.log(`[${translated + accepted}/${all.length - specialIds.size}] request ${requests}: ${batch.length} cards / ${chars} chars -> ${got} accepted${res.finish === 'length' ? ' (TRUNCATED)' : ''}${got < batch.length ? ` [${why}]` : ''} | out ${used} tok | daily left ${dailyLeft ?? '?'} | next budget ${budget} | ${((Date.now() - t0) / 1000).toFixed(0)} s`);
  rejects.clear();
}

save();
refreshElsewhere();
const left = all.filter((c) => !specialIds.has(Number(c.id)) && !isDone(c) && !doneElsewhere.has(String(c.id)));
const topRejects = [...rejects].sort((a, b) => b[1] - a[1]).slice(0, 5).map(([k, v]) => `${k}×${v}`).join(', ');
console.log(`\nSTOP: ${stopReason || 'queue empty'}`);
const parkedNow = all.filter((c) => !specialIds.has(Number(c.id)) && !isDone(c) && (attempts[c.id] || 0) >= MAX_ATTEMPTS).map((c) => c.id);
console.log(`requests ${requests}, accepted ${accepted} cards; translated total ${all.length - specialIds.size - left.length}, still missing ${left.length}${topRejects ? `; rejections: ${topRejects}` : ''}`);
if (parkedNow.length) console.log(`parked after ${MAX_ATTEMPTS} failed attempts (retry with: node scripts/translate-cards-all.mjs --force ${parkedNow.slice(0, 10).join(',')}${parkedNow.length > 10 ? ',…' : ''}): ${parkedNow.length} cards`);
// rebuild the client files with whatever is translated now
try { execFileSync(process.execPath, [fileURLToPath(new URL('./gen-cards-i18n.mjs', import.meta.url))], { stdio: 'inherit' }); } catch (e) { console.log('could not rebuild the client files:', e.message); }
if (left.length && stopReason) {
  const perDay = accepted && requests ? Math.round((accepted / requests) * 300) : null;
  console.log(`run \`npm run translate:cards\` again after the daily quota resets (~300 requests/day${perDay ? ` ≈ ${perDay} cards/day at this batch size, ~${Math.ceil(left.length / perDay)} more day(s)` : ''})`);
}
