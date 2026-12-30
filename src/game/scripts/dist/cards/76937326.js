// GENERATED from 76937326.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76937326, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Gusto\" monster from your hand and 1 \"Gusto\" monster from your Deck, but negate their effects, then immediately after this effect resolves, Synchro Summon 1 \"Gusto\" Synchro Monster using only those 2 monsters, also you cannot Special Summon monsters for the rest of this turn, except WIND monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            attribute: "WIND",
            names: ["gusto"],
            exclude: "wind monsters",
            isSynchro: true,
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
}, { name: "Daigusto Laplampilica" });
