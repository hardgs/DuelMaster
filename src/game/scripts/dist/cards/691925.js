// GENERATED from 691925.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(691925, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 2 cards",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "mill",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Solar Recharge" });
