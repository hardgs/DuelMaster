// GENERATED from 84877802.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(84877802, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to a Warrior-Type monster. Apply this effect, depending on its battle position.",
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
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Magnum Shield" });
