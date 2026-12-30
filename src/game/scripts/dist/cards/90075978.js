// GENERATED from 90075978.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90075978, (c) => {
  c.activate({
    description: "you can Special Summon 1 Level 7 or higher LIGHT Reptile-Type monster from your Deck.",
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
            race: "Reptile",
            attribute: "LIGHT",
            levelMin: 7,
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
}, { name: "W Nebula Meteorite" });
