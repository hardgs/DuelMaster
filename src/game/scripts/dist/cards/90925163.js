// GENERATED from 90925163.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90925163, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "As long as this card remains in face-up Defense Position on your side of the field, increase your Life Points by 1000 points during each of your Standby Phases.",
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
}, { name: "Dancing Fairy" });
