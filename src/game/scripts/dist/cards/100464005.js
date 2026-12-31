// GENERATED from 100464005.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(100464005, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Each player places 2 cards from their Deck on top of their Deck in any order, then they declare a number from 0 to 4, then they excavate the top 2 cards of their Deck. The player(s) whose declared number is the same as the number of monsters among all 4 excavated cards adds 1 of their excavated card",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "bottom",
      });
    },
  });
}, { name: "Finger Game" });
