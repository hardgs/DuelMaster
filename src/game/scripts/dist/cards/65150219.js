// GENERATED from 65150219.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(65150219, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "negate that attack and end the Battle Phase.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Armor Ninjitsu Art of Freezing" });
