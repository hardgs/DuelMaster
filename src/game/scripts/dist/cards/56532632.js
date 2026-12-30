// GENERATED from 56532632.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56532632, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation and destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Chivalry" });
