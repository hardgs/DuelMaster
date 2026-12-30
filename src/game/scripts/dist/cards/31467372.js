// GENERATED from 31467372.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(31467372, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 800 damage to your opponent.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "special_summoned",
        who: "me",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Everliving Underworld Cannon" });
