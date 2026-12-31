// GENERATED from 72150572.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72150572, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy 1 face-up Fusion Monster on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            isFusion: true,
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
}, { name: "Anti-Fusion Device" });
