// GENERATED from 95744531.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95744531, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When the control of this face-up card on the field shifts to your opponent, increase your Life Points by 3000 points.",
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
}, { name: "Griggle" });
