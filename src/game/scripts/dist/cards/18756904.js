// GENERATED from 18756904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18756904, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "White Elephant's Gift" });
