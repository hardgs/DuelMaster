// GENERATED from 31281980.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31281980, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, you can select another face-up monster you control to gain Life Points equal to that monster's Level x 100.",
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
        stat: "level",
        mult: 100,
      });
    },
  });
}, { name: "Healing Wave Generator" });
