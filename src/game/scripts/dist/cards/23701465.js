// GENERATED from 23701465.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(23701465, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If \"Black Luster Soldier - Envoy of the Beginning\" or \"Chaos Emperor Dragon - Envoy of the End\" is on the field: Target 2 of your banished cards; add both those targets to your hand.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "banished",
        who: "me",
        filter: [],
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Primal Seed" });
