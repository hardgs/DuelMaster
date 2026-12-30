// GENERATED from 21368442.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21368442, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"S-Force\" card from your Deck to your hand, except \"S-Force Gravitino\".",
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
            names: ["s-force"],
            exclude: "s-force gravitino",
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
}, { name: "S-Force Gravitino" });
