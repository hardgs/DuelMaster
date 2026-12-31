// GENERATED from 95174353.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95174353, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When the control of this face-up card on the field shifts to your opponent, inflict 2000 points of damage to your opponent's Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
}, { name: "Ameba" });
