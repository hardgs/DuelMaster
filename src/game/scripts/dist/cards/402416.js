// GENERATED from 402416.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(402416, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can pay half your LP;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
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
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "piercing",
        dur: "permanent",
      });
    },
  });
}, { name: "Obliterate!!! Blaze" });
