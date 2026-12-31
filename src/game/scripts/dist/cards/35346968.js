// GENERATED from 35346968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35346968, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Increase your Life Points by 500 points each time you draw a card (or cards).",
    operation: async (g) => {
      await kit_op(g, {
        op: "healPer",
        who: "me",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Solemn Wishes" });
