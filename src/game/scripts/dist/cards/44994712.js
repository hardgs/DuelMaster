// GENERATED from 44994712.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44994712, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Predap\" card from your Deck to your hand, except \"Predaplant Longinephila\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
            names: ["predap"],
            exclude: "predaplant longinephila",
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
}, { name: "Predaplant Longinephila" });
