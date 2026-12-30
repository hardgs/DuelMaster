// GENERATED from 63356631.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(63356631, (c) => {
  c.activate({
    speed: 2,
    description: "Discard 1 card, then target 1 card your opponent controls; place it on top of the Deck.",
    condition: (g) => {
      return ((len(g.hand(g.player)) > 0) && (len(g.cards({
        player: g.opponentOf(g.player),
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
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Place 1 card on top of the Deck",
      });
      if (T(truthy(len(ts)))) {
        g.toDeck(ts, {
          position: "top",
        });
      }
    },
  });
}, { name: "Phoenix Wing Wind Blast" });
