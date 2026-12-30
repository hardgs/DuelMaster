// GENERATED from 72837335.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72837335, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Chronomaly\" monster from your hand, and if you do, this card's Level becomes the current Level of that Special Summoned monster.",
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
            names: ["chronomaly"],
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
}, { name: "Chronomaly Gordian Knot" });
