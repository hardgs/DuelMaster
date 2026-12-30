// GENERATED from 55117418.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55117418, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of an Effect Monster's effect, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Nega-Ton Corepanel" });
