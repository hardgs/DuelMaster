// GENERATED from 24508238.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(24508238, (c) => {
  c.quick({
    range: ["hand"],
    description: "(Quick Effect): You can discard this card to the GY, then target 1 card in your opponent's GY; banish that target.",
    condition: (g) => {
      return (len(g.grave(g.opponentOf(g.player))) > 0);
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let gs = g.grave(g.opponentOf(g.player));
      if (!(T(truthy(len(gs))))) {
        return;
      }
      let ts = await g.selectCards({
        from: gs,
        min: 1,
        max: 1,
        title: "Banish 1 card from your opponent's GY",
      });
      if (T(truthy(len(ts)))) {
        g.banish(ts[0]);
      }
    },
  });
}, { name: "D.D. Crow" });
