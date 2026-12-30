// GENERATED from 45653036.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45653036, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy 2 cards your opponent controls.",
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
            min: 2,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Rain Storm" });
