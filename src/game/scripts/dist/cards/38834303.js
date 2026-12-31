// GENERATED from 38834303.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38834303, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 500 Life Points. Remove all counters from the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "removeAll",
        kind: "all",
        n: 1,
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Counter Cleaner" });
