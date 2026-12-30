// GENERATED from 51449743.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51449743, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Chain Detonation" });
