// GENERATED from 98891840.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98891840, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Shuffle 2 \"Gladiator Beast\" cards from your hand into the Deck, then draw 3 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            names: ["gladiator beast"],
            race: "Beast",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "draw",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "Gladiator Beast's Respite" });
