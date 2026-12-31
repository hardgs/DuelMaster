// GENERATED from 68392533.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(68392533, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to a Psychic-Type monster. You do not have to pay Life Points to activate its effect(s).",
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
}, { name: "Telekinetic Charging Cell" });
