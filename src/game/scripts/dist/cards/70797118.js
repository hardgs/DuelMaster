// GENERATED from 70797118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70797118, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If there is a non-LIGHT monster on your side of the field, destroy this face-up card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Thunder Nyan Nyan" });
