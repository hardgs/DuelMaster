// GENERATED from 81782376.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(81782376, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Draw 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "damage_dealt",
        who: "me",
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
}, { name: "Dig of Destiny" });
