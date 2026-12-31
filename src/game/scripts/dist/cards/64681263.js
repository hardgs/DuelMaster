// GENERATED from 64681263.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64681263, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Shuffle all cards from your hand and Graveyard into the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "grave",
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
}, { name: "Localized Tornado" });
