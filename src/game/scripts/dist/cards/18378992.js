// GENERATED from 18378992.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18378992, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add 2 \"Malefic\" cards from your Deck to your hand, except \"Malefic Selector\", with different names from each other and from the banished cards.",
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
            names: ["malefic"],
            exclude: "malefic selector",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Malefic Selector" });
