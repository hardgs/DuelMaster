// GENERATED from 83887306.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83887306, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Select and destroy 2 of your monsters and 1 of your opponent's monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Two-Pronged Attack" });
