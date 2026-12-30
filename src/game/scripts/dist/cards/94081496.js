// GENERATED from 94081496.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94081496, (c) => {
  c.quick({
    range: ["monster"],
    description: "destroy that target.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Shiny Black \"C\"" });
