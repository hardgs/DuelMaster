// GENERATED from 3026686.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3026686, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Valkyrie\" card from your Deck to your hand, except \"Valkyrie Dritte\".",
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
            names: ["valkyrie"],
            exclude: "valkyrie dritte",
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
}, { name: "Valkyrie Dritte" });
