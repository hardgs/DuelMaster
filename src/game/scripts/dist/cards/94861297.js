// GENERATED from 94861297.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(94861297, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Look at your opponent's hand, and if there is a Monster Card",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "The Forceful Checkpoint" });
