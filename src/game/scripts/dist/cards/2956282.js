// GENERATED from 2956282.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(2956282, (c) => {
  c.quick({
    range: ["monster"],
    description: "You can banish 2 cards from your Graveyard;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        n: 2,
        from: "grave",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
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
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Naturia Barkion" });
