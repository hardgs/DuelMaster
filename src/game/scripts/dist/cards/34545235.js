// GENERATED from 34545235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34545235, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of your opponent's Spell or Trap Card, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Iron Core Luster" });
