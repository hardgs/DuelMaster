// Card selectors: a noun phrase from a card text -> { who, where, kind, ...filters } and amounts.

import { num } from './text.mjs';

export const RACES = ['Beast-Warrior', 'Winged Beast', 'Sea Serpent', 'Divine-Beast', 'Creator God', 'Warrior', 'Spellcaster', 'Dragon', 'Zombie', 'Machine', 'Fiend', 'Fairy', 'Beast', 'Insect', 'Plant', 'Rock', 'Pyro', 'Thunder', 'Aqua', 'Fish', 'Dinosaur', 'Reptile', 'Cyberse', 'Wyrm', 'Psychic', 'Illusion'];
export const ATTRS = ['DARK', 'LIGHT', 'EARTH', 'WATER', 'FIRE', 'WIND', 'DIVINE'];

/**
 * Parses a noun phrase into a card filter + placement.
 * e.g. 'face-up Dragon monsters your opponent controls with 1500 or less ATK'
 * who: 'me' | 'opponent' | 'both'   where: 'monster' | 'spelltrap' | 'field' | 'hand' | 'deck' | 'extra' | 'grave' | 'banished'
 */
export function parseSpec(phrase) {
  const f = { where: 'field', who: 'both', kind: 'monster' };
  const p = ' ' + String(phrase).toLowerCase().replace(/[.,;:]$/, '').replace(/(\w+)-type\b/g, '$1').trim() + ' ';
  const withoutOpp = p.replace(/your opponent'?s?|the opponent'?s?/g, ' ');
  const opp = /\bopponent'?s?\b/.test(p);
  const me = /\b(?:you|your)\b/.test(withoutOpp);
  if (/\beither\b|\bboth players\b|\byour or your opponent'?s\b/.test(p)) f.who = 'both';
  else if (opp && !me) f.who = 'opponent';
  else if (me) f.who = 'me';

  if (/\b(?:in|from) (?:your |the )?hand\b/.test(p)) f.where = 'hand';
  else if (/\bextra deck\b/.test(p)) f.where = 'extra';
  else if (/\b(?:from|in) (?:the top of )?(?:your |the )?deck\b|\btop of (?:the|your) deck\b/.test(p)) f.where = 'deck';
  else if (/\b(?:gy|graveyard)\b/.test(p)) f.where = 'grave';
  else if (/\bbanished\b|\bremoved from play\b/.test(p)) f.where = 'banished';
  else if (/\bspell\/trap|\bspell or trap|\bspell & trap/i.test(p)) { f.where = 'spelltrap'; f.kind = 'spelltrap'; }
  else if (/\bspell(?: card)?s?\b/.test(p)) { f.kind = 'spell'; if (f.where === 'field') f.where = 'spelltrap'; }
  else if (/\btrap(?: card)?s?\b/.test(p)) { f.kind = 'trap'; if (f.where === 'field') f.where = 'spelltrap'; }
  else if (/\bmonsters?\b|\b(?:level|rank)\s+\d/.test(p) || RACES.some((r) => p.includes(' ' + r.toLowerCase() + ' '))) f.kind = 'monster';
  else f.kind = 'any';

  if (/\bface-up\b/.test(p)) f.faceUp = true;
  if (/\bface-down\b/.test(p)) f.faceUp = false;
  if (/\battack position\b/.test(p)) f.pos = 'attack';
  if (/\bdefense position\b/.test(p)) f.pos = 'defense';
  for (const r of RACES) if (p.includes(' ' + r.toLowerCase() + ' ')) f.race = r;
  for (const a of ATTRS) if (new RegExp('\\b' + a.toLowerCase() + '\\b').test(p)) f.attribute = a;

  const q = /"([^"]+)"/.exec(phrase);
  if (q) f.names = [q[1].toLowerCase()];
  const ex = /\bexcept\s+(?:"([^"]+)"|([\w][\w \-']*))/i.exec(phrase);
  if (ex) f.exclude = (ex[1] || ex[2]).toLowerCase().trim();
  const scale = /\bscale\s+(\d+)\b/i.exec(phrase);
  if (scale) f.scale = +scale[1];

  let m;
  if ((m = /\blevel\s+(\d+)\s+or (?:lower|less|below)/.exec(p))) f.levelMax = +m[1];
  else if ((m = /\blevel\s+(\d+)\s+or (?:higher|more)/.exec(p))) f.levelMin = +m[1];
  else if ((m = /\b(?:level|rank)\s+(\d+)\b/.exec(p))) f.level = +m[1];
  if ((m = /\b(?:with\s+)?(\d[\d,]*)\s+or (?:less|lower|fewer)\s+(?:atk|attack)/.exec(p)) || (m = /\b(\d[\d,]*)\s+atk or (?:less|lower)/.exec(p))) f.atkMax = +m[1].replace(/,/g, '');
  else if ((m = /\b(?:with\s+)?(\d[\d,]*)\s+or (?:more|higher)\s+(?:atk|attack)/.exec(p)) || (m = /\b(\d[\d,]*)\s+atk or (?:more|higher)/.exec(p))) f.atkMin = +m[1].replace(/,/g, '');
  else if ((m = /\b(?:original\s+)?atk\s+(?:of\s+)?(\d[\d,]*)\b/.exec(p)) || (m = /\bwith\s+(\d[\d,]*)\s+atk\b/.exec(p))) f.atk = +m[1].replace(/,/g, '');

  if (/\bnormal monster/.test(p)) f.isNormal = true;
  if (/\beffect monster/.test(p)) f.isEffect = true;
  if (/\bnon-tuner\b/.test(p)) f.nonTuner = true;
  else if (/\btuner\b/.test(p)) f.typeInc = 'Tuner';
  if (/\bpendulum monster/.test(p)) f.typeInc = 'Pendulum';
  if (/\bfusion monster/.test(p)) f.isFusion = true;
  if (/\bsynchro monster/.test(p)) f.isSynchro = true;
  if (/\bxyz monster/.test(p)) f.isXyz = true;
  if (/\blink monster/.test(p)) f.isLink = true;
  if (/\britual monster/.test(p)) f.isRitual = true;
  if (/\btoken(?:s)?\b/.test(p)) f.isToken = true;
  return f;
}

