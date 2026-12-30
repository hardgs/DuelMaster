// GENERATED from 23530726.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(23530726, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "negate that effect",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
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
  c.ignition({
    range: ["monster"],
    description: "you can destroy 1 card your opponent controls.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: {
            where: "field",
            who: "opponent",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Surgical Striker - S.P.E.C.T.R.A." });
