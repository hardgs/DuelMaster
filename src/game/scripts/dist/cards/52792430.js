// GENERATED from 52792430.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52792430, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Predaplant\" monster from your Deck, except \"Predaplant Spinodionaea\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["predaplant"],
            exclude: "predaplant spinodionaea",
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
}, { name: "Predaplant Spinodionaea" });
