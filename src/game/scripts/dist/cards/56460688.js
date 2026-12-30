// GENERATED from 56460688.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56460688, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "banish those targets.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Different Dimension Gate" });
