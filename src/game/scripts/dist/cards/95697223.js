// GENERATED from 95697223.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(95697223, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 Dragon-Type monster you control that was Special Summoned this turn; for each monster your opponent currently controls that was Special Summoned this turn, it gains 1 additional attack during each Battle Phase this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Dragon",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Dragon's Fighting Spirit" });
