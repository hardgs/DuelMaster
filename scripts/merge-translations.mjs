// Merges translated cards from other translation stores into scripts/card-translations.json (ids that are
// missing in the main store only). Used after a second translator wrote its own store (TRANSLATE_OUT).
//   node scripts/merge-translations.mjs scripts/card-translations-b.json [more.json ...]
import { readFileSync, writeFileSync, renameSync, existsSync } from 'fs';
import { fileURLToPath } from 'url';

const MAIN = fileURLToPath(new URL('./card-translations.json', import.meta.url));
const main = existsSync(MAIN) ? JSON.parse(readFileSync(MAIN, 'utf8')) : { fa: {}, ar: {} };
main.fa ||= {}; main.ar ||= {};
let added = 0;
for (const file of process.argv.slice(2)) {
  const other = JSON.parse(readFileSync(file, 'utf8'));
  for (const lang of ['fa', 'ar']) {
    for (const [id, e] of Object.entries(other[lang] || {})) {
      if (e?.name && e?.desc && !main[lang][id]) { main[lang][id] = e; added++; }
    }
  }
}
writeFileSync(MAIN + '.tmp', JSON.stringify(main));
renameSync(MAIN + '.tmp', MAIN);
console.log(`merged ${added} entries into card-translations.json (fa ${Object.keys(main.fa).length}, ar ${Object.keys(main.ar).length})`);
