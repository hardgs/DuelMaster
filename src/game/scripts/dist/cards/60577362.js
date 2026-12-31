// GENERATED from 60577362.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(60577362, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 Zombie monster you control with 2000 or less ATK; it can attack directly this turn.",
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
          race: "Zombie",
          kind: "monster",
          atkMax: 2000,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Overpowering Eye" });
