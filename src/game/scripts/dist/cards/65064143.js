// GENERATED from 65064143.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65064143, (c) => {
  c.ignition({
    range: ["monster"],
    description: "By Tributing 1 Insect-Type monster on your side of the field, inflict 800 points of damage to your opponent's Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Anti-Aircraft Flower" });
