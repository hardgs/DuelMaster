// GENERATED from 98380593.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98380593, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If your Life Points were lower than your opponent's when this card was activated, gain 2000 Life Points. If your Life Points were higher than your opponent's, you take 1000 damage.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 2000,
        who: "me",
      });
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Supremacy Berry" });
