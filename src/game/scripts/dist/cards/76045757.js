// GENERATED from 76045757.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(76045757, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the effect",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Dark Sacrifice" });
