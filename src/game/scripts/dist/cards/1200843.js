// GENERATED from 1200843.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(1200843, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy this card instead.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["battle_destroyed"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Mirror of Yata" });
