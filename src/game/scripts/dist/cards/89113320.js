// GENERATED from 89113320.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89113320, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy the monster that destroyed it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Performapal Bit Bite Turtle" });
