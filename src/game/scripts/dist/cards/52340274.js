// GENERATED from 52340274.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(52340274, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 face-up Level 7 or higher monster you control; the Levels of all other face-up monsters you currently control become the current Level of that monster, until the End Phase.",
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
          levelMin: 7,
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Galaxy Queen's Light" });
