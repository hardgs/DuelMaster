// GENERATED from 52575195.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52575195, (c) => {
  c.quick({
    range: ["monster"],
    description: "Banish that monster you control until your next Standby Phase, and if you do, Special Summon this card from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Vivid Knight" });
