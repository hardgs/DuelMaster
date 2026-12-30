// GENERATED from 99585850.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99585850, (c) => {
  c.ignition({
    range: ["monster"],
    description: "also banish all cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: {
            where: "field",
            who: "opponent",
            kind: "any",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Red Supernova Dragon" });
