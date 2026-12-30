// GENERATED from 84433295.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84433295, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy all cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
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
}, { name: "Quintet Magician" });
