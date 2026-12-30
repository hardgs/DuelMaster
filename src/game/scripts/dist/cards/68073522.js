// GENERATED from 68073522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(68073522, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Gain 500 LP for each.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "banished",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Soul Absorption" });
