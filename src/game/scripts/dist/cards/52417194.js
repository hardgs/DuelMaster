// GENERATED from 52417194.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52417194, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If your opponent has 8 or more cards in their hand: They shuffle their entire hand into the Deck, then draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Heavy Slump" });
