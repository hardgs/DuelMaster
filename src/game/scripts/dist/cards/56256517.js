// GENERATED from 56256517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56256517, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banish 3 cards from the top of your Deck, face-down.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "millBanish",
        n: 3,
        faceDown: true,
      });
    },
  });
}, { name: "Ledger of Legerdemain" });
