// GENERATED from 56641453.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56641453, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate by Tributing 1 face-up \"Chrysalis\" monster. This turn, any damage to a player caused by an effect becomes 0. Special Summon 1 \"Neo-Spacian\" monster written on the \"Chrysalis\" monster you Tributed from your hand, Deck or from either player's Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["neo-spacian", "chrysalis"],
            kind: "monster",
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
