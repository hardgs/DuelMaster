// GENERATED from 48439321.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48439321, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 300 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Madolche Waltz" });
