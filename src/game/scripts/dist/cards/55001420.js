// GENERATED from 55001420.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55001420, (c) => {
  c.ignition({
    range: ["monster"],
    description: "By Tributing 1 Plant-Type monster on your side of the field, destroy 1 Spell or Trap Card on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "spell",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Arcane Archer of the Forest" });
