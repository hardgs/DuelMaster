// GENERATED from 53586134.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(53586134, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy this card instead, and make the Battle Damage to the controller of the equipped monster 0.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "destroyed",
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
}, { name: "Bubble Blaster" });
