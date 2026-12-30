// GENERATED from 54340229.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(54340229, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "negate the effects of all face-up monsters your opponent currently controls.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "chain",
        }, {
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            race: "Plant",
          },
          n: {
            min: 4,
            max: 4,
          },
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Sunavalon Bloom" });
