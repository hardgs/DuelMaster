// GENERATED from 4178474.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(4178474, (c) => {
  c.activate({
    speed: 2,
    description: "Discard 1 card, then target 1 card on the field; destroy it.",
    condition: (g) => {
      return ((len(g.hand(g.player)) > 0) && (len(g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      })) > 0));
    },
    cost: async (g) => {
      let hs = await g.selectCards({
        from: g.hand(g.player),
        min: 1,
        max: 1,
        title: "Discard 1 card",
      });
      if (!(T(truthy(len(hs))))) {
        return false;
      }
      g.discard(hs[0], {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Destroy 1 card on the field",
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "Raigeki Break" });
