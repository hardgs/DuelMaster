// GENERATED from 81665333.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81665333, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Return all monsters you control to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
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
}, { name: "Sound the Retreat!" });
