// GENERATED from 91188343.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91188343, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can add 1 \"The Agent\" monster from your Deck to your hand, except \"The Agent of Mystery - Earth\".",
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
            attribute: "EARTH",
            names: ["the agent"],
            exclude: "the agent of mystery - earth",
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
}, { name: "The Agent of Mystery - Earth" });
