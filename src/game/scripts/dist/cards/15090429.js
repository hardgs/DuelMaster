// GENERATED from 15090429.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15090429, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When Tribute Summoning a WIND monster, you can treat this 1 monster as 2 Tributes.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            attribute: "WIND",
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
}, { name: "Whirlwind Prodigy" });
