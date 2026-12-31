// GENERATED from 75364199.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75364199, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Both players must keep their hands revealed this turn. While their hands are revealed by this effect, if they both have a card with the same name in their hands, neither player can activate cards with that name, or their effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "both",
        dur: "end_turn",
      });
    },
  });
}, { name: "Mutually Affured Destruction" });
