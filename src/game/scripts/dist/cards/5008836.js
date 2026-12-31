// GENERATED from 5008836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5008836, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 5 monsters to Tribute Summon (but not Set) this card.",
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
            max: 5,
          },
        },
      });
    },
  });
}, { name: "Exodia, the Legendary Defender" });
