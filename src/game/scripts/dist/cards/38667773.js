// GENERATED from 38667773.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38667773, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"tellarknight\" monster from your hand, except \"Satellarknight Vega\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["tellarknight"],
            exclude: "satellarknight vega",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Satellarknight Vega" });
