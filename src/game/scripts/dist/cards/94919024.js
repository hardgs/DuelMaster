// GENERATED from 94919024.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(94919024, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can banish this card from your GY;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "monster",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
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
}, { name: "Lunalight Crimson Fox" });
