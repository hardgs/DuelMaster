// GENERATED from 71218746.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71218746, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Before damage calculation, if this card attacks a Defense Position monster: Destroy that monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Drillroid" });
