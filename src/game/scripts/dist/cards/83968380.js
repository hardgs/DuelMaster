// GENERATED from 83968380.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83968380, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Jar of Greed" });
