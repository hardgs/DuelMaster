// GENERATED from 64697431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64697431, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Return all Set Spells and Traps on the field to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            faceUp: false,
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
}, { name: "Hey, Trunade!" });
