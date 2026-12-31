// GENERATED from 48356796.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48356796, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You cannot use 1 of your Spell & Trap Card Zones. During your Draw Phase, if you control another \"Mystical Cards of Light\", you can draw 2 cards instead of 1 for your normal draw.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Mystical Cards of Light" });
