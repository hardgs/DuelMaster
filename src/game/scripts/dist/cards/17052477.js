// GENERATED from 17052477.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(17052477, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "draw 2 cards instead of 1 for your normal draw during your Draw Phase.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfOnField",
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
}, { name: "Guarded Treasure" });
