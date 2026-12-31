// GENERATED from 26511269.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26511269, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent added a card(s) from the Deck to the hand this turn, except during the Draw Phase: Inflict 400 damage to your opponent for each card in their hand, then if the total number of cards in their hand, field, and GY is 20 or more, you can banish their entire hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Penalty Game \"GREED, the Illusion of Avarice\"" });
