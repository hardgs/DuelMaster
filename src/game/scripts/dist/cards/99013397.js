// GENERATED from 99013397.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(99013397, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "return this card to your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["sent_to_grave"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Gladiator Beast's Battle Halberd" });
