// GENERATED from 94425169.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94425169, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Increase your Life Points by 500 points every time monsters return from the field to the owner's hand.",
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
}, { name: "Spring of Rebirth" });
