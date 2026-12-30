// GENERATED from 55144522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(55144522, (c) => {
  c.activate({
    description: "Draw 2 cards.",
    condition: (g) => {
      return g.canDraw(g.player, 2);
    },
    operation: (g) => {
      g.draw(g.player, 2);
    },
  });
}, { name: "Pot of Greed" });
