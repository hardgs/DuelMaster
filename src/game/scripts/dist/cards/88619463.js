// GENERATED from 88619463.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88619463, (c) => {
  c.quick({
    range: ["monster"],
    description: "You can negate the activation",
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
}, { name: "Sorcerer of Dark Magic" });