/** "1 monster", "up to 2 cards", "any number of monsters", "all monsters", "2 or more" -> {min, max, all?} */
export function parseCount(p) {
  let m;
  // stat thresholds ("1000 or less ATK", "Level 4 or higher") are not amounts
  p = p.replace(/\b\d[\d,]*\s+or (?:less|more|lower|higher|fewer)\s+(?:atk|def|attack|defense)/g, '').replace(/\bwith \d[\d,]*\s+(?:atk|def)\b/g, '').replace(/\b(?:level|rank) \d+\b/g, '');
  if (/\ball\b|\bevery\b|\bthe (?:entire|whole)\b/.test(p)) return { min: 1, max: 99, all: true };
  if ((m = /\bup to (\d+|one|two|three|four|five|six)\b/.exec(p))) return { min: 0, max: num(m[1]) };
  if ((m = /\bany number of\b/.exec(p))) return { min: 1, max: 99 };
  if ((m = /\b(\d+|one|two|three|four|five|six)\s+or (?:more|fewer|less)/.exec(p))) return { min: num(m[1]), max: 99, minOnly: true };
  if ((m = /\b(\d+|one|two|three|four|five|six)\b/.exec(p))) { const n = num(m[1]); return { min: n, max: n }; }
  return { min: 1, max: 1 };
}

/** True when the phrase only refers to cards already chosen (it / that target / them / those monsters). */
export const isPronoun = (p) => /^(?:it|that target|that card|that monster|them|those (?:cards|monsters|targets)|they|the (?:target|equipped monster)s?)\b/.test(p.trim());
