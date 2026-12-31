// GENERATED from 49998907.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49998907, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Look at the top 3 cards of your Deck and return those cards to the top of the Deck in any order.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Fruits of Kozaky's Studies" });
