// GENERATED from 21466326.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21466326, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 3000 points of damage to your opponent's Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 3000,
        who: "opponent",
      });
    },
  });
}, { name: "Blasting the Ruins" });
