// GENERATED from 14005031.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(14005031, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy this card.",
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
          t: "self",
        },
      });
    },
  });
}, { name: "Moon Dance Ritual" });
