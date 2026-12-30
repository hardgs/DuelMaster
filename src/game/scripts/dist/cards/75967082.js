// GENERATED from 75967082.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75967082, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy all cards your opponent controls.",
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
}, { name: "Short Circuit" });
