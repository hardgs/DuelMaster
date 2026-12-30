// GENERATED from 67048711.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67048711, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 3 cards from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "7" });
