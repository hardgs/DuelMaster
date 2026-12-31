// GENERATED from 2729965.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2729965, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Return up to 2 cards from the field to the hand, then each player places cards from their hand on the bottom of their Deck, in any order, equal to the number returned to their hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Hey, Space Trunade!" });
