// GENERATED from 85852291.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85852291, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Shuffle any number of cards from your hand into the Deck, then draw that same number of cards.",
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
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Magical Mallet" });
