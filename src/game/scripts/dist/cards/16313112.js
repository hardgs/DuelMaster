// GENERATED from 16313112.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16313112, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy that opponent's monster",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Salamangreat Emerald Eagle" });
