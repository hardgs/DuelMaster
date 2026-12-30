// GENERATED from 51670553.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51670553, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy this card during your second Standby Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Soul Devouring Bamboo Sword" });
