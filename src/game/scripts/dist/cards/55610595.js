// GENERATED from 55610595.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55610595, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Blackwing\" monster from your Deck to your hand, except \"Blackwing - Pinaki the Waxing Moon\".",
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
            names: ["blackwing"],
            exclude: "blackwing - pinaki the waxing moon",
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
}, { name: "Blackwing - Pinaki the Waxing Moon" });
