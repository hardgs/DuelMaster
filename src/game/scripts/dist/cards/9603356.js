// GENERATED from 9603356.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9603356, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If the result is 3, negate the effect and destroy the opponent's card.",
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
}, { name: "Shadowknight Archfiend" });
