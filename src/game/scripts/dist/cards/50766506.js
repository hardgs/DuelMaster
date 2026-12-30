// GENERATED from 50766506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(50766506, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 \"Ninja\" monster;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["left_field"],
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          names: ["ninja"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Ninjitsu Art of Duplication" });
