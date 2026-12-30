// GENERATED from 91998119.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(91998119, (c) => {
  c.ignition({
    description: "Discard 1 card: destroy 1 card your opponent controls.",
    condition: (g) => {
      return ((len(g.hand(g.player)) > 0) && (len(g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      })) > 0));
    },
    limit: {
      count: 1,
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
        title: "Destroy 1 opponent card",
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "XYZ-Dragon Cannon" });
