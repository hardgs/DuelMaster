// GENERATED from 45305419.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(45305419, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy the equipped monster.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "equipped",
        },
      });
    },
  });
}, { name: "Symbol of Heritage" });
