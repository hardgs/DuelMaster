// GENERATED from 92512625.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(92512625, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Pay 3000 LP;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 3000,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "event",
        },
        approx: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Solemn Scolding" });
