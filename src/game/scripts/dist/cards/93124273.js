// GENERATED from 93124273.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93124273, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy that monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Samurai Cavalry of Reptier" });
