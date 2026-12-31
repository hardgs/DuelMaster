// GENERATED from 61231400.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61231400, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute Summon this card with 1 Tribute.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tributeSummon",
        sel: {
          t: "self",
        },
        tributes: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props: ["piercing"],
  });
}, { name: "Pyrotech Mech - Shiryu" });
