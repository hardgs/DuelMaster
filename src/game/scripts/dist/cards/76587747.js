// GENERATED from 76587747.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(76587747, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the activation, and if you do, attach that card to a \"Time Thief\" Xyz Monster you control as material.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Time Thief Retrograde" });
