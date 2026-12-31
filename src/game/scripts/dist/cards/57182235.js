// GENERATED from 57182235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57182235, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy all tokens on the field. Increase your Life Points by the number of tokens destroyed x 800 points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            isToken: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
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
        mult: 800,
      });
    },
  });
}, { name: "Token Thanksgiving" });
