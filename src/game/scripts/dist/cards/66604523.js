// GENERATED from 66604523.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(66604523, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 face-up Xyz Monster your opponent controls and 1 face-up Xyz Monster you control; switch control of both monsters.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          isXyz: true,
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Xyz Reversal" });
