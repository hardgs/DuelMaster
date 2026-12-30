// GENERATED from 61840587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(61840587, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy those monsters.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "left_field",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Portable Battery Pack" });
