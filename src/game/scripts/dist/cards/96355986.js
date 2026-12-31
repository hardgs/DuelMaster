// GENERATED from 96355986.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96355986, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Select 1 attacking monster. Gain Life Points equal to its ATK.",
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
}, { name: "Enchanted Javelin" });
