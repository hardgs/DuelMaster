// Clause parsers: the pieces a sentence is made of (trigger, condition, cost, target).
import { num } from './text.mjs';
import { parseSpec, parseCount } from './spec.mjs';

const lower = (s) => String(s).replace(/[.;:\s]+$/, '').trim().toLowerCase();

/** Marker "(Quick Effect)" / "during either player's turn" -> usable on the opponent's turn. */
export const hasQuickMarker = (p) => /\(quick effect\)|\(this is a quick effect\)|during either player'?s turn/.test(p);

/** "once per turn" / "once per duel" -> limit IR or null. */
export function parseLimit(p) {
  if (/once per duel/.test(p)) return { per: 'duel', count: 1, scope: 'name' };
  if (/\b(?:twice|2 times|two times)\b[^.]*per turn/.test(p)) return { per: 'turn', count: 2, scope: 'name' };
  if (/once per turn|only once that turn|hard once per turn/.test(p)) return { per: 'turn', count: 1, scope: 'name' };
  return null;
}

/** HOPT sentences ("You can only use this effect of X once per turn") - they attach to the previous effect. */
export function parseHopt(text) {
  const p = lower(text);
  if (!/^you can only|^you cannot (?:activate|use)|^each of these effects can only|^this effect can only be used|^you can only activate|^you can only use/.test(p)) return null;
  if (/^you can only use (?:this|that|the|its) effect|^you can only use (?:\d+|one|two) "?[^"]*"?(?: effect)?s? (?:of|per)|^you can only use each effect of|^you can only use each of the following effects|^you can only use the effect of|^this effect can only be used|^each of these effects can only be used|^you can only use \w+ "?[^"]*"?(?:'s)? effects?|^you can only use the \w+ effect of/.test(p)) {
    return { kind: 'effect', limit: parseLimit(p) || { per: 'turn', count: 1, scope: 'name' }, card: quoted(p) };
  }
  if (/^you can only activate|^you cannot activate more than|^you can only (?:set|special summon|normal summon|flip summon|activate \d+)/.test(p)) {
    return { kind: 'activation', limit: parseLimit(p) || { per: 'turn', count: 1, scope: 'name' }, card: quoted(p) };
  }
  if (/^you can only special summon|^you can only (?:normal |flip )?summon/.test(p)) return { kind: 'summon', limit: parseLimit(p) || { per: 'turn', count: 1, scope: 'name' } };
  return null;
}
const quoted = (p) => /"([^"]+)"/.exec(p)?.[1]?.toLowerCase() || null;

/**
 * Trigger clauses: "If this card is Normal Summoned:", "When an opponent's monster declares an attack:"
 * Returns null when the clause is not a trigger.
 */
