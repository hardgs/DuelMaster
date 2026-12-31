// GENERATED from 12863633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(12863633, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 monster your opponent controls; your opponent cannot Tribute it, or use it as a Synchro Material Monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Curse of the Circle" });
