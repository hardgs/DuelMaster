// GENERATED from 69632396.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69632396, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Pay 500 Life Points. Negate the activation of a Spell Card and return it to the owner's hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
}, { name: "Goblin Out of the Frying Pan" });
