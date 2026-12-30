// GENERATED from 16956455.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(16956455, (c) => {
  c.ignition({
    description: "Discard 1 Spell: destroy 1 Spell/Trap your opponent controls.",
    condition: (g) => {
      let $0;
      return (T($0 = g.hand(g.player).some((h) => {
        return h.isSpell();
      })) ? (len(g.spellTraps(g.opponentOf(g.player))) > 0) : $0);
    },
    limit: {
      count: 1,
    },
    cost: async (g) => {
      let pool = g.hand(g.player).filter((h) => {
        return h.isSpell();
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Discard 1 Spell Card",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.discard(ts[0], {
        reason: "cost",
      });
    },
    operation: (g) => {
      let st = g.spellTraps(g.opponentOf(g.player));
      if (T(truthy(len(st)))) {
        g.destroy(idx(st, len(st)));
      }
    },
  });
}, { name: "Chiron the Mage" });
