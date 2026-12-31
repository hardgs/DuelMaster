// GENERATED from 57157964.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57157964, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card destroys an opponent's monster by battle: You can inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Fossil Machine Skull Convoy" });
