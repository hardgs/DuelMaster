// GENERATED from 54098121.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54098121, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Each time you or your opponent Normal Summons or Flip Summons a monster, increase your Life Points by 500 points.",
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
}, { name: "Mysterious Puppeteer" });
