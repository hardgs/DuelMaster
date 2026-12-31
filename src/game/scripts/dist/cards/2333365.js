// GENERATED from 2333365.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2333365, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If there is no other \"Nordic\" monster on the field, destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Tyr of the Nordic Champions" });
