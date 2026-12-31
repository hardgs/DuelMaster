// GENERATED from 71249758.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71249758, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Select 1 face-up Defense Position monster you control. Its DEF becomes double its original DEF.",
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "def",
        factor: 2,
        dur: "permanent",
      });
    },
  });
}, { name: "D2 Shield" });
