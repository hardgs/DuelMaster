// GENERATED from 85802526.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85802526, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "As long as this card remains face-up on your side of the field, increase your Life Points by 800 points during each of your Standby Phases.",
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
}, { name: "Cure Mermaid" });
