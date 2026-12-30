// GENERATED from 79571449.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(79571449, (c) => {
  c.activate({
    description: "Draw 3 cards, then discard 2 cards.",
    condition: (g) => {
      return g.canDraw(g.player, 3);
    },
    operation: async (g) => {
      g.draw(g.player, 3);
      let d = await g.selectCards({
        from: g.hand(g.player),
        min: 2,
        max: 2,
        title: "Discard 2 cards",
      });
      g.discard(d);
    },
  });
}, { name: "Graceful Charity" });
