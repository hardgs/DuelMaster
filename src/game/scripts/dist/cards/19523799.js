// GENERATED from 19523799.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(19523799, (c) => {
  c.activate({
    description: "Inflict 800 damage to your opponent.",
    operation: (g) => {
      g.damage(g.opponent, 800);
    },
  });
}, { name: "Ookazi" });
