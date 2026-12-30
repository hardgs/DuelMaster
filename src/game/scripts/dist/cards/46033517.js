// GENERATED from 46033517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(46033517, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can pay half your LP;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLpHalf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "halveLp",
        who: "opponent",
      });
    },
  });
}, { name: "Machina Ruinforce" });
