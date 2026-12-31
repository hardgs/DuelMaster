// GENERATED from 72142276.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72142276, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send 2 \"Laval\" monsters from your Deck to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["laval"],
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Molten Conduction Field" });
