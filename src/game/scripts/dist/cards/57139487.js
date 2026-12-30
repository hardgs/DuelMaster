// GENERATED from 57139487.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57139487, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish that monster(s) with 1000 or less ATK",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Chain Disappearance" });
