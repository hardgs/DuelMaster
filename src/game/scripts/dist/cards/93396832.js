// GENERATED from 93396832.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(93396832, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the activation and destroy it.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "trap",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Smashing Horn" });
