// GENERATED from 59695933.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59695933, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Activate only when a monster is Tribute Summoned with 1 Tribute. Take control of that monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Intercept" });
