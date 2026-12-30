// GENERATED from 38817295.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(38817295, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Negate that effect.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "controlCompare",
          who: "opponent",
          filter: {
            kind: "monster",
            where: "monster",
          },
          op: ">",
        }, {
          t: "chain",
          who: "opponent",
          kind: "monster",
        }],
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 800,
          max: 800,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
          faceUp: true,
        },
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
}, { name: "Ultimate Sky" });
