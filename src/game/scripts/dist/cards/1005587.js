// GENERATED from 1005587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(1005587, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the effects of 1 of those monsters with 2000 or more ATK",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "special_summoned",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Void Trap Hole" });
