// GENERATED from 80071763.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(80071763, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "negate the effect by paying 1000 Life Points.",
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
}, { name: "Dark Balter the Terrible" });
