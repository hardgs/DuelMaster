// GENERATED from 14550855.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14550855, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard up to 2 cards, and send the same number of \"Infernity\" cards from your Deck to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["infernity"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Infernity Inferno" });
