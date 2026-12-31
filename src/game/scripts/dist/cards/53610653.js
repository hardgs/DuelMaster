// GENERATED from 53610653.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(53610653, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to a Spellcaster monster that has a Level. It gains ATK equal to its Level x 100.",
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
          race: "Spellcaster",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Bound Wand" });
