// GENERATED from 11830996.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11830996, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you have 9000 or more Life Points, you can pay 2000 Life Points to draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Ancient Leaf" });
