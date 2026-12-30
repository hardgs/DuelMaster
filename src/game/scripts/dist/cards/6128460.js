// GENERATED from 6128460.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6128460, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 2 monsters with different names from your Deck to your hand, except \"Wightbaking\", that are either \"Skull Servant\" or mention it",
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
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            names: ["wightbaking"],
            exclude: "deck",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Wightbaking" });
