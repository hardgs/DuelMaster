// GENERATED from 54977057.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54977057, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Cards from the Sky" });
