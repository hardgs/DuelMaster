// GENERATED from 89569453.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89569453, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish that monster(s) with 1500 or less ATK, face-down.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Banishing Trap Hole" });
