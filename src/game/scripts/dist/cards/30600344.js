// GENERATED from 30600344.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30600344, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control a Rank 6 or higher Xyz Monster: Destroy all Set cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            faceUp: false,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Xyz Burst" });
