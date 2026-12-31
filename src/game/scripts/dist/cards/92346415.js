// GENERATED from 92346415.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(92346415, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to a Psychic-Type monster. While your LP is lower than your opponent's, the equipped monster gains ATK equal to the difference (max. 2000).",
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
          race: "Psychic",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Psychic Sword" });
