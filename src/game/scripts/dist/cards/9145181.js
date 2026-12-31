// GENERATED from 9145181.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9145181, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy 1 face-up Ritual Monster on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            isRitual: true,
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
}, { name: "Ritual Sealing" });
