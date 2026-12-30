// GENERATED from 26462013.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26462013, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Normal Monster from your Deck in Defense Position.",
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
            pos: "defense",
            isNormal: true,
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
}, { name: "Primite Dragon Nether Berzelius" });
