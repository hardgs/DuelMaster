// GENERATED from 39526584.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39526584, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent gains 3000 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 3000,
        who: "me",
      });
    },
  });
}, { name: "Gift Card" });
