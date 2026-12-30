// GENERATED from 56700100.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(56700100, (c) => {
  c.activate({
    description: "Pay 500 LP: add 1 \"purrely\" card from your Deck to your hand (reveal-3 approximation).",
    condition: (g) => {
      return ((g.lp(g.player) > 500) && g.deck(g.player).some((h) => {
        return h.name.toLowerCase().includes("purrely");
      }));
    },
    cost: (g) => {
      g.damage(g.player, 500, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return h.name.toLowerCase().includes("purrely");
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 card to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "My Friend Purrely" });
