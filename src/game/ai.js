// Duel AI: always takes winning attacks, tributes for big monsters, hides weak ones.
import { ActionType as T, Phase } from '../websocket/protobuf.js';

const cost = (c) => (c.level >= 7 ? 2 : c.level >= 5 ? 1 : 0);
export const isExtra = (c) => c.isXyz || c.isSynchro || c.isFusion || c.isLink || c.isRitual;

export function chooseAction(d, me = d.player2, foe = d.player1) {
  const end = { type: T.END_PHASE };
  const turn = d.turnNumber;
  if (![Phase.MAIN_1, Phase.BATTLE, Phase.MAIN_2].includes(d.currentPhase)) return end;
  const slip = { easy: 0.3, normal: 0.1, hard: 0.03, expert: 0 }[d.difficulty] ?? 0;
  if (me.aiTurn !== turn) { me.aiTurn = turn; me.aiTried = new Set(); }
  // Never repeat a move in one turn, so a rejected one cannot loop
  const once = (a) => {
    const key = `${a.type}:${a.cardInstanceId || a.attackerId}`;
    if (me.aiTried.has(key)) return null;
    me.aiTried.add(key);
    return a;
  };
  const atk = (c) => d.atk(c);
  const mine = () => me.field.monsterZones.filter(Boolean);
  const theirs = foe.field.monsterZones.filter(Boolean);
  const threat = Math.max(0, ...theirs.filter((m) => m.faceUp && !m.inDefense).map(atk));
  // face-down stats stay hidden from the AI: it guesses 1500
  const wall = (m) => (!m.faceUp ? 1500 : m.inDefense ? d.def(m) : atk(m));
  const useful = (c) => !theirs.length || theirs.some((t) => atk(c) > wall(t));
  const movable = (m) => m.summonedTurn !== turn && !me.changedPosition.has(m.instanceId) && !me.attackedThisTurn.has(m.instanceId);

  const attack = () => {
    if (turn === 0 || d.currentPhase === Phase.MAIN_2) return null;
    const moves = [];
    for (const m of mine()) {
      if (!m.faceUp || m.inDefense || me.attackedThisTurn.has(m.instanceId) || d.script.hasProp(m, 'cannot_attack')) continue;
      const A = atk(m);
      if (!theirs.length) moves.push({ m, id: 0, score: A });
      for (const t of theirs) {
        const W = wall(t);
        let score = null;
        // weakest winner takes the biggest threat, keeping strong monsters free
        if (A > W) score = (t.faceUp ? 2000 + atk(t) + (t.inDefense ? 0 : A - W) : 500) - A / 10;
        else if (A === W && t.faceUp && !t.inDefense && mine().length > theirs.length) score = 100;
        if (score !== null) moves.push({ m, id: t.instanceId, score });
      }
    }
    moves.sort((a, b) => b.score - a.score);
    if (Math.random() < slip) moves.reverse();
    for (const v of moves) {
      const a = once({ type: T.ATTACK, attackerId: v.m.instanceId, targetId: v.id });
      if (a) return a;
    }
    return null;
  };
  const summon = () => {
    if (me.hasNormalSummoned) return null;
    const fodder = mine().sort((a, b) => atk(a) - atk(b));
    const c = me.hand
      .filter((c) => c.isMonster && !isExtra(c) && cost(c) <= fodder.length
        && (cost(c) ? atk(c) > atk(fodder[cost(c) - 1]) : fodder.length < 5))
      .sort((a, b) => atk(b) - atk(a))[0];
    if (!c) return null;
    if (!cost(c) && !useful(c) && threat > atk(c)) return once({ type: T.SET, cardInstanceId: c.instanceId });
    return once({ type: T.SUMMON, cardInstanceId: c.instanceId, tributeIds: fodder.slice(0, cost(c)).map((m) => m.instanceId) });
  };
  const raise = () => {
    for (const m of mine()) {
      if (turn === 0 || !m.inDefense || !movable(m) || !useful(m) || atk(m) < threat) continue;
      const a = once(m.faceUp ? { type: T.CHANGE_POSITION, cardInstanceId: m.instanceId, toDefense: false }
        : { type: T.FLIP_SUMMON, cardInstanceId: m.instanceId });
      if (a) return a;
    }
    return null;
  };
  const defend = () => {
    for (const m of mine()) {
      if (!m.faceUp || m.inDefense || m.isLink || !movable(m) || atk(m) >= threat) continue;
      const a = once({ type: T.CHANGE_POSITION, cardInstanceId: m.instanceId, toDefense: true });
      if (a) return a;
    }
    return null;
  };
  const effect = () => {
    for (const c of d.cardsIn(me, ['hand', 'monster', 'spell', 'field', 'grave'])) {
      if (c.isTrap || (c.name === 'Dark Hole' && mine().length >= theirs.length)) continue;
      if (!d.script.activatableEffects(c, me.userId).length) continue;
      const a = once({ type: T.ACTIVATE, cardInstanceId: c.instanceId });
      if (a) return a;
    }
    return null;
  };
  const extra = () => {
    if (d.difficulty === 'easy') return null;
    for (const f of ['tryXYZSummon', 'trySynchroSummon', 'tryLinkSummon', 'tryFusionSummon']) {
      const move = d[f](me);
      const a = move && once(move);
      if (a) return a;
    }
    return null;
  };
  const backrow = () => {
    if (!me.field.spellTrapZones.some((z) => !z)) return null;
    for (const c of me.hand) {
      if (!(c.isTrap || c.isSpell) || c.isField) continue;
      const a = once({ type: T.SET, cardInstanceId: c.instanceId });
      if (a) return a;
    }
    return null;
  };

  // In the Battle Phase attack first: any other move closes it
  const steps = d.currentPhase === Phase.BATTLE
    ? [attack, extra, effect, summon, backrow, defend]
    : [extra, effect, summon, raise, attack, backrow, defend];
  for (const step of steps) { const a = step(); if (a) return a; }
  return end;
}
