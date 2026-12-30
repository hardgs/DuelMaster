// GENERATED from 39432962.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39432962, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Dododo\" monster from your hand in Attack Position or face-down Defense Position, except \"Dododo Witch\".",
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
            faceUp: false,
            pos: "defense",
            names: ["dododo"],
            exclude: "dododo witch",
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
}, { name: "Dododo Witch" });
