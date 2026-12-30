// GENERATED from 37042505.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(37042505, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Negate that effect.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
            names: ["jinzo"],
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "chain",
          kind: "monster",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Everlasting Alloy" });
