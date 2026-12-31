// GENERATED from 69319869.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(69319869, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 face-up monster on the field; it loses ATK equal to its DEF until the end of this turn.",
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
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Gravity Lash" });
