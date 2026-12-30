// GENERATED from 1580833.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1580833, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy those monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Dinomist Stegosaur" });
