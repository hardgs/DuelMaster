// GENERATED from 17092736.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17092736, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "See the top 5 cards of your opponent's Deck. Return the cards to the Deck in the same order.",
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
        pos: "shuffle",
      });
    },
  });
}, { name: "Ancient Telescope" });
