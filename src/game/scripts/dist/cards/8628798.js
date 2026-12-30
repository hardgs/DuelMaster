// GENERATED from 8628798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8628798, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 300 damage to your opponent for each of their removed from play cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "D.D. Dynamite" });
