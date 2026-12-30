// GENERATED from 70865988.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70865988, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 200 damage to your opponent for each card you sent to the Graveyard by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Full Salvo" });
