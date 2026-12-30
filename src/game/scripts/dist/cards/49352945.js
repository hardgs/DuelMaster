// GENERATED from 49352945.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49352945, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy all Spell and Trap Cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "both",
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Elemental HERO Storm Neos" });
