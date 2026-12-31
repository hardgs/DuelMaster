// GENERATED from 48700891.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48700891, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card successfully attacks directly, inflict 100 damage to your opponent for each card in their Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 100,
        who: "opponent",
      });
    },
  });
}, { name: "Memory Crusher" });
