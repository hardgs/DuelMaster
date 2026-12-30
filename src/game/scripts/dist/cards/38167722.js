// GENERATED from 38167722.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38167722, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Dark Spirit Art - Greed" });
