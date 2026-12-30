// GENERATED from 77751766.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77751766, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy this card, and if you do, gain 4000 LP, then Set 1 \"Schoolwork\" Trap from your Deck or GY, then if you have 1 or less cards in your Deck, you win the Duel.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Summer Schoolwork Successful!" });
