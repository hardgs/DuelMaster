// GENERATED from 80678380.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80678380, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation and effect of an opponent's Spell Card, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Snake Deity's Command" });
