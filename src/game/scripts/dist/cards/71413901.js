// GENERATED from 71413901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(71413901, (c) => {
  c.ignition({
    description: "Remove 1 Spell Counter (placed when Normal Summoned): destroy 1 Spell/Trap your opponent controls.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.card)) ? g.card.onField : $0))) ? (len(g.spellTraps(g.opponentOf(g.player))) > 0) : $1);
    },
    limit: {
      count: 1,
      per: "duel",
    },
    operation: (g) => {
      let st = g.spellTraps(g.opponentOf(g.player));
      if (T(truthy(len(st)))) {
        g.destroy(idx(st, len(st)));
      }
    },
  });
}, { name: "Breaker the Magical Warrior" });
