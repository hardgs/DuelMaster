// GENERATED from 89333528.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89333528, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card would be destroyed, you can destroy 1 \"Genex Controller\" monster you control instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["genex controller"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Genex Gaia" });