export function parseTrigger(text) {
  const p = lower(text);
  if (!/^(?:if|when|each time|whenever|once per turn,? (?:if|when)|at the (?:start|beginning|end))/.test(p)) return null;
  const t = { event: null, who: null, phase: null, reason: null, from: null, self: true };
  const thisCard = /this (?:face-up )?card|\bit\b/.test(p);
  const fromField = /from the field/.test(p);
  const byBattle = /by battle/.test(p);
  const byEffect = /by (?:a |an )?(?:opponent'?s? )?card effect|by battle or card effect|by an effect/.test(p);
  const selfEvents = [
    [/normal(?: or)? special summoned|normal or flip summoned/, ['normal_summoned', 'special_summoned']],
    [/special summoned/, ['special_summoned']],
    [/flip summoned|flipped face-?up|is flipped|flip:/, ['flipped', 'flip_summoned']],
    [/normal summoned/, ['normal_summoned']],
    [/synchro summoned|xyz summoned|link summoned|fusion summoned|ritual summoned|pendulum summoned/, ['special_summoned']],
    [/destroyed by battle and sent to the (?:gy|graveyard)/, ['battle_destroyed']],
    [/destroyed by battle/, ['battle_destroyed']],
    [/destroyed by (?:a |an )?(?:opponent'?s? )?card effect/, ['destroyed']],
    [/destroyed/, ['destroyed', 'battle_destroyed']],
    [/sent from the field to the (?:gy|graveyard)/, ['sent_to_grave']],
    [/sent to the (?:gy|graveyard)|sent there/, ['sent_to_grave']],
    [/is banished|you banish this card|banished from the field/, ['banished']],
    [/leaves? the field/, ['left_field']],
    [/added to (?:your|the) hand|returned to (?:your|the) hand/, ['added_to_hand', 'returned_to_hand']],
    [/is (?:flip )?summoned|is summoned/, ['summoned']],
    [/is tribute summoned/, ['normal_summoned']],
    [/is discarded/, ['sent_to_grave']],
    [/is tributed/, ['sent_to_grave']],
  ];
  if (thisCard) {
    for (const [re, events] of selfEvents) {
      if (!re.test(p)) continue;
      t.event = events;
      if (fromField) t.from = 'field';
      if (byBattle && !byEffect) t.reason = 'battle';
      if (byEffect && !byBattle) t.reason = 'effect';
      if (/tributed/.test(p)) t.reason = 'tribute';
      if (/discarded/.test(p)) t.reason = 'discard';
      return t;
    }
  }
  if (/(?:your opponent|you|either player) special summons? (?:a|an|\d+)?\s*(?:monster|monsters)/.test(p) && !/this card/.test(p)) return { event: 'special_summoned', who: /your opponent/.test(p) ? 'opponent' : null, self: false };
  // "When the (equipped) target is destroyed / leaves the field": about the card this Spell/Trap is bound to
  if (/(?:the|that|this) (?:equipped )?(?:target|monster|card)|equipped monster/.test(p) && /destroyed|leaves? the field|is (?:sent|banished|returned)|is removed/.test(p)) {
    if (/leaves? the field|is removed/.test(p)) return { event: 'left_field', who: null, self: 'equipped' };
    if (/banished/.test(p)) return { event: 'banished', who: null, self: 'equipped' };
    if (/(?:sent|returned)/.test(p)) return { event: 'sent_to_grave', who: null, self: 'equipped' };
    return { event: /by battle/.test(p) ? 'battle_destroyed' : 'destroyed', who: null, self: 'equipped' };
  }
  if (/^at the end of the (?:battle phase|damage step),? if this card (?:battled|attacked)|^at the end of the battle phase/.test(p)) return { event: 'battle_end', who: null, self: /battled|attacked/.test(p) ? 'attacker' : false };
  let m;
  if ((m = /^(?:when|if) (?:an? )?(opponent'?s? )?monster (?:your opponent controls )?declares? (?:an? )?(?:direct )?attack/.exec(p))) return { event: 'attack_declared', who: m[1] || /opponent/.test(p) ? 'opponent' : null, self: false };
  if (/this card declares? an? attack|this card attacks?\b|this card is attacked/.test(p)) return { event: 'attack_declared', who: null, self: true };
  if (/this card (?:destroys?|battles?) (?:an? )?(?:opponent'?s? )?monster (?:by battle|and destroys it)/.test(p) || /this card destroys? .* by battle/.test(p)) return { event: 'battle_destroyed', who: null, self: 'by' };
  if (/this card inflicts? (?:battle )?damage to your opponent/.test(p)) return { event: 'damage_dealt', who: 'opponent', self: 'by', reason: 'battle' };
  if (/this card (?:is )?attacked|attacks? a defense position monster|this card attacks/.test(p)) return { event: 'attack_declared', who: null, self: true };
  if (/card(?:s)? (?:or effects? )?(?:is|are) (?:special )?summoned (?:to|in) (?:the|your|your opponent'?s) (?:field|side)|monster[s]? (?:is|are) (?:special )?summoned/.test(p)) return { event: 'special_summoned', who: /opponent/.test(p) ? 'opponent' : /you|your field/.test(p) ? 'me' : null, self: false };
  if (/(?:opponent'?s? )?monster[s]? (?:is|are) (?:normal |flip )?summoned|(?:a|an) (?:opponent'?s? )?monster (?:is )?summoned/.test(p)) return { event: 'summoned', who: /opponent/.test(p) ? 'opponent' : null, self: false };
  if (/activates? (?:a|an) (?:spell|trap|monster)|card(?:s)? (?:or effects? )?(?:that your opponent controls )?(?:is|are) activated|card or effect is activated|activates? a card or effect|activates? (?:its|an?) effect/.test(p)) {
    return { event: null, quickResponse: true, who: /opponent/.test(p) ? 'opponent' : null, kind: /\bspell\b/.test(p) ? 'spell' : /\btrap\b/.test(p) ? 'trap' : /\bmonster\b/.test(p) ? 'monster' : null };
  }
  if (/this card is (?:being )?targeted|targets? this card|is targeted (?:by|with)/.test(p)) return { event: null, quickResponse: true, self: true, targeted: true };
  if (/(?:is|are) (?:sent|put) to (?:the|your|your opponent'?s) (?:gy|graveyard)|sent to the (?:gy|graveyard)/.test(p)) return { event: 'sent_to_grave', who: /opponent/.test(p) ? 'opponent' : null, self: false };
  if (/(?:is|are) banished/.test(p)) return { event: 'banished', who: /opponent/.test(p) ? 'opponent' : null, self: false };
  if (/(?:is|are) destroyed/.test(p)) return { event: 'destroyed', who: /opponent/.test(p) ? 'opponent' : null, self: false };
  if (/you draw|draws? (?:a|an|\d+|one|two) cards?|are drawn/.test(p)) return { event: 'drawn', who: /opponent/.test(p) ? 'opponent' : 'me', self: false };
  if (/(?:is|are|are) (?:added|return)(?:ed)? to (?:the|your|your opponent'?s) hand|returns? to (?:the|your) hand/.test(p)) return { event: 'returned_to_hand', who: /opponent/.test(p) ? 'opponent' : null, self: false };
  if (/(?:is|are) (?:negated|destroyed by battle)/.test(p)) return { event: 'destroyed', who: null, self: false };
  if (/used as (?:xyz |synchro |link |fusion |ritual )?material|sent to the gy as material|detached|xyz material/.test(p)) return { event: null, unsupported: true };
  if (/tributed/.test(p)) return { event: null, unsupported: true };
  if (/you (?:take|suffer|take) (?:battle|effect) damage|damage is inflicted/.test(p)) return { event: 'damage_dealt', who: /you take|you suffer/.test(p) ? 'me' : null, self: false, reason: /battle/.test(p) ? 'battle' : null };
  if (/lp (?:is|are) (?:reduced|decreased|increased|paid)|pay lp/.test(p)) return { event: 'lp_changed', who: /opponent/.test(p) ? 'opponent' : null, self: false };
  if (/this card (?:is )?(?:inflicts|deals) damage/.test(p)) return { event: 'damage_dealt', who: 'opponent', self: 'by' };
  if ((m = /^(?:once per turn,? )?(?:during|at) (?:the start of|the beginning of|each|either player'?s|your opponent'?s|your)?\s*(standby|main|end|battle|draw) phase/.exec(p))) {
    const who = /opponent/.test(p) ? 'opponent' : /either|each/.test(p) ? 'both' : 'me';
    return { event: 'phase_start', phase: m[1] === 'main' ? 'main1' : m[1], who, self: false };
  }
  if ((m = /^(?:once per turn,? )?(?:during|at) (?:the start of|the beginning of|each|either player'?s|your opponent'?s|your)?\s*(standby|main|end|battle|draw) phase/.exec(p))) return { event: 'phase_start', phase: m[1], who: 'me', self: false };
  return { event: null, unknown: true };
}

/** Conditional clauses that are not triggers: "If you control a Dragon monster:", "While this card is face-up on the field". */
export function parseCondition(text) {
  const p = lower(text).replace(/^(?:if|while|as long as|provided that|when)\s+/, '').trim();
  let m;
  if (/^(?:this card is )?face-?up on the field|^this card is face-?up|^this card is on the field/.test(p)) return { t: 'selfOnField' };
  if ((m = /^this card is (?:in|on) (?:your |the )?(gy|graveyard|hand|banished|deck)/.exec(p))) return { t: 'selfLocation', where: /gy|graveyard/.test(m[1]) ? 'grave' : m[1] === 'hand' ? 'hand' : m[1] === 'banished' ? 'banished' : 'deck' };
  if ((m = /^your (?:current )?lp (?:is|are) (\d[\d,]*) or (?:less|lower)/.exec(p)) || (m = /^you have (\d[\d,]*) or (?:less|lower) lp/.exec(p))) return { t: 'lp', who: 'me', op: '<=', n: +m[1].replace(/,/g, '') };
  if ((m = /^your (?:current )?lp (?:is|are) (\d[\d,]*) or (?:more|higher)/.exec(p))) return { t: 'lp', who: 'me', op: '>=', n: +m[1].replace(/,/g, '') };
  if (/^your lp (?:is|are) (?:lower|less) than your opponent'?s/.test(p)) return { t: 'lpCompare', op: '<' };
  if (/^your lp (?:is|are) (?:higher|more) than your opponent'?s/.test(p)) return { t: 'lpCompare', op: '>' };
  if ((m = /^your opponent'?s (?:current )?lp (?:is|are) (\d[\d,]*) or (?:less|lower)/.exec(p))) return { t: 'lp', who: 'opponent', op: '<=', n: +m[1].replace(/,/g, '') };
  if (/^you have no cards? in your hand|^your hand is empty|^you have an empty hand|^no cards in your hand/.test(p)) return { t: 'hand', who: 'me', op: '=', n: 0 };
  if ((m = /^you have (\d+|one|two|three|four|five|six|seven|eight|nine) cards? in your hand/.exec(p))) return { t: 'hand', who: 'me', op: '=', n: num(m[1]) };
  if ((m = /^your opponent has (\d+|one|two|three|four|five|six|no) cards? in (?:their|your opponent'?s) hand/.exec(p))) return { t: 'hand', who: 'opponent', op: m[1] === 'no' ? '=' : '=', n: m[1] === 'no' ? 0 : num(m[1]) };
  if ((m = /^(?:your|your opponent'?s) deck (?:has|contains) (\d[\d,]*) or (?:fewer|less|more) cards?/.exec(p))) return { t: 'zoneCount', who: /opponent/.test(p) ? 'opponent' : 'me', where: 'deck', op: /more/.test(m[2]) ? '>=' : '<=', n: +m[1].replace(/,/g, '') };
  if (/^you (?:have|control) (?:only|\d+|one|two|three|no) (?:\w+ )?monsters?\b/.test(p)) {
    const spec = parseSpec(p.replace(/^.*?(?:have|control) /, ''));
    const n0 = /\bno\b/.test(p);
    return { t: 'control', who: 'me', filter: spec, n: n0 ? { min: 0, max: 0 } : { min: 1, max: 99 } };
  }
  if (/^this card (?:was|is) (?:special |normal |flip |synchro |xyz |link |fusion |ritual )?summoned(?: this turn)?/.test(p)) return { t: 'selfSummoned', how: /special|synchro|xyz|link|fusion|ritual/.test(p) ? 'special' : 'normal' };
  if (/^this card (?:is|was) (?:in |placed in )?defense position|^this card is in defense position/.test(p)) return { t: 'selfPos', pos: 'defense' };
  if (/^this card (?:is|was) (?:in )?attack position|^this card is in attack position/.test(p)) return { t: 'selfPos', pos: 'attack' };
  if (/^this card is (?:being )?targeted (?:by|with)|^this card is targeted/.test(p)) return { t: 'selfTargeted' };
  if (/^this card is (?:equipped|attached) to (?:a|an) monster|^this card is equipped/.test(p)) return { t: 'equipped' };
  if (/^this card (?:has|had) (?:a |an )?\w+ (?:as |for )?(?:xyz |synchro |link )?material|^this card has .+ material/.test(p)) return { t: 'unknown' };
  if (/^this card is (?:a |an )?(?:normal|effect) monster/.test(p)) return { t: 'unknown' };
  if (/^this card was (?:special |normal |flip )?summoned (?:this turn|while|by)/.test(p)) return { t: 'selfSummoned', how: /special/.test(p) ? 'special' : 'normal' };
  if (/^your opponent controls? more monsters than you|^your opponent controls? more cards than you/.test(p)) return { t: 'controlCompare', who: 'opponent', filter: { kind: 'monster', where: 'monster' }, op: '>' };
  if (/^you control more monsters than your opponent|^you control more cards than your opponent/.test(p)) return { t: 'controlCompare', who: 'me', filter: { kind: 'monster', where: 'monster' }, op: '>' };
  if ((m = /^(?:you|your opponent) (?:controls?|has)\s+(.*)/.exec(p)) || (m = /^there (?:is|are)\s+(.*)/.exec(p))) {
    const who = /opponent/.test(p) ? 'opponent' : 'me';
    const rest = m[1];
    const neg = /^(?:no|zero)\b/.test(rest) || /^no\b/.test(rest);
    const spec = parseSpec(rest.replace(/^(?:no|zero)\s+/, ''));
    return { t: 'control', who, filter: spec, n: neg ? { min: 0, max: 0 } : parseCount(rest) };
  }
  if (/^you (?:have|control) no\b|^you don'?t control|^you do not control/.test(p)) { const spec = parseSpec(p.replace(/^.*?(?:control|have) (?:no )?/, '')); return { t: 'control', who: 'me', filter: spec, n: { min: 0, max: 0 } }; }
  if (/^your opponent (?:controls?|has) no\b/.test(p)) { const spec = parseSpec(p.replace(/^.*?(?:controls?|has) (?:no )?/, '')); return { t: 'control', who: 'opponent', filter: spec, n: { min: 0, max: 0 } }; }
  if (/^this card is (?:in|on) (?:your |the )?(gy|graveyard)/.test(p)) return { t: 'selfLocation', where: 'grave' };
  return null;
}

/**
 * Timing headers that start an effect: "Once per turn:", "During the Main Phase (Quick Effect):",
 * "During your opponent's turn:", "During your Standby Phase:", "At the start of the Battle Phase:".
 * Returns null when the clause is not a header.
 */
export function parseHeader(text) {
  const p = lower(text).replace(/[.;:]$/, '').trim();
  if (!/^(?:once per|twice per|during|at the|once, during)/.test(p)) return null;
  if (/^while in (?:attack|defense) position$/.test(p)) return { phase: null, who: null, quick: false, opt: null, selfPos: /defense/.test(p) ? 'defense' : 'attack' };
  if (/^you can \(quick effect\)$|^you can either$|^you can$/.test(p)) return { phase: null, who: null, quick: /quick effect/.test(p), opt: null };
  const opt = /once per duel/.test(p) ? { per: 'duel', count: 1, scope: 'name' } : /once per turn/.test(p) ? { per: 'turn', count: 1, scope: 'name' } : /twice per turn/.test(p) ? { per: 'turn', count: 2, scope: 'name' } : null;
  const quick = hasQuickMarker(p) || /either player'?s turn|opponent'?s turn/.test(p);
  let m;
  if ((m = /(?:during|at) (?:the start of |the beginning of |the end of )?(?:each(?: of)? |each of your |each of your opponent'?s |either player'?s |your opponent'?s |your |the )?(standby|main|end|battle|draw) phases?/.exec(p))) {
    const phase = m[1] === 'main' ? 'main1' : m[1];
    const who = /opponent'?s/.test(p) ? 'opponent' : /either|each/.test(p) ? 'both' : 'me';
    return { phase, who, quick, opt, endOf: /the end of/.test(p), startOf: /the start of|the beginning of/.test(p) };
  }
  if (/(?:during|at) (?:either player'?s|your opponent'?s|your) turn/.test(p)) return { phase: null, who: /opponent'?s/.test(p) ? 'opponent' : /either/.test(p) ? 'both' : 'me', quick: true, opt };
  if (/^once per turn$|^once per duel$|^twice per turn$|^once per opponent'?s turn$/.test(p)) return { phase: null, who: null, quick: false, opt: /opponent/.test(p) ? opt : opt };
  if (/^once per turn \(quick effect\)$|^once per opponent'?s turn \(quick effect\)$/.test(p)) return { phase: null, who: /opponent/.test(p) ? 'opponent' : null, quick: true, opt };
  return null;
}

/** Cost clauses: "You can Tribute this card;", "You can discard 1 card;", "You can pay 1000 LP;". */
export function parseCost(text) {
  const raw = lower(text);
  if (!/^you can\b/.test(raw)) return null;
  const p = raw.replace(/^you can\s+/, '').replace(/^(?:target|banish|reveal|tribute|discard|send|destroy|shuffle|return|detach|pay|take)\b/, (v) => v).trim();
  let m;
  if (/^target\b/.test(p)) return null; // targeting is parsed separately
  if (/^banish this card from your (?:gy|graveyard)$|^banish this card from the (?:gy|graveyard)$/.test(p)) return { op: 'banishSelf', from: 'grave' };
  if (/^banish this card from (?:the|your) hand$/.test(p)) return { op: 'banishSelf', from: 'hand' };
  if (/^banish this card from (?:the|your) field$|^banish this card you control$|^banish this (?:face-up )?card from your side of the field$/.test(p)) return { op: 'banishSelf', from: 'field' };
  if (/^banish this card$/.test(p)) return { op: 'banishSelf', from: 'any' };
  if (/^tribute this card$|^tribute this (?:face-up )?card$/.test(p)) return { op: 'tributeSelf' };
  if (/^reveal (?:this card|it)(?: in your hand)?$/.test(p)) return { op: 'revealSelf' };
  if (/^pay half your lp$/.test(p)) return { op: 'payLpHalf' };
  if (/^discard this card$/.test(p)) return { op: 'discardSelf' };
  if (/^reveal this card$|^reveal this card in your hand$/.test(p)) return { op: 'revealSelf' };
  if (/^send this card to the (?:gy|graveyard)$|^send this (?:face-up )?card (?:from the field )?to the (?:gy|graveyard)$|^send this card from your hand to the (?:gy|graveyard)$|^send this card from your (?:hand|field|hand or field) to the (?:gy|graveyard)$/.test(p)) return { op: 'sendSelfGrave' };
  if (/^destroy this card$/.test(p)) return { op: 'destroySelf' };
  if (/^shuffle this card (?:back )?into (?:the|your) deck$|^return this card to the deck$/.test(p)) return { op: 'toDeckSelf' };
  if ((m = /^detach (\d+|one|two|three) (?:xyz )?material/.exec(p))) return { op: 'detach', n: num(m[1]) };
  if ((m = /^pay (\d[\d,]*) (?:lp|life points)/.exec(p))) return { op: 'payLp', n: +m[1].replace(/,/g, '') };
  if ((m = /^discard (\d+|one|two) (?:\w+ )?(?:spell|trap|monster)s?/.exec(p))) return { op: 'discard', n: num(m[1]), filter: parseSpec(p) };
  if ((m = /^take (\d[\d,]*) damage/.exec(p))) return { op: 'damageSelf', n: +m[1].replace(/,/g, '') };
  if ((m = /^(?:discard|send to the gy|send to the graveyard) (\d+|one|two|three|four) (?:other )?cards?/.exec(p))) return { op: 'discard', n: num(m[1]) };
  if ((m = /^(?:banish|remove) (\d+|one|two|three) (?:\w+ )?cards? from your (?:gy|graveyard)/.exec(p)) || (m = /^banish (\d+|one|two) cards? from (?:the|your) gy/.exec(p))) {
    const filter = parseSpec(p.replace(/^.*?cards? from your (?:gy|graveyard)/, ''));
    return { op: 'banishFrom', n: num(m[1]), from: 'grave', filter };
  }
  if ((m = /^banish (\d+|one|two) (?:\w+ )?cards? from your (?:deck|hand|field)/.exec(p))) {
    const from = /deck/.test(p) ? 'deck' : /hand/.test(p) ? 'hand' : 'field';
    return { op: 'banishFrom', n: num(m[1]), from, filter: parseSpec(p.replace(/^.*?cards? from your \w+/, '')) };
  }
  if ((m = /^tribute (\d+|one|two|three) (?:[^,;]*? )?monsters?/.exec(p))) return { op: 'tribute', n: num(m[1]), filter: { ...parseSpec(p.replace(/monsters?\b.*$/, '') ), kind: 'monster' } };
  if ((m = /^(?:destroy|send to the gy|send to the graveyard) (\d+|one|two) (?:other )?(?:\w+ )?(?:monster|card)s? (?:you control|on the field|in your hand)/.exec(p))) {
    return { op: /^destroy/.test(p) ? 'destroyFrom' : 'sendFrom', n: num(m[1]), from: /in your hand/.test(p) ? 'hand' : 'field', filter: parseSpec(p) };
  }
  if ((m = /^(?:discard|banish|tribute|destroy|send to the gy) (\d+|one|two|three) (?:\w+ )?cards? from your hand/.exec(p))) return { op: 'discard', n: num(m[1]) };
  return null;
}

/** Target clauses: "You can target 1 face-up monster your opponent controls;", "Target 1 card in your GY;". */
export function parseTarget(text) {
  const raw = lower(text);
  if (!/^you can target\b|^target\b/.test(raw)) return null;
  const body = raw.replace(/^you can\s+/, '').replace(/^target\s+/, '');
  const cnt = parseCount(body);
  const spec = parseSpec(body);
  const t = { t: 'target', n: cnt, where: spec.where, who: spec.who, filter: spec };
  return t;
}
