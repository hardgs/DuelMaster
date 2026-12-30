// GENERATED from 9897998.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9897998, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 WIND Psychic-Type monster with 1500 or less DEF from your Deck.",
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
            race: "Psychic",
            attribute: "WIND",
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
}, { name: "Gusto Codor" });
