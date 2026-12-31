// GENERATED from 23087070.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23087070, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card can be treated as 2 Tributes for the Tribute Summon of a Plant-Type monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Plant",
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
}, { name: "Rose Witch" });
