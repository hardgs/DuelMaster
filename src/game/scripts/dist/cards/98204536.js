// GENERATED from 98204536.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(98204536, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can pay 500 LP;",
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
            who: "me",
            kind: "monster",
            names: ["chronomaly"],
          },
          n: {
            min: 0,
            max: 0,
          },
        }, {
          t: "chain",
          kind: "monster",
        }],
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 500,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Chronomaly Temple - Trilithon" });
