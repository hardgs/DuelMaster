// GENERATED from 79178930.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79178930, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when a face-up Defense Position \"Karakuri\" monster is selected as an attack target. Destroy all face-up monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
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
}, { name: "Karakuri Klock" });
