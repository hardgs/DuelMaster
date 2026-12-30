// GENERATED from 303660.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(303660, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy the equipped monster.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "equipped",
        }, {
          t: "event",
          event: "left_field",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "equipped",
        },
      });
    },
  });
}, { name: "Amplifier" });
