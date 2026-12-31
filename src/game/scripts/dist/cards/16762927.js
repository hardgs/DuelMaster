// GENERATED from 16762927.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16762927, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Your opponent must send 1 card from the top of their Deck to the Graveyard to declare an attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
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
}, { name: "Gravekeeper's Servant" });
