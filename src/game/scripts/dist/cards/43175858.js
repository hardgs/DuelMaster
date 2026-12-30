// GENERATED from 43175858.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(43175858, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banish 3 cards from the top of your Deck, face-down.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "millBanish",
        n: 3,
        faceDown: true,
      });
    },
  });
}, { name: "Toon Kingdom" });
