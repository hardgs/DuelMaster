// GENERATED from 51481927.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(51481927, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "gain 500 LP immediately after it resolves.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Spell Absorption" });
