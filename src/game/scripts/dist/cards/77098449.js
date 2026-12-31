// GENERATED from 77098449.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77098449, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time you Xyz Summon: Inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Galaxy Wave" });
