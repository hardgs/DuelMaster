// GENERATED from 8581705.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8581705, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If the result is 2 or 5, negate the effect and destroy the opponent's card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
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
}, { name: "Infernalqueen Archfiend" });
