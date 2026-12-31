// GENERATED from 90640901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90640901, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card attacked a face-down Defense Position monster, at the start of the Damage Step: You can destroy that face-down monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Reverse Buster" });
