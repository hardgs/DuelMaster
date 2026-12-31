// GENERATED from 38625110.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38625110, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you have no \"Let's Go Together\" in your face-up field, GY, nor banishment: Banish 7 cards from the top of your Deck, face-down; make your opponent banish 7 cards from their Extra Deck and/or top of their Deck, face-down, and they must declare how many are banished from each beforehand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: ["extra", "deck"],
          filter: [],
          n: {
            min: 7,
            max: 7,
          },
        },
      });
    },
  });
}, { name: "Let's Go Together" });
