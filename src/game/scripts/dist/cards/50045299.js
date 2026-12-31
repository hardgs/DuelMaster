// GENERATED from 50045299.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50045299, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Change all face-up Dragon-Type monsters on the field to Defense Position, also they cannot change their battle positions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Dragon",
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
}, { name: "Dragon Capture Jar" });
