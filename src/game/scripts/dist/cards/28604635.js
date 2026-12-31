// GENERATED from 28604635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28604635, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Pay 500 Life Points. Destroy all face-up Attack Position Level 3 monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            level: 3,
            faceUp: true,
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
}, { name: "Weed Out" });
