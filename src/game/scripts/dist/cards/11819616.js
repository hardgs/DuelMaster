// GENERATED from 11819616.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(11819616, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can Tribute 1 face-up Plant monster;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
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
          faceUp: true,
          race: "Plant",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Tytannial, Princess of Camellias" });
