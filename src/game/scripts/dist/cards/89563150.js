// GENERATED from 89563150.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89563150, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of that card and destroy it and all face-up Spell and Trap Cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Shining Silver Force" });
