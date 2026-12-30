// GENERATED from 33814281.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(33814281, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can inflict 1000 damage to your opponent, also, while this card is on the field",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "special_summoned",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "summon",
        dur: "end_turn",
      });
    },
  });
}, { name: "Dark Contract with Patent License" });
