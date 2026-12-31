// GENERATED from 21219755.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21219755, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy 1 face-up monster on your side of the field to inflict 1000 points of damage to both players' Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Destruction Ring" });
