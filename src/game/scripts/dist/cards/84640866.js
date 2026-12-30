// GENERATED from 84640866.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(84640866, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish it face-down.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "special_summoned",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: true,
      });
    },
  });
}, { name: "Network Trap Hole" });
