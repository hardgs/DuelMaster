// GENERATED from 75620895.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(75620895, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card to target 1 face-up Xyz Monster your opponent controls; this card's name and original effect become the same as that monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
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
}, { name: "One-Eyed Skill Gainer" });
