// Translation library for the card pool: batching, prompting, parsing and the quality gate.
// The API is called directly with the credentials the z-ai-web-dev-sdk loads, because the SDK hides the
// rate-limit headers we need for pacing (300 requests per day, 30 per 10 minutes, output cap 4096 tokens).
import ZAI from 'z-ai-web-dev-sdk';

export const SYSTEM = `You are a professional Yu-Gi-Oh! trading card game localizer.
Translate English card names and card effect texts into BOTH Persian (Farsi) and Arabic.
Output JSON Lines: ONE JSON object per line, in the same order as the input, no markdown fences, no commentary.
Each line: {"id": "<cardId copied exactly>", "en": "<English card name copied exactly>", "fa": {"name": "...", "desc": "..."}, "ar": {"name": "...", "desc": "..."}}
Rules:
- Translate the COMPLETE text faithfully; never shorten, summarize or omit a sentence. One output line per input card.
- Keep every number exactly as written (Western digits: 1500, 800, 2). Keep ATK, DEF and LP as Latin capital letters when they stand for a value (e.g. "1500 ATK").
- Keep these game terms in Latin letters inside the translation: Xyz, Synchro, Fusion, Link, Pendulum, Tuner, Ritual.
  Translate every other game word (Deck, Graveyard/GY, hand, field, banish, destroy, target, tribute, Standby Phase, Battle Phase, ...) into the target language.
- Translate the full text of Normal Monsters (flavor text) too.
- Preserve the line breaks (\\n) of the English text at the same places; keep "[ Pendulum Effect ]" / "[ Monster Effect ]" headers translated on their own lines.
- Card names in quotes inside the text must use the translated card name of THIS batch (same wording as the "name" field).
- Names: a natural, concise translation (max ~6 words). Archetype words must be translated consistently across cards of the batch.
- desc must stay in first person ("you"/"your" = the player), imperative style.`;

/** API client: returns { text, finish, usage, rl } where rl holds the rate-limit counters of the answer. */
export async function createClient() {
  const zai = await ZAI.create();
  const { baseUrl, chatId, userId, apiKey, token } = zai.config;
  const headers = { 'Content-Type': 'application/json', Authorization: `Bearer ${apiKey}`, 'X-Z-AI-From': 'Z' };
  if (chatId) headers['X-Chat-Id'] = chatId;
  if (userId) headers['X-User-Id'] = userId;
  if (token) headers['X-Token'] = token;
  const num = (h, k) => { const v = h.get(k); return v === null || v === '' || v === undefined ? null : Number(v); };
  const rateLimit = (h) => ({
    daily: num(h, 'x-ratelimit-remaining-daily'), userDaily: num(h, 'x-ratelimit-user-daily-remaining'),
    tenMin: num(h, 'x-ratelimit-user-10min-remaining'), qps: num(h, 'x-ratelimit-remaining-qps'),
    limitDaily: num(h, 'x-ratelimit-limit-daily'), limitTenMin: num(h, 'x-ratelimit-user-10min-limit'),
  });
  return async function chat(messages, extra = {}) {
    const res = await fetch(`${baseUrl}/chat/completions`, { method: 'POST', headers, body: JSON.stringify({ messages, thinking: { type: 'disabled' }, ...extra }) });
    const rl = rateLimit(res.headers);
    const body = await res.text();
    if (!res.ok) { const err = new Error(`API request failed with status ${res.status}: ${body.slice(0, 160)}`); err.status = res.status; err.rl = rl; throw err; }
    let json;
    try { json = JSON.parse(body); } catch { const err = new Error(`unparseable API answer: ${body.slice(0, 160)}`); err.rl = rl; throw err; }
    const choice = json.choices?.[0] || {};
    return { text: choice.message?.content || '', finish: choice.finish_reason, usage: json.usage, rl };
  };
}

/** Reference lines: already translated cards of the archetypes in this batch, so archetype words stay the same across batches. */
export function buildGlossary(batch, translatedName, { maxLines = 40 } = {}) {
  const lines = [];
  for (const arch of new Set(batch.map((c) => c.archetype).filter(Boolean))) {
    const examples = translatedName(arch, batch).slice(0, 6).map((c) => `${plainName(c.name)} = fa: "${c.fa}" / ar: "${c.ar}"`);
    if (examples.length) lines.push(`- "${arch}": ${examples.join("; ")}`);
  }
  return lines.slice(0, maxLines).join('\n');
}

