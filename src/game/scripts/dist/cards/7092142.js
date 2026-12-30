// GENERATED from 7092142.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(7092142, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict 500 damage to your opponent for each of those Special Summoned monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Torrential Reborn" });
