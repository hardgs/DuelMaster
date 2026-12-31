// GENERATED from 64752646.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64752646, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time you gain Life Points, inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Fire Princess" });
