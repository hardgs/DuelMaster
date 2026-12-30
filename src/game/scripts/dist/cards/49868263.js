// GENERATED from 49868263.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(49868263, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can pay 1000 LP;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "trap",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 1000,
      }) === false)) {
        return false;
      }
      return true;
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
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Ryu Senshi" });
