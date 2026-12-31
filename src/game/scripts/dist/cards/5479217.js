// GENERATED from 5479217.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5479217, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If you control a Dinosaur-Type monster with 2500 or more ATK: Destroy all cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Jurrac Impact" });
