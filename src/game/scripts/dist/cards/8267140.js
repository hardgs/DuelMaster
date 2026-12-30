// GENERATED from 8267140.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(8267140, (c) => {
  c.activate({
    speed: 1,
    description: "Pay 1000 LP, then Target 1 Spell/Trap on the field; banish it.",
    condition: (g) => {
      return ((g.lp(g.player) > 1000) && (len(g.spellTraps("both")) > 0));
    },
    cost: (g) => {
      g.damage(g.player, 1000, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.spellTraps("both");
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Banish Spell/Trap",
      });
      if (T(truthy(len(ts)))) {
        g.banish(ts);
      }
    },
  });
}, { name: "Cosmic Cyclone" });
