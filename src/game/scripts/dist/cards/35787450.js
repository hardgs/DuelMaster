// GENERATED from 35787450.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35787450, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Place 2 Clock Counters on each \"Clock Tower Prison\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Clock",
        n: 2,
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            names: ["clock tower prison"],
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Eternal Dread" });
