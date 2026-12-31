// GENERATED from 66403530.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66403530, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If another monster is Special Summoned to a zone a Link Monster points to, while this monster is on the field: Banish all cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Topologic Zeroboros" });
