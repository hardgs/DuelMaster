// GENERATED from 18591904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18591904, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 5 cards from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 5,
        who: "me",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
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
}, { name: "Final Destiny" });
