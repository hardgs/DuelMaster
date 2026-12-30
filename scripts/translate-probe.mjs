// Debug helper: send ONE translation request for the given card ids and save the raw model answer, so a
// batch that yields "no entry" rejections can be inspected.
//
//   node scripts/translate-probe.mjs 38811586,76909279,80163754        # raw answer -> /tmp/translate-probe.txt
//   node scripts/translate-probe.mjs --ids-from /tmp/ids.txt            # one id per line
//   TRANSLATE_DEBUG=1 node scripts/translate-probe.mjs 38811586,...      # also print the parse result per card
import { readFileSync, writeFileSync } from 'fs';

import { fileURLToPath } from 'url';
const root = fileURLToPath(new URL('../', import.meta.url));
import { createClient, buildMessages, buildGlossary, parseBatch, acceptEntry } from './translate-lib.mjs';

const args = process.argv.slice(2);
const DATA = fileURLToPath(new URL('../src/game/card-data.json', import.meta.url));
const all = JSON.parse(readFileSync(DATA, 'utf8')).data;
const byId = new Map(all.map((c) => [String(c.id), c]));

let ids = [];
if (args[0] === '--ids-from') ids = readFileSync(args[1], 'utf8').split(/[\s,]+/).map((s) => s.trim()).filter((s) => /^\d+$/.test(s));
else ids = (args.join(',').split(',').map((s) => s.trim()).filter((s) => /^\d+$/.test(s)));
const batch = ids.map((id) => byId.get(id)).filter(Boolean);
if (!batch.length) { console.log('no cards for', ids); process.exit(1); }
console.log(`${batch.length} cards, ${batch.reduce((n, c) => n + (c.desc || '').length, 0)} desc chars`);

const chat = await createClient();
let glossary = '';
if (process.env.TRANSLATE_GLOSSARY) {
  // references: already translated cards of the same archetypes (main store + b store)
  const stores = ['card-translations.json', 'card-translations-b.json'].map((f) => { try { return JSON.parse(readFileSync(root + 'scripts/' + f, 'utf8')); } catch { return { fa: {}, ar: {} }; } });
  const byArch = new Map(); for (const c of all) if (c.archetype) (byArch.get(c.archetype) || byArch.set(c.archetype, []).get(c.archetype)).push(c);
  const name = (lang, id) => stores.map((st) => st[lang]?.[id]?.name).find(Boolean);
  glossary = buildGlossary(batch, (arch, b) => (byArch.get(arch) || []).filter((c) => !b.includes(c) && name('fa', c.id) && name('ar', c.id)).map((c) => ({ name: c.name, fa: name('fa', c.id), ar: name('ar', c.id) })));
  console.log('glossary lines:', glossary.split('\n').length);
}
const res = await chat(buildMessages(batch, glossary), { max_tokens: Number(process.env.TRANSLATE_MAXTOKENS || 16000) });
writeFileSync('/tmp/translate-probe.txt', res.text);
writeFileSync('/tmp/translate-probe-messages.json', JSON.stringify(buildMessages(batch)));
console.log(`finish=${res.finish} out=${res.usage?.completion_tokens} tok, chars=${res.text.length}, saved to /tmp/translate-probe.txt`);

const parsed = parseBatch(res.text);
console.log(`parsed entries: ${Object.keys(parsed).length}`);
if (process.env.TRANSLATE_DEBUG) {
  for (const c of batch) {
    const e = parsed[String(c.id)];
    const r = acceptEntry(c, e);
    console.log(`${r.fa ? 'ok    ' : 'REJECT'} ${c.id} ${c.name}${r.fa ? '' : `: ${r.problem}${e?.en !== undefined ? ` (echo ${JSON.stringify(e.en).slice(0, 50)})` : ' (no entry)'}`}`);
  }
}
