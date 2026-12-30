// GENERATED from 43906884.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(43906884, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict 1000 damage to your opponent and draw 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "destroyed",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Blackwing - Boobytrap" });
