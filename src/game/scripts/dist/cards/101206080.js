// GENERATED from 101206080.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(101206080, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy it, and if you do, gain 4000 LP, then Set 1 \"Celebration\" Trap from your Deck or GY, then, if you have 1 or less cards in your Deck, you win the Duel.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Fireworks Celebration" });
