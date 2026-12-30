// GENERATED from 63789924.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(63789924, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Look at your opponent's hand and discard 1 card from their hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["destroyed"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "Smoke Grenade of the Thief" });
