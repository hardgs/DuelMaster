// GENERATED from 16222645.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16222645, (c) => {
  c.ignition({
    range: ["monster"],
    description: "At the start of the Damage Step, if this card attacks a face-down Defense Position monster: Destroy that face-down monster.",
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
}, { name: "Sasuke Samurai" });
