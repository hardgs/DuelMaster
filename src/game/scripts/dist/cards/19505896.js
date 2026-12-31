// GENERATED from 19505896.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19505896, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this face-up card would be destroyed, you can destroy 1 face-up Plant-Type monster you control instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Plant",
            kind: "monster",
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
}, { name: "Nettles" });
