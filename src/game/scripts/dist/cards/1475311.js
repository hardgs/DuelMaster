// GENERATED from 1475311.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(1475311, (c) => {
  c.activate({
    description: "Draw 2 cards.",
    condition: (g) => {
      return g.canDraw(g.player, 2);
    },
    operation: (g) => {
      g.draw(g.player, 2);
    },
  });
}, { name: "Allure of Darkness" });
