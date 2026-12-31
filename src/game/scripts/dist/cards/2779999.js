// GENERATED from 2779999.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2779999, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When a Plant-Type monster you control is targeted for an attack: Destroy all Attack Position monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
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
}, { name: "Wall of Thorns" });
