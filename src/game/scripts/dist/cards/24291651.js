// GENERATED from 24291651.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24291651, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this face-up Attack Position card is targeted for an attack: You can change it to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Ganbara Knight" });
