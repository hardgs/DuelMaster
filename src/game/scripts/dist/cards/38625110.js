// GENERATED from 38625110.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(38625110, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banish 7 cards from the top of your Deck, face-down;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          faceUp: true,
          names: ["let's go together"],
        },
        n: {
          min: 0,
          max: 0,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "millBanish",
        n: 7,
        faceDown: true,
      });
    },
  });
}, { name: "Let's Go Together" });
