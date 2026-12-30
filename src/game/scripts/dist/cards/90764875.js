// GENERATED from 90764875.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(90764875, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 300 LP;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
          names: ["gorgonic ghoul"],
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
        n: 300,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Gorgonic Ghoul" });
