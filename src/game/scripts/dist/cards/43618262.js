// GENERATED from 43618262.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43618262, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Excavate the top 5 cards of your opponent's Deck (or as many as possible), choose 1 excavated card, and declare a number in multiples of 100 (min. 100, max. 3000). Your opponent can choose to gain LP equal to the declared number. If they gained LP, you lose that amount of LP, and if you do, add that",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Hatsugai" });
