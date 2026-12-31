// GENERATED from 6137095.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6137095, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Pay 500 Life Points. Negate the activation of a Trap Card and return it to its original position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
}, { name: "Malfunction" });
