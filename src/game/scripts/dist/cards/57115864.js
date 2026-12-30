// GENERATED from 57115864.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(57115864, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "negate the attack, and 1 face-up LIGHT monster you control gains ATK equal to that target's ATK, until your next End Phase.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Lumenize" });
