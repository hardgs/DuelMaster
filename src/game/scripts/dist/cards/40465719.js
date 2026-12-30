// GENERATED from 40465719.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40465719, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Draw 2 cards",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Common Charity" });
