// GENERATED from 59131526.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59131526, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can add up to 2 cards with the same name as that banished card from your Deck to your hand.",
    operation: async (g) => {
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
            exclude: "deck",
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Aqua Chorus Round" });
