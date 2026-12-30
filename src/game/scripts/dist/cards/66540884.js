// GENERATED from 66540884.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66540884, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Archfiend\" card from your Deck to your hand, except \"Archfiend Heiress\".",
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
            names: ["archfiend"],
            exclude: "archfiend heiress",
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
}, { name: "Archfiend Heiress" });
