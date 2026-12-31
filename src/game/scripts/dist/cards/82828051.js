// GENERATED from 82828051.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82828051, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Change all face-up monsters on the field to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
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
        pos: "defense",
      });
    },
  });
}, { name: "Earthquake" });
