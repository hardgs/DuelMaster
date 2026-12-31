// GENERATED from 40937767.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40937767, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a monster on your side of the field is Flip Summoned, inflict 300 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Grave Ohja" });
