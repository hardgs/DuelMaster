// GENERATED from 27068117.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(27068117, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 face-up Xyz Monster on the field; attach this card to it as an Xyz Material.",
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
}, { name: "Overlay Regen" });
