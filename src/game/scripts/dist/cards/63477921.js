// GENERATED from 63477921.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(63477921, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 300 damage to your opponent.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Cyber Summon Blaster" });
