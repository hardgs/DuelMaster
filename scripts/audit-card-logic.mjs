// Audits card scripts against their printed card text.
//   node scripts/audit-card-logic.mjs        # summary + sample failures
//   node scripts/audit-card-logic.mjs --json # machine-readable summary
// For every effect card it checks that operations/facts mentioned in the printed text
// are represented in lua/cards/<id>.lua (draw, damage, destroy, banish, search, summon,
// negate, stat changes, protections, FLIP, targets, costs, limits, triggers...).
import { readFileSync, existsSync } from 'fs';
import { resolve, join } from 'path';
import { PROJECT_ROOT } from '../src/config.js';

const DATA = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-data.json'), 'utf8')).data;
const POOL = JSON.parse(readFileSync(resolve(PROJECT_ROOT, 'src/game/card-pool.json'), 'utf8')).cards;
const poolIds = new Set(POOL.map((c) => c.id));
const cards = DATA.filter((c) => poolIds.has(c.id));
const LUA_DIR = resolve(PROJECT_ROOT, 'lua/cards');
const isVanilla = (c) => c.frameType === 'normal' || c.frameType === 'normal_pendulum';

// Each check: [name, text test, script test]. The text test means "the card text promises this".
const CHECKS = [
  ['draw', (d) => /\bdraw\s+\d+\s+cards?\b|\bdraw cards? equal to\b/i.test(d), (s) => /op\s*=\s*"draw"|g:draw\(/.test(s)],
  ['damage', (d) => /(?:inflict(?:s)?|deal(?:s)?)\s+\d+\s+(?:points of\s+)?damage|\btakes?\s+\d+\s+damage/i.test(d), (s) => /op\s*=\s*"damage"|g:damage\(/.test(s)],
  ['heal', (d) => /(?:gain(?:s)?|increase(?:s)?|recover(?:s)?)[^.]*life points/i.test(d), (s) => /op\s*=\s*"heal"|g:heal\(|op\s*=\s*"setLp"/.test(s)],
  ['destroy', (d) => /\bdestroy\b(?!ed)/i.test(d) && !/cannot be destroyed|not be destroyed/i.test(d.replace(/\bdestroy\b(?!ed)[^.]*/i, '')), (s) => /op\s*=\s*"destroy"|g:destroy\(/.test(s)],
  ['banish', (d) => /\bbanish\b/i.test(d), (s) => /op\s*=\s*"banish"|g:banish\(/.test(s)],
  ['search', (d) => /\badd\b[^.]*\bto (?:your|the|their) hand\b/i.test(d), (s) => /op\s*=\s*"add"|op\s*=\s*"toHand"|g:toHand\(/.test(s)],
  ['summon', (d) => /\bSpecial Summon\b/i.test(d), (s) => /op\s*=\s*"summon"|specialSummon/.test(s)],
  ['negate', (d) => /\bnegate\b/i.test(d), (s) => /negate|negated_effects/.test(s)],
  ['stat', (d) => /(?:gains?|loses?|gain|lose)\s+\d+\s+(?:points of\s+)?atk|\bATK\s+(?:becomes?|is)\s+\d+/i.test(d), (s) => /op\s*=\s*"stat"|op\s*=\s*"setStat"|modifyStat|stat\s*=|atk\s*=/.test(s)],
  ['flip', (d) => /^FLIP:/im.test(d), (s) => /event\s*=\s*"flipped"/.test(s)],
  ['protection', (d) => /cannot be destroyed by (?:battle|card effects)|cannot be targeted|cannot attack/i.test(d), (s) => /cannot_be_targeted|indestructible|cannot_attack|direct_attack/.test(s)],
  ['target', (d) => /\btarget (?:up to )?\d|\btarget up to\b/i.test(d), (s) => /\btarget\s*=|selectTargets/.test(s)],
  ['cost', (d) => /\b(?:Tribute|Discard|discard|Pay|pay|Detach)\b[^.;]*;|\bYou can (?:Tribute|discard|pay|banish|send) (?:1|this card|a|an|\d+)[^.;]*(?:;|\bto\b)/i.test(d), (s) => /cost\s*=|kit\.pay\(|g:selectCards/.test(s)],
  ['trigger', (d) => /^\s*(?:When|If|Once per turn, (?:when|if|during)|After|At the|Each time)\b/im.test(d), (s) => /\bevent\s*=|c:trigger\{/.test(s)],
  ['once', (d) => /once per turn/i.test(d), (s) => /limit\s*=/.test(s)],
  ['toDeck', (d) => /(?:return|shuffle|place)[^.]*(?:Deck|deck)\b/i.test(d) && !/from your Deck|from the Deck/i.test(d), (s) => /op\s*=\s*"toDeck"|toDeck\(/.test(s)],
  ['returnHand', (d) => /return[^.]*to (?:the|your|their|its owner's) hand/i.test(d), (s) => /op\s*=\s*"toHand"|g:toHand\(/.test(s)],
  ['sendGrave', (d) => /send[^.]*to the (?:GY|Graveyard)/i.test(d), (s) => /op\s*=\s*"toGrave"|g:sendToGrave\(/.test(s)],
  ['directAttack', (d) => /attack (?:your opponent(?:'s Life Points)? )?directly/i.test(d), (s) => /direct_attack/.test(s)],
  ['piercing', (d) => /piercing battle damage/i.test(d), (s) => /piercing/.test(s)],
  ['mill', (d) => /send the top \d+ cards? of your Deck/i.test(d), (s) => /op\s*=\s*"mill"|g:mill\(/.test(s)],
];

export function auditScript(card, src) {
  const desc = String(card.desc || '');
  const missing = [];
  const hit = [];
  for (const [name, textTest, scriptTest] of CHECKS) {
    if (!textTest(desc)) continue;
    if (scriptTest(src || '')) hit.push(name);
    else missing.push(name);
  }
  return { required: hit.length + missing.length, hit, missing, score: hit.length };
}

export function auditAll() {
  const out = { cards: 0, vanilla: 0, missingScript: 0, required: 0, hit: 0, missingByCheck: {}, cardsWithMissing: [], cardRows: [] };
  for (const card of cards) {
    if (isVanilla(card)) { out.vanilla++; continue; }
    out.cards++;
    const p = join(LUA_DIR, `${card.id}.lua`);
    const src = existsSync(p) ? readFileSync(p, 'utf8') : '';
    if (!src) { out.missingScript++; out.missingByCheck.noscript = (out.missingByCheck.noscript || 0) + 1; continue; }
    const r = auditScript(card, src);
    out.required += r.required;
    out.hit += r.score;
    for (const m of r.missing) out.missingByCheck[m] = (out.missingByCheck[m] || 0) + 1;
    if (r.missing.length) {
      out.cardsWithMissing.push({ id: card.id, name: card.name, missing: r.missing, type: card.humanReadableCardType });
      out.cardRows.push({ id: card.id, score: r.score, required: r.required });
    } else {
      out.cardRows.push({ id: card.id, score: r.score, required: r.required });
    }
  }
  return out;
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const res = auditAll();
  if (process.argv.includes('--json')) {
    console.log(JSON.stringify({ cards: res.cards, vanilla: res.vanilla, missingScript: res.missingScript, required: res.required, hit: res.hit, pct: res.required ? +(100 * res.hit / res.required).toFixed(1) : 0, missingByCheck: res.missingByCheck }, null, 2));
  } else {
    console.log(`Audited ${res.cards} effect cards (${res.vanilla} vanilla). Scripts missing: ${res.missingScript}`);
    console.log(`Logic checks passed: ${res.hit}/${res.required} (${res.required ? (100 * res.hit / res.required).toFixed(1) : 0}%)`);
    console.log('Missing by check:');
    for (const [k, v] of Object.entries(res.missingByCheck).sort((a, b) => b[1] - a[1])) console.log(`  ${k.padEnd(14)} ${v}`);
    console.log(`\nCards with at least one missing check: ${res.cardsWithMissing.length}`);
    for (const c of res.cardsWithMissing.slice(0, 25)) console.log(`  ${c.id} ${c.name} [${c.type}]: ${c.missing.join(', ')}`);
  }
}
