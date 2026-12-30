// GENERATED from 43262273.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(43262273, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Pay 2000 Life Points and reveal all cards in your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 2000,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "Appointer of the Red Lotus" });
