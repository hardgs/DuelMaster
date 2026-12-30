// GENERATED from 24294108.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(24294108, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy them.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "chain",
        }, {
          t: "control",
          who: "me",
          filter: {
            where: "spelltrap",
            who: "both",
            kind: "spell",
          },
          n: {
            min: 1,
            max: 1,
          },
        }],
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
}, { name: "Burning Land" });
