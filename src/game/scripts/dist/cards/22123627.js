// GENERATED from 22123627.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22123627, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Shuffle 2 WATER monsters from your hand into the Deck, then draw 3 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            attribute: "WATER",
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "Moray of Greed" });
