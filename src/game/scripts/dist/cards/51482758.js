// GENERATED from 51482758.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51482758, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 1 face-up Trap Card on the field and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Remove Trap" });
