// Action clauses (what an effect DOES on resolution): "destroy it.", "draw 1 card.", "add 1 \"X\" monster from your Deck to your hand."
import { num } from './text.mjs';
import { parseSpec, parseCount, isPronoun } from './spec.mjs';

const N = '(\\d+|one|two|three|four|five|six|seven|eight|nine)';
const BIG = '(\\d[\\d,]*)';
const PRON = 'it|them|that target|that card|that monster|those (?:cards|monsters|targets)|they';
const TARGET = { t: 'target' };
const SELF = { t: 'self' };

/** "destroy all face-up monsters your opponent controls" -> a selector over existing cards */
function cardsSel(p, defWho = 'both') {
  const spec = parseSpec(p);
  const where = spec.where === 'field' ? (spec.kind === 'monster' ? 'monster' : spec.kind === 'any' ? 'field' : 'spelltrap') : spec.where;
  return { t: 'cards', who: spec.who === 'both' && defWho !== 'both' ? defWho : spec.who, where, filter: spec, n: parseCount(p) };
}

/** A search selector: cards matching a filter in a hidden zone (Deck / GY / Extra Deck / banished / hand). */
function searchSel(p, fallbackWhere) {
  const spec = parseSpec(p);
  const where = ['deck', 'extra', 'grave', 'banished', 'hand'].includes(spec.where) ? spec.where : fallbackWhere;
  return { t: 'search', who: spec.who, where, filter: spec, n: parseCount(p) };
}

