// GENERATED from 26647858.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(26647858, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 Warrior-Type monster with 1500 or less ATK; equip this card to that target. Monsters your opponent controls with 1900 or more ATK cannot attack that target.",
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
          race: "Warrior",
          kind: "monster",
          atkMax: 1500,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Hero Ring" });