export const buildMessages = (batch, glossary = '') => [
  { role: 'assistant', content: SYSTEM },
  { role: 'user', content: (glossary ? `Existing translations of other cards with the same archetype words - reuse their wording for the archetype word exactly:\n${glossary}\n\n` : '') + `Translate these ${batch.length} cards to Persian (fa) and Arabic (ar).\nReturn JSON Lines only, one line per card, exactly this shape and nothing else: {"id":"<cardId>","en":"<English card name>","fa":{"name":"...","desc":"..."},"ar":{"name":"...","desc":"..."}} - do not echo the English desc.\n${JSON.stringify(batch.map((c) => ({ id: String(c.id), name: plainName(c.name), desc: String(c.desc || '') })))}` },
];
/** Card names are compared without quote marks (some names are printed in quotes, e.g. "A"). */
export const plainName = (s) => String(s || '').replace(/["“”]/g, '').replace(/\s+/g, ' ').trim();

// ------------------------------------------------------------------------------- parsing
const repair = (s) => s.replace(/,\s*([}\]])/g, '$1') // trailing commas
  .replace(/"\s*(name|desc|fa|ar)"\s*"/g, '"$1":"') // "name "x"" -> "name":"x"
  .replace(/"(name|desc|fa|ar)"\s+"([^"]*)"/g, '"$1":"$2"')
  .replace(/[\u201c\u201d]|''/g, '"');

/** Extracts the object that starts at `at` (first '{') by brace matching, ignoring braces inside strings. */
function braceSlice(text, at) {
  const open = text.indexOf('{', at);
  if (open < 0) return null;
  let depth = 0, inStr = false, esc = false;
  for (let i = open; i < text.length; i++) {
    const ch = text[i];
    if (esc) { esc = false; continue; }
    if (ch === '\\') { esc = true; continue; }
    if (ch === '"') inStr = !inStr;
    if (inStr) continue;
    if (ch === '{') depth++;
    if (ch === '}') { depth--; if (depth === 0) return text.slice(open, i + 1); }
  }
  return null;
}

/** Normalises an entry to { id, en, fa, ar }. Accepts JSON Lines and the single-object form. */
function normaliseEntry(o) {
  if (!o || typeof o !== 'object') return null;
  if (o.id !== undefined && o.fa && o.ar) return { id: String(o.id), en: o.en ?? o.name, fa: o.fa, ar: o.ar }; // the echo is "en", or "name" when the model mirrors the input
  const keys = Object.keys(o);
  if (keys.length === 1 && /^\d+$/.test(keys[0])) { const v = o[keys[0]]; if (v && v.fa && v.ar) return { id: keys[0], en: v.en, fa: v.fa, ar: v.ar }; }
  return null;
}

/** Escapes quote characters that sit INSIDE string values ("name":""مورد...) so the line becomes valid JSON. */
export function escapeInnerQuotes(line) {
  const esc = (v) => v.replace(/(?<!\\)"/g, '\\"');
  return line
    .replace(/("en"\s*:\s*")(.*?)("\s*,\s*"fa"\s*:)/g, (m, h, v, t) => h + esc(v) + t)
    .replace(/("name"\s*:\s*")(.*?)("\s*,\s*"desc"\s*:)/g, (m, h, v, t) => h + esc(v) + t)
    .replace(/("desc"\s*:\s*")(.*?)("\s*\})/g, (m, h, v, t) => h + esc(v) + t);
}

/** Replaces raw line breaks inside string values with \n escapes (and outside strings with a space), so an
 * answer that broke one JSON object into several physical lines still parses. */
function fixLineBreaks(s) {
  let out = '', inStr = false, esc = false;
  for (const ch of s) {
    if (esc) { out += ch; esc = false; continue; }
    if (ch === '\\' && inStr) { out += ch; esc = true; continue; }
    if (ch === '"') { inStr = !inStr; out += ch; continue; }
    if (ch === '\n' || ch === '\r') { out += inStr ? '\\n' : ' '; continue; }
    out += ch;
  }
  return out;
}

/** Tries the text as one JSON object, with the known repairs applied in turn. */
function tryParse(s) {
  const r = repair(s);
  for (const candidate of [s, r, escapeInnerQuotes(r), fixLineBreaks(r), escapeInnerQuotes(fixLineBreaks(r))]) {
    try { return JSON.parse(candidate); } catch { /* next repair */ }
  }
  return null;
}

