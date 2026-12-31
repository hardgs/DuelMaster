// GENERATED from 21879581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21879581, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 Synchro Monster you control. You do not take any damage until the End Phase of the next turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
            isSynchro: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Synchro Barrier" });
