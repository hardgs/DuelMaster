// GENERATED from 26099457.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(26099457, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 face-up monster you control and declare a Level between 1 and 3; it becomes that Level.",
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
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Falling Current" });
