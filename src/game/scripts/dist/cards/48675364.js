// GENERATED from 48675364.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(48675364, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy this card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfOnField",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Archfiend General" });
