// GENERATED from 76407432.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76407432, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of a Spell Card, Trap Card, or Effect Monster's effect and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Assault Counter" });
