// GENERATED from 12670770.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12670770, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy this card during your 3rd Standby Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Cyber Network" });
