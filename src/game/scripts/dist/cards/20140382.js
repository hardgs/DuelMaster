// GENERATED from 20140382.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20140382, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of a Trap Card or Effect Monster's effect and destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Overwhelm" });
