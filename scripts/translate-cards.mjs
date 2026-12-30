// Translate the 500-card pool metadata (name + desc) into Persian & Arabic
// using the z-ai LLM. Resumable: partial results are saved after every batch.
import ZAI from 'z-ai-web-dev-sdk';
import { readFileSync, writeFileSync, existsSync } from 'fs';

const DATA = new URL('../src/game/card-data.json', import.meta.url).pathname;
const OUT = new URL('./card-translations.json', import.meta.url).pathname;
const SPECIAL = new URL('../public/js/cards-i18n.js', import.meta.url).pathname;
const BATCH = 8;
const CONCURRENCY = 1;
const BATCH_DELAY = 4000;

// cards already hand-translated (special scripted cards) — keep those
const specialIds = [...SPECIAL.matchAll(/^\s{4}(\d+):\s\{ name:/gm)].map((m) => Number(m[1]));
const all = JSON.parse(readFileSync(DATA, 'utf8')).data;
const todo = all.filter((c) => !specialIds.includes(Number(c.id)));

const done = existsSync(OUT) ? JSON.parse(readFileSync(OUT, 'utf8')) : { fa: {}, ar: {} };
const need = todo.filter((c) => !done.fa[c.id] || !done.ar[c.id]);
console.log(`cards total=${all.length} special=${specialIds.length} todo=${todo.length} fetched=${Object.keys(done.fa).length} remaining=${need.length}`);

const SYSTEM = `You are a professional Yu-Gi-Oh! trading card game localizer.
Translate English card names and card effect texts into BOTH Persian (Farsi) and Arabic.
Rules:
- Output STRICT JSON only, no markdown fences, no commentary.
- Schema: { "<cardId>": { "fa": {"name":"...", "desc":"..."}, "ar": {"name":"...", "desc":"..."} } }
- Keep game tokens as-is: ATK, DEF, LP, Xyz, Fusion, Synchro, Link, Pendulum.
- Keep numbers as Western digits (1500, 800) inside Persian/Arabic text.
- Preserve line breaks (\\n) in desc exactly where they appear.
- Names: translate the meaning (official-style Persian/Arabic card names), max ~6 words.
- desc: translate the full effect/rules text faithfully and compactly (under 400 characters).
- If the first line of desc is a summoning condition (e.g. "2 Level 4 monsters"), translate it too.`;

// lenient salvage: extract complete per-card objects even from truncated output
function salvage(text, ids) {
  const out = {};
  for (const id of ids) {
    const key = String(id);
    const start = text.indexOf(`"${key}"`);
    if (start < 0) continue;
    // walk forward to the matching closing brace of this entry
    let depth = 0, inStr = false, esc = false, end = -1;
    for (let i = text.indexOf('{', start); i < text.length; i++) {
      const ch = text[i];
      if (esc) { esc = false; continue; }
      if (ch === '\\') { esc = true; continue; }
      if (ch === '"') inStr = !inStr;
      if (inStr) continue;
      if (ch === '{') depth++;
      if (ch === '}') { depth--; if (depth === 0) { end = i + 1; break; } }
    }
    if (end < 0) continue;
    try { out[key] = JSON.parse(text.slice(start, end).slice(text.slice(start, end).indexOf('{'), end)); } catch { /* skip */ }
  }
  return out;
}

function chunk(arr, n) {
  const out = [];
  for (let i = 0; i < arr.length; i += n) out.push(arr.slice(i, i + n));
  return out;
}

let zai;
try { zai = await ZAI.create(); } catch (e) { console.error('ZAI.create failed:', e.message); process.exit(1); }

async function translateBatch(batch) {
  const payload = batch.map((c) => ({ id: String(c.id), name: c.name, desc: String(c.desc || '').slice(0, 500) }));
  const userMsg = `Translate these Yu-Gi-Oh! cards to Persian (fa) and Arabic (ar). Return STRICT JSON only.\n${JSON.stringify(payload)}`;
  for (let attempt = 1; attempt <= 5; attempt++) {
    try {
      const completion = await zai.chat.completions.create({
        messages: [
          { role: 'assistant', content: SYSTEM },
          { role: 'user', content: userMsg },
        ],
        thinking: { type: 'disabled' },
      });
      let text = (completion.choices[0]?.message?.content || '').trim();
      text = text.replace(/^```(?:json)?/i, '').replace(/```\s*$/, '').trim();
      let parsed;
      try { parsed = JSON.parse(text); } catch { parsed = salvage(text, batch.map((c) => c.id)); }
      let got = 0;
      for (const c of batch) {
        const e = parsed[c.id] || parsed[String(c.id)];
        if (e?.fa?.name && e?.fa?.desc && e?.ar?.name && e?.ar?.desc) {
          done.fa[c.id] = { name: String(e.fa.name), desc: String(e.fa.desc) };
          done.ar[c.id] = { name: String(e.ar.name), desc: String(e.ar.desc) };
          got++;
        }
      }
      if (got === 0) throw new Error('no entries parsed');
      return got;
    } catch (err) {
      console.log(`  attempt ${attempt} failed: ${err.message.slice(0, 90)}`);
      const wait = /429/.test(err.message) ? 15000 : 1200 * attempt;
      await new Promise((r) => setTimeout(r, wait));
    }
  }
  return 0;
}

const batches = chunk(need, BATCH);
console.log(`batches: ${batches.length} (concurrency ${CONCURRENCY})`);

let ok = 0, idx = 0;
async function worker(wid) {
  while (idx < batches.length) {
    const i = idx++;
    const got = await translateBatch(batches[i]);
    ok += got;
    writeFileSync(OUT, JSON.stringify(done));
    await new Promise((r) => setTimeout(r, BATCH_DELAY));
    console.log(`w${wid} batch ${i + 1}/${batches.length} +${got} total=${ok}`);
  }
}
await Promise.all(Array.from({ length: CONCURRENCY }, (_, w) => worker(w + 1)));
writeFileSync(OUT, JSON.stringify(done));

const miss = todo.filter((c) => !done.fa[c.id] || !done.ar[c.id]).map((c) => c.id);
console.log(`DONE. translated=${Object.keys(done.fa).length}/${todo.length} missing=${miss.length} [${miss.slice(0, 30).join(',')}]`);
