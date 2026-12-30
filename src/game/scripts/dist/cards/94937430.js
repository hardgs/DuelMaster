// GENERATED from 94937430.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94937430, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Extra Buck" });
