// GENERATED from 48017809.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48017809, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "This card cannot be activated from your hand. Activate only when a face-up monster you control is selected as an attack target. Inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Mirage Tube" });
