// GENERATED from 33323657.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33323657, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 Psychic-Type monster you control. Gain Life Points equal to the Level of the Tributed monster x 300.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Psychic",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "healPer",
        who: "me",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "level",
        mult: 300,
      });
    },
  });
}, { name: "Psychic Soul" });
