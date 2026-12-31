// GENERATED from 11685347.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11685347, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If any Spell or Trap Card(s) are Chained, inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Blast Asmodian" });
