// GENERATED from 48976825.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(48976825, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target up to 3 banished monsters; return them to the GY.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 3,
        },
        where: "banished",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Burial from a Different Dimension" });
