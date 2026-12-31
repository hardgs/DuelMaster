// GENERATED from 53112492.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53112492, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Remove 2 Spell Counters on your side of the field to negate the activation of a Spell Card and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "Anti-Spell" });
