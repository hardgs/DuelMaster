// GENERATED from 56346071.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56346071, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If 5 monsters are Special Summoned at the same time, including this card: Destroy as many cards your opponent controls as possible, and if you do, inflict 500 damage to your opponent for each card destroyed.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Totem Five" });
