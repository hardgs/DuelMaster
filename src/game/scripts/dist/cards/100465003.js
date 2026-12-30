// GENERATED from 100465003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(100465003, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the activation",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
          },
          n: {
            min: 0,
            max: 0,
          },
        }, {
          t: "chain",
          who: "opponent",
          kind: "spell",
        }],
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
}, { name: "Domain of the Dark Ruler" });
