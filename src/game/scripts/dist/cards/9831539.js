// GENERATED from 9831539.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(9831539, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 2 monsters you control of the same Type with 1000 or less ATK; both monsters' Levels become the combined Levels of those 2 monsters.",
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
          kind: "monster",
          atkMax: 1000,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Tannhauser Gate" });
