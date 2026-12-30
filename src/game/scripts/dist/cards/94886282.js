// GENERATED from 94886282.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94886282, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send the top 3 cards of your Deck to the Graveyard;",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 3,
        who: "me",
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["lightsworn"],
            levelMax: 4,
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Charge of the Light Brigade" });
