// GENERATED from 92595643.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92595643, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 2,
        filter: [],
      });
    },
  });
}, { name: "Fine" });
