// GENERATED from 66926224.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66926224, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Both players discard all cards in their hands, and destroy all cards on the field except Level 2 or lower Normal Monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        who: "both",
        all: true,
        n: 99,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            levelMax: 2,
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
}, { name: "The Law of the Normal" });
