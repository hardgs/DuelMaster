// GENERATED from 96458440.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(96458440, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to \"Chu-Ske the Mouse Fighter\", \"Monk Fighter\", or \"Master Monk\".",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          names: ["chu-ske the mouse fighter"],
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Legendary Black Belt" });
