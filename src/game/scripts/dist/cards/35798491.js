// GENERATED from 35798491.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35798491, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If the result is 1, 3, or 6, negate the effect and destroy the opponent's card.",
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
}, { name: "Darkbishop Archfiend" });
