// GENERATED from 71331215.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(71331215, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, draw 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "War Rock Ordeal" });
