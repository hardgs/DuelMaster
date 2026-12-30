// GENERATED from 56641453.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56641453, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 \"Neo-Spacian\" monster written on the \"Chrysalis\" monster you Tributed from your hand, Deck or from either player's Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "hand",
          filter: {
            where: "hand",
            who: "both",
            kind: "monster",
            names: ["neo-spacian"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Cocoon Veil" });
