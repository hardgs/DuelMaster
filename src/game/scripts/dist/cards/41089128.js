// GENERATED from 41089128.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41089128, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card can be treated as 2 Tributes for the Tribute Summon of a FIRE monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            attribute: "FIRE",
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
}, { name: "Flame Ruler" });
