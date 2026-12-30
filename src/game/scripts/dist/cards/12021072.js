// GENERATED from 12021072.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12021072, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "gain 300 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 300,
        who: "me",
      });
    },
  });
}, { name: "Child's Play" });
