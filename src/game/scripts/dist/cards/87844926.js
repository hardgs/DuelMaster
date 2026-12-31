// GENERATED from 87844926.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87844926, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can only control 1 \"Soul Levy\". Each time your opponent Special Summons a monster(s), send the top 3 cards of your opponent's Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "opponent",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Soul Levy" });
