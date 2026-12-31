// GENERATED from 28121403.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28121403, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy all monsters equipped with an Equip Card(s).",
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
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Really Eternal Rest" });
