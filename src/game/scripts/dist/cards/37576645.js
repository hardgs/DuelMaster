// GENERATED from 37576645.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(37576645, (c) => {
  c.activate({
    description: "Draw 2 cards.",
    condition: (g) => {
      return g.canDraw(g.player, 2);
    },
    operation: (g) => {
      g.draw(g.player, 2);
    },
  });
}, { name: "Reckless Greed" });
