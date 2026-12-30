// GENERATED from 51549976.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51549976, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy all cards your opponent controls, also, during the Battle Phase of this turn",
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
}, { name: "Final Inzektion" });
