// GENERATED from 91559748.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91559748, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Change that monster to Defense Position.",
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
}, { name: "Prickle Fairy" });
