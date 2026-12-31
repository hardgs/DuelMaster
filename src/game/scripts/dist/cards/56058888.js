// GENERATED from 56058888.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56058888, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Activate only when your opponent activates a Continuous Trap Card. Negate the activation and the effect of the card and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "Royal Surrender" });
