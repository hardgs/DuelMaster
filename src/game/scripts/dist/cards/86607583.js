// GENERATED from 86607583.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(86607583, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy the equipped monster.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["left_field"],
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
}, { name: "Limit Code" });
