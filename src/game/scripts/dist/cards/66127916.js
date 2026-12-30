// GENERATED from 66127916.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66127916, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "add 1 of the Fusion Materials whose name is specifically listed on that card from your Deck to your hand, then you can add 1 \"Polymerization\" from your Graveyard to your hand.",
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
            names: ["polymerization"],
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
}, { name: "Fusion Reserve" });
