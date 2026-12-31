// GENERATED from 47852924.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47852924, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Increase your Life Points by 800 points.",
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
}, { name: "Soul of the Pure" });
