// GENERATED from 25401880.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(25401880, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 800 Life Points and select up to 2 of your removed from play Psychic-Type monsters.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 800,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Psychic Path" });
