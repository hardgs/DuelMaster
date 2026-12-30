// GENERATED from 52068432.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(52068432, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can discard this card;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "monster",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Nekroz of Trishula" });
