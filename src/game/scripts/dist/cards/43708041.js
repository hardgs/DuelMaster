// GENERATED from 43708041.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43708041, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "add that target to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Hazy Glory" });
