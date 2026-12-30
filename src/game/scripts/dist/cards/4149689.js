// GENERATED from 4149689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(4149689, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy it.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "summoned",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Goblin Fan" });
