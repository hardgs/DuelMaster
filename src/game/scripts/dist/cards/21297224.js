// GENERATED from 21297224.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21297224, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Tribute 2 monsters on your side of the field to increase your Life Points by 1000 points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Hysteric Fairy" });
