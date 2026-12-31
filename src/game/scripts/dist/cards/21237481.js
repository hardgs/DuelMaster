// GENERATED from 21237481.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21237481, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Discard 1 Spell Card from your hand to inflict 500 points of damage to your opponent's Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          kind: "spell",
        },
      });
    },
  });
}, { name: "Type Zero Magic Crusher" });
