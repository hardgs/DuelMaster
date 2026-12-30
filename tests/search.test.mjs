// Card search in Persian / Arabic: the server searches the translated card names (table card_names) with the
// same filters and pagination as the English search.      npm run test:search
import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync, readFileSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';
import { fileURLToPath } from 'url';

process.env.DB_PATH = join(mkdtempSync(join(tmpdir(), 'dm-search-')), 'search.db');
const init = await import('../src/database/init.js');
const queries = await import('../src/database/queries.js');
const { normalizeName } = await import('../src/database/name-normalize.js');
const { syncCardNames } = await import('../src/database/import-cards.js');
await init.initializeDatabase();

const names = JSON.parse(readFileSync(fileURLToPath(new URL('../src/game/card-names-i18n.json', import.meta.url)), 'utf8'));
const normHas = (lang, id, q) => normalizeName(names[lang][id]).includes(q);

test('normalizeName folds Persian/Arabic spelling variants', () => {
  assert.equal(normalizeName('\u0627\u0698\u062f\u0627\u06cc\u200c\u0622\u0628\u06cc'), '\u0627\u0698\u062f\u0627\u06cc \u0627\u0628\u06cc'); // ZWNJ -> space, alef with madda -> alef
  assert.equal(normalizeName('\u062a\u0646\u064a\u0646'), '\u062a\u0646\u06cc\u0646'); // Arabic yeh -> Persian yeh
  assert.equal(normalizeName('\u0623\u062d\u0645\u062f'), '\u0627\u062d\u0645\u062f'); // alef variants
  assert.equal(normalizeName('\u0643\u0628\u064a\u0631'), '\u06a9\u0628\u06cc\u0631'); // kaf -> keheh
  assert.equal(normalizeName('\u064a\u064e\u0643\u0652\u062a\u064f\u0628'), '\u06cc\u06a9\u062a\u0628'); // diacritics dropped
  assert.equal(normalizeName('  Blue-Eyes  '), 'blue-eyes');
});

test('English search is unchanged', async () => {
  const cards = await queries.searchCards({ q: 'Blue-Eyes', limit: 10 });
  const total = await queries.countSearchCards({ q: 'Blue-Eyes' });
  assert.ok(cards.length === 10 && total > 10, `expected many Blue-Eyes cards, got ${cards.length}/${total}`);
  for (const c of cards) assert.ok(/blue-eyes/i.test(c.name));
});

test('Persian query finds translated names (fa)', async () => {
  assert.ok(Object.values(names.fa).some((n) => /اژدها/.test(n)), 'no translated dragon name in the test data');
  const cards = await queries.searchCards({ q: 'اژدها', lang: 'fa', limit: 100 });
  const total = await queries.countSearchCards({ q: 'اژدها', lang: 'fa' });
  assert.ok(total > 0 && cards.length === Math.min(total, 100));
  for (const c of cards) assert.ok(normHas('fa', c.id, 'اژدها') || /اژدها/.test(c.name), c.name);
});

test('Arabic spelling variants of the query give the same results', async () => {
  // a Persian name typed with the Arabic yeh must match the same cards
  const sample = Object.values(names.fa).find((n) => n.includes('\u06cc'));
  assert.ok(sample, 'no translated name with a Persian yeh');
  const word = sample.split(/\s+/).find((w) => w.includes('\u06cc'));
  const a = await queries.countSearchCards({ q: word, lang: 'fa' });
  const b = await queries.countSearchCards({ q: word.replace(/\u06cc/g, '\u064a'), lang: 'fa' });
  assert.ok(a > 0 && a === b, `yeh variants differ: ${a} vs ${b}`);
  const white = Object.values(names.fa).find((n) => /\u0633\u0641\u06cc\u062f/.test(normalizeName(n))); // "sefid" = white
  assert.ok(white, 'no translated name with a Persian yeh word');
  const w = white.split(/\s+/).find((x) => x.includes('\u06cc'));
  assert.equal(await queries.countSearchCards({ q: w.replace(/\u06cc/g, '\u064a').replace(/\u0627/g, '\u0623'), lang: 'fa' }), await queries.countSearchCards({ q: w, lang: 'fa' }));
});

test('Persian input in English mode searches both translated languages', async () => {
  const arName = Object.values(names.ar).find((n) => normalizeName(n).includes('\u062a\u0646\u06cc\u0646')); // "tanin" = dragon
  assert.ok(arName, 'no Arabic dragon name in the test data');
  const word = arName.split(/\s+/).find((x) => x.includes('\u062a\u0646\u06cc\u0646'));
  const both = await queries.countSearchCards({ q: word }); // no lang
  const ar = await queries.countSearchCards({ q: word, lang: 'ar' });
  const fa = await queries.countSearchCards({ q: word, lang: 'fa' });
  assert.ok(ar > 0 && both >= ar && both >= fa, `ar ${ar}, fa ${fa}, both ${both}`);
});

test('translated search keeps the other filters and pagination', async () => {
  const cards = await queries.searchCards({ q: 'اژدها', lang: 'fa', type: 'Monster', limit: 5, offset: 0 });
  assert.ok(cards.length > 0 && cards.length <= 5);
  for (const c of cards) assert.ok(/Monster/.test(c.type), c.type);
  const page2 = await queries.searchCards({ q: 'اژدها', lang: 'fa', type: 'Monster', limit: 5, offset: 5 });
  for (const c of page2) assert.ok(!cards.some((x) => x.id === c.id), 'page 2 repeats page 1');
});

test('syncCardNames is idempotent', () => {
  const count = () => init.getDbInstance().exec('SELECT COUNT(*) FROM card_names')[0].values[0][0];
  const before = count();
  syncCardNames(init.getDbInstance(), fileURLToPath(new URL('../src/game/card-names-i18n.json', import.meta.url)));
  assert.equal(count(), before);
  assert.ok(before >= Object.keys(names.fa).length);
});
