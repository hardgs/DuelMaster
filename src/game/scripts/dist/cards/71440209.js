// GENERATED from 71440209.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(71440209, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate that effect, and if you do, for the rest of this turn",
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
  c.activate({
    description: "You can pay 2500 LP;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 2500,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "noop",
      });
    },
  });
}, { name: "Dark Magic Talisman" });
