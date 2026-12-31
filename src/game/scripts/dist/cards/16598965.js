// GENERATED from 16598965.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16598965, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Apply any of the following effect(s) in sequence, depending on the Type(s) of Effect Monster you control.\n● Fairy: You can draw 3 cards, then place 2 cards from your hand on the bottom of your Deck in any order.\n● Fiend: You can make your opponent draw 1 card, then discard 1 random card, then if the",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "bottom",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Stained Glass of Light & Dark" });
