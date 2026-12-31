// GENERATED from 99788587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99788587, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when all zones of this card's column are occupied. Destroy all cards in this column.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Blasting Fuse" });
