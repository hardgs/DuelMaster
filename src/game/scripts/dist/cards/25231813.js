// GENERATED from 25231813.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(25231813, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can destroy this card instead.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["destroyed"],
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
}, { name: "Silver Wing" });
