// GENERATED from 80723580.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(80723580, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy all monsters on the field.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "special_summoned",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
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
}, { name: "Giant Trap Hole" });
