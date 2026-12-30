// GENERATED from 45939841.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(45939841, (c) => {
  c.activate({
    speed: 1,
    description: "Pay 500 LP, then Target 1 Spell/Trap on the field; destroy it.",
    condition: (g) => {
      return ((g.lp(g.player) > 500) && (len(g.spellTraps("both")) > 0));
    },
    cost: (g) => {
      g.damage(g.player, 500, {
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
        title: "Destroy Spell/Trap",
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "Twister" });
