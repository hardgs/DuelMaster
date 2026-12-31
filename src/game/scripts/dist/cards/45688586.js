// GENERATED from 45688586.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45688586, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card attacks a DARK monster, destroy the attack target after damage calculation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Karakuri Spider" });
