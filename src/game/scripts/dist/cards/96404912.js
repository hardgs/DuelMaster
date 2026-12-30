// GENERATED from 96404912.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(96404912, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Your opponent draws 1 card",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "monster",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "Recall" });
