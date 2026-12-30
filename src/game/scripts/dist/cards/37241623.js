// GENERATED from 37241623.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37241623, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Heraldry Record" });
