// GENERATED from 42899204.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(42899204, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy this card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "event",
          event: "special_summoned",
          who: "opponent",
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
          t: "self",
        },
      });
    },
  });
}, { name: "Evil Eye Mesmerism" });
