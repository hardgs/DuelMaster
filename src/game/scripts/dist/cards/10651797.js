// GENERATED from 10651797.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10651797, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation of an Effect Monster's effect that activates when a monster is Special Summoned (including itself), and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Swallow Flip" });
