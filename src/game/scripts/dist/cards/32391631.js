// GENERATED from 32391631.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32391631, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "During each End Phase: Destroy all face-up Attack Position monsters the turn player controls, that did not declare an attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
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
}, { name: "Savage Colosseum" });
