// GENERATED from 38589847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38589847, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Tribute 1 Level 5 or higher monster to Tribute Summon a Level 7 or higher monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            levelMin: 5,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Advance Force" });
