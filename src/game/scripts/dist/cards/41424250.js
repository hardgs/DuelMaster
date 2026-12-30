// GENERATED from 41424250.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(41424250, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 1000 LP;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
        n: {
          min: 1,
          max: 1,
        },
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
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Chaos End Ruler - Master of the Beginning and End" });
