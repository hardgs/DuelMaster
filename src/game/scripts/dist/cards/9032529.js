// GENERATED from 9032529.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9032529, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "gain 2000 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 2000,
        who: "me",
      });
    },
  });
}, { name: "Graceful Tear" });
