// GENERATED from 19974890.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19974890, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Change all monsters that were not Normal or Special Summoned this turn to Defense Position. For the rest of this turn, a player who controls a Defense Position monster cannot declare attacks with monsters that were Normal or Special Summoned this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Bunch of Beast Bodies" });
