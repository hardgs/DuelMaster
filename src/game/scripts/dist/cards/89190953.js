// GENERATED from 89190953.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(89190953, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You take no battle damage from attacks involving the monster Special Summoned by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "your opponent cannot activate cards or effects in response to this card's activation.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
          names: ["uria, lord of searing flames"],
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Dimension Fusion Destruction" });
