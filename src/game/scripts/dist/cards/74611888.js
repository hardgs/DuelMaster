// GENERATED from 74611888.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74611888, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If there is a face-up monster on the field whose current Level is different from its original Level: Change all monsters on the field to face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Turnabout" });
