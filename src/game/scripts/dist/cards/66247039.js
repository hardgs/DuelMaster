// GENERATED from 66247039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(66247039, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the effects of as many face-up cards your opponent controls as possible",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
          faceUp: true,
        },
        n: {
          min: 5,
          max: 99,
          minOnly: true,
        },
      });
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
}, { name: "Mind Mirror Force" });
