// GENERATED from 33746252.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33746252, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Cannot be Special Summoned. Neither player can activate monster effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "both",
        dur: "end_turn",
      });
    },
  });
}, { name: "Majesty's Fiend" });
