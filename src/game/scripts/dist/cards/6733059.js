// GENERATED from 6733059.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6733059, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Remove from play any number of Monster Cards in your Graveyard to destroy 1 face-up monster on the field whose Level is equal to the number of the cards you removed from play.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Skull Lair" });
