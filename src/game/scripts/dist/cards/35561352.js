// GENERATED from 35561352.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35561352, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "negate the activation",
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
}, { name: "Zefra Divine Strike" });
