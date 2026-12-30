// GENERATED from 52417194.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(52417194, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "draw 2 cards.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
        n: {
          min: 8,
          max: 99,
          minOnly: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Heavy Slump" });
