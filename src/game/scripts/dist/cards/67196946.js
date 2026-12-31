// GENERATED from 67196946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67196946, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay any number of Life Points in multiples of 500; reduce the Level of 1 monster you control or that is in your hand by 1 for each 500 Life Points you paid, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            level: 1,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        delta: -1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Star Blast" });
