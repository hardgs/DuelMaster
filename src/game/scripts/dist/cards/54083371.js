// GENERATED from 54083371.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(54083371, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can detach 2 materials from this card;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 2,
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
}, { name: "Ghostrick Master Alucard" });
