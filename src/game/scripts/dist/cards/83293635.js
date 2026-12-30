// GENERATED from 83293635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83293635, (c) => {
  c.activate({
    range: ["hand"],
    description: "you can add 1 \"Seventh\" or \"Barian's\" Spell/Trap, or 1 \"Rank-Up-Magic\" Quick-Play Spell, except \"Seventh Force\", from your Deck to your hand.",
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
            names: ["seventh"],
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
}, { name: "Seventh Force" });
