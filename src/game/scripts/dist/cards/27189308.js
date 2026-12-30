// GENERATED from 27189308.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27189308, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 5 or higher Tuner monster from your Deck.",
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
            levelMin: 5,
            typeInc: "Tuner",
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
}, { name: "Cheepcheepcheep" });
