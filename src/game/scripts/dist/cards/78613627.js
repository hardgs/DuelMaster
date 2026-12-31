// GENERATED from 78613627.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78613627, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If the ATK of a monster that attacks this monster in Defense Position is lower than the DEF of this card, destroy the attacking monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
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
}, { name: "Des Kangaroo" });
