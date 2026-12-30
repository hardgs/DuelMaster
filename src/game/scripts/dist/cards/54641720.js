// GENERATED from 54641720.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54641720, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 2 cards from your Deck to your hand, that are \"Destiny HERO\" monsters and/or mention a \"Destiny HERO\" monster by name.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["destiny hero"],
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Destiny HERO - Dreadnought Master" });
