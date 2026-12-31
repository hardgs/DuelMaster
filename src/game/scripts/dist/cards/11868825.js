// GENERATED from 11868825.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11868825, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Increase your Life Points by 600 points.",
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
}, { name: "Goblin's Secret Remedy" });
