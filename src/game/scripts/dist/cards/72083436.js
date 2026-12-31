// GENERATED from 72083436.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(72083436, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you have a Union monster in your GY: Target any number of \"Valkyrie\" monsters you control; those monsters can attack directly this turn, but if they do so using this effect, their battle damage inflicted to your opponent is halved.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 99,
          all: true,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["valkyrie"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Pegasus Wing" });
