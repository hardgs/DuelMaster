// GENERATED from 26593852.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26593852, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy that monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Ally of Justice Catastor" });
