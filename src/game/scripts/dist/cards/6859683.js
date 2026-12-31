// GENERATED from 6859683.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6859683, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send 2 random Fusion Monsters from your opponent's Extra Deck to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "opponent",
          where: ["extra", "deck"],
          filter: {
            kind: "monster",
            isFusion: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Success Probability 0%" });
