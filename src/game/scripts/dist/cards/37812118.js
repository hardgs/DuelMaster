// GENERATED from 37812118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37812118, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "opponent",
      });
    },
  });
}, { name: "Cup of Ace" });
