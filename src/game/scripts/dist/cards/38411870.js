// GENERATED from 38411870.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38411870, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When there are 4 or more monsters on the field: Destroy all face-up monsters.",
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
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Needle Ceiling" });
