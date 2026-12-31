// GENERATED from lua/lib/card-kit.lua by tools/luajs - shared card-script library
import { T, fmt, idx, len, pairsOf, setIdx, sfind, tostr, typeOf } from '../../scripting/lua-rt.js';

const kit_player = (g, who) => {
  if ((who === "opponent")) {
    return g.opponent;
  }
  return g.player;
};
const kit_players = (g, who) => {
  if ((who === "both")) {
    return [g.player, g.opponent];
  }
  return [kit_player(g, who)];
};
const kit_clone = (d) => {
  let t = {};
  if ((d != null)) {
    for (const [k, v] of pairsOf(d)) {
      setIdx(t, k, v);
    }
  }
  return t;
};
const kit_contains_ci = (text, needle) => {
  if (((text == null) || (needle == null))) {
    return false;
  }
  return (sfind(String(tostr(text)).toLowerCase(), String(tostr(needle)).toLowerCase(), 1, true) != null);
};
const kit_is_in = (value, list) => {
  let $0;
  $0 = list;
  for (let $i1 = 0; $i1 < $0.length; $i1++) {
    const i = $i1 + 1; const x = $0[$i1];
    if ((x === value)) {
      return true;
    }
  }
  return false;
};
const kit_kind_ok = (kind, h) => {
  if ((kind === "spelltrap")) {
    return (h.isSpell() || h.isTrap());
  }
  if ((kind === "spell")) {
    return h.isSpell();
  }
  if ((kind === "trap")) {
    return h.isTrap();
  }
  if ((kind === "monster")) {
    return h.isMonster();
  }
  return true;
};
const kit_matches = (f, h, g) => {
  let $0;
  if ((f == null)) {
    return true;
  }
  if (((f.kind != null) && !(T(kit_kind_ok(f.kind, h))))) {
    return false;
  }
  if (((f.faceUp != null) && (h.faceUp !== f.faceUp))) {
    return false;
  }
  if (((f.pos != null) && (h.position !== f.pos))) {
    return false;
  }
  if (((f.race != null) && (h.race !== f.race))) {
    return false;
  }
  if (((f.attribute != null) && (h.attribute !== f.attribute))) {
    return false;
  }
  if ((f.names != null)) {
    let hit = false;
    $0 = f.names;
    for (let $i2 = 0; $i2 < $0.length; $i2++) {
      const i = $i2 + 1; const n = $0[$i2];
      if (T(kit_contains_ci(h.name, n))) {
        hit = true;
      }
    }
    if (!((hit != null && hit !== false))) {
      return false;
    }
  }
  if (((f.exclude != null) && T(kit_contains_ci(h.name, f.exclude)))) {
    return false;
  }
  if (((f.level != null) && (h.level !== f.level))) {
    return false;
  }
  if (((f.levelMax != null) && (h.level > f.levelMax))) {
    return false;
  }
  if (((f.levelMin != null) && (h.level < f.levelMin))) {
    return false;
  }
  if (((f.atk != null) && (h.baseAtk !== f.atk))) {
    return false;
  }
  if (((f.atkMax != null) && (h.baseAtk > f.atkMax))) {
    return false;
  }
  if (((f.atkMin != null) && (h.baseAtk < f.atkMin))) {
    return false;
  }
  if (((f.isNormal != null && f.isNormal !== false) && !(h.isNormal()))) {
    return false;
  }
  if (((f.isEffect != null && f.isEffect !== false) && !(h.isEffect()))) {
    return false;
  }
  if (((f.typeInc != null) && !(h.typeIncludes(f.typeInc)))) {
    return false;
  }
  if (((f.nonTuner != null && f.nonTuner !== false) && h.isTuner())) {
    return false;
  }
  if (((f.isFusion != null && f.isFusion !== false) && !(h.isFusion()))) {
    return false;
  }
  if (((f.isSynchro != null && f.isSynchro !== false) && !(h.isSynchro()))) {
    return false;
  }
  if (((f.isXyz != null && f.isXyz !== false) && !(h.isXyz()))) {
    return false;
  }
  if (((f.isLink != null && f.isLink !== false) && !(h.isLink()))) {
    return false;
  }
  if (((f.isRitual != null && f.isRitual !== false) && !(h.isRitual()))) {
    return false;
  }
  if (((f.isToken != null && f.isToken !== false) && !(h.typeIncludes("Token")))) {
    return false;
  }
  if (((f.isContinuous != null && f.isContinuous !== false) && !(h.isContinuous()))) {
    return false;
  }
  if (((f.isQuickPlay != null && f.isQuickPlay !== false) && !(h.isQuickPlay()))) {
    return false;
  }
  if (((f.isFieldSpell != null && f.isFieldSpell !== false) && !(h.isFieldSpell()))) {
    return false;
  }
  if (((f.isTuner != null && f.isTuner !== false) && !(h.isTuner()))) {
    return false;
  }
  if (((f.nonTuner != null && f.nonTuner !== false) && h.isTuner())) {
    return false;
  }
  if (((f.isExtra != null && f.isExtra !== false) && !(h.isExtraDeckMonster()))) {
    return false;
  }
  if (((f.isPendulum != null && f.isPendulum !== false) && !(h.typeIncludes("Pendulum")))) {
    return false;
  }
  if (((f.def != null) && (h.baseDef !== f.def))) {
    return false;
  }
  if (((f.defMax != null) && (h.baseDef > f.defMax))) {
    return false;
  }
  if (((f.defMin != null) && (h.baseDef < f.defMin))) {
    return false;
  }
  if (((f.notFusion != null && f.notFusion !== false) && h.isFusion())) {
    return false;
  }
  if (((f.notSynchro != null && f.notSynchro !== false) && h.isSynchro())) {
    return false;
  }
  if (((f.notXyz != null && f.notXyz !== false) && h.isXyz())) {
    return false;
  }
  if (((f.notLink != null && f.notLink !== false) && h.isLink())) {
    return false;
  }
  if (((f.notRitual != null && f.notRitual !== false) && h.isRitual())) {
    return false;
  }
  if (((f.notToken != null && f.notToken !== false) && h.typeIncludes("Token"))) {
    return false;
  }
  if ((((f.excludeSelf != null && f.excludeSelf !== false) && (g.card != null)) && (h.uid === g.card.uid))) {
    return false;
  }
  return true;
};
const kit_where = (where, g, p, f) => {
  let $0, $1;
  if ((where === "monster")) {
    return g.monsters(p, (h) => {
      return kit_matches(f, h, g);
    });
  }
  if ((where === "spelltrap")) {
    return g.spellTraps(p, (h) => {
      return kit_matches(f, h, g);
    });
  }
  if ((where === "hand")) {
    return g.hand(p, (h) => {
      return kit_matches(f, h, g);
    });
  }
  if ((where === "grave")) {
    return g.grave(p, (h) => {
      return kit_matches(f, h, g);
    });
  }
  if ((where === "banished")) {
    return g.banished(p, (h) => {
      return kit_matches(f, h, g);
    });
  }
  if ((where === "deck")) {
    return g.deck(p, (h) => {
      return kit_matches(f, h, g);
    });
  }
  if ((where === "extra")) {
    return g.extraDeck(p, (h) => {
      return kit_matches(f, h, g);
    });
  }
  let out = [];
  $0 = g.monsters(p, (x) => {
    return kit_matches(f, x, g);
  });
  for (let $i1 = 0; $i1 < $0.length; $i1++) {
    const i = $i1 + 1; const h = $0[$i1];
    out.push(h);
  }
  $1 = g.spellTraps(p, (x) => {
    return kit_matches(f, x, g);
  });
  for (let $i1 = 0; $i1 < $1.length; $i1++) {
    const i = $i1 + 1; const h = $1[$i1];
    out.push(h);
  }
  return out;
};
const kit_candidates = (sel, g) => {
  let $0, $1, $2, $3;
  if ((sel == null)) {
    sel = {
      t: "self",
    };
  }
  let t = sel.t;
  if (((t === "target") && (sel.where == null))) {
    return g.targets;
  }
  if ((t === "self")) {
    if ((g.card != null)) {
      return [g.card];
    }
    return [];
  }
  if ((t === "event")) {
    return g.eventCards;
  }
  if ((t === "chainCard")) {
    if (((g.chainLink != null) && (g.chainLink.card != null))) {
      return [g.chainLink.card];
    }
    return [];
  }
  if ((t === "equipped")) {
    let uid = g.flag(g.card, "equip");
    let h = g.find(uid);
    if (((h != null) && (h.onField != null && h.onField !== false))) {
      return [h];
    }
    return [];
  }
  if ((t === "deckTop")) {
    return g.deckTop(g.player, ((sel.n != null && sel.n !== false) ? sel.n : 1));
  }
  let f = kit_clone(sel.filter);
  let who = sel.who;
  if ((who == null)) {
    who = f.who;
  }
  if ((who == null)) {
    who = "both";
  }
  let where = sel.where;
  if ((where == null)) {
    where = "field";
  }
  let out = [];
  $0 = kit_players(g, who);
  for (let $i1 = 0; $i1 < $0.length; $i1++) {
    const i = $i1 + 1; const p = $0[$i1];
    if ((typeOf(where) === "table")) {
      $1 = where;
      for (let $i3 = 0; $i3 < $1.length; $i3++) {
        const k = $i3 + 1; const w = $1[$i3];
        $2 = kit_where(w, g, p, f);
        for (let $i4 = 0; $i4 < $2.length; $i4++) {
          const j = $i4 + 1; const h = $2[$i4];
          out.push(h);
        }
      }
    } else {
      $3 = kit_where(where, g, p, f);
      for (let $i3 = 0; $i3 < $3.length; $i3++) {
        const j = $i3 + 1; const h = $3[$i3];
        out.push(h);
      }
    }
  }
  return out;
};
const kit_pick = async (g, sel, title) => {
  let pool = kit_candidates(sel, g);
  if ((len(pool) === 0)) {
    return [];
  }
  let n = sel.n;
  if ((n == null)) {
    n = [];
  }
  let minv = n.min;
  if ((minv == null)) {
    minv = 1;
  }
  let maxv = n.max;
  if ((maxv == null)) {
    maxv = 1;
  }
  if ((minv > len(pool))) {
    minv = len(pool);
  }
  if ((maxv > len(pool))) {
    maxv = len(pool);
  }
  if (((maxv >= len(pool)) && (n.all != null && n.all !== false))) {
    return pool;
  }
  if (((minv === maxv) && (minv === len(pool)))) {
    return pool;
  }
  if ((title == null)) {
    title = "Select cards";
  }
  return await g.selectCards({
    from: pool,
    min: minv,
    max: maxv,
    title: title,
  });
};
const kit_num = (v) => {
  if ((typeOf(v) === "number")) {
    return v;
  }
  return 0;
};
const kit_cmp = (a, op, b) => {
  if ((op === "<=")) {
    return (a <= b);
  }
  if ((op === ">=")) {
    return (a >= b);
  }
  if ((op === "<")) {
    return (a < b);
  }
  if ((op === ">")) {
    return (a > b);
  }
  return (a === b);
};
const kit_event_name_ok = (evname, allowed) => {
  if ((allowed == null)) {
    return false;
  }
  if ((typeOf(allowed) === "table")) {
    return kit_is_in(evname, allowed);
  }
  return (allowed === evname);
};
const kit_check_cond = (g, cond, ev) => {
  let $0, $1, $2, $3, $4;
  if ((cond == null)) {
    return true;
  }
  if ((ev == null)) {
    ev = g.event;
  }
  let me = g.player;
  let opp = g.opponent;
  let t = cond.t;
  if ((t === "and")) {
    $0 = cond.c;
    for (let $i2 = 0; $i2 < $0.length; $i2++) {
      const i = $i2 + 1; const c = $0[$i2];
      if (!(T(kit_check_cond(g, c, ev)))) {
        return false;
      }
    }
    return true;
  }
  if ((t === "or")) {
    $1 = cond.c;
    for (let $i2 = 0; $i2 < $1.length; $i2++) {
      const i = $i2 + 1; const c = $1[$i2];
      if (T(kit_check_cond(g, c, ev))) {
        return true;
      }
    }
    return false;
  }
  if ((t === "selfOnField")) {
    return (((g.card != null) && (g.card.onField === true)) && (g.card.faceUp === true));
  }
  if ((t === "selfLocation")) {
    return ((g.card != null) && (g.card.location === cond.where));
  }
  if ((t === "selfPos")) {
    return ((g.card != null) && (g.card.position === cond.pos));
  }
  if ((t === "selfSummoned")) {
    return (g.card != null);
  }
  if ((t === "selfTargeted")) {
    return true;
  }
  if ((t === "equipped")) {
    let uid = g.flag(g.card, "equip");
    let h = g.find(uid);
    return ((h != null) && (h.onField === true));
  }
  if ((t === "lp")) {
    return kit_cmp(g.lp(kit_player(g, cond.who)), cond.op, kit_num(cond.n));
  }
  if ((t === "lpCompare")) {
    return kit_cmp(g.lp(me), cond.op, g.lp(opp));
  }
  if ((t === "hand")) {
    return kit_cmp(len(g.hand(kit_player(g, cond.who))), cond.op, kit_num(cond.n));
  }
  if ((t === "zoneCount")) {
    let p = kit_player(g, cond.who);
    let c = 0;
    if ((cond.where === "deck")) {
      c = g.deckCount(p);
    } else if ((cond.where === "hand")) {
      c = len(g.hand(p));
    } else if ((cond.where === "grave")) {
      c = len(g.grave(p));
    } else {
      c = len(g.banished(p));
    }
    return kit_cmp(c, cond.op, kit_num(cond.n));
  }
  if ((t === "control")) {
    let p = kit_player(g, cond.who);
    let f = kit_clone(cond.filter);
    let w = "field";
    if (((((((((f.where === "monster") || (f.where === "spelltrap")) || (f.where === "field")) || (f.where === "hand")) || (f.where === "grave")) || (f.where === "banished")) || (f.where === "deck")) || (f.where === "extra"))) {
      w = f.where;
    }
    f.where = w;
    f.excludeSelf = cond.excludeSelf;
    let list = kit_where(w, g, p, f);
    let cnt = len(list);
    let n = cond.n;
    let minv = 1;
    let maxv = 99;
    if ((n != null)) {
      if ((n.min != null)) {
        minv = n.min;
      }
      if ((n.max != null)) {
        maxv = n.max;
      }
    }
    return ((cnt >= minv) && (cnt <= maxv));
  }
  if ((t === "controlCompare")) {
    let a = len(g.monsters(kit_player(g, cond.who)));
    let other = g.player;
    if ((cond.who === "me")) {
      other = g.opponent;
    }
    let b = len(g.monsters(other));
    if ((cond.op === ">")) {
      return (a > b);
    }
    return (a < b);
  }
  if ((t === "chain")) {
    let l = g.chainLink;
    if ((l == null)) {
      return false;
    }
    if (((cond.who === "opponent") && (l.player === g.player))) {
      return false;
    }
    if (((cond.who === "me") && (l.player !== g.player))) {
      return false;
    }
    if (((cond.kind === "spell") && !(l.card.isSpell()))) {
      return false;
    }
    if (((cond.kind === "trap") && !(l.card.isTrap()))) {
      return false;
    }
    if (((cond.kind === "monster") && !(l.card.isMonster()))) {
      return false;
    }
    return true;
  }
  if ((t === "attack")) {
    let a = g.attack;
    if ((a == null)) {
      return false;
    }
    if ((cond.who === "opponent")) {
      return (a.player !== g.player);
    }
    return true;
  }
  if ((t === "phase")) {
    if ((g.phase !== cond.phase)) {
      return false;
    }
    if ((cond.who === "opponent")) {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    }
    if ((cond.who === "me")) {
      return g.isMyTurn;
    }
    return true;
  }
  if ((t === "phaseEnd")) {
    return true;
  }
  if ((t === "event")) {
    if ((ev == null)) {
      return false;
    }
    if (((cond.event != null) && !(T(kit_event_name_ok(ev.name, cond.event))))) {
      return false;
    }
    if (((cond.reason != null) && (ev.reason !== cond.reason))) {
      return false;
    }
    if (((cond.who === "opponent") && (ev.player === g.player))) {
      return false;
    }
    if ((((cond.who === "me") && (ev.player != null)) && (ev.player !== g.player))) {
      return false;
    }
    if ((cond.summonType != null)) {
      let st = ev.summonType;
      if ((st == null)) {
        st = "special";
      }
      if ((typeOf(cond.summonType) === "table")) {
        if (!(T(kit_is_in(st, cond.summonType)))) {
          return false;
        }
      } else if ((st !== cond.summonType)) {
        return false;
      }
    }
    if (((cond.kind != null) && (ev.card != null))) {
      if (((cond.kind === "monster") && !(ev.card.isMonster()))) {
        return false;
      }
      if (((cond.kind === "spell") && !(ev.card.isSpell()))) {
        return false;
      }
      if (((cond.kind === "trap") && !(ev.card.isTrap()))) {
        return false;
      }
    }
    if (((cond.controller != null) && (ev.card != null))) {
      if (((cond.controller === "me") && (ev.card.controller !== g.player))) {
        return false;
      }
      if (((cond.controller === "opponent") && (ev.card.controller !== g.opponent))) {
        return false;
      }
    }
    return true;
  }
  if ((t === "hasCounter")) {
    let f = kit_clone(cond.filter);
    f.hasCounter = null;
    let who = ((cond.who != null && cond.who !== false) ? cond.who : "both");
    let where = ((cond.where != null && cond.where !== false) ? cond.where : "field");
    let list = kit_candidates({
      t: "cards",
      who: who,
      where: where,
      filter: f,
    }, g);
    let total = 0;
    $2 = list;
    for (let $i2 = 0; $i2 < $2.length; $i2++) {
      const i = $i2 + 1; const h = $2[$i2];
      if (((cond.kind == null) || (h.raw.counterMap != null))) {
        if ((cond.kind != null)) {
          total = (total + (T($3 = idx(((h.raw.counterMap != null && h.raw.counterMap !== false) ? h.raw.counterMap : []), cond.kind)) ? $3 : 0));
        }
      }
    }
    if ((cond.kind == null)) {
      $4 = list;
      for (let $i3 = 0; $i3 < $4.length; $i3++) {
        const i = $i3 + 1; const h = $4[$i3];
        for (const [k, v] of pairsOf(((h.raw.counterMap != null && h.raw.counterMap !== false) ? h.raw.counterMap : []))) {
          total = (total + v);
        }
      }
    }
    let op = ((cond.op != null && cond.op !== false) ? cond.op : ">=");
    let need = ((cond.n != null && cond.n !== false) ? cond.n : 1);
    if ((op === ">=")) {
      return (total >= need);
    }
    if ((op === "<=")) {
      return (total <= need);
    }
    if ((op === ">")) {
      return (total > need);
    }
    if ((op === "<")) {
      return (total < need);
    }
    return (total === need);
  }
  if ((t === "hasCard")) {
    let f = kit_clone(cond.filter);
    let list = kit_candidates({
      t: "cards",
      who: ((cond.who != null && cond.who !== false) ? cond.who : "both"),
      where: ((cond.where != null && cond.where !== false) ? cond.where : "field"),
      filter: f,
    }, g);
    return (len(list) > 0);
  }
  return true;
};
const kit_target = async (g, sel) => {
  let $0;
  let all = kit_candidates(sel, g);
  let pool = [];
  $0 = all;
  for (let $i1 = 0; $i1 < $0.length; $i1++) {
    const i = $i1 + 1; const h = $0[$i1];
    if (!(T(g.host.hasProp(h.raw, "cannot_be_targeted")))) {
      pool.push(h);
    }
  }
  if ((len(pool) === 0)) {
    return false;
  }
  let n = sel.n;
  let minv = 1;
  let maxv = 1;
  if ((n != null)) {
    if ((n.min != null)) {
      minv = n.min;
    }
    if ((n.max != null)) {
      maxv = n.max;
    }
  }
  if ((minv > len(pool))) {
    minv = len(pool);
  }
  if ((maxv > len(pool))) {
    maxv = len(pool);
  }
  let picked;
  if (((minv === maxv) && (minv === len(pool)))) {
    picked = pool;
  } else {
    picked = await g.selectCards({
      from: pool,
      min: minv,
      max: maxv,
      title: "Choose target(s)",
    });
  }
  if ((len(picked) === 0)) {
    return false;
  }
  g.setTargets(picked);
  if (((g.card == null) || !(g.card.isMonster()))) {
    g.setFlag(g.card, "equip", picked[0].uid);
  }
  return true;
};
const kit_pay = async (g, cost) => {
  let $0, $1, $2;
  let me = g.player;
  let op = cost.op;
  if ((op === "noop")) {
    return true;
  }
  if ((op === "tributeSelf")) {
    g.sendToGrave([g.card], {
      reason: "tribute",
    });
    return true;
  }
  if ((op === "discardSelf")) {
    g.discard([g.card], {
      reason: "cost",
    });
    return true;
  }
  if ((op === "banishSelf")) {
    g.banish([g.card]);
    return true;
  }
  if ((op === "revealSelf")) {
    g.reveal([g.card]);
    return true;
  }
  if ((op === "sendSelfGrave")) {
    g.sendToGrave([g.card], {
      reason: "cost",
    });
    return true;
  }
  if ((op === "destroySelf")) {
    g.destroy([g.card]);
    return true;
  }
  if ((op === "toDeckSelf")) {
    g.toDeck([g.card], {
      position: "shuffle",
    });
    return true;
  }
  if ((op === "detach")) {
    let mats = [];
    if ((g.card.raw.materials != null)) {
      $0 = g.card.raw.materials;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const i = $i3 + 1; const id = $0[$i3];
        let h = g.find(id);
        if ((h != null)) {
          mats.push(h);
        }
      }
    }
    if ((len(mats) < cost.n)) {
      return false;
    }
    $1 = cost.n;
    for (let i = 1; i <= $1; i += 1) {
      let m = idx(mats, i);
      let keep = [];
      $2 = g.card.raw.materials;
      for (let $i3 = 0; $i3 < $2.length; $i3++) {
        const j = $i3 + 1; const id = $2[$i3];
        if ((id !== m.raw.instanceId)) {
          keep.push(id);
        }
      }
      g.card.raw.materials = keep;
      g.sendToGrave([m]);
    }
    return true;
  }
  if ((op === "payLp")) {
    if ((g.lp(me) < cost.n)) {
      return false;
    }
    g.damage(me, cost.n, {
      reason: "cost",
    });
    return true;
  }
  if ((op === "payLpHalf")) {
    g.damage(me, Math.floor((g.lp(me) / 2)), {
      reason: "cost",
    });
    return true;
  }
  if ((op === "damageSelf")) {
    if ((g.lp(me) <= cost.n)) {
      return false;
    }
    g.damage(me, cost.n, {
      reason: "cost",
    });
    return true;
  }
  if ((op === "discard")) {
    let pool = g.hand(me, (h) => {
      let $0;
      return (T($0 = kit_matches(cost.filter, h, g)) ? ((g.card == null) || (h.uid !== g.card.uid)) : $0);
    });
    let picked = await g.selectCards({
      from: pool,
      min: cost.n,
      max: cost.n,
      title: fmt("Discard %d card(s)", cost.n),
    });
    if ((len(picked) < cost.n)) {
      return false;
    }
    g.discard(picked, {
      reason: "cost",
    });
    return true;
  }
  if ((op === "tribute")) {
    let pool = g.monsters(me, (h) => {
      return kit_matches(cost.filter, h, g);
    });
    let picked = await g.selectCards({
      from: pool,
      min: cost.n,
      max: cost.n,
      title: fmt("Tribute %d monster(s)", cost.n),
    });
    if ((len(picked) < cost.n)) {
      return false;
    }
    g.sendToGrave(picked, {
      reason: "tribute",
    });
    return true;
  }
  if ((((op === "banishFrom") || (op === "destroyFrom")) || (op === "sendFrom"))) {
    let where = "field";
    if ((cost.from === "grave")) {
      where = "grave";
    } else if ((cost.from === "hand")) {
      where = "hand";
    }
    let filter = kit_clone(cost.filter);
    if ((where === "hand")) {
      filter.excludeSelf = true;
    }
    let pool = kit_candidates({
      t: "cards",
      who: "me",
      where: where,
      filter: filter,
    }, g);
    let verb = "Send";
    if ((op === "banishFrom")) {
      verb = "Banish";
    } else if ((op === "destroyFrom")) {
      verb = "Destroy";
    }
    let label = where;
    if ((where === "grave")) {
      label = "GY";
    }
    let title = fmt("%s %d card(s) from your %s", verb, cost.n, label);
    let picked = await g.selectCards({
      from: pool,
      min: cost.n,
      max: cost.n,
      title: title,
    });
    if ((len(picked) < cost.n)) {
      return false;
    }
    if ((op === "banishFrom")) {
      g.banish(picked);
    } else if ((op === "destroyFrom")) {
      g.destroy(picked);
    } else {
      g.sendToGrave(picked, {
        reason: "cost",
      });
    }
    return true;
  }
  return true;
};
const kit_op = async (g, op) => {
  let $0, $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22, $23, $24, $25, $26, $27, $28, $29, $30, $31, $32, $33;
  if (((op == null) || (op.op === "noop"))) {
    return;
  }
  let me = g.player;
  let opp = g.opponent;
  let sel = op.sel;
  if ((sel == null)) {
    sel = {
      t: "self",
    };
  }
  let kind = op.op;
  if ((kind === "draw")) {
    let targets = [kit_player(g, op.who)];
    if ((op.who === "both")) {
      targets = [me, opp];
    }
    $0 = targets;
    for (let $i2 = 0; $i2 < $0.length; $i2++) {
      const i = $i2 + 1; const p = $0[$i2];
      if (g.canDraw(p, op.n)) {
        g.draw(p, op.n);
      }
    }
    return;
  }
  if ((kind === "mill")) {
    g.mill(kit_player(g, op.who), op.n);
    return;
  }
  if ((kind === "millBanish")) {
    let top = g.deckTop(me, op.n);
    if ((len(top) < op.n)) {
      return;
    }
    g.banish(top, {
      faceDown: true,
    });
    return;
  }
  if ((kind === "damage")) {
    if ((op.who === "both")) {
      g.damage(g.player, op.n);
      g.damage(g.opponent, op.n);
    } else {
      g.damage(kit_player(g, op.who), op.n);
    }
    return;
  }
  if ((kind === "heal")) {
    if ((op.who === "both")) {
      g.heal(g.player, op.n);
      g.heal(g.opponent, op.n);
    } else {
      g.heal(kit_player(g, op.who), op.n);
    }
    return;
  }
  if ((kind === "halveLp")) {
    let p = kit_player(g, op.who);
    g.setLP(p, Math.floor((g.lp(p) / 2)));
    return;
  }
  if ((kind === "setLp")) {
    g.setLP(kit_player(g, op.who), op.value);
    return;
  }
  if ((kind === "destroy")) {
    g.destroy(await kit_pick(g, sel, "Choose cards to destroy"));
    return;
  }
  if ((kind === "banish")) {
    g.banish(await kit_pick(g, sel, "Choose cards to banish"), {
      faceDown: (op.faceDown === true),
    });
    return;
  }
  if ((kind === "toHand")) {
    g.toHand(await kit_pick(g, sel, "Choose cards to return to the hand"));
    return;
  }
  if ((kind === "toDeck")) {
    g.toDeck(await kit_pick(g, sel, "Choose cards to return to the Deck"), {
      position: ((op.pos != null && op.pos !== false) ? op.pos : "shuffle"),
    });
    return;
  }
  if ((kind === "toGrave")) {
    g.sendToGrave(await kit_pick(g, sel, "Choose cards to send to the GY"));
    return;
  }
  if ((kind === "tribute")) {
    let picked = await kit_pick(g, sel, "Choose monsters to Tribute");
    if ((len(picked) > 0)) {
      g.sendToGrave(picked, {
        reason: "tribute",
      });
    }
    return;
  }
  if ((kind === "toExtra")) {
    g.toExtraDeck(await kit_pick(g, sel));
    return;
  }
  if ((kind === "discard")) {
    let pool = g.hand(me, (h) => {
      let $0;
      return (T($0 = kit_matches(op.filter, h, g)) ? ((g.card == null) || (h.uid !== g.card.uid)) : $0);
    });
    let picked = await g.selectCards({
      from: pool,
      min: op.n,
      max: op.n,
      title: fmt("Discard %d card(s)", op.n),
    });
    g.discard(picked, {
      reason: "discard",
    });
    return;
  }
  if ((kind === "discardRandom")) {
    let players = [kit_player(g, op.who)];
    if ((op.who === "both")) {
      players = [me, opp];
    }
    $1 = players;
    for (let $i2 = 0; $i2 < $1.length; $i2++) {
      const pi = $i2 + 1; const p = $1[$i2];
      if ((((op.who === "me") && !((op.random != null && op.random !== false))) && !((op.all != null && op.all !== false)))) {
        let pool = g.hand(me);
        let picked = await g.selectCards({
          from: pool,
          min: op.n,
          max: op.n,
          title: fmt("Discard %d card(s)", op.n),
        });
        g.discard(picked, {
          reason: "discard",
        });
      } else {
        let hand = [];
        $2 = g.hand(p);
        for (let $i4 = 0; $i4 < $2.length; $i4++) {
          const i = $i4 + 1; const h = $2[$i4];
          hand.push(h);
        }
        let i = 1;
        let limit = op.n;
        if ((op.all != null && op.all !== false)) {
          limit = len(hand);
        }
        while (((i <= limit) && (len(hand) > 0))) {
          let k = (g.random(len(hand)) + 1);
          let h = idx(hand, k);
          hand.splice(k - 1, 1)[0];
          g.discard([h], {
            reason: "discard",
          });
          i = (i + 1);
        }
      }
    }
    return;
  }
  if ((kind === "addExtraDeck")) {
    let cards = await kit_pick(g, sel, "Choose a card to add to the Extra Deck");
    $3 = cards;
    for (let $i2 = 0; $i2 < $3.length; $i2++) {
      const i = $i2 + 1; const h = $3[$i2];
      g.duel.moveCard(h.raw, "extra", {
        reason: "effect",
        by: me,
      });
      h.raw.faceUp = true;
    }
    return;
  }
  if ((kind === "statPer")) {
    let targets = await kit_pick(g, sel, "Choose a monster");
    let sources = kit_candidates(op.source, g);
    let total = 0;
    $4 = sources;
    for (let $i2 = 0; $i2 < $4.length; $i2++) {
      const i = $i2 + 1; const h = $4[$i2];
      if ((op.key === "def")) {
        total = (total + h.baseDef);
      } else {
        total = (total + h.baseAtk);
      }
    }
    $5 = targets;
    for (let $i2 = 0; $i2 < $5.length; $i2++) {
      const i = $i2 + 1; const h = $5[$i2];
      if ((op.key === "def")) {
        g.modifyStat(h, {
          def: total,
        }, {
          duration: ((op.dur != null && op.dur !== false) ? op.dur : "end_turn"),
        });
      } else {
        g.modifyStat(h, {
          atk: total,
        }, {
          duration: ((op.dur != null && op.dur !== false) ? op.dur : "end_turn"),
        });
      }
    }
    return;
  }
  if ((kind === "placeSpell")) {
    let cards = await kit_pick(g, sel, "Choose a card to place");
    $6 = cards;
    for (let $i2 = 0; $i2 < $6.length; $i2++) {
      const i = $i2 + 1; const h = $6[$i2];
      g.setCard(h, {
        zone: "spell",
        faceUp: true,
      });
    }
    return;
  }
  if ((kind === "add")) {
    let pool = kit_candidates(sel, g);
    if ((len(pool) === 0)) {
      return;
    }
    let picked = await kit_pick(g, sel, "Choose a card to add to your hand");
    if ((len(picked) === 0)) {
      return;
    }
    g.toHand(picked);
    g.reveal(picked);
    if (((sel.where === "deck") || (sel.t === "deckTop"))) {
      g.shuffle(me);
    }
    return;
  }
  if ((kind === "summon")) {
    if ((op.unequip != null && op.unequip !== false)) {
      g.specialSummon(g.card, {
        position: "attack",
      });
      return;
    }
    let pool = kit_candidates(sel, g);
    let pickable = [];
    $7 = pool;
    for (let $i2 = 0; $i2 < $7.length; $i2++) {
      const i = $i2 + 1; const h = $7[$i2];
      if ((h.location !== "monster")) {
        pickable.push(h);
      }
    }
    let zones = g.freeMonsterZones(me);
    if (((len(pickable) === 0) || (zones === 0))) {
      return;
    }
    let minv = 1;
    let maxv = 1;
    if ((sel.n != null)) {
      if ((sel.n.min != null)) {
        minv = sel.n.min;
      }
      if ((sel.n.max != null)) {
        maxv = sel.n.max;
      }
    }
    minv = Math.min(minv, len(pickable));
    maxv = Math.min(maxv, len(pickable));
    minv = Math.min(minv, zones);
    maxv = Math.min(maxv, zones);
    let chosen = await g.selectCards({
      from: pickable,
      min: minv,
      max: maxv,
      title: "Choose a monster to Special Summon",
    });
    $8 = chosen;
    for (let $i2 = 0; $i2 < $8.length; $i2++) {
      const i = $i2 + 1; const h = $8[$i2];
      if ((g.freeMonsterZones(me) > 0)) {
        g.specialSummon(h, {
          position: ((op.pos != null && op.pos !== false) ? op.pos : "attack"),
        });
      }
    }
    return;
  }
  if ((kind === "stat")) {
    let cards = await kit_pick(g, sel);
    $9 = cards;
    for (let $i2 = 0; $i2 < $9.length; $i2++) {
      const i = $i2 + 1; const h = $9[$i2];
      g.modifyStat(h, {
        atk: ((op.atk != null && op.atk !== false) ? op.atk : 0),
        def: ((op.def != null && op.def !== false) ? op.def : 0),
      }, {
        duration: ((op.dur != null && op.dur !== false) ? op.dur : "end_turn"),
      });
    }
    return;
  }
  if ((kind === "setStat")) {
    let cards = await kit_pick(g, sel);
    $10 = cards;
    for (let $i2 = 0; $i2 < $10.length; $i2++) {
      const i = $i2 + 1; const h = $10[$i2];
      if ((op.key === "def")) {
        g.modifyStat(h, {
          setDef: op.value,
        }, {
          duration: "permanent",
        });
      } else {
        g.modifyStat(h, {
          setAtk: op.value,
        }, {
          duration: "permanent",
        });
      }
    }
    return;
  }
  if ((kind === "addProp")) {
    let cards = await kit_pick(g, sel);
    let dur = ((op.dur != null && op.dur !== false) ? op.dur : "end_turn");
    $11 = cards;
    for (let $i2 = 0; $i2 < $11.length; $i2++) {
      const i = $i2 + 1; const h = $11[$i2];
      g.addProp(h, op.prop, {
        duration: dur,
      });
      if ((op.prop2 != null)) {
        g.addProp(h, op.prop2, {
          duration: dur,
        });
      }
    }
    return;
  }
  if ((kind === "negate")) {
    g.negate(g.chainLink, {
      destroy: (op.destroy === true),
    });
    let nextOp = op["then"];
    if ((nextOp != null)) {
      if (((typeOf(nextOp) === "table") && (nextOp.op == null))) {
        $12 = nextOp;
        for (let $i4 = 0; $i4 < $12.length; $i4++) {
          const i = $i4 + 1; const sub = $12[$i4];
          await kit_op(g, sub);
        }
      } else {
        await kit_op(g, nextOp);
      }
    }
    return;
  }
  if ((kind === "negateAttack")) {
    g.negateAttack();
    return;
  }
  if ((kind === "changePos")) {
    let cards = await kit_pick(g, sel);
    $13 = cards;
    for (let $i2 = 0; $i2 < $13.length; $i2++) {
      const i = $i2 + 1; const h = $13[$i2];
      if ((op.pos === "facedown")) {
        if (h.isMonster()) {
          g.changePosition(h, "facedown");
        }
      } else if ((op.pos === "toggle")) {
        if (h.inAttackPosition()) {
          g.changePosition(h, "defense");
        } else {
          g.changePosition(h, "attack");
        }
      } else {
        g.changePosition(h, op.pos);
      }
    }
    return;
  }
  if ((kind === "lock")) {
    let targets = [kit_player(g, op.who)];
    if ((op.who === "both")) {
      targets = [me, opp];
    }
    $14 = targets;
    for (let $i2 = 0; $i2 < $14.length; $i2++) {
      const i = $i2 + 1; const p = $14[$i2];
      if ((op.kind === "summon")) {
        if ((g.duel.summonLock == null)) {
          g.duel.summonLock = [];
        }
        setIdx(g.duel.summonLock, p, g.duel.turnNumber);
      } else {
        let all = [];
        $15 = g.hand(p);
        for (let $i4 = 0; $i4 < $15.length; $i4++) {
          const j = $i4 + 1; const h = $15[$i4];
          all.push(h);
        }
        $16 = g.spellTraps(p);
        for (let $i4 = 0; $i4 < $16.length; $i4++) {
          const j = $i4 + 1; const h = $16[$i4];
          all.push(h);
        }
        $17 = g.monsters(p);
        for (let $i4 = 0; $i4 < $17.length; $i4++) {
          const j = $i4 + 1; const h = $17[$i4];
          all.push(h);
        }
        $18 = all;
        for (let $i4 = 0; $i4 < $18.length; $i4++) {
          const j = $i4 + 1; const h = $18[$i4];
          let skip = false;
          if (((op.kind === "spell") && !(h.isSpell()))) {
            skip = true;
          }
          if (((op.kind === "trap") && !(h.isTrap()))) {
            skip = true;
          }
          if (((op.kind === "monster") && !(h.isMonster()))) {
            skip = true;
          }
          if (!((skip != null && skip !== false))) {
            g.addProp(h, "cannot_activate", {
              duration: ((op.dur != null && op.dur !== false) ? op.dur : "end_turn"),
            });
          }
        }
      }
    }
    return;
  }
  if ((kind === "noBattleDamage")) {
    g.noBattleDamage(kit_player(g, op.who));
    return;
  }
  if ((kind === "lookDeck")) {
    let top = g.deckTop(me, op.n);
    if ((len(top) === 0)) {
      return;
    }
    let pool = top;
    if ((op.filter != null)) {
      let filtered = [];
      $19 = top;
      for (let $i3 = 0; $i3 < $19.length; $i3++) {
        const i = $i3 + 1; const h = $19[$i3];
        if (T(kit_matches(op.filter, h, g))) {
          filtered.push(h);
        }
      }
      pool = filtered;
    }
    let chosen = [];
    if ((len(pool) > 0)) {
      let cnt = ((op.add != null && op.add !== false) ? op.add : 1);
      if ((cnt > len(pool))) {
        cnt = len(pool);
      }
      chosen = await g.selectCards({
        from: pool,
        min: cnt,
        max: cnt,
        title: "Choose card(s) to add to your hand",
      });
    }
    g.reveal(top);
    g.toHand(chosen);
    $20 = top;
    for (let $i2 = 0; $i2 < $20.length; $i2++) {
      const i = $i2 + 1; const h = $20[$i2];
      let keep = false;
      $21 = chosen;
      for (let $i3 = 0; $i3 < $21.length; $i3++) {
        const j = $i3 + 1; const c = $21[$i3];
        if ((c.uid === h.uid)) {
          keep = true;
        }
      }
      if (!((keep != null && keep !== false))) {
        g.toDeck(h, {
          position: "top",
        });
      }
    }
    return;
  }
  if ((kind === "revealHand")) {
    g.reveal(g.hand(kit_player(g, op.who)));
    return;
  }
  if ((kind === "shuffle")) {
    g.shuffle(me);
    return;
  }
  if ((kind === "equip")) {
    let target = g.targets[0];
    if ((target == null)) {
      let picked = await g.selectCards({
        from: g.monsters("both", (h) => {
          return (h.faceUp === true);
        }),
        min: 1,
        max: 1,
        title: "Choose a monster to equip",
      });
      target = picked[0];
    }
    if ((target == null)) {
      g.destroy([g.card]);
      return;
    }
    g.setFlag(g.card, "equip", target.uid);
    return;
  }
  if ((kind === "attach")) {
    let target = g.targets[0];
    if ((target != null)) {
      g.attachMaterial(target, [g.card]);
    }
    return;
  }
  if ((kind === "attachCards")) {
    let card = await kit_pick(g, sel, "Choose cards to attach");
    if (((len(card) === 0) && (g.card != null))) {
      card = [g.card];
    }
    g.attachMaterial(g.card, card);
    return;
  }
  if ((kind === "detach")) {
    let cards = await kit_pick(g, sel, "Choose an Xyz Monster");
    $22 = cards;
    for (let $i2 = 0; $i2 < $22.length; $i2++) {
      const i = $i2 + 1; const h = $22[$i2];
      g.detachMaterial(h, ((op.n != null && op.n !== false) ? op.n : 1));
    }
    return;
  }
  if ((kind === "pendulumSet")) {
    return g.duel.placeInPendulumZone(g.card.raw, me);
  }
  if ((kind === "counter")) {
    let cards = await kit_pick(g, sel, "Choose cards for counters");
    let cnt = ((op.n != null && op.n !== false) ? op.n : 1);
    $23 = cards;
    for (let $i2 = 0; $i2 < $23.length; $i2++) {
      const i = $i2 + 1; const h = $23[$i2];
      if ((op.mode === "remove")) {
        g.removeCounter(h, ((op.kind != null && op.kind !== false) ? op.kind : "counter"), cnt);
      } else if ((op.mode === "removeAll")) {
        g.removeCounter(h, ((op.kind != null && op.kind !== false) ? op.kind : "counter"), 99);
      } else {
        g.addCounter(h, ((op.kind != null && op.kind !== false) ? op.kind : "counter"), cnt);
      }
    }
    return;
  }
  if ((kind === "distributeCounter")) {
    let srcs = await kit_pick(g, sel, "Choose a card with counters");
    let total = 0;
    $24 = srcs;
    for (let $i2 = 0; $i2 < $24.length; $i2++) {
      const i = $i2 + 1; const h = $24[$i2];
      let cnt = g.counterCount(h, op.kind);
      total = (total + cnt);
      if ((cnt > 0)) {
        g.removeCounter(h, op.kind, cnt);
      }
    }
    let dsts = await kit_pick(g, op.target, "Choose cards to place counters on");
    if (((total > 0) && (len(dsts) > 0))) {
      let each = Math.floor((total / len(dsts)));
      let rem = (total - (each * len(dsts)));
      $25 = dsts;
      for (let $i3 = 0; $i3 < $25.length; $i3++) {
        const i = $i3 + 1; const h = $25[$i3];
        let n = each;
        if ((i <= rem)) {
          n = (n + 1);
        }
        if ((n > 0)) {
          g.addCounter(h, op.kind, n);
        }
      }
    }
    return;
  }
  if ((kind === "control")) {
    let cards = await kit_pick(g, sel, "Choose a monster");
    let to = me;
    if ((op.who === "opponent")) {
      to = opp;
    }
    $26 = cards;
    for (let $i2 = 0; $i2 < $26.length; $i2++) {
      const i = $i2 + 1; const h = $26[$i2];
      g.changeControl(h, to);
    }
    return;
  }
  if ((kind === "level")) {
    let cards = await kit_pick(g, sel, "Choose a monster");
    $27 = cards;
    for (let $i2 = 0; $i2 < $27.length; $i2++) {
      const i = $i2 + 1; const h = $27[$i2];
      if ((op.value != null)) {
        g.setLevel(h, op.value, {
          duration: ((op.dur != null && op.dur !== false) ? op.dur : "permanent"),
        });
      } else {
        g.modifyLevel(h, ((op.delta != null && op.delta !== false) ? op.delta : 0), {
          duration: ((op.dur != null && op.dur !== false) ? op.dur : "end_turn"),
        });
      }
    }
    return;
  }
  if ((kind === "setCard")) {
    let cards = await kit_pick(g, sel, "Choose a card to Set");
    $28 = cards;
    for (let $i2 = 0; $i2 < $28.length; $i2++) {
      const i = $i2 + 1; const h = $28[$i2];
      g.setCard(h, {
        zone: op.zone,
        faceUp: op.faceUp,
      });
    }
    return;
  }
  if ((kind === "token")) {
    let cnt = ((op.count != null && op.count !== false) ? op.count : 1);
    $29 = cnt;
    for (let i = 1; i <= $29; i += 1) {
      g.createToken({
        name: ((op.name != null && op.name !== false) ? op.name : "Token"),
        atk: ((op.atk != null && op.atk !== false) ? op.atk : 0),
        def: ((op.def != null && op.def !== false) ? op.def : 0),
        level: ((op.level != null && op.level !== false) ? op.level : 1),
        attribute: op.attribute,
        race: op.race,
        position: op.pos,
      }, kit_player(g, ((op.who != null && op.who !== false) ? op.who : "me")));
    }
    return;
  }
  if (((((((kind === "extraSummon") || (kind === "fusionSummon")) || (kind === "synchroSummon")) || (kind === "xyzSummon")) || (kind === "linkSummon")) || (kind === "ritualSummon"))) {
    let k = op.kind;
    if ((kind === "fusionSummon")) {
      k = "fusion";
    }
    if ((kind === "synchroSummon")) {
      k = "synchro";
    }
    if ((kind === "xyzSummon")) {
      k = "xyz";
    }
    if ((kind === "linkSummon")) {
      k = "link";
    }
    if ((kind === "ritualSummon")) {
      k = "ritual";
    }
    if ((k == null)) {
      k = "fusion";
    }
    let targets = kit_candidates(sel, g);
    let avail = [];
    $30 = targets;
    for (let $i2 = 0; $i2 < $30.length; $i2++) {
      const i = $i2 + 1; const h = $30[$i2];
      if ((h.location !== "monster")) {
        avail.push(h);
      }
    }
    if ((len(avail) === 0)) {
      return;
    }
    let picked = await g.selectCards({
      from: avail,
      min: 1,
      max: 1,
      title: "Choose a monster to Summon",
    });
    let target = picked[0];
    if ((target == null)) {
      return;
    }
    let mats = [];
    let msel = op.mats;
    if ((msel != null)) {
      let pool = kit_candidates(msel, g);
      let mn = ((msel.n != null && msel.n !== false) ? msel.n : {
        min: 1,
        max: 99,
        all: true,
      });
      if ((mn.all != null && mn.all !== false)) {
        mats = pool;
      } else {
        let minv = ((mn.min != null && mn.min !== false) ? mn.min : 1);
        let maxv = ((mn.max != null && mn.max !== false) ? mn.max : minv);
        if (((k === "xyz") && (maxv < 2))) {
          maxv = 2;
        }
        if (((k === "xyz") && (minv < 2))) {
          minv = 2;
        }
        if ((maxv > len(pool))) {
          maxv = len(pool);
        }
        if ((minv > maxv)) {
          minv = maxv;
        }
        if ((len(pool) > 0)) {
          mats = await g.selectCards({
            from: pool,
            min: minv,
            max: maxv,
            title: "Choose materials",
          });
        }
      }
    }
    g.extraSummon(k, target, mats, {
      position: op.pos,
    });
    return;
  }
  if ((kind === "pendulumSummon")) {
    g.pendulumSummon([], []);
    return;
  }
  if ((kind === "tributeSummon")) {
    let targets = kit_candidates(sel, g);
    if ((len(targets) === 0)) {
      return;
    }
    let picked = await g.selectCards({
      from: targets,
      min: 1,
      max: 1,
      title: "Choose a monster to Tribute Summon",
    });
    let target = picked[0];
    if ((target == null)) {
      return;
    }
    let tribs = [];
    if ((op.tributes != null)) {
      tribs = await kit_pick(g, op.tributes, "Choose monsters to Tribute");
    }
    g.tributeSummon(target, tribs);
    return;
  }
  if ((kind === "scaleStat")) {
    let cards = await kit_pick(g, sel, "Choose a monster");
    $31 = cards;
    for (let $i2 = 0; $i2 < $31.length; $i2++) {
      const i = $i2 + 1; const h = $31[$i2];
      let f = ((op.factor != null && op.factor !== false) ? op.factor : 0.5);
      let change = {};
      if ((op.key === "atk")) {
        change.setAtk = Math.floor((h.atk * f));
      } else if ((op.key === "def")) {
        change.setDef = Math.floor((h.def * f));
      } else {
        change.setAtk = Math.floor((h.atk * f));
        change.setDef = Math.floor((h.def * f));
      }
      g.modifyStat(h, change, {
        duration: ((op.dur != null && op.dur !== false) ? op.dur : "end_turn"),
      });
    }
    return;
  }
  if ((kind === "damagePer")) {
    let p = kit_player(g, ((op.who != null && op.who !== false) ? op.who : "opponent"));
    let cards = kit_candidates(sel, g);
    let total = 0;
    $32 = cards;
    for (let $i2 = 0; $i2 < $32.length; $i2++) {
      const i = $i2 + 1; const h = $32[$i2];
      let v = h.baseAtk;
      if ((op.stat === "def")) {
        v = h.baseDef;
      }
      if ((op.stat === "level")) {
        v = h.level;
      }
      total = (total + (v * ((op.mult != null && op.mult !== false) ? op.mult : 1)));
    }
    if ((total > 0)) {
      g.damage(p, total);
    }
    return;
  }
  if ((kind === "healPer")) {
    let cards = kit_candidates(sel, g);
    let total = 0;
    $33 = cards;
    for (let $i2 = 0; $i2 < $33.length; $i2++) {
      const i = $i2 + 1; const h = $33[$i2];
      let v = h.baseAtk;
      if ((op.stat === "def")) {
        v = h.baseDef;
      }
      if ((op.stat === "level")) {
        v = h.level;
      }
      total = (total + (v * ((op.mult != null && op.mult !== false) ? op.mult : 1)));
    }
    if ((total > 0)) {
      g.heal(kit_player(g, ((op.who != null && op.who !== false) ? op.who : "me")), total);
    }
    return;
  }
  return;
};
const kit_self_ok = (g, kind) => {
  if ((kind == null)) {
    return true;
  }
  let ev = g.event;
  let s = g.card;
  if (((ev == null) || (s == null))) {
    return false;
  }
  if ((kind === "equipped")) {
    let uid = g.flag(s, "equip");
    return (((uid != null) && (g.eventCard != null)) && (g.eventCard.uid === uid));
  }
  let h = g.eventCard;
  if ((kind === "by")) {
    h = ev.by;
  }
  if ((kind === "attacker")) {
    h = ev.attacker;
  }
  return ((h != null) && (h.uid === s.uid));
};
const kit_applies = (g, target, spec) => {
  let $0;
  if (((spec.cond != null) && !(T(kit_check_cond(g, spec.cond))))) {
    return false;
  }
  let sel = spec.sel;
  if ((sel == null)) {
    sel = {
      t: "self",
    };
  }
  if ((sel.t === "self")) {
    return ((g.card != null) && (target.uid === g.card.uid));
  }
  if ((sel.t === "equipped")) {
    return (g.flag(g.card, "equip") === target.uid);
  }
  $0 = kit_candidates(sel, g);
  for (let $i1 = 0; $i1 < $0.length; $i1++) {
    const i = $i1 + 1; const h = $0[$i1];
    if ((h.uid === target.uid)) {
      return true;
    }
  }
  return false;
};
const kit_count_per = (g, per) => {
  if ((per == null)) {
    return 1;
  }
  let spec = per.spec;
  if (((spec == null) && (per.text != null))) {
    spec = {
      t: "cards",
      who: "both",
      where: "grave",
      filter: {
        kind: "any",
      },
    };
  }
  if ((spec == null)) {
    return 1;
  }
  return len(kit_candidates(spec, g));
};
const kit_direct_attack = (g, target) => {
  return ((g.card != null) && (target.uid === g.card.uid));
};

export { kit_player, kit_players, kit_clone, kit_contains_ci, kit_is_in, kit_kind_ok, kit_matches, kit_where, kit_candidates, kit_pick, kit_num, kit_cmp, kit_event_name_ok, kit_check_cond, kit_target, kit_pay, kit_op, kit_self_ok, kit_applies, kit_count_per, kit_direct_attack };
