// GENERATED from 71233859.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(71233859, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 Level 4 or lower LIGHT monster on the field, except a Token; the ATK of all monsters currently on the field with its name become 2000, until the end of this turn.",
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
          attribute: "LIGHT",
          kind: "monster",
          levelMax: 4,
          isToken: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Photon Booster" });
