// GENERATED from 80987696.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(80987696, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon that monster to the same field it was on, in the same battle position it was in when destroyed.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Time Machine" });