const RULES = [
  // ---- negation
  [/^negate the activation,? and if you do, destroy (?:that card|it|the card)/, () => ({ op: 'negate', destroy: true })],
  [/^negate the activation,? and if you do, banish (?:that card|it)/, () => ({ op: 'negate', destroy: false, then: { op: 'banish', sel: { t: 'chainCard' } } })],
  [/^negate the (?:activation|effect)s?\b/, () => ({ op: 'negate', destroy: false })],
  [/^negate (?:the|that) attack|end the battle phase/, () => ({ op: 'negateAttack' })],
  [/^negate (?:that|its|the) effects?(?: of (?:that|the) (?:card|monster))?(?: until the end of (?:this|the) turn)?/, (m, p) => ({ op: 'addProp', sel: /of that|of the/.test(p) ? { t: 'chainCard' } : TARGET, prop: 'negated_effects', dur: 'end_turn' })],
  [/^destroy this card/, () => ({ op: 'destroy', sel: SELF })],
  [/^equip this card to (?:that target|it|the targeted monster)/, () => ({ op: 'equip', sel: TARGET })],
  [/^equip (?:that target|the targeted monster|it) to this card/, () => ({ op: 'equip', sel: TARGET })],
  [/^unequip this card and special summon it/, () => ({ op: 'summon', sel: SELF, pos: 'attack', unequip: true })],
  [/^change (?:its|that target'?s?|that monster'?s?) battle position/, () => ({ op: 'changePos', sel: TARGET, pos: 'toggle' })],
  [/^shuffle this card into (?:the|your) deck/, () => ({ op: 'toDeck', sel: SELF, pos: 'shuffle' })],
  [/^add this card to (?:your|the) hand/, () => ({ op: 'toHand', sel: SELF })],
  [/^(?:change|switch) this card to (?:face-down defense position|defense position|attack position)/, (m, p) => ({ op: 'changePos', sel: SELF, pos: /face-down/.test(p) ? 'facedown' : /defense/.test(p) ? 'defense' : 'attack' })],
  [/^return this card to (?:the|your) hand/, () => ({ op: 'toHand', sel: SELF })],
  [/^this card can attack (?:your opponent )?directly/, () => ({ op: 'addProp', sel: SELF, prop: 'direct_attack', dur: 'permanent' })],
  [/^place this card in your pendulum zone/, () => ({ op: 'pendulumSet', sel: SELF })],
  [/^set this card/, () => ({ op: 'noop' })],
  [new RegExp(`^discard ${N} cards?(?: from your hand)?`), (m) => ({ op: 'discard', n: num(m[1]), who: 'me' })],
  [/^negate the summon,? and (?:if you do, )?destroy (?:it|them|that monster)/, () => ({ op: 'destroy', sel: { t: 'event' } })],
  [/^negate the summon/, () => ({ op: 'toGrave', sel: { t: 'event' }, approx: true })],
  [/^return (?:it|them|that target|that monster) to the extra deck/, () => ({ op: 'toExtra', sel: TARGET })],
  [/^destroy the equipped monster/, () => ({ op: 'destroy', sel: { t: 'equipped' } })],
  [/^send this card to the (?:gy|graveyard)/, () => ({ op: 'toGrave', sel: SELF })],
  [/^send this card from the field to the (?:gy|graveyard)/, () => ({ op: 'toGrave', sel: SELF })],
  [new RegExp(`^place ${N} (?:\w+ )*cards? from your hand on the (top|bottom) of (?:the|your) deck`), (m, p) => ({ op: 'toDeck', sel: { t: 'cards', who: 'me', where: 'hand', filter: { kind: 'any' }, n: parseCount(p) }, pos: m[2] })],
  [/^(?:it|that monster|that target) can make a second attack (?:during each battle phase )?(?:this turn)?/, () => ({ op: 'addProp', sel: TARGET, prop: 'attack_twice', dur: 'end_turn' })],
  [new RegExp(`^excavate the top ${N} cards? of your deck,? (?:and )?add ${N} "([^"]+)"`), (m) => ({ op: 'lookDeck', n: num(m[1]), add: num(m[2]), filter: { names: [m[3].toLowerCase()] } })],
  [new RegExp(`^excavate the top ${N} cards? of your deck,? (?:and )?add ${N} `), (m) => ({ op: 'lookDeck', n: num(m[1]), add: num(m[2]) })],
  [/^set (?:it|that target|that card|that monster)$/, () => ({ op: 'changePos', sel: TARGET, pos: 'facedown' })],
  [/^equip this (?:monster|card) (?:.*? )?to that target/, () => ({ op: 'equip', sel: TARGET })],
  [/^(?:its|that monster'?s?|that card'?s?|that target'?s?) effects are negated/, () => ({ op: 'addProp', sel: TARGET, prop: 'negated_effects', dur: 'permanent' })],
  [/^banish that (?:opponent'?s? )?monster|^destroy that (?:opponent'?s? )?monster/, (m, p) => ({ op: /^banish/.test(p) ? 'banish' : 'destroy', sel: TARGET })],
  [/^attach this card to (?:it|that target) as material/, () => ({ op: 'attach', sel: TARGET })],
  [new RegExp(`^send the top ${N} cards of your deck to the (?:gy|graveyard)`), (m) => ({ op: 'mill', n: num(m[1]), who: 'me' })],
  [/^send the top card of your deck to the (?:gy|graveyard)/, () => ({ op: 'mill', n: 1, who: 'me' })],
  [/^this card can make a second attack/, () => ({ op: 'addProp', sel: SELF, prop: 'attack_twice', dur: 'permanent' })],
  [/^this card can attack while in face-up defense position/, () => ({ op: 'addProp', sel: SELF, prop: 'attack_in_defense', dur: 'permanent' })],
  // ---- pronoun (target) movement
  [new RegExp(`^destroy (?:the|all of the )?(?:${PRON})`), () => ({ op: 'destroy', sel: TARGET })],
  [new RegExp(`^banish (?:${PRON})`), (m, p) => ({ op: 'banish', sel: TARGET, faceDown: /face-down/.test(p) })],
  [new RegExp(`^return (?:${PRON}) to the hand|^return (?:${PRON}) to (?:your|the) hand`), () => ({ op: 'toHand', sel: TARGET })],
  [new RegExp(`^return (?:${PRON}) to the (?:top|bottom) of (?:the|your) deck`), (m, p) => ({ op: 'toDeck', sel: TARGET, pos: /top/.test(p) ? 'top' : 'bottom' })],
  [new RegExp(`^return (?:${PRON}) to (?:the|your) deck|^shuffle (?:${PRON}) (?:back )?into (?:the|your) deck`), () => ({ op: 'toDeck', sel: TARGET, pos: 'shuffle' })],
  [new RegExp(`^send (?:${PRON}) to the (?:gy|graveyard)`), () => ({ op: 'toGrave', sel: TARGET })],
  [new RegExp(`^add (?:${PRON}) to (?:your|the) hand|^add (?:${PRON}) to your hand`), () => ({ op: 'toHand', sel: TARGET })],
  [new RegExp(`^special summon (?:${PRON})(?: in (?:face-up )?(defense|attack) position)?`), (m) => ({ op: 'summon', sel: TARGET, pos: m[1] === 'defense' ? 'defense' : 'attack' })],
  [new RegExp(`^(?:the )?(?:${PRON}) gains? ${BIG} atk(?: and ${BIG} def|\\/def)?( until the end of (?:this|the) turn)?`), (m) => ({ op: 'stat', sel: TARGET, atk: +m[1].replace(/,/g, ''), def: m[2] ? +m[2].replace(/,/g, '') : /\/def/.test(m[0]) ? +m[1].replace(/,/g, '') : 0, dur: m[3] ? 'end_turn' : 'permanent' })],
  [new RegExp(`^(?:the )?(?:${PRON}) loses? ${BIG} atk(?: and ${BIG} def|\\/def)?`), (m) => ({ op: 'stat', sel: TARGET, atk: -m[1].replace(/,/g, ''), def: m[2] ? -m[2].replace(/,/g, '') : /\/def/.test(m[0]) ? -m[1].replace(/,/g, '') : 0, dur: 'end_turn' })],
  [new RegExp(`^(?:${PRON})'?s? (?:atk|def) becomes? ${BIG}`), (m, p) => ({ op: 'setStat', sel: TARGET, key: /def/.test(p.split(' becomes')[0]) ? 'def' : 'atk', value: +m[1].replace(/,/g, '') })],
  [new RegExp(`^(?:${PRON}) cannot attack`), () => ({ op: 'addProp', sel: TARGET, prop: 'cannot_attack', dur: 'end_turn' })],
  [new RegExp(`^(?:${PRON}) cannot (?:be destroyed by battle or card effects?|be destroyed)`), (m, p) => ({ op: 'addProp', sel: TARGET, prop: /card effect/.test(p) ? 'indestructible_effect' : 'indestructible_battle', dur: 'end_turn', both: /battle or card effect/.test(p) })],
  [new RegExp(`^(?:${PRON}) cannot be targeted`), () => ({ op: 'addProp', sel: TARGET, prop: 'cannot_be_targeted', dur: 'end_turn' })],
  [new RegExp(`^(?:${PRON}) cannot change (?:its|their) battle position`), () => ({ op: 'addProp', sel: TARGET, prop: 'cannot_change_position', dur: 'end_turn' })],
  [new RegExp(`^(?:change|switch) (?:${PRON}) to (?:face-down defense position|defense position|attack position)`), (m, p) => ({ op: 'changePos', sel: TARGET, pos: /face-down/.test(p) ? 'facedown' : /defense/.test(p) ? 'defense' : 'attack' })],
  // ---- this card
  [new RegExp(`^this card gains? ${BIG} atk(?: and ${BIG} def|\\/def)?( until the end of (?:this|the) turn)?`), (m) => ({ op: 'stat', sel: SELF, atk: +m[1].replace(/,/g, ''), def: m[2] ? +m[2].replace(/,/g, '') : /\/def/.test(m[0]) ? +m[1].replace(/,/g, '') : 0, dur: m[3] ? 'end_turn' : 'permanent' })],
  [new RegExp(`^this card'?s? (?:atk|def) becomes? ${BIG}`), (m, p) => ({ op: 'setStat', sel: SELF, key: /def/.test(p.split(' becomes')[0]) ? 'def' : 'atk', value: +m[1].replace(/,/g, '') })],
  [/^this card can attack directly/, () => ({ op: 'addProp', sel: SELF, prop: 'direct_attack', dur: 'permanent' })],
  [/^this card can attack (?:all|each|every) monsters?/, () => ({ op: 'addProp', sel: SELF, prop: 'attack_all', dur: 'permanent' })],
  [/^this card cannot attack/, () => ({ op: 'addProp', sel: SELF, prop: 'cannot_attack', dur: 'permanent' })],
  [/^this card cannot be destroyed by battle or card effects?/, () => ({ op: 'addProp', sel: SELF, prop: 'indestructible_battle', prop2: 'indestructible_effect', dur: 'permanent' })],
  [/^this card cannot be destroyed by battle/, () => ({ op: 'addProp', sel: SELF, prop: 'indestructible_battle', dur: 'permanent' })],
  [/^this card cannot be destroyed by (?:card )?effects?/, () => ({ op: 'addProp', sel: SELF, prop: 'indestructible_effect', dur: 'permanent' })],
  [/^this card cannot be targeted by (?:card )?effects?/, () => ({ op: 'addProp', sel: SELF, prop: 'cannot_be_targeted', dur: 'permanent' })],
  [new RegExp(`^special summon this card(?: from your (gy|graveyard|hand|deck))?(?: in (?:face-up )?(defense|attack) position)?`), (m) => ({ op: 'summon', sel: SELF, pos: m[2] === 'defense' ? 'defense' : 'attack' })],
  // ---- draw / LP
  [new RegExp(`^draw ${N} cards?`), (m) => ({ op: 'draw', n: num(m[1]), who: 'me' })],
  [/^draw (?:a|an|1) card/, () => ({ op: 'draw', n: 1, who: 'me' })],
  [new RegExp(`^your opponent draws? ${N} cards?`), (m) => ({ op: 'draw', n: num(m[1]), who: 'opponent' })],
  [new RegExp(`^both players draw ${N} cards?`), (m) => ({ op: 'draw', n: num(m[1]), who: 'both' })],
  [new RegExp(`^gain ${BIG} lp`), (m) => ({ op: 'heal', n: +m[1].replace(/,/g, ''), who: 'me' })],
  [new RegExp(`^gain ${BIG} life points`), (m) => ({ op: 'heal', n: +m[1].replace(/,/g, ''), who: 'me' })],
  [new RegExp(`^inflict ${BIG} damage(?: to (?:your|the) opponent)?`), (m) => ({ op: 'damage', n: +m[1].replace(/,/g, ''), who: 'opponent' })],
  [new RegExp(`^deal ${BIG} damage to (?:your|the) opponent`), (m) => ({ op: 'damage', n: +m[1].replace(/,/g, ''), who: 'opponent' })],
  [new RegExp(`^your opponent takes ${BIG} damage`), (m) => ({ op: 'damage', n: +m[1].replace(/,/g, ''), who: 'opponent' })],
  [new RegExp(`^take ${BIG} damage`), (m) => ({ op: 'damage', n: +m[1].replace(/,/g, ''), who: 'me' })],
  [/^halve your opponent'?s lp/, () => ({ op: 'halveLp', who: 'opponent' })],
  [/^halve (?:your|both players'?) lp|halve (?:your )?lp/, () => ({ op: 'halveLp', who: 'me' })],
  [new RegExp(`^your opponent'?s lp becomes? ${BIG}`), (m) => ({ op: 'setLp', who: 'opponent', value: +m[1].replace(/,/g, '') })],
  // ---- search / add to hand
  [new RegExp(`^add ${N} "([^"]+)"(?: monster| card| spell| trap| pendulum monster)?s? from your (deck|extra deck|gy|graveyard|hand|banished) to your hand, except "([^"]+)"`), (m, p) => ({ op: 'add', sel: { ...searchSel(p, 'deck'), filter: { ...parseSpec(p), names: [m[2].toLowerCase()], exclude: m[4].toLowerCase() } }, reveal: true })],
  [new RegExp(`^add ${N} "([^"]+)"(?: monster| card| spell| trap| pendulum monster)?s? from your (deck|extra deck|gy|graveyard) to your hand`), (m, p) => ({ op: 'add', sel: { ...searchSel(p, 'deck'), filter: { ...parseSpec(p), names: [m[2].toLowerCase()] } }, reveal: true })],
  [new RegExp(`^add ${N} (?:\w+ )?cards? from your (deck|extra deck|gy|graveyard) to your hand, except "([^"]+)"`), (m, p) => ({ op: 'add', sel: { ...searchSel(p, 'deck'), filter: { ...parseSpec(p), exclude: m[3].toLowerCase() } }, reveal: true })],
  [new RegExp(`^add ${N} (?:\w+ )?cards? from your (deck|extra deck|gy|graveyard) to your hand`), (m, p) => ({ op: 'add', sel: searchSel(p, 'deck'), reveal: true })],
  [new RegExp(`^add ${N} (?:\w+ )?cards? from your (deck|gy|graveyard) to your hand`), (m, p) => ({ op: 'add', sel: searchSel(p, 'deck'), reveal: true })],
  [new RegExp(`^take ${N} "([^"]+)"(?: monster| card)?s? from your (?:deck|gy|graveyard)`), (m, p) => ({ op: 'add', sel: { ...searchSel(p, 'deck'), filter: { ...parseSpec(p), names: [m[2].toLowerCase()] } }, reveal: true })],
  // generic: "add 1 Level 4 or lower Warrior monster from your Deck to your hand", "add up to 2 cards from your GY to your hand, except X"
  [new RegExp(`^add (?:up to )?${N} (.+?) from your (deck|extra deck|gy|graveyard|banished|hand) to your hand(?:, except "([^"]+)")?`), (m, p) => {
    const sel = searchSel(p, 'deck');
    if (m[3]) sel.filter.exclude = m[3].toLowerCase();
    return { op: 'add', sel, reveal: true };
  }],
  [new RegExp(`^add (?:up to )?${N} (.+?) from (?:the|your) (deck|gy|graveyard) to (?:the|your) hand`), (m, p) => ({ op: 'add', sel: searchSel(p, 'deck'), reveal: true })],
  [new RegExp(`^add (?:up to )?${N} (.+?)cards? from your deck to your hand`), (m, p) => ({ op: 'add', sel: searchSel(p, 'deck'), reveal: true })],
  // ---- special summon from a zone
  [new RegExp(`^special summon ${N} "([^"]+)"(?: monster| card| pendulum monster)?s? from your (deck|extra deck|gy|graveyard|hand|banished)(?: in (?:face-up )?(defense|attack) position)?`), (m, p) => ({ op: 'summon', sel: { ...searchSel(p, 'deck'), filter: { ...parseSpec(p), names: [m[2].toLowerCase()] } }, pos: m[4] === 'defense' ? 'defense' : 'attack' })],
  [new RegExp(`^special summon (?:as many )?${N} (?:\w+ )?monsters?s? from your (deck|extra deck|gy|graveyard|hand)(?: in (?:face-up )?(defense|attack) position)?`), (m, p) => ({ op: 'summon', sel: searchSel(p, 'deck'), pos: m[3] === 'defense' ? 'defense' : 'attack' })],
  [new RegExp(`^special summon (?:as many )?${N} "([^"]+)"(?: monster| card)?s?(?: from your (deck|gy|graveyard|extra deck))?`), (m, p) => ({ op: 'summon', sel: { ...searchSel(p, 'deck'), filter: { ...parseSpec(p), names: [m[2].toLowerCase()] } }, pos: 'attack' })],
  [new RegExp(`^special summon (?:as many )?(?:up to )?${N} (.+?) from your (deck|extra deck|gy|graveyard|hand|banished)(?: in (?:face-up )?(defense|attack) position)?`), (m, p) => ({ op: 'summon', sel: searchSel(p, 'deck'), pos: m[3] === 'defense' ? 'defense' : 'attack' })],
  [new RegExp(`^special summon (?:as many )?(?:up to )?${N} (.+?) from (?:the|your) (deck|gy|graveyard)`), (m, p) => ({ op: 'summon', sel: searchSel(p, 'deck'), pos: 'attack' })],
  [new RegExp(`^special summon (?:as many )?(.+?) as possible from your (deck|extra deck|gy|graveyard|hand|banished)`), (m, p) => ({ op: 'summon', sel: { ...searchSel(p, 'deck'), n: { min: 1, max: 99 } }, pos: 'attack' })],
  [new RegExp(`^special summon from your (deck|extra deck|gy|graveyard|banished) (?:as many )?(.+?) as possible`), (m, p) => ({ op: 'summon', sel: { ...searchSel(p, 'deck'), n: { min: 1, max: 99 } }, pos: 'attack' })],
  [new RegExp(`^special summon (?:them|it|those monsters) (?:from your (?:gy|graveyard|banished) )?(?:in (?:face-up )?(defense|attack) position)?`), (m) => ({ op: 'summon', sel: TARGET, pos: m[1] === 'defense' ? 'defense' : 'attack' })],
  // ---- mass removal / movement
  [/^destroy all (?:face-up |attack position |defense position |effect |normal |flip effect )?monsters? (?:your opponent controls|you control|on the field|on (?:the|your) field)/, (m, p) => ({ op: 'destroy', sel: cardsSel(p) })],
  [/^destroy all (?:face-up )?(?:spell|trap|spell\/trap|spell & trap|spell and trap|spell or trap|spell\/trap)s? ?(?:and trap)? ?(?:cards?)? ?(?:your opponent controls|you control|on the field)/, (m, p) => ({ op: 'destroy', sel: { ...cardsSel(p), filter: { ...cardsSel(p).filter, kind: 'spelltrap' } } })],
  [/^destroy all cards? (?:your opponent controls|you control|on the field)/, (m, p) => ({ op: 'destroy', sel: cardsSel(p) })],
  [/^destroy all monsters? on (?:the|your) (?:opponent'?s )?field/, (m, p) => ({ op: 'destroy', sel: cardsSel(p) })],
  [new RegExp(`^destroy ${N} (?:\w+ )?(?:cards?|monsters?|spell\/traps?) (?:your opponent controls|you control|on the field)`), (m, p) => ({ op: 'destroy', sel: cardsSel(p) })],
  [/^banish all (?:face-up )?(?:cards?|monsters?|spell\/traps?) ?(?:your opponent controls|you control|on the field|in either player'?s gy|from (?:the|your) gy)?/, (m, p) => ({ op: 'banish', sel: cardsSel(p) })],
  [new RegExp(`^banish ${N} (?:\w+ )?(?:cards?|monsters?) (?:your opponent controls|from your opponent'?s (?:gy|graveyard|hand|deck)|from your (?:gy|graveyard|deck)|on the field)`), (m, p) => ({ op: 'banish', sel: cardsSel(p) })],
  [new RegExp(`^return all (?:\w+ )?(?:cards?|monsters?|spell\/traps?) (?:your opponent controls|you control|on the field|from the field) to (?:the|your) hand`), (m, p) => ({ op: 'toHand', sel: cardsSel(p) })],
  [new RegExp(`^return ${N} (?:\w+ )?(?:cards?|monsters?) (?:your opponent controls|you control|on the field) to (?:the|your) hand`), (m, p) => ({ op: 'toHand', sel: cardsSel(p) })],
  [new RegExp(`^return (?:all |as many )?${N}?\s*(?:\w+ )*cards? from your (?:gy|graveyard|banished) to (?:the|your) hand`), (m, p) => ({ op: 'toHand', sel: searchSel(p, 'grave') })],
  [new RegExp(`^shuffle (?:all |as many )?${N}?\s*(?:\w+ )*cards? (?:from your (?:gy|graveyard|banished) )?into (?:the|your) deck`), (m, p) => ({ op: 'toDeck', sel: searchSel(p, 'grave'), pos: 'shuffle' })],
  [new RegExp(`^place ${N} (?:\w+ )*cards? from your (?:gy|graveyard|banished) (?:on|at) the (top|bottom) of (?:the|your) deck`), (m, p) => ({ op: 'toDeck', sel: searchSel(p, 'grave'), pos: m[2] })],
  [new RegExp(`^send ${N} (?:\w+ )*cards? from (?:the top of )?your deck to the (?:gy|graveyard)`), (m) => ({ op: 'mill', n: num(m[1]), who: 'me' })],
  [/^send the top card of your deck to the (?:gy|graveyard)/, () => ({ op: 'mill', n: 1, who: 'me' })],
  [new RegExp(`^send ${N} (?:\w+ )*cards? from your hand to the (?:gy|graveyard)`), (m) => ({ op: 'discard', n: num(m[1]), who: 'me' })],
  [new RegExp(`^banish ${N} cards? from the top of your deck(?: face-down)?`), (m, p) => ({ op: 'millBanish', n: num(m[1]), faceDown: true })],
  [new RegExp(`^banish ${N} cards? from the top of (?:the|your) deck, face-down`), (m) => ({ op: 'millBanish', n: num(m[1]), faceDown: true })],
  [/^banish (?:all )?cards? from the top of your deck/, () => null],
  [new RegExp(`^your opponent (?:randomly )?discards? ${N} cards?`), (m) => ({ op: 'discardRandom', n: num(m[1]), who: 'opponent' })],
  [new RegExp(`^discard ${N} cards? (?:at )?random(?:ly)? from your opponent'?s hand`), (m) => ({ op: 'discardRandom', n: num(m[1]), who: 'opponent' })],
  [/^your opponent discards? (?:a|1|an) card/, () => ({ op: 'discardRandom', n: 1, who: 'opponent' })],
  [new RegExp(`^discard ${N} cards? from your opponent'?s hand`), (m) => ({ op: 'discardRandom', n: num(m[1]), who: 'opponent' })],
  [/^shuffle (?:your|the) deck/, () => ({ op: 'shuffle' })],
  // ---- deck manipulation
  [new RegExp(`^excavate the top ${N} cards of your deck, add ${N} (?:\w+ )*cards? (?:of them )?to your hand`), (m) => ({ op: 'lookDeck', n: num(m[1]), add: num(m[2]) })],
  [new RegExp(`^reveal the top ${N} cards of your deck, add ${N} "([^"]+)"(?: monster| card)?s? (?:of them |from among them )?to your hand`), (m, p) => ({ op: 'lookDeck', n: num(m[1]), add: num(m[2]), filter: { names: [m[3].toLowerCase()] } })],
  [new RegExp(`^reveal the top ${N} cards of your deck, add ${N} (?:\w+ )*cards? (?:of them |from among them )?to your hand`), (m) => ({ op: 'lookDeck', n: num(m[1]), add: num(m[2]) })],
  [new RegExp(`^look at the top ${N} cards of your deck, then (?:you can |you may )?add ${N} (?:\w+ )*cards? (?:of them |from among them )?to your hand`), (m) => ({ op: 'lookDeck', n: num(m[1]), add: num(m[2]) })],
  [/^look at (?:all|the|N|\d+) cards? in your opponent'?s hand|^look at your opponent'?s hand/, () => ({ op: 'revealHand', who: 'opponent' })],
  [/^reveal your hand/, () => ({ op: 'revealHand', who: 'me' })],
  // ---- restrictions this turn
  [/^your opponent cannot (?:activate|use) (?:spell|trap|monster)s? (?:cards|effects?)(?: for the rest of| during| this) ?(this turn|the rest of this turn)?/, (m, p) => ({ op: 'lock', who: 'opponent', kind: /spell/.test(p) ? 'spell' : /trap/.test(p) ? 'trap' : 'monster', dur: 'end_turn' })],
  [/^your opponent cannot (?:activate|use) (?:spell|trap)s? cards?/, (m, p) => ({ op: 'lock', who: 'opponent', kind: /spell/.test(p) ? 'spell' : /trap/.test(p) ? 'trap' : 'monster', dur: 'end_turn' })],
  [/^your opponent cannot activate cards? or effects?(?: this turn)?/, () => ({ op: 'lock', who: 'opponent', kind: 'all', dur: 'end_turn' })],
  [/^neither player can activate/, () => ({ op: 'lock', who: 'both', kind: 'all', dur: 'end_turn' })],
  [/^cards? your opponent controls cannot activate/, () => ({ op: 'lock', who: 'opponent', kind: 'all', dur: 'end_turn' })],
  [/^your opponent cannot (?:normal |special |normal or special |flip )?summon(?: monsters)?(?: this turn)?/, () => ({ op: 'lock', who: 'opponent', kind: 'summon', dur: 'end_turn' })],
  [/^monsters? your opponent controls cannot attack|^your opponent'?s? monsters cannot attack/, () => ({ op: 'addProp', sel: { t: 'cards', who: 'opponent', where: 'monster', filter: { kind: 'monster' }, n: { min: 1, max: 99, all: true } }, prop: 'cannot_attack', dur: 'end_turn' })],
  [/^your opponent'?s? monsters cannot (?:target|attack)/, () => ({ op: 'addProp', sel: { t: 'cards', who: 'opponent', where: 'monster', filter: { kind: 'monster' }, n: { min: 1, max: 99, all: true } }, prop: 'cannot_attack', dur: 'end_turn' })],
  [new RegExp(`^(?:all )?(?:face-up )?monsters? (?:your opponent controls|you control|on the field) cannot attack`), (m, p) => ({ op: 'addProp', sel: cardsSel(p), prop: 'cannot_attack', dur: 'end_turn' })],
  [/^change all (?:face-up )?monsters? (?:your opponent controls|on the field|you control) to (?:face-down defense position|defense position|attack position)/, (m, p) => ({ op: 'changePos', sel: cardsSel(p), pos: /face-down/.test(p) ? 'facedown' : /defense/.test(p) ? 'defense' : 'attack' })],
  [new RegExp(`^change ${N} (?:\w+ )*monsters? (?:your opponent controls|on the field|you control) to (?:face-down defense position|defense position|attack position)`), (m, p) => ({ op: 'changePos', sel: cardsSel(p), pos: /face-down/.test(p) ? 'facedown' : /defense/.test(p) ? 'defense' : 'attack' })],
  [/^your opponent takes no battle damage|^you take no battle damage/, (m, p) => ({ op: 'noBattleDamage', who: /your opponent/.test(p) ? 'opponent' : 'me' })],
  [/^inflict piercing battle damage|^if this card attacks a defense position monster, inflict piercing battle damage/, () => ({ op: 'addProp', sel: SELF, prop: 'piercing', dur: 'permanent' })],
  // ---- same-text variants seen in the corpus
  [/^destroy (?:that|the) (?:monster|card)(?:,? if any)?/, () => ({ op: 'destroy', sel: TARGET })],
  [/^special summon (?:it|them|that target)s? in defense position/, () => ({ op: 'summon', sel: TARGET, pos: 'defense' })],
  [/^destroy (?:all )?monsters? (?:on the field|your opponent controls)/, (m, p) => ({ op: 'destroy', sel: cardsSel(p) })],
  [/^banish (?:all )?monsters? (?:on the field|your opponent controls)/, (m, p) => ({ op: 'banish', sel: cardsSel(p) })],
];

/** Returns the op IR for an action clause, or null when the clause is not understood. */
export function parseAction(text) {
  let p = String(text).toLowerCase().replace(/[.;:\s]+$/, '').trim();
  p = p.replace(/^(?:then|also|and,? if you do,|and if you do,|if you do,|after that,)\s+/, '').trim();
  for (const [re, make] of RULES) {
    const m = re.exec(p);
    if (m) { const op = make(m, p); if (op) return op; }
  }
  return null;
}
