// GENERATED from 94463200.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94463200, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card is removed from the field, destroy the selected monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Battle-Scarred" });
