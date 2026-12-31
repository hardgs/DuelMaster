// GENERATED from 89211486.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89211486, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 face-up \"Genex Controller\" to select and destroy 1 card on the field.",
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
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Genex Doctor" });
