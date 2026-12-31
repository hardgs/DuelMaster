// GENERATED from 15103313.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15103313, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Select 1 monster you control, and send it to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Self-Mummification" });
