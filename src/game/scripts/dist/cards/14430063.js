// GENERATED from 14430063.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14430063, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While you control this face-up Attack Position card, when an opponent's monster declares an attack, inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Archfiend Interceptor" });
