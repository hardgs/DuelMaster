// GENERATED from 24291651.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24291651, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can change it to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Ganbara Knight" });
