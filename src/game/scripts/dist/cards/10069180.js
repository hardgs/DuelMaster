// GENERATED from 10069180.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10069180, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Activate only when your opponent activates a Continuous Spell Card. Negate the activation and the effect of the card and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "Spell-Stopping Statute" });
