// GENERATED from 39053882.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39053882, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Umbral Horror\" monster from your Deck to your hand, except \"V Umbral Horror\".",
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
            names: ["umbral horror"],
            exclude: "v umbral horror",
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
}, { name: "V Umbral Horror" });
