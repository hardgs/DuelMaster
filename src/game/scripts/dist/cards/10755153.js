// GENERATED from 10755153.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10755153, (c) => {
  c.ignition({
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
}, { name: "Guardian Ceal" });
