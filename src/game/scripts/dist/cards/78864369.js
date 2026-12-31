// GENERATED from 78864369.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78864369, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Return 1 Flip Effect Monster from your Graveyard to the top of your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            isEffect: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Soul Reversal" });
