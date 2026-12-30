// GENERATED from 88288421.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(88288421, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Negate the effects of all face-up monsters currently on the field, also their ATK/DEF become their original ATK/DEF.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Field Power Bonus" });
