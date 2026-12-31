// GENERATED from 44716890.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44716890, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Each player must send 1 card from their hand to the GY to declare an attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Toll Hike" });
