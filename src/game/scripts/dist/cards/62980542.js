// GENERATED from 62980542.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62980542, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send 3 cards from the top of your Deck to the Graveyard, and take 1000 damage for each Spell or Trap Card sent to the Graveyard this way.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: [],
          n: {
            min: 3,
            max: 3,
          },
        },
      });
    },
  });
}, { name: "Destruction of Destiny" });
