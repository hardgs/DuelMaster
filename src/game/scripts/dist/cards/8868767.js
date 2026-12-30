// GENERATED from 8868767.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8868767, (c) => {
  c.quick({
    range: ["monster"],
    description: "send 6 cards from the top of your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 6,
        who: "me",
      });
    },
  });
  c.quick({
    range: ["monster"],
    description: "banish 1 card from your GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Dice It" });
