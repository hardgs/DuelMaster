// GENERATED from 13032689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(13032689, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to a face-up Xyz Monster. It gains ATK equal to its Rank x 200.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          isXyz: true,
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Xyz Unit" });