/** Parses a model answer into { <cardId>: { en, fa, ar } }; complete entries survive a truncated answer. */
export function parseBatch(text) {
  const out = {};
  if (!text) return out;
  const clean = text.replace(/^```(?:jsonl|json)?/i, '').replace(/```\s*$/, '');
  // JSON array form
  const trimmed = clean.trim();
  if (trimmed.startsWith('[')) {
    try { for (const e of JSON.parse(fixLineBreaks(trimmed))) { const n = normaliseEntry(e); if (n) out[n.id] = n; } } catch { /* not an array after all */ }
    if (Object.keys(out).length) return out;
  }
  // JSON Lines (an entry may continue on the following lines when the model wrote real line breaks)
  let buf = null;
  const flush = () => {
    if (buf === null) return;
    let o = tryParse(buf);
    if (!o) { const frag = braceSlice(buf, 0); if (frag) o = tryParse(frag); }
    const e = normaliseEntry(o);
    if (e) out[e.id] = e;
    buf = null;
  };
  for (const raw of clean.split('\n')) {
    const line = raw.trim();
    if (line.startsWith('{')) { flush(); buf = line; }
    else if (buf !== null) buf += '\n' + line;
    else continue;
    const o = tryParse(buf);
    if (o) { const e = normaliseEntry(o); if (e) out[e.id] = e; buf = null; }
  }
  flush();
  if (Object.keys(out).length) return out;
  // single object form: { "id": {...}, "id": {...} }
  const start = clean.indexOf('{');
  if (start < 0) return out;
  const body = clean.slice(start);
  try { const o = JSON.parse(body); for (const e of Object.values(o)) { const n = normaliseEntry({ id: Object.keys(o).find((k) => o[k] === e), ...e }); if (n) out[n.id] = n; } return out; } catch { /* salvage */ }
  for (const m of body.matchAll(/"(\d+)"\s*:\s*\{/g)) {
    const frag = braceSlice(body, m.index + m[0].length - 1);
    if (!frag) continue;
    try { const v = JSON.parse(repair(frag)); const e = normaliseEntry({ id: m[1], ...v }); if (e) out[e.id] = e; } catch { /* skip */ }
  }
  return out;
}

// ------------------------------------------------------------------------------- quality gate
/** Persian / Arabic-Indic digits and quote variants are written back as Western digits / straight quotes. */
const DIGITS = { '\u0660': '0', '\u0661': '1', '\u0662': '2', '\u0663': '3', '\u0664': '4', '\u0665': '5', '\u0666': '6', '\u0667': '7', '\u0668': '8', '\u0669': '9', '\u06f0': '0', '\u06f1': '1', '\u06f2': '2', '\u06f3': '3', '\u06f4': '4', '\u06f5': '5', '\u06f6': '6', '\u06f7': '7', '\u06f8': '8', '\u06f9': '9' };
export const normaliseText = (s) => String(s ?? '').replace(/[\u0660-\u0669\u06f0-\u06f9]/g, (d) => DIGITS[d]).replace(/[\u201c\u201d]|''/g, '"').replace(/\u0640/g, '').replace(/[ \t]+/g, ' ').trim();

const numbers = (s) => (String(s).match(/\d[\d,]*/g) || []);
const NUMBER_WORDS = {
  100: ['صد', 'مائة', 'مئة', 'یکصد'], 200: ['دویست', 'مائتین', 'مئتین', 'دومائة'], 300: ['سیصد', 'ثلاثمائة', 'ثلاثمئة'],
  400: ['چهارصد', 'أربعمائة', 'أربعمئة'], 500: ['پانصد', 'خمسمائة', 'خمسمئة', 'پنجصد'], 600: ['ششصد', 'ستمائة', 'ستمئة', 'شش‌صد'],
  700: ['هفتصد', 'سبعمائة', 'سبعمئة', 'هفت‌صد'], 800: ['هشتصد', 'ثمانمائة', 'ثمانمئة', 'هشت‌صد'], 900: ['نهصد', 'تسعمائة', 'تسعمئة', 'نه‌صد'],
  1000: ['هزار', 'ألف', 'الف', 'یک هزار'], 2000: ['دو هزار', 'ألفين', 'الفين'], 3000: ['سه هزار', 'ثلاثة آلاف'],
  1: ['یک', 'یکی', 'واحد', 'واحدة'], 2: ['دو', 'اثنان', 'اثنين', 'اثنتان', 'اثنتين'], 3: ['سه', 'ثلاثة', 'ثلاث'], 4: ['چهار', 'أربعة', 'أربع'], 5: ['پنج', 'خمسة', 'خمس'], 6: ['شش', 'ستة', 'ست'], 7: ['هفت', 'سبعة', 'سبع'], 8: ['هشت', 'ثمانية', 'ثمان'], 9: ['نه', 'تسعة', 'تسع'], 10: ['ده', 'عشرة', 'عشر'] };

/** Returns null when the translation is acceptable, otherwise the reason. */
function translationProblem(card, t) {
  if (!t || typeof t.name !== 'string' || typeof t.desc !== 'string') return 'missing fields';
  const name = t.name.trim(), desc = t.desc.trim();
  if (!name || !desc) return 'empty';
  const src = String(card.desc || '');
  if (src.length > 60) {
    if (desc.length < src.length * 0.35) return `too short (${desc.length} vs ${src.length})`;
    if (desc.length > src.length * 3.2) return `too long (${desc.length} vs ${src.length})`;
    if (desc === src) return 'not translated';
  }
  const inText = numbers(desc);
  for (const n of numbers(src)) {
    const v = +n.replace(/,/g, '');
    if (inText.some((m) => m === n || m.replace(/,/g, '') === n.replace(/,/g, ''))) continue;
    if (NUMBER_WORDS[v] && NUMBER_WORDS[v].some((w) => new RegExp(`(^|[^\\u0600-\\u06FF])${w}([^\\u0600-\\u06FF]|$)`).test(desc))) continue; // written as a word
    if (v <= 3) continue; // small counts are usually phrased naturally; not evidence of a bad translation
    return `number ${n} missing`;
  }
  if (/[\u0600-\u06FF]/.test(desc) === false) return 'no Persian/Arabic letters';
  if (/^[a-z]+( [a-z]+)*$/i.test(desc) && desc.split(/\s+/).length > 12) return 'English left over';
  return null;
}

/** What the model echoed as the English name (for the debug log). */
export const echoOf = (e) => (e?.en === undefined ? ' (no entry)' : ` (echo ${JSON.stringify(e.en).slice(0, 60)})`);

/** Validates one card's entry. Returns { fa, ar } or { problem }. */
export function acceptEntry(card, e) {
  if (typeof e?.en !== 'string' || plainName(e.en).toLowerCase() !== plainName(card.name).toLowerCase()) return { problem: 'name echo mismatch' };
  const clean = (lang) => (e[lang] && typeof e[lang] === 'object' && typeof e[lang].name === 'string' && typeof e[lang].desc === 'string' ? { name: normaliseText(e[lang].name).replace(/^[\"\x27]+|[\"\x27]+$/g, "").trim(), desc: normaliseText(e[lang].desc) } : null);
  const fa = clean('fa'), ar = clean('ar');
  const p = translationProblem(card, fa) || translationProblem(card, ar);
  return p ? { problem: p } : { fa, ar };
}

// ------------------------------------------------------------------------------- batching & order
/** Priority: cards players meet most often first - effect cards before flavor text, reprints (sets) as the popularity signal. */
export function priorityOrder(cards, { setsOf, hasLogic }) {
  const score = (c) => (hasLogic(c.id) ? 1_000_000 : 0) + Math.min(setsOf(c.id) || 0, 60) * 1_000;
  return [...cards].sort((a, b) => score(b) - score(a) || String(a.archetype || '').localeCompare(String(b.archetype || '')) || (a.desc || '').length - (b.desc || '').length);
}

/** Greedy batches by source length: up to `budget` characters of English, at most `maxCards` cards. */
export function makeBatches(sorted, budget, maxCards) {
  const batches = [];
  let cur = [], curChars = 0;
  for (const c of sorted) {
    const len = (c.desc || '').length + (c.name || '').length + 16;
    if (cur.length && (curChars + len > budget || cur.length >= maxCards)) { batches.push(cur); cur = []; curChars = 0; }
    cur.push(c); curChars += len;
  }
  if (cur.length) batches.push(cur);
  return batches;
}
