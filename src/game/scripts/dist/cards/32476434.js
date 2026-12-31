// GENERATED from 32476434.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(32476434, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target 1 other Level 3 Beast-Warrior-Type monster you control; the Levels of that monster and this card become the combined Levels of those monsters.",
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
          race: "Beast-Warrior",
          kind: "monster",
          level: 3,
          excludeSelf: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Shogi Lance" });
