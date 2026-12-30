// Groups the clauses of one card text into effects (the IR the runtime executes).
import { splitClauses, num, materialLine, splitSections } from './text.mjs';
import { parseSpec, parseCount, isPronoun } from './spec.mjs';
import { parseTrigger, parseCondition, parseCost, parseTarget, parseHopt, parseLimit, hasQuickMarker, parseHeader } from './clauses.mjs';
import { parseAction } from './actions.mjs';

const lower = (s) => s.toLowerCase().replace(/[.;:\s]+$/, '').trim();

/** Always-on statements -> continuous effect IR (or null). */
export function parseContinuous(text, card) {
  const p = lower(text).replace(/^(?:while|as long as|if)\s+/, '').replace(/^once per turn,\s*/, '').trim();
  let m;
  const selfSel = { t: 'self' };
  const statSelf = (atk, def, per) => ({ kind: 'continuous', cont: { stat: { atk, def }, appliesTo: selfSel, per }, desc: text });
  if ((m = new RegExp(`^this card gains? (\\d[\\d,]*) atk(?: and (\\d[\\d,]*) def|/def)?(?: for each (.+?))?(?: while .*)?$`).exec(p))) return statSelf(+m[1].replace(/,/g, ''), m[2] ? +m[2].replace(/,/g, '') : /\/def/.test(m[0]) ? +m[1].replace(/,/g, '') : 0, m[3] ? { text: m[3] } : null);
  if ((m = /^(?:all |other )?([^,]+?) (?:monsters?|cards?) (?:you control|your opponent controls|on the field)(?:, except .{0,40}?)? gain (\d[\d,]*) atk(?: and (\d[\d,]*) def|\/def)?$/.exec(p))) {
    const spec = parseSpec(m[1]);
    return { kind: 'continuous', cont: { stat: { atk: +m[2].replace(/,/g, ''), def: m[3] ? +m[3].replace(/,/g, '') : /\/def/.test(m[0]) ? +m[2].replace(/,/g, '') : 0 }, appliesTo: { t: 'cards', who: /opponent/.test(m[0]) ? 'opponent' : 'me', where: 'monster', filter: { ...spec, who: undefined } } }, desc: text };
  }
  if (/^cannot be (?:normal |special |flip |synchro |xyz |link |fusion |ritual )?[a-z/ ]*summoned|^this card cannot be (?:normal |special |flip |synchro |xyz |link |fusion |ritual )?[a-z/ ]*(?:summoned|set)|^must (?:first )?be (?:special |synchro |xyz |link |fusion |ritual )?summoned|^unaffected by|^this card'?s? name becomes|^this card is treated as|^this card is (?:also |always )?treated as|^this card is (?:always )?treated as/.test(p)) return { kind: 'rule', rule: p, desc: text };
  if (/^cannot be destroyed by (?:battle|card effects?)|^cannot be targeted by/.test(p)) {
    const op = parseAction('this card ' + p);
    if (op && op.op === 'addProp') return { kind: 'continuous', cont: { props: [op.prop, op.prop2].filter(Boolean), appliesTo: selfSel }, desc: text };
  }
  if (/^your opponent cannot target this card/.test(p)) return { kind: 'continuous', cont: { props: ['cannot_be_targeted'], appliesTo: selfSel }, desc: text };
  if ((m = /^(?:the )?equipped monster gains? (\d[\d,]*) atk(?: and (\d[\d,]*) def|\/def)?$/.exec(p))) return { kind: 'continuous', cont: { stat: { atk: +m[1].replace(/,/g, ''), def: m[2] ? +m[2].replace(/,/g, '') : /\/def/.test(m[0]) ? +m[1].replace(/,/g, '') : 0 }, appliesTo: { t: 'equipped' } }, desc: text };
  if ((m = /^(?:the )?equipped monster (?:cannot attack|loses? \d[\d,]* atk|gains? \d[\d,]* def)/.exec(p))) {
    const op = parseAction('it ' + p.replace(/^the equipped monster /, '').replace(/^equipped monster /, ''));
    if (op) return { kind: 'continuous', cont: op.op === 'stat' ? { stat: { atk: op.atk, def: op.def }, appliesTo: { t: 'equipped' } } : { props: [op.prop], appliesTo: { t: 'equipped' } }, desc: text };
  }
  if (/^this card (?:cannot be|can) (?:destroyed|targeted|attack|attack directly)/.test(p) || /^this card inflicts piercing/.test(p)) {
    const op = parseAction(text);
    if (op && op.op === 'addProp') return { kind: 'continuous', cont: { props: [op.prop, op.prop2].filter(Boolean), appliesTo: selfSel, cond: /while you control no other|if you control no other/.test(p) ? { t: 'control', who: 'me', filter: { kind: 'any' }, n: { min: 0, max: 0 }, excludeSelf: true } : null }, desc: text };
  }
  if ((m = /^(.+?) monsters? (?:your opponent controls|you control|with \d[\d,]* or (?:less|more) atk)? ?(?:cannot|can(?:not)?) attack$/).exec(p) || /^(?:your opponent'?s?|all|all other) monsters cannot attack/.test(p)) {
    const spec = parseSpec(p.replace(/ cannot attack$/, ''));
    return { kind: 'continuous', cont: { props: ['cannot_attack'], appliesTo: { t: 'cards', who: spec.who, where: 'monster', filter: spec } }, desc: text };
  }
  if (/^your opponent cannot target (?:this card|.+) for attacks?/.test(p)) return { kind: 'continuous', cont: { props: ['cannot_be_attack_target'], appliesTo: /this card/.test(p) ? selfSel : { t: 'cards', who: 'me', where: 'monster', filter: parseSpec(p) } }, desc: text };
  if (/^you take no battle damage|^no battle damage|^your opponent takes no battle damage/.test(p)) return { kind: 'continuous', cont: { props: ['no_battle_damage'], appliesTo: selfSel }, desc: text };
  if (/^your opponent cannot (?:activate|special summon|normal summon)/.test(p) || /^neither player can/.test(p) || /^cards? your opponent controls cannot/.test(p)) {
    const op = parseAction(p);
    if (op && (op.op === 'lock' || op.op === 'addProp')) return { kind: 'continuous', cont: { lock: op, appliesTo: null }, desc: text };
  }
  return null;
}

/** Summoning procedures written as "You can Special Summon this card (from your hand) by Tributing 1 monster". */
function parseSummonProcedure(text) {
  const p = lower(text);
  const m = /^you can (?:special |normal |tribute |synchro |xyz |link |fusion |ritual )?summon this (?:banished )?card(?: ?\(from your (hand|gy|graveyard|deck|banished)\)| from your (hand|gy|graveyard|deck|banished))?(?: by (.+?))?(?:,? (?:and|but) .+)?$/.exec(p);
  if (!m) return null;
  const where = m[1] || m[2] || (/banished card/.test(p) ? 'banished' : null);
  const from = where ? (/gy|graveyard/.test(where) ? 'grave' : where) : 'hand';
  const by = m[3] ? 'you can ' + m[3] : null;
  const cost = by ? parseCost(by) : null;
  const op = { op: 'summon', sel: { t: 'self' }, pos: 'attack' };
  return { kind: 'ignition', range: [from], costs: cost ? [cost] : [], ops: [op], desc: text };
}

const newEffect = (kind, extra = {}) => ({ kind, event: null, who: null, phase: null, range: null, costs: [], target: null, cond: null, ops: [], opt: null, mandatory: false, speed: null, desc: '', approx: 0, ...extra });
const andCond = (a, b) => (!a ? b : !b ? a : { t: 'and', c: [a, b] });

/** Splits ", you can X" / ", then X" / ", also X" tails so a condition and its effect become separate clauses. */
function splitCommaTails(clauses) {
  const out = [];
  const tail = /^\s*,\s*(?:(?:then|also|and if you do,|and if you do|if you do,)\s+)?(?:you can\s+|target\s+|destroy\s|draw\s|add\s|special summon\s|banish\s|return\s|send\s|gain\s|inflict\s|negate\s|reveal\s|shuffle\s|take\s|place\s|look\s|excavate\s|your opponent\s|change\s|halve\s|discard\s|equip\s|activate\s|mill\s)/;
  for (const c of clauses) {
    // the first comma-tail that is outside quoted names
    let cut = -1, q = false;
    for (let i = 0; i < c.text.length; i++) { if (c.text[i] === '"') q = !q; if (!q && cut < 0 && tail.test(c.text.slice(i))) { cut = i; break; } }
    // only split when the head is a clause we understand (a condition / trigger); otherwise the whole sentence stays together
    const head = cut > 0 ? c.text.slice(0, cut).trim() : '';
    const headOk = !/^(?:if|when|while)\b/i.test(head) || !!parseCondition(head) || !!(parseTrigger(head) && !parseTrigger(head).unknown);
    if (cut > 0 && headOk && !/",\s*(?:then|also)\s+[^"]*"$/.test(c.text)) {
      const head = c.text.slice(0, cut), rest = c.text.slice(cut).replace(/^\s*,\s*/, '');
      out.push({ text: head, term: ':', start: c.start });
      out.push({ text: rest, term: c.term, start: c.start + head.length + 2 });
    } else out.push(c);
  }
  return out;
}

/** Compiles one text section (the pendulum section or the monster section). */
export function compileSection(card, text, pendulum) {
  const isSpell = card.type === 'Spell Card';
  const isTrap = card.type === 'Trap Card';
  const isSpellTrap = isSpell || isTrap;
  const effects = [];
  const unparsed = [];
  let cur = null;
  const start = (kind, extra) => { cur = newEffect(kind, extra); effects.push(cur); return cur; };
  if (isSpellTrap) start('activate', { range: isTrap ? ['set'] : ['hand', 'set'], speed: isTrap ? 2 : 1 });
  const clauses = splitCommaTails(splitClauses(text)).map((c) => ({ ...c, text: c.text.replace(/^[●•▪◆]\s*/, '').trim(), term: c.term }));
  let group = null; // shared once-per-turn group ("You can only use 1 of these effects per turn")
  for (let i = 0; i < clauses.length; i++) {
    const c = clauses[i];
    // "then target 1 card ..." / "also destroy it" continue the previous clause: drop the connector
    if (/^(?:then|also)\s+/i.test(c.text) && !/^then\s+(?:you can|target|destroy|draw|add|special|banish|return|send|gain|inflict|negate|reveal|shuffle|take|place|look|excavate|change|halve|discard|equip|activate|mill|your)/i.test(c.text)) { /* keep: handled by the action parser */ }
    else if (/^(?:then|also)\s+/i.test(c.text)) c.text = c.text.replace(/^(?:then|also)\s+/i, '');
    const p = lower(c.text);
    if (!p) continue;
    // --- once-per-turn / only-once sentences attach to the effect before them
    const hopt = parseHopt(c.text);
    if (hopt) {
      if (hopt.kind === 'effect') {
        if (/of these effects|each of the following effects|either of these effects|either effect|only \d+ of/.test(p)) { group = { ...hopt.limit, group: 'shared' }; for (const e of effects) if (e.ops?.length) e.opt = e.opt || group; }
        else for (let j = effects.length - 1; j >= 0; j--) if (effects[j].ops?.length) { effects[j].opt = effects[j].opt || hopt.limit; break; }
      } else if (hopt.kind === 'activation' && isSpellTrap && effects[0]) effects[0].opt = effects[0].opt || hopt.limit;
      continue;
    }
    // a standalone "(Quick Effect):" marker introduces a new effect that can be used on either player's turn
    if (/^\(quick effect\)$|^\(this is a quick effect\)$/.test(p) && c.term === ':') { start('quick', { speed: 2, opt: group || null, mandatory: false }); continue; }
    if (/^\(quick effect\)$|^\(this is a quick effect\)$/.test(p)) { if (cur && !cur.ops?.length) { cur.kind = cur.kind === 'trigger' ? 'trigger' : 'quick'; cur.speed = 2; } continue; }
    if (/^you can only control|^you can only (?:have|control) \d+|^you cannot (?:normal |special )?summon|^this card must be|^this card cannot be used|^only \d+ |^this effect cannot be negated|^this effect cannot be negated by|^you can (?:activate|use) \d+ of these effects|^activate \d+ of these effects|^you can either:|^you can only (?:set|activate) this card|^once per turn, you can either|^equip this card to that target, or$|^either:|^when you do$|^if summoned this way$|^when summoned this way$|^if it does|^otherwise, |^you cannot conduct your battle phase|^you can (?:declare|normal summon this card without)|^immediately after this effect resolves|^you can normal summon this card without tributing|^it can be activated this turn|^this card can be (?:activated|set)|^you can (?:set|activate) (?:this|that) card|^you cannot (?:special |normal )?summon monsters? (?:the turn|during)|^you cannot activate|^neither player can|^you can only (?:special |normal |flip |tribute )?summon|^if (?:this card is|summoned) this way|^unless|^you can (?:only )?use|^you must also tribute|^if you (?:control|have) .*,? you can (?:normal|special) summon/.test(p)) continue;
    if (/^(?:you can )?activate this effect;?$/.test(p)) { if (cur) cur.mandatory = false; continue; }
    // --- "FLIP:" and numbered option headers ("● 1:")
    if (/^flip$/.test(p) && c.term === ':') { start('trigger', { event: ['flipped', 'flip_summoned'], mandatory: false, self: true }); continue; }
    if (/^\d+\+?$|^\d+ or \d+$|^(?:fire|water|earth|wind|light|dark|divine)$|^this turn$/.test(p) && c.term === ':') { start(cur?.kind === 'quick' || group ? 'ignition' : 'ignition', { opt: group }); continue; }
    // --- summoning procedure ("You can Special Summon this card (from your hand) by Tributing 1 monster")
    const proc = !isSpellTrap ? parseSummonProcedure(c.text) : null;
    if (proc) {
      // "If <condition>, you can Special Summon this card (from your hand)": keep the condition that preceded it
      if (cur && !cur.ops?.length && !cur.costs?.length && !cur.target && cur.cond) { proc.cond = cur.cond; effects.pop(); }
      effects.push(proc); cur = proc; continue;
    }
    // --- headers: "Once per turn:", "During the Main Phase (Quick Effect):", "During your Standby Phase:", "During your opponent's turn:"
    const header = parseHeader(c.text);
    if (c.term === ':' && header) {
      const next = lower(clauses[i + 1]?.text || '');
      // a fixed phase ("During your Standby Phase:", "At the start of the Battle Phase:") is a trigger on that phase
      if (header.phase && !header.quick && ['standby', 'end', 'battle', 'draw'].includes(header.phase) && !/^you can (?:target|tribute|discard|banish|detach|pay|send|reveal|destroy)/.test(next)) {
        start('trigger', { event: 'phase_start', phase: header.phase, who: header.who || 'me', opt: header.opt || group || null, mandatory: !next.startsWith('you can') });
        continue;
      }
      start(header.quick ? 'quick' : 'ignition', { opt: header.opt || (group || null), phase: header.phase, who: header.who, headerEnd: header.endOf, mandatory: false });
      if (header.selfPos) cur.cond = { t: 'selfPos', pos: header.selfPos };
      continue;
    }
    if (c.term === ':' && /^(?:heads|tails|monster|spell|trap|card|monster card|effect|\d+ or more|\d+\+? or more|once per turn, during your main phase, except .*)$/.test(p)) continue;
    if (/^\(you can only gain this effect once per turn\.?\)$|^\(this is a (?:quick|trigger) effect\.?\)$/.test(p)) continue;
    if (/^(?:otherwise|then|until the end of this turn|for the rest of this turn|apply these effects in sequence|you can apply (?:the following|this|\d+ of these) effects?|you can treat it as a non-tuner|cannot be used as (?:xyz |link |synchro |fusion )?material|this card must attack if able|increase its level by \d+|give control of this card|your opponent cannot activate any spell\/trap cards until the end of the damage step|you can normal summon it to have it|\d+ tuners? \+ .+non-tuners?)\b/.test(p)) continue;
    // --- triggers
    const trig = parseTrigger(c.text);
    if (trig && !trig.unknown && !trig.unsupported) {
      if (isSpellTrap && effects[0].ops?.length) {
        // a later sentence of a Continuous/Equip Spell or Trap ("When this card leaves the field, destroy the target.") is its own trigger
        start('trigger', { event: trig.event, who: trig.who, phase: trig.phase, reason: trig.reason, range: ['spell'], mandatory: !/^(?:you can|target)/.test(lower(clauses[i + 1]?.text || '')), self: trig.self === false ? false : (trig.self || true) });
        if (trig.quickResponse) { cur.kind = 'quick'; cur.speed = 2; cur.event = null; cur.cond = { t: 'chain', who: trig.who, kind: trig.kind }; }
        continue;
      }
      if (isSpellTrap) {
        // a Spell/Trap activation condition ("When an opponent's monster declares an attack:")
        const t = effects[0];
        if (trig.quickResponse) { t.cond = andCond(t.cond, { t: 'chain', who: trig.who, kind: trig.kind }); if (isTrap) { t.speed = 3; t.range = ['set']; } }
        else if (trig.event === 'attack_declared') { t.cond = andCond(t.cond, { t: 'attack', who: trig.who }); if (isSpell && !card.race.includes('Quick')) { /* normal spells cannot respond */ } }
        else if (trig.event === 'phase_start') t.cond = andCond(t.cond, { t: 'phase', phase: trig.phase, who: trig.who });
        else if (trig.event) t.cond = andCond(t.cond, { t: 'event', event: trig.event, who: trig.who });
      } else {
        const next = lower(clauses[i + 1]?.text || '');
        const mandatory = !next.startsWith('you can') && !next.startsWith('target') && !/once per turn/.test(next) && !parseHeader(next);
        start('trigger', { event: trig.event, who: trig.who, phase: trig.phase, reason: trig.reason, from: trig.from, mandatory, self: trig.self === false ? false : (trig.self || true), opt: /^once per turn/.test(p) ? { per: 'turn', count: 1, scope: 'name' } : null });
        if (trig.quickResponse) { cur.kind = 'quick'; cur.speed = 2; cur.event = null; cur.cond = { t: 'chain', who: trig.who, kind: trig.kind }; }
        if (pendulum) cur.range = ['pendulum'];
      }
      continue;
    }
    if (trig?.unsupported) { unparsed.push(c.text); continue; }
    // --- conditions ("If you control a Dragon monster:", "While this card is face-up on the field:")
    if (/^(?:if|while|as long as|provided that)\b/.test(p)) {
      const cond = parseCondition(c.text);
      if (cond) {
        if (!cur || cur.ops.length) start(isSpellTrap ? 'activate' : 'ignition');
        cur.cond = andCond(cur.cond, cond);
        if (cond.t === 'selfLocation' && !isSpellTrap) cur.range = [cond.where];
        continue;
      }
      const cont = parseContinuous(c.text, card);
      if (cont) { effects.push(cont); cur = null; continue; }
      unparsed.push(c.text); if (cur) cur.approx++;
      continue;
    }
    // --- costs ("You can Tribute this card;") - also imperative costs that end a clause with ";" ("Pay 1000 LP;")
    const costText = /^you can\b/.test(p) ? c.text : (c.term === ';' || /^pay \d/.test(p)) ? 'you can ' + c.text : null;
    if (costText) {
      const cost = parseCost(costText);
      if (cost) {
        if (!cur || cur.ops.length || (cur.kind === 'trigger' && cur.mandatory)) start(isSpellTrap ? 'activate' : 'ignition', { range: pendulum ? ['pendulum'] : null });
        cur.costs.push(cost); cur.mandatory = false;
        cur.desc = cur.desc || c.text;
        continue;
      }
    }
    // --- "You can draw 1 card." / "You can change this card to face-down Defense Position." (optional actions)
    if (/^you can\b/.test(p)) {
      const op = parseAction(c.text.replace(/^you can\s+/i, ''));
      if (op) {
        if (!cur || cur.ops.length || cur.kind === 'trigger') start(isSpellTrap ? 'activate' : 'ignition', { range: pendulum ? ['pendulum'] : null, opt: group });
        cur.ops.push(op); cur.desc = cur.desc || c.text;
        continue;
      }
    }
    // --- targets ("You can target 1 monster on the field;", "Target 1 card in your GY;")
    if (/^(?:you can )?target\b/.test(p)) {
      const t = parseTarget(c.text);
      if (t) {
        if (!cur || cur.ops.length || (cur.kind === 'trigger' && cur.mandatory && !/^target/.test(p))) start(isSpellTrap ? 'activate' : 'ignition', { range: pendulum ? ['pendulum'] : null });
        cur.target = t; if (/^you can/.test(p)) cur.mandatory = false;
        continue;
      }
    }
    // --- declarative sentences of monsters ("This card can attack directly.", "All Warriors you control gain 300 ATK.") are always-on
    if (!isSpellTrap && /^(?:this card|all |other |monsters? |cards? |your opponent|you take|neither player|cards? )/.test(p)) {
      const cont = parseContinuous(c.text, card);
      if (cont) {
        if (cont.kind === 'rule') continue;
        effects.push(cont); cur = null; continue;
      }
    }
    // --- actions
    const op = parseAction(c.text);
    if (op) {
      if (!cur) start(isSpellTrap ? 'activate' : 'ignition', { range: pendulum ? ['pendulum'] : null });
      cur.ops.push(op); cur.desc = cur.desc || c.text;
      continue;
    }
    // --- always-on statements
    const cont = parseContinuous(c.text, card);
    if (cont) {
      if (cont.kind === 'rule') { /* summoning restrictions: kept out of the IR (no engine rule yet) */ continue; }
      effects.push(cont); cur = null; continue;
    }
    if (/^you can only|^you cannot activate|^this card'?s? (?:name|type)|^cannot be used as|^the (?:atk|def) of|^neither player|^this card can only|^must be (?:special |synchro |xyz |link |fusion |ritual )?summoned|^this card is (?:also )?treated as|^while this card (?:is )?face-up|^unaffected/.test(p)) { unparsed.push(c.text); continue; }
    unparsed.push(c.text); if (cur) cur.approx++;
  }
  // where the card IS when the trigger fires: "sent to the GY" triggers fire from the GY, "returned to the hand" from the hand
  const TRIGGER_RANGE = { sent_to_grave: 'grave', destroyed: 'grave', battle_destroyed: 'grave', left_field: 'grave', banished: 'banished', added_to_hand: 'hand', returned_to_hand: 'hand' };
  for (const e of effects) {
    if (!e.ops) continue; // continuous effects have no ops
    if (e.kind === 'trigger' && !isSpellTrap) {
      const ev = [].concat(e.event || []);
      const zone = ev.map((x) => TRIGGER_RANGE[x]).find(Boolean);
      e.range = pendulum ? ['pendulum'] : zone ? [zone] : ['monster'];
    }
    if ((e.kind === 'ignition' || e.kind === 'quick') && !e.range) e.range = pendulum ? ['pendulum'] : ['monster'];
    if (isSpell && e.kind === 'activate' && !e.range) e.range = ['hand'];
    // timing headers become conditions: "During the End Phase:", "During your opponent's turn"
    if (e.phase && e.kind !== 'trigger') {
      const c = { t: 'phase', phase: e.phase, who: e.who || 'me' };
      e.cond = e.cond ? { t: 'and', c: [c, e.cond] } : c;
      if (e.headerEnd) e.cond = { t: 'and', c: [e.cond, { t: 'phaseEnd' }] };
    }
    if (e.opt?.group) e.optGroup = true;
  }
  return { effects: effects.filter((e) => e.ops?.length || (e.kind === 'continuous' && e.cont)), unparsed };
}

/** Compiles a whole card (both Pendulum sections) into its IR. */
export function compileCard(card) {
  const sections = splitSections(card.desc);
  const effects = [];
  const unparsed = [];
  for (const s of sections) {
    let text = s.text;
    const mat = materialLine(card, text);
    if (mat) text = text.slice(text.indexOf(mat) + mat.length).trim();
    const r = compileSection(card, text, s.pendulum);
    for (const e of r.effects) { if (s.pendulum && e.kind === 'continuous') e.cont = { ...e.cont, pendulum: true }; effects.push(e); }
    unparsed.push(...r.unparsed);
  }
  return { id: card.id, name: card.name, frameType: card.frameType, type: card.type, effects, unparsed };
}

/** Removes internal helper fields, keeps the IR JSON-serialisable and compact. */
export function cleanEffect(e) {
  const out = { kind: e.kind };
  if (e.range) out.range = e.range;
  if (e.event) out.event = e.event;
  if (e.who) out.who = e.who;
  if (e.phase) out.phase = e.phase;
  if (e.reason) out.reason = e.reason;
  if (e.from) out.from = e.from;
  if (e.self === 'by' || e.self === 'attacker' || e.self === 'equipped') out.self = e.self;
  if (e.mandatory) out.mandatory = true;
  if (e.opt) out.opt = e.opt;
  if (e.speed) out.speed = e.speed;
  if (e.cond) out.cond = e.cond;
  if (e.costs?.length) out.costs = e.costs;
  if (e.target) out.target = e.target;
  if (e.ops?.length) out.ops = e.ops;
  if (e.cont) out.cont = e.cont;
  if (e.approx) out.approx = e.approx;
  out.desc = e.desc || (e.kind === 'continuous' ? '' : '');
  return out;
}
