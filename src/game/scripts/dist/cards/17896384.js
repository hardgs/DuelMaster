// GENERATED from 17896384.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(17896384, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 1 card for each Spell Counter that was on this card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "destroyed",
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
}, { name: "Arcane Barrier" });
