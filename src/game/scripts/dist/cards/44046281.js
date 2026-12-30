// GENERATED from 44046281.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44046281, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "banish that target face-up.",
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
}, { name: "Dimension Gate" });
