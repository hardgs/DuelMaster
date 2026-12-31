// GENERATED from 49905576.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49905576, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a Counter Trap Card is activated, immediately after it resolves, gain 1000 LP, and if you do, if \"The Sanctuary in the Sky\" is on the field, destroy 1 card your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Meltiel, Sage of the Sky" });
