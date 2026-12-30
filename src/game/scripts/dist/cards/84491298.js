// GENERATED from 84491298.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84491298, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy all Attack Position monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            pos: "attack",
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
}, { name: "Cell Explosion Virus" });
