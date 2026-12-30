// GENERATED from 14541657.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14541657, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Ninja\" monster from your Deck to your hand, except \"Twilight Ninja Shingetsu\".",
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
            names: ["ninja"],
            exclude: "twilight ninja shingetsu",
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
}, { name: "Twilight Ninja Shingetsu" });
