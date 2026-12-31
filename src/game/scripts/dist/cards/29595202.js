// GENERATED from 29595202.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29595202, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time a Quick-Play Spell Card activates: Banish the top card of your opponent's Deck. You can only control 1 \"Runick Allure\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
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
}, { name: "Runick Allure" });
